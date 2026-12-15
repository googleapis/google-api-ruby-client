# Copyright 2026 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

require 'spec_helper'
require 'addressable/uri'
require 'stringio'
require 'google/apis/core/faraday_integration'

RSpec.describe Google::Apis::Core::FollowRedirectsMiddleware do
  def build_connection(options = {}, &stubs_block)
    Faraday.new do |faraday|
      faraday.response :follow_redirects_google_apis_core, { limit: 5 }.merge(options)
      faraday.adapter :test, &stubs_block
    end
  end

  describe 'inheritance and option validation' do
    it 'inherits directly from Faraday::Middleware rather than Faraday::FollowRedirects::Middleware' do
      expect(described_class.superclass).to eq(Faraday::Middleware)
      expect(described_class.ancestors).not_to include(Faraday::FollowRedirects::Middleware)
    end

    it 'accepts :limit, :callback, and :allow_cross_origin options' do
      called = false
      callback = ->(_old_env, _new_env) { called = true }
      conn = build_connection(limit: 2, callback: callback, allow_cross_origin: false) do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://www.googleapis.com/moved' }, '']
        end
        stub.get('https://www.googleapis.com/moved') { [200, {}, 'ok'] }
      end

      response = conn.get('https://www.googleapis.com/start')
      expect(response.status).to eq(200)
      expect(called).to be(true)
    end

    [
      { standards_compliant: true },
      { clear_authorization_header: false },
      { cookies: :all },
      { unknown_option: true }
    ].each do |bad_options|
      it "raises ArgumentError for unsupported option #{bad_options.keys.first.inspect}" do
        expect { described_class.new(nil, bad_options) }.to raise_error(ArgumentError, /Unsupported option/)
      end
    end

    it 'raises ArgumentError when options is not a Hash' do
      expect { described_class.new(nil, 'invalid') }.to raise_error(ArgumentError, /Hash/)
    end

    ['3', 1.5, nil].each do |bad_limit|
      it "raises ArgumentError when :limit is #{bad_limit.inspect}" do
        expect { described_class.new(nil, limit: bad_limit) }.to raise_error(ArgumentError, /limit/)
      end
    end

    [0, -1, 1].each do |limit|
      it "raises Faraday::FollowRedirects::RedirectLimitReached when limit #{limit} is exceeded" do
        hops = 0
        conn = build_connection(limit: limit) do |stub|
          stub.get('https://www.googleapis.com/start') do
            hops += 1
            [302, { 'Location' => 'https://www.googleapis.com/hop1' }, '']
          end
          stub.get('https://www.googleapis.com/hop1') do
            hops += 1
            [302, { 'Location' => 'https://www.googleapis.com/hop2' }, '']
          end
        end

        expect do
          conn.get('https://www.googleapis.com/start')
        end.to raise_error(Faraday::FollowRedirects::RedirectLimitReached)
        expect(hops).to eq(limit.positive? ? limit + 1 : 1)
      end
    end
  end

  shared_examples 'URL validation across URI parsers' do |parser|
    around do |example|
      original_parser = Faraday::Utils.default_uri_parser
      Faraday::Utils.default_uri_parser = parser
      example.run
    ensure
      Faraday::Utils.default_uri_parser = original_parser
    end

    describe 'status 308 handling' do
      it 'never follows 308 redirects' do
        follow_up_requests = 0
        conn = build_connection do |stub|
          stub.put('https://www.googleapis.com/upload') do
            [308, { 'Location' => 'https://www.googleapis.com/next', 'Range' => 'bytes=0-10' }, '']
          end
          stub.get(/.*/) do
            follow_up_requests += 1
            [200, {}, 'should not reach']
          end
        end

        response = conn.put('https://www.googleapis.com/upload', 'chunk')
        expect(response.status).to eq(308)
        expect(follow_up_requests).to eq(0)
      end
    end

    describe 'scheme and target URL validation' do
      context 'when originating from https://' do
        it 'follows https:// -> https:// redirects' do
          conn = build_connection do |stub|
            stub.get('https://www.googleapis.com/start') do
              [302, { 'Location' => 'https://www.googleapis.com/moved' }, '']
            end
            stub.get('https://www.googleapis.com/moved') { [200, {}, 'ok'] }
          end

          response = conn.get('https://www.googleapis.com/start')
          expect(response.status).to eq(200)
          expect(response.body).to eq('ok')
        end

        it 'normalizes uppercase HTTPS:// scheme to lowercase https on env[:url]' do
          captured_url = nil
          conn = build_connection do |stub|
            stub.get('https://www.googleapis.com/start') do
              [302, { 'Location' => 'HTTPS://www.googleapis.com/moved' }, '']
            end
            stub.get('https://www.googleapis.com/moved') do |env|
              captured_url = env[:url]
              [200, {}, 'ok']
            end
          end

          response = conn.get('https://www.googleapis.com/start')
          expect(response.status).to eq(200)
          expect(captured_url.scheme).to eq('https')
          expect(response.env[:url].scheme).to eq('https')
        end

        [
          ['https://www.googleapis.com/start', 'https://www.googleapis.com:443/moved'],
          ['https://[::1]/start', 'https://[::1]/moved'],
          ['https://[::1]:8443/start', 'https://[::1]:8443/moved'],
          ['https://www.googleapis.com/start', '/moved'],
          ['https://www.googleapis.com/start', '/moved#frag']
        ].each do |start_url, location|
          it "allows valid target #{location.inspect}" do
            conn = build_connection do |stub|
              stub.get(start_url) do
                [302, { 'Location' => location }, '']
              end
              stub.get('/moved') { [200, {}, 'ok'] }
              stub.get('https://[::1]/moved') { [200, {}, 'ok'] }
              stub.get('https://[::1]:8443/moved') { [200, {}, 'ok'] }
            end

            response = conn.get(start_url)
            expect(response.status).to eq(200)
            expect(response.body).to eq('ok')
          end
        end

        [
          'http://www.googleapis.com/moved',
          'HTTP://www.googleapis.com/moved',
          'ftp://other.example.com/x',
          'mailto:user@example.com',
          'data:text/plain,x',
          'javascript:alert(1)',
          'ws://other.example.com/x',
          'file:///path/to/resource',
          'https:///x',
          'https:foo',
          'https://:8080/x',
          '//',
          '///x',
          '//:8080',
          'http://[::1',
          '://invalid',
          '',
          '   ',
          ' /moved',
          "\t/moved",
          'https://www.googleapis.com/moved ',
          "https://www.googleapis.com/a\rb",
          "https://www.googleapis.com/a\nb",
          "https://www.googleapis.com/a\0b",
          "https://www.googleapis.com/a\tb",
          '#frag',
          '#',
          'https://user:pass@www.googleapis.com/moved',
          'https://user@www.googleapis.com/moved',
          'https://other.example.com\\@www.googleapis.com/moved',
          '//user@www.googleapis.com/moved',
          'https://www.googleapis.com:0/moved',
          'https://www.googleapis.com:65536/moved',
          "\xFF\xFE".dup.force_encoding('UTF-8'),
          "\xFF\xFEhttps://www.googleapis.com/moved".dup.force_encoding('UTF-8'),
          "https://www.googleapis.com/\xFF\xFE".dup.force_encoding('UTF-8')
        ].each do |location|
          it "rejects redirect to #{location.inspect}" do
            follow_up_requests = 0
            conn = build_connection do |stub|
              stub.get('https://www.googleapis.com/start') do
                [302, { 'Location' => location }, 'redirecting']
              end
              stub.get(/.*/) do
                follow_up_requests += 1
                [200, {}, 'should not reach']
              end
            end

            response = conn.get('https://www.googleapis.com/start')
            expect(response.status).to eq(302)
            expect(follow_up_requests).to eq(0)
          end
        end

        it 'rejects redirect when Location header is absent' do
          follow_up_requests = 0
          conn = build_connection do |stub|
            stub.get('https://www.googleapis.com/start') do
              [302, {}, 'redirecting']
            end
            stub.get(/.*/) do
              follow_up_requests += 1
              [200, {}, 'should not reach']
            end
          end

          response = conn.get('https://www.googleapis.com/start')
          expect(response.status).to eq(302)
          expect(follow_up_requests).to eq(0)
        end
      end

      context 'when originating from http://' do
        it 'follows http:// -> http:// redirect including explicit default :80' do
          conn = build_connection do |stub|
            stub.get('http://example.com/start') do
              [302, { 'Location' => 'http://example.com:80/moved' }, '']
            end
            stub.get('http://example.com/moved') { [200, {}, 'ok'] }
          end

          response = conn.get('http://example.com/start')
          expect(response.status).to eq(200)
          expect(response.body).to eq('ok')
        end

        it 'normalizes uppercase HTTP:// scheme to lowercase http on env[:url]' do
          captured_url = nil
          conn = build_connection do |stub|
            stub.get('http://example.com/start') do
              [302, { 'Location' => 'HTTP://example.com/moved' }, '']
            end
            stub.get('http://example.com/moved') do |env|
              captured_url = env[:url]
              [200, {}, 'ok']
            end
          end

          response = conn.get('http://example.com/start')
          expect(response.status).to eq(200)
          expect(captured_url.scheme).to eq('http')
          expect(response.env[:url].scheme).to eq('http')
        end

        it 'allows http:// -> https:// upgrade when allow_cross_origin is true' do
          conn = build_connection(allow_cross_origin: true) do |stub|
            stub.get('http://example.com/start') do
              [302, { 'Location' => 'https://example.com/moved' }, '']
            end
            stub.get('https://example.com/moved') { [200, {}, 'ok'] }
          end

          response = conn.get('http://example.com/start')
          expect(response.status).to eq(200)
          expect(response.body).to eq('ok')
        end

        it 'rejects non-HTTP(S) schemes from http://' do
          follow_up_requests = 0
          conn = build_connection do |stub|
            stub.get('http://example.com/start') do
              [302, { 'Location' => 'ftp://other.example.com/x' }, '']
            end
            stub.get(/.*/) do
              follow_up_requests += 1
              [200, {}, 'should not reach']
            end
          end

          response = conn.get('http://example.com/start')
          expect(response.status).to eq(302)
          expect(follow_up_requests).to eq(0)
        end
      end
    end
  end

  context 'with stdlib URI parser' do
    it_behaves_like 'URL validation across URI parsers', URI
  end

  context 'with Addressable::URI parser' do
    it_behaves_like 'URL validation across URI parsers', Addressable::URI
  end

  describe 'two-tier opt-in and same-origin comparison' do
    around do |example|
      original_parser = Faraday::Utils.default_uri_parser
      example.run
    ensure
      Faraday::Utils.default_uri_parser = original_parser
    end

    [
      ['omitted allow_cross_origin', {}],
      ['allow_cross_origin: false', { allow_cross_origin: false }]
    ].each do |label, opts|
      context "with #{label}" do
        it 'follows same-origin GET and HEAD including :443, case-insensitive host, IPv6, and relative path' do
          [
            ['https://www.googleapis.com/start', 'https://www.googleapis.com:443/moved'],
            ['https://www.googleapis.com/start', 'https://WWW.GOOGLEAPIS.COM/moved'],
            ['https://www.googleapis.com/start', '/moved'],
            ['https://[::1]/start', 'https://[::1]:443/moved'],
            ['https://[2001:DB8::1]/start', 'https://[2001:db8::1]/moved']
          ].each do |start_url, location|
            %i[get head].each do |method|
              conn = build_connection(opts) do |stub|
                stub.send(method, start_url) { [302, { 'Location' => location }, ''] }
                stub.send(method, %r{/moved$}) { [200, {}, 'ok'] }
              end

              response = conn.send(method, start_url)
              expect(response.status).to eq(200)
            end
          end
        end

        [URI, Addressable::URI].each do |parser|
          it "treats IDN and Punycode hosts as same-origin under #{parser}" do
            Faraday::Utils.default_uri_parser = parser
            conn = build_connection(opts) do |stub|
              stub.get('https://xn--mnchen-3ya.example/start') do
                [302, { 'Location' => 'https://münchen.example/moved' }, '']
              end
              stub.get(%r{/moved$}) { [200, {}, 'ok'] }
            end

            response = conn.get('https://xn--mnchen-3ya.example/start')
            expect(response.status).to eq(200)
          end
        end

        it 'treats Addressable::URI direct Unicode IDN start and Punycode target as same-origin' do
          Faraday::Utils.default_uri_parser = Addressable::URI
          start_uri = Addressable::URI.parse('https://münchen.example/start')
          conn = build_connection(opts) do |stub|
            stub.get(start_uri) do
              [302, { 'Location' => 'https://xn--mnchen-3ya.example/moved' }, '']
            end
            stub.get(%r{/moved$}) { [200, {}, 'ok'] }
          end

          response = conn.get(start_uri)
          expect(response.status).to eq(200)
        end

        [
          ['https://www.googleapis.com/start', 'https://other.example.com/moved'],
          ['https://www.googleapis.com/start', 'https://www.googleapis.com:8443/moved'],
          ['http://example.com/start', 'https://example.com/moved'],
          ['https://www.googleapis.com/start', '//other.example.com/moved'],
          ['https://example.com/start', 'https://example.com./moved'],
          ['https://example.com./start', 'https://example.com/moved'],
          ['https://example.com/start', 'https://example.com%2e/moved'],
          ['https://example.com/start', 'https://example.com../moved'],
          ['https://xn--mnchen-3ya.example/start', 'https://münchen.example./moved']
        ].each do |start_url, location|
          it "rejects cross-origin GET and HEAD from #{start_url} to #{location}" do
            [URI, Addressable::URI].each do |parser|
              Faraday::Utils.default_uri_parser = parser
              %i[get head].each do |method|
                follow_up_requests = 0
                conn = build_connection(opts) do |stub|
                  stub.send(method, start_url) { [302, { 'Location' => location }, ''] }
                  stub.send(method, /.*/) do
                    follow_up_requests += 1
                    [200, {}, 'should not reach']
                  end
                end

                response = conn.send(method, start_url)
                expect(response.status).to eq(302)
                expect(follow_up_requests).to eq(0)
              end
            end
          end
        end
      end
    end

    context 'with explicit allow_cross_origin: true' do
      it 'follows cross-origin bodyless GET and HEAD including empty string body' do
        %i[get head].each do |method|
          [nil, +''].each do |body|
            captured_method = nil
            conn = build_connection(allow_cross_origin: true) do |stub|
              stub.send(method, 'https://www.googleapis.com/start') do
                [302, { 'Location' => 'https://other.example.com/moved' }, '']
              end
              stub.send(method, 'https://other.example.com/moved') do |env|
                captured_method = env[:method]
                [200, {}, 'ok']
              end
            end

            response = conn.run_request(method, 'https://www.googleapis.com/start', body, {})
            expect(response.status).to eq(200)
            expect(captured_method).to eq(method)
          end
        end
      end

      it 'follows trailing-dot cross-origin GET only when allow_cross_origin is true and blocks POST' do
        conn = build_connection(allow_cross_origin: true) do |stub|
          stub.get('https://example.com/start') do
            [302, { 'Location' => 'https://example.com./moved' }, '']
          end
          stub.get('https://example.com./moved') { [200, {}, 'ok'] }
          stub.post('https://example.com/start') do
            [302, { 'Location' => 'https://example.com./moved' }, '']
          end
        end

        expect(conn.get('https://example.com/start').status).to eq(200)
        expect(conn.post('https://example.com/start', 'body').status).to eq(302)
      end
    end
  end

  describe 'cross-origin method and body restrictions' do
    %i[post put patch delete options].each do |method|
      [301, 302, 303, 307].each do |status|
        it "rejects cross-origin #{method.upcase} on #{status}" do
          follow_up_requests = 0
          conn = build_connection(allow_cross_origin: true) do |stub|
            stub.send(method, 'https://www.googleapis.com/start') do
              [status, { 'Location' => 'https://other.example.com/moved' }, '']
            end
            stub.get(/.*/) do
              follow_up_requests += 1
              [200, {}, 'should not reach']
            end
            stub.send(method, /.*/) do
              follow_up_requests += 1
              [200, {}, 'should not reach']
            end
          end

          response = conn.send(method, 'https://www.googleapis.com/start')
          expect(response.status).to eq(status)
          expect(follow_up_requests).to eq(0)
        end
      end
    end

    it 'rejects cross-origin GET and HEAD with non-empty or IO bodies without raising' do
      nil_size_io = Class.new do
        def read(_len = nil)
          ''
        end

        def size
          nil
        end
      end.new

      zero_size_io = Class.new do
        def read(_len = nil)
          ''
        end

        def size
          0
        end
      end.new

      open_file = File.open(__FILE__, 'rb')
      closed_file = File.open(__FILE__, 'rb')
      closed_file.close

      bodies = [
        'payload',
        StringIO.new(+'io-payload'),
        StringIO.new(+''),
        open_file,
        closed_file,
        nil_size_io,
        zero_size_io
      ]

      begin
        %i[get head].each do |method|
          bodies.each do |body|
            follow_up_requests = 0
            conn = build_connection(allow_cross_origin: true) do |stub|
              stub.send(method, 'https://www.googleapis.com/start') do
                [302, { 'Location' => 'https://other.example.com/moved' }, '']
              end
              stub.send(method, /.*/) do
                follow_up_requests += 1
                [200, {}, 'should not reach']
              end
            end

            response = conn.run_request(method, 'https://www.googleapis.com/start', body, {})
            expect(response.status).to eq(302)
            expect(follow_up_requests).to eq(0)
          end
        end
      ensure
        open_file.close unless open_file.closed?
        closed_file.close unless closed_file.closed?
      end
    end
  end

  describe 'multi-hop A -> B -> A origin tracking' do
    it 'keeps cross-origin rules active after returning to A without mutating old_env' do
      hops = []
      seen_old_custom = nil
      seen_new_custom = nil
      callback = lambda do |old_env, new_env|
        hops << new_env[:url].to_s
        seen_old_custom ||= old_env.custom_members.dup
        seen_new_custom ||= new_env.custom_members.dup
        new_env[:body] = 'injected' if new_env[:url].host == 'other.example.com'
      end

      conn = build_connection(allow_cross_origin: true, callback: callback) do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://other.example.com/hop' }, '']
        end
        stub.get('https://other.example.com/hop') do
          [302, { 'Location' => 'https://www.googleapis.com/return' }, '']
        end
        stub.get('https://www.googleapis.com/return') do
          [200, {}, 'should not reach']
        end
      end

      response = conn.get('https://www.googleapis.com/start')
      expect(response.status).to eq(302)
      expect(hops).to eq(['https://other.example.com/hop'])
      expect(seen_old_custom).to be_empty
      expect(seen_new_custom).to be_empty
    end

    it 'keeps cross-origin rules active on subsequent same-origin hop B -> B' do
      callback = lambda do |_old_env, new_env|
        new_env[:method] = :post if new_env[:url].to_s == 'https://other.example.com/hop1'
      end

      hop2_reached = false
      conn = build_connection(allow_cross_origin: true, callback: callback) do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://other.example.com/hop1' }, '']
        end
        stub.post('https://other.example.com/hop1') do
          [302, { 'Location' => 'https://other.example.com/hop2' }, '']
        end
        stub.get('https://other.example.com/hop2') do
          hop2_reached = true
          [200, {}, 'should not reach']
        end
      end

      response = conn.get('https://www.googleapis.com/start')
      expect(response.status).to eq(302)
      expect(hop2_reached).to be(false)
    end
  end

  describe 'RFC 9110 same-origin method rules' do
    let(:entity_headers) do
      {
        'Content-Length' => '7',
        'Content-Type' => 'application/json',
        'Transfer-Encoding' => 'chunked',
        'X-HTTP-Method-Override' => 'DELETE',
        'X-Custom-Header' => 'keep-me'
      }
    end

    context 'on 303 See Other' do
      %i[post put patch delete options].each do |method|
        it "rewrites #{method.upcase} to GET without body and clears entity headers" do
          captured = nil
          conn = build_connection do |stub|
            stub.send(method, 'https://www.googleapis.com/start') do
              [303, { 'Location' => 'https://www.googleapis.com/moved' }, '']
            end
            stub.get('https://www.googleapis.com/moved') do |env|
              captured = {
                method: env[:method],
                body: env[:body],
                request_body: env[:request_body],
                headers: env[:request_headers].dup
              }
              [200, {}, 'ok']
            end
          end

          response = conn.run_request(method, 'https://www.googleapis.com/start', 'payload', entity_headers)
          expect(response.status).to eq(200)
          expect(captured[:method]).to eq(:get)
          expect(captured[:body]).to be_nil
          expect(captured[:request_body]).to be_nil
          %w[Content-Length Content-Type Transfer-Encoding X-HTTP-Method-Override].each do |hdr|
            expect(captured[:headers].key?(hdr)).to be(false)
          end
          expect(captured[:headers]['X-Custom-Header']).to eq('keep-me')
        end
      end

      it 'preserves HEAD on 303' do
        captured_method = nil
        conn = build_connection do |stub|
          stub.head('https://www.googleapis.com/start') do
            [303, { 'Location' => 'https://www.googleapis.com/moved' }, '']
          end
          stub.head('https://www.googleapis.com/moved') do |env|
            captured_method = env[:method]
            [200, {}, '']
          end
        end

        response = conn.head('https://www.googleapis.com/start')
        expect(response.status).to eq(200)
        expect(captured_method).to eq(:head)
      end

      it 'preserves body and entity headers consistently for same-origin GET on 303' do
        captured = nil
        conn = build_connection do |stub|
          stub.get('https://www.googleapis.com/start') do
            [303, { 'Location' => 'https://www.googleapis.com/moved' }, '']
          end
          stub.get('https://www.googleapis.com/moved') do |env|
            captured = {
              method: env[:method],
              body: env[:body],
              headers: env[:request_headers].dup
            }
            [200, {}, 'ok']
          end
        end

        response = conn.run_request(:get, 'https://www.googleapis.com/start', 'payload', entity_headers)
        expect(response.status).to eq(200)
        expect(captured[:method]).to eq(:get)
        expect(captured[:body]).to eq('payload')
        expect(captured[:headers]['Content-Length']).to eq('7')
        expect(captured[:headers]['Content-Type']).to eq('application/json')
      end
    end

    [301, 302].each do |status|
      context "on #{status}" do
        it 'allows GET and HEAD' do
          %i[get head].each do |method|
            conn = build_connection do |stub|
              stub.send(method, 'https://www.googleapis.com/start') do
                [status, { 'Location' => 'https://www.googleapis.com/moved' }, '']
              end
              stub.send(method, 'https://www.googleapis.com/moved') { [200, {}, 'ok'] }
            end

            response = conn.send(method, 'https://www.googleapis.com/start')
            expect(response.status).to eq(200)
          end
        end

        it 'rewrites POST to GET without body and clears entity headers' do
          captured = nil
          conn = build_connection do |stub|
            stub.post('https://www.googleapis.com/start') do
              [status, { 'Location' => 'https://www.googleapis.com/moved' }, '']
            end
            stub.get('https://www.googleapis.com/moved') do |env|
              captured = {
                method: env[:method],
                body: env[:body],
                request_body: env[:request_body],
                headers: env[:request_headers].dup
              }
              [200, {}, 'ok']
            end
          end

          response = conn.post('https://www.googleapis.com/start', 'payload', entity_headers)
          expect(response.status).to eq(200)
          expect(captured[:method]).to eq(:get)
          expect(captured[:body]).to be_nil
          expect(captured[:request_body]).to be_nil
          %w[Content-Length Content-Type Transfer-Encoding X-HTTP-Method-Override].each do |hdr|
            expect(captured[:headers].key?(hdr)).to be(false)
          end
          expect(captured[:headers]['X-Custom-Header']).to eq('keep-me')
        end

        it 'preserves body and entity headers consistently for same-origin GET' do
          captured = nil
          conn = build_connection do |stub|
            stub.get('https://www.googleapis.com/start') do
              [status, { 'Location' => 'https://www.googleapis.com/moved' }, '']
            end
            stub.get('https://www.googleapis.com/moved') do |env|
              captured = {
                method: env[:method],
                body: env[:body],
                headers: env[:request_headers].dup
              }
              [200, {}, 'ok']
            end
          end

          response = conn.run_request(:get, 'https://www.googleapis.com/start', 'payload', entity_headers)
          expect(response.status).to eq(200)
          expect(captured[:method]).to eq(:get)
          expect(captured[:body]).to eq('payload')
          expect(captured[:headers]['Content-Length']).to eq('7')
          expect(captured[:headers]['Content-Type']).to eq('application/json')
        end

        %i[put delete patch options].each do |method|
          it "rejects #{method.upcase}" do
            follow_up_requests = 0
            conn = build_connection do |stub|
              stub.send(method, 'https://www.googleapis.com/start') do
                [status, { 'Location' => 'https://www.googleapis.com/moved' }, '']
              end
              stub.send(method, /.*/) do
                follow_up_requests += 1
                [200, {}, 'should not reach']
              end
              stub.get(/.*/) do
                follow_up_requests += 1
                [200, {}, 'should not reach']
              end
            end

            response = conn.send(method, 'https://www.googleapis.com/start')
            expect(response.status).to eq(status)
            expect(follow_up_requests).to eq(0)
          end
        end
      end
    end

    context 'on 307 Temporary Redirect' do
      %i[post put patch delete].each do |method|
        it "preserves #{method.upcase} method and body on same-origin" do
          captured = nil
          conn = build_connection do |stub|
            stub.send(method, 'https://www.googleapis.com/start') do
              [307, { 'Location' => 'https://www.googleapis.com/moved' }, '']
            end
            stub.send(method, 'https://www.googleapis.com/moved') do |env|
              captured = {
                method: env[:method],
                body: env[:body],
                headers: env[:request_headers].dup
              }
              [200, {}, 'ok']
            end
          end

          response = conn.run_request(method, 'https://www.googleapis.com/start', 'payload', entity_headers)
          expect(response.status).to eq(200)
          expect(captured[:method]).to eq(method)
          expect(captured[:body]).to eq('payload')
          expect(captured[:headers]['Content-Type']).to eq('application/json')
        end
      end
    end
  end

  describe 'conditional If-* headers' do
    let(:conditional_headers) do
      {
        'If-Match' => '"etag-1"',
        'If-None-Match' => '"etag-2"',
        'If-Modified-Since' => 'Wed, 21 Oct 2015 07:28:00 GMT',
        'If-Unmodified-Since' => 'Wed, 21 Oct 2015 07:28:00 GMT',
        'If-Range' => '"etag-3"',
        'User-Agent' => 'spec-agent',
        'X-Custom-Header' => 'keep-me'
      }
    end

    it 'clears If-* headers on same-origin redirects without mutating old_env[:request_headers]' do
      seen_old_headers = nil
      seen_new_headers = nil
      callback = lambda do |old_env, new_env|
        seen_old_headers = old_env[:request_headers]
        seen_new_headers = new_env[:request_headers]
      end

      conn = build_connection(callback: callback) do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://www.googleapis.com/moved' }, '']
        end
        stub.get('https://www.googleapis.com/moved') { [200, {}, 'ok'] }
      end

      response = conn.get('https://www.googleapis.com/start', nil, conditional_headers)
      expect(response.status).to eq(200)
      %w[If-Match If-None-Match If-Modified-Since If-Unmodified-Since If-Range].each do |hdr|
        expect(seen_old_headers.key?(hdr)).to be(true)
        expect(seen_new_headers.key?(hdr)).to be(false)
      end
      expect(seen_new_headers['X-Custom-Header']).to eq('keep-me')
    end

    it 'clears If-* headers on cross-origin redirects without mutating old_env[:request_headers]' do
      seen_old_headers = nil
      seen_new_headers = nil
      callback = lambda do |old_env, new_env|
        seen_old_headers = old_env[:request_headers]
        seen_new_headers = new_env[:request_headers]
      end

      conn = build_connection(allow_cross_origin: true, callback: callback) do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://other.example.com/moved' }, '']
        end
        stub.get('https://other.example.com/moved') { [200, {}, 'ok'] }
      end

      response = conn.get('https://www.googleapis.com/start', nil, conditional_headers)
      expect(response.status).to eq(200)
      %w[If-Match If-None-Match If-Modified-Since If-Unmodified-Since If-Range].each do |hdr|
        expect(seen_old_headers.key?(hdr)).to be(true)
        expect(seen_new_headers.key?(hdr)).to be(false)
      end
      expect(seen_new_headers.key?('X-Custom-Header')).to be(false)
      expect(seen_new_headers['User-Agent']).to eq('spec-agent')
    end
  end

  describe 'cross-origin header allowlist filtering' do
    let(:allowlisted_headers) do
      {
        'aCcEpT' => 'application/json',
        'AcCePt-EnCoDiNg' => 'gzip',
        'accept-LANGUAGE' => 'en-US',
        'rAnGe' => 'bytes=0-99',
        'uSeR-aGeNt' => 'google-apis-core-spec/1.0'
      }
    end

    let(:stripped_headers) do
      {
        'aUtHoRiZaTiOn' => 'Bearer tok-123',
        'pRoXy-AuThOrIzAtIoN' => 'Basic proxy-val',
        'CoOkIe' => 'session=abc',
        'cOoKiE2' => '$Version=1',
        'hOsT' => 'www.googleapis.com',
        'ReFeReR' => 'https://www.googleapis.com/origin',
        'x-http-method-override' => 'PUT',
        'mEtAdAtA-fLaVoR' => 'Google',
        'X-GOOGLE-METADATA-REQUEST' => 'true',
        'x-SeRvErLeSs-AuThOrIzAtIoN' => 'Bearer sl-tok',
        'x-GoOg-aPi-KeY' => 'api-key-123',
        'X-GOOG-USER-PROJECT' => 'my-project-123',
        'X-Goog-Api-Client' => 'gl-ruby/3.3.8 gdcl/1.2.3',
        'X-Goog-Api-Version' => '2',
        'Traceparent' => '00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01',
        'X-Goog-Iam-Authorization-Token' => 'iam-tok-123',
        'x-goog-iam-authority-selector' => 'iam-sel-123',
        'X-GOOG-IAM-CREDENTIALS' => 'iam-creds-123',
        'x-goog-encryption-algorithm' => 'AES256',
        'X-Goog-Encryption-Key' => 'enc-key-123',
        'X-Goog-Encryption-Key-Sha256' => 'enc-sha-123',
        'x-goog-copy-source-encryption-algorithm' => 'AES256',
        'X-Goog-Copy-Source-Encryption-Key' => 'src-enc-key-123',
        'X-Goog-Copy-Source-Encryption-Key-Sha256' => 'src-enc-sha-123',
        'X-Aws-Ec2-Metadata-Token' => 'imds-tok-123',
        'x-aws-ec2-metadata-token-ttl-seconds' => '21600',
        'If-Match' => '"etag-1"',
        'iF-nOnE-mAtCh' => '"etag-2"',
        'If-Modified-Since' => 'Wed, 21 Oct 2015 07:28:00 GMT',
        'If-Unmodified-Since' => 'Wed, 21 Oct 2015 07:28:00 GMT',
        'If-Range' => '"etag-3"',
        'X-Custom-Header' => 'custom-val'
      }
    end

    let(:combined_headers) { allowlisted_headers.merge(stripped_headers) }

    it 'forwards only allowlisted headers cross-origin and strips all others' do
      captured_headers = nil
      conn = build_connection(allow_cross_origin: true) do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://other.example.com/moved' }, '']
        end
        stub.get('https://other.example.com/moved') do |env|
          captured_headers = env[:request_headers].dup
          [200, {}, 'ok']
        end
      end

      response = conn.get('https://www.googleapis.com/start', nil, combined_headers)
      expect(response.status).to eq(200)
      allowlisted_headers.each do |name, value|
        expect(captured_headers[name]).to eq(value)
      end
      stripped_headers.each_key do |name|
        expect(captured_headers.key?(name)).to be(false)
        expect(captured_headers.key?(name.downcase)).to be(false)
      end
    end

    it 'preserves Authorization, X-Goog-*, and custom headers on same-origin redirects' do
      captured_headers = nil
      same_origin_kept = stripped_headers.reject { |k, _| k.downcase.start_with?('if-') }
      conn = build_connection do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://www.googleapis.com/moved' }, '']
        end
        stub.get('https://www.googleapis.com/moved') do |env|
          captured_headers = env[:request_headers].dup
          [200, {}, 'ok']
        end
      end

      response = conn.get('https://www.googleapis.com/start', nil, combined_headers)
      expect(response.status).to eq(200)
      allowlisted_headers.merge(same_origin_kept).each do |name, value|
        expect(captured_headers[name]).to eq(value)
      end
    end

    it 'preserves headers on A -> A, filters on A -> B, and keeps non-allowlisted absent on B -> A' do
      hop_headers = {}
      conn = build_connection(allow_cross_origin: true) do |stub|
        stub.get('https://www.googleapis.com/a1') do
          [302, { 'Location' => 'https://www.googleapis.com/a2' }, '']
        end
        stub.get('https://www.googleapis.com/a2') do |env|
          hop_headers[:a2] = env[:request_headers].dup
          [302, { 'Location' => 'https://other.example.com/b' }, '']
        end
        stub.get('https://other.example.com/b') do |env|
          hop_headers[:b] = env[:request_headers].dup
          [302, { 'Location' => 'https://www.googleapis.com/a3' }, '']
        end
        stub.get('https://www.googleapis.com/a3') do |env|
          hop_headers[:a3] = env[:request_headers].dup
          [200, {}, 'ok']
        end
      end

      response = conn.get('https://www.googleapis.com/a1', nil, combined_headers)
      expect(response.status).to eq(200)

      expect(hop_headers[:a2]['aUtHoRiZaTiOn']).to eq('Bearer tok-123')
      expect(hop_headers[:a2]['x-GoOg-aPi-KeY']).to eq('api-key-123')
      expect(hop_headers[:a2]['X-Custom-Header']).to eq('custom-val')

      %i[b a3].each do |hop|
        allowlisted_headers.each do |name, value|
          expect(hop_headers[hop][name]).to eq(value)
        end
        stripped_headers.each_key do |name|
          expect(hop_headers[hop].key?(name)).to be(false)
        end
      end
    end

    it 'passes unmutated old_env[:request_headers] to :callback and allows customizing new_env' do
      seen_old_headers = nil
      seen_new_headers = nil
      callback = lambda do |old_env, new_env|
        seen_old_headers = old_env[:request_headers]
        seen_new_headers = new_env[:request_headers]
        new_env[:request_headers]['X-Callback-Header'] = 'added-by-callback'
      end

      captured_headers = nil
      conn = build_connection(allow_cross_origin: true, callback: callback) do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://other.example.com/moved' }, '']
        end
        stub.get('https://other.example.com/moved') do |env|
          captured_headers = env[:request_headers].dup
          [200, {}, 'ok']
        end
      end

      response = conn.get('https://www.googleapis.com/start', nil, combined_headers)
      expect(response.status).to eq(200)
      expect(seen_old_headers.object_id).not_to eq(seen_new_headers.object_id)

      stripped_headers.each_key do |name|
        expect(seen_old_headers.key?(name)).to be(true)
        expect(seen_new_headers.key?(name)).to be(false)
      end
      expect(captured_headers['X-Callback-Header']).to eq('added-by-callback')
      expect(captured_headers['Accept']).to eq('application/json')
    end

    it 'keeps all internal constants private' do
      expect(described_class.constants(false)).to eq([:DEFAULT_OPTIONS])
      expect do
        Google::Apis::Core::FollowRedirectsMiddleware::CROSS_ORIGIN_ALLOWED_HEADERS
      end.to raise_error(NameError)
    end
  end
end
