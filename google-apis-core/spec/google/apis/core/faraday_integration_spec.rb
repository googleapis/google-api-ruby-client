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

        it 'allows http:// -> https:// upgrade' do
          conn = build_connection do |stub|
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
end
