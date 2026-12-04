# Copyright 2015 Google Inc.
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
require 'google/apis/core/http_command'

module Google
  module Apis
    module SecretmanagerV1
      class AccessSecretVersionResponse
      end
      class SecretPayload
      end
    end
  end
end

RSpec.describe Google::Apis::Core::HttpCommand do
  include TestHelpers
  include_context 'HTTP client'

  context('with credentials') do
    let(:command) do
      command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
      command.options.authorization = Signet::OAuth2::Client.new({
                                                                   token_credential_uri: 'https://accounts.google.com/o/oauth2/token'
                                                                 })
      command
    end

    context('with one token error') do
      before(:example) do
        stub_request(:post, 'https://accounts.google.com/o/oauth2/token').to_return(
          { status: [500, 'Server error'] },
          { status: [200, ''], headers: { 'Content-Type' => 'application/json' }, body: '{"access_token": "foo"}' }
        )
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: %(Hello world))
      end

      it 'should send credentials' do
        result = command.execute(client)
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Authorization'] == 'Bearer foo' }).to have_been_made
        expect(result).to eql 'Hello world'
      end
    end

    context('with two token errors') do
      before(:example) do
        stub_request(:post, 'https://accounts.google.com/o/oauth2/token').to_return(
          { status: [500, 'Server error'] },
          { status: [401, 'Unauthorized'] }
        )
      end

      it 'should raise error' do
        expect { command.execute(client) }.to raise_error(Signet::AuthorizationError)
      end
    end
  end

  context('with credentials') do
    let(:command) do
      command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
      command.options.authorization = authorization
      command
    end

    context('that are refreshable') do
      let(:authorization) do
        calls = 0
        auth = object_double(Signet::OAuth2::Client.new)
        allow(auth).to receive(:apply!) do |header|
          header['Authorization'] = sprintf('Bearer a_token_value_%d', calls)
          calls += 1
        end
        auth
      end

      it 'should send credentials' do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: %(Hello world))
        result = command.execute(client)
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Authorization'] == 'Bearer a_token_value_0' }).to have_been_made
      end

      context('with authorizaton error') do
        before(:example) do
          stub_request(:get, 'https://www.googleapis.com/zoo/animals')
            .to_return(status: [401, 'Unauthorized'])
            .to_return(body: %(Hello world))
        end

        it 'should refresh if auth error received' do
          result = command.execute(client)
          expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
            .with { |req| req.headers['Authorization'] == 'Bearer a_token_value_1' }).to have_been_made
        end

        it 'should ignore retry count' do
          command.options.retries = 0
          result = command.execute(client)
          expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
            .with { |req| req.headers['Authorization'] == 'Bearer a_token_value_1' }).to have_been_made
        end
      end
    end

    context('that are bare tokens`') do
      let(:authorization) { 'a_token_value' }

      it 'should send credentials' do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: %(Hello world))
        result = command.execute(client)
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
          .with { |req| expect(req.headers['Authorization']).to eql 'Bearer a_token_value' }).to have_been_made
      end

      it 'should send not refresh' do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(status: [401, 'Unauthorized'])
        expect { command.execute(client) }.to raise_error(Google::Apis::AuthorizationError)
      end
    end
  end

  context('with a successful response') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: %(Hello world))
    end

    it 'should return the response body if block not present' do
      result = command.execute(client)
      expect(result).to eql 'Hello world'
    end

    it 'should call block if present' do
      expect { |b| command.execute(client, &b) }.to yield_with_args('Hello world', nil)
    end

    it 'should retry with max elapsed_time and retries' do
      expect(Retriable).to receive(:retriable).with(
        tries: Google::Apis::RequestOptions.default.retries + 1,
        max_elapsed_time: Google::Apis::RequestOptions.default.max_elapsed_time,
        base_interval: Google::Apis::RequestOptions.default.base_interval,
        max_interval: Google::Apis::RequestOptions.default.max_interval,
        multiplier: Google::Apis::RequestOptions.default.multiplier,
        on: described_class::RETRIABLE_ERRORS
      ).and_call_original
      allow(Retriable).to receive(:retriable).and_call_original

      command.execute(client)
    end
  end

  context('with server errors') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [500, 'Server error']).times(2)
        .to_return(body: %(Hello world))
    end

    it 'should return the response body' do
      result = command.execute(client)
      expect(result).to eql 'Hello world'
    end

    it 'should raise error if retries exceeded' do
      command.options.retries = 1
      expect { command.execute(client) }.to raise_error(Google::Apis::ServerError)
    end


    context('with retries exceeded') do
      before(:example) do
        command.options.retries = 1
      end

      let(:err) do
        begin
          command.execute(client)
        rescue Google::Apis::Error => e
          e
        end
      end

      it 'should raise error with HTTP status code' do
        expect(err.status_code).to eq 500
      end
    end

    context('with callbacks') do
      it 'should return the response body after retries' do
        expect { |b| command.execute(client, &b) }.to yield_with_args('Hello world', nil)
      end
    end
  end

  context('with unknown errors') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_raise(Faraday::ConnectionFailed) # empty error, no res value
    end

    it 'should raise transmission error' do
      command.options.retries = 1

      err = nil
      begin
        command.execute(client)
      rescue Google::Apis::Error => e
        err = e
      end

      expect(err).to be_a(Google::Apis::TransmissionError)
      expect(err.cause).to be_a(Faraday::ConnectionFailed)
    end
  end

  context('with options') do
    let(:command) do
      command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
      command.options.header = { 'X-Foo' => 'bar' }
      command
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(body: %(Hello world))
    end

    it 'should send user headers' do
      result = command.execute(client)
      expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
        .with { |req| req.headers['X-Foo'] == 'bar' }).to have_been_made
    end
  end


  context('with redirects') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [302, 'Redirect'], headers: { 'Location' => 'https://zoo.googleapis.com/animals' })
      stub_request(:get, 'https://zoo.googleapis.com/animals')
        .to_return(body: %(Hello world))
    end

    it 'should return the response body' do
      result = command.execute(client)
      expect(result).to eql 'Hello world'
    end

    it 'should preserve headers on same-origin redirects' do
      command.options.authorization = 'my-token'
      command.header['X-Goog-Api-Key'] = 'api-key'
      command.header['x-goog-encryption-key'] = 'csek-key'
      command.header['X-Custom-Header'] = 'custom-val'

      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [302, 'Redirect'], headers: { 'Location' => '/zoo/moved' })
      stub_request(:get, 'https://www.googleapis.com/zoo/moved')
        .to_return(body: 'Moved body')

      result = command.execute(client)
      expect(result).to eql 'Moved body'
      expect(a_request(:get, 'https://www.googleapis.com/zoo/moved').with { |req|
        req.headers['Authorization'] == 'Bearer my-token' &&
          req.headers['X-Goog-Api-Key'] == 'api-key' &&
          req.headers['X-Goog-Encryption-Key'] == 'csek-key' &&
          req.headers['X-Custom-Header'] == 'custom-val'
      }).to have_been_made
    end

    it 'should strip authorization and encryption headers on cross-origin redirects including multi-hop' do
      command.options.authorization = 'my-token'
      command.header['Proxy-Authorization'] = 'Basic proxy'
      command.header['Cookie'] = 'session=abc'
      command.header['X-Goog-Api-Key'] = 'api-key'
      command.header['X-Goog-Iam-Authorization-Token'] = 'iam-tok'
      command.header['X-Goog-Iam-Authority-Selector'] = 'iam-sel'
      command.header['x-goog-encryption-algorithm'] = 'AES256'
      command.header['x-goog-encryption-key'] = 'csek-key'
      command.header['x-goog-encryption-key-sha256'] = 'csek-sha'
      command.header['x-goog-copy-source-encryption-algorithm'] = 'AES256'
      command.header['x-goog-copy-source-encryption-key'] = 'src-key'
      command.header['x-goog-copy-source-encryption-key-sha256'] = 'src-sha'
      command.header['X-Custom-Header'] = 'custom-val'
      command.header['x-goog-user-project'] = 'proj-123'

      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [302, 'Redirect'], headers: { 'Location' => '//other.example.com/bounce' })
      stub_request(:get, 'https://other.example.com/bounce')
        .to_return(status: [302, 'Redirect'], headers: { 'Location' => 'https://www.googleapis.com/zoo/final' })
      stub_request(:get, 'https://www.googleapis.com/zoo/final')
        .to_return(body: 'Final body')

      result = command.execute(client)
      expect(result).to eql 'Final body'

      stripped = %w[
        Authorization Proxy-Authorization Cookie X-Goog-Api-Key
        X-Goog-Iam-Authorization-Token X-Goog-Iam-Authority-Selector
        X-Goog-Encryption-Algorithm X-Goog-Encryption-Key X-Goog-Encryption-Key-Sha256
        X-Goog-Copy-Source-Encryption-Algorithm X-Goog-Copy-Source-Encryption-Key
        X-Goog-Copy-Source-Encryption-Key-Sha256
      ]

      ['https://other.example.com/bounce', 'https://www.googleapis.com/zoo/final'].each do |url|
        expect(a_request(:get, url).with { |req|
          stripped.none? { |h| req.headers.key?(h) } &&
            req.headers['X-Custom-Header'] == 'custom-val' &&
            req.headers['X-Goog-User-Project'] == 'proj-123'
        }).to have_been_made
      end
    end

    [
      'http://www.googleapis.com/zoo/animals',
      'HTTP://www.googleapis.com/zoo/animals',
      'ftp://other.example.com/x',
      'ws://other.example.com/x',
      'gopher://other.example.com/x',
      'file:///path/to/resource',
      'https:foo',
      'https:///other.example.com/x',
      'https://:8080/x',
      '',
      'http://[::1',
      "\xFF\xFE".dup.force_encoding('UTF-8')
    ].each do |disallowed_location|
      it "should reject disallowed redirect target #{disallowed_location.inspect} from https://" do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
          .to_return(status: [302, 'Redirect'], headers: { 'Location' => disallowed_location })

        expect { command.execute(client) }.to raise_error(Google::Apis::RedirectError)
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')).to have_been_made.once
        expect(WebMock::RequestRegistry.instance.requested_signatures.hash.size).to eq(1)
      end
    end

    context 'when originating from http://' do
      let(:command) do
        cmd = Google::Apis::Core::HttpCommand.new(:get, 'http://localhost:4443/upload')
        cmd.options.authorization = 'my-token'
        cmd.header['x-goog-encryption-key'] = 'csek-key'
        cmd.header['X-Custom-Header'] = 'custom-val'
        cmd
      end

      it 'should follow same-origin http:// -> http:// redirects with headers intact' do
        stub_request(:get, 'http://localhost:4443/upload')
          .to_return(status: [302, 'Redirect'], headers: { 'Location' => 'http://localhost:4443/moved' })
        stub_request(:get, 'http://localhost:4443/moved')
          .to_return(body: 'Emulator moved')

        expect(command.execute(client)).to eql 'Emulator moved'
        expect(a_request(:get, 'http://localhost:4443/moved').with { |req|
          req.headers['Authorization'] == 'Bearer my-token' &&
            req.headers['X-Goog-Encryption-Key'] == 'csek-key' &&
            req.headers['X-Custom-Header'] == 'custom-val'
        }).to have_been_made
      end

      it 'should follow http:// -> https:// redirects and strip auth and encryption headers' do
        stub_request(:get, 'http://localhost:4443/upload')
          .to_return(status: [302, 'Redirect'], headers: { 'Location' => 'https://localhost:4443/moved' })
        stub_request(:get, 'https://localhost:4443/moved')
          .to_return(body: 'Upgraded')

        expect(command.execute(client)).to eql 'Upgraded'
        expect(a_request(:get, 'https://localhost:4443/moved').with { |req|
          !req.headers.key?('Authorization') &&
            !req.headers.key?('X-Goog-Encryption-Key') &&
            req.headers['X-Custom-Header'] == 'custom-val'
        }).to have_been_made
      end

      it 'should reject non-http/https redirects from http://' do
        stub_request(:get, 'http://localhost:4443/upload')
          .to_return(status: [302, 'Redirect'], headers: { 'Location' => 'ftp://other.example.com/x' })

        expect { command.execute(client) }.to raise_error(Google::Apis::RedirectError)
        expect(a_request(:get, 'http://localhost:4443/upload')).to have_been_made.once
      end
    end

    it 'should not follow 308 redirects' do
      put_cmd = Google::Apis::Core::HttpCommand.new(:put, 'https://www.googleapis.com/upload/resumable')
      stub_request(:put, 'https://www.googleapis.com/upload/resumable')
        .to_return(
          status: [308, 'Resume Incomplete'],
          headers: { 'Location' => 'https://www.googleapis.com/other' },
          body: 'partial'
        )

      expect(put_cmd.execute(client)).to eql 'partial'
      expect(a_request(:get, 'https://www.googleapis.com/other')).not_to have_been_made
    end
  end

  context('with too many redirects') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [302, 'Redirect'], headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }).times(6)
    end

    it 'should raise error if retries exceeded' do
      expect { command.execute(client) }.to raise_error(Google::Apis::RedirectError)
    end
  end

  context('with no server response') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_timeout
    end

    it 'should raise transmission error' do
      expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
    end
  end

  context('with invalid status code') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [0, 'Wat!?'])
    end

    it 'should raise transmission error' do
      expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
    end
  end

  context('with client errors') do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    before(:example) do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [400, 'Invalid request'])
    end

    it 'should raise error without retry' do
      command.options.retries = 1
      expect { command.execute(client) }.to raise_error(Google::Apis::ClientError)
    end

    it 'should call block if present' do
      expect { |b| command.execute(client, &b) }.to yield_with_args(nil, an_instance_of(Google::Apis::ClientError))
    end

    it 'should not swallow errors raised in block' do
      expect { command.execute(client) { raise 'Potatoes detected in tailpipe' } }.to raise_error('Potatoes detected in tailpipe')
    end
  end

  if Google::Apis::Core::HttpCommand::OPENCENSUS_AVAILABLE
    context('with opencensus integration') do
      it 'should create an opencensus span for a successful call' do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(status: [200, ''], body: 'Hello world')
        command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
        OpenCensus::Trace.start_request_trace do |span_context|
          command.execute(client)
          spans = span_context.build_contained_spans
          expect(spans.size).to eql 1
          span = spans.first
          expect(span.name.value).to eql '/zoo/animals'
          expect(span.status.code).to eql 0
          attrs = span.attributes
          expect(attrs['http.host'].value).to eql 'www.googleapis.com'
          expect(attrs['http.method'].value).to eql 'GET'
          expect(attrs['http.path'].value).to eql '/zoo/animals'
          expect(attrs['http.status_code']).to eql 200
          events = span.time_events
          expect(events.size).to eql 2
          expect(events[0].type).to eql :SENT
          expect(events[0].uncompressed_size).to eql 0
          expect(events[1].type).to eql :RECEIVED
          expect(events[1].uncompressed_size).to eql 11
        end
      end

      it 'should create an opencensus span for a call failure' do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(status: [403, ''])
        command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
        OpenCensus::Trace.start_request_trace do |span_context|
          expect { command.execute(client) }.to raise_error(Google::Apis::ClientError)
          spans = span_context.build_contained_spans
          expect(spans.size).to eql 1
          span = spans.first
          expect(span.name.value).to eql '/zoo/animals'
          expect(span.status.code).to eql 7
          attrs = span.attributes
          expect(attrs['http.host'].value).to eql 'www.googleapis.com'
          expect(attrs['http.method'].value).to eql 'GET'
          expect(attrs['http.path'].value).to eql '/zoo/animals'
          expect(attrs['http.status_code']).to eql 403
        end
      end

      it 'should propagate trace context header' do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: %(Hello world))
        command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
        OpenCensus::Trace.start_request_trace do |_span_context|
          result = command.execute(client)
          expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
            .with { |req| !req.headers['Traceparent'].empty? }).to have_been_made
        end
      end

      it 'should not create an opencensus span if disabled' do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(status: [200, ''])
        command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
        command.options.use_opencensus = false
        OpenCensus::Trace.start_request_trace do |span_context|
          command.execute(client)
          spans = span_context.build_contained_spans
          expect(spans.size).to eql 0
        end
      end
    end
  end

  it 'should send repeated query parameters' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals?a=1&a=2&a=3')
      .to_return(status: [200, ''])
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.query['a'] = [1, 2, 3]
    command.execute(client)
  end

  it 'should not remove initial query parameters' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals?a=1&a=2&a=3&foo=bar')
      .to_return(status: [200, ''])
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals?foo=bar')
    command.query['a'] = [1, 2, 3]
    command.execute(client)
  end

  it 'should send falsey query parameters' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals?a=0&b=false')
      .to_return(status: [200, ''])
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.query['a'] = 0
    command.query['b'] = false
    command.execute(client)
  end

  it 'should send DateTime query parameters' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals?a=2019-06-22T13:51:37-07:00&b=2019-06-22T13:51:37-07:00&b=2019-07-23T14:54:12-07:00')
      .to_return(status: [200, ''])
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    date1 = DateTime.new(2019, 6, 22, 13, 51, 37, '-0700')
    date2 = DateTime.new(2019, 7, 23, 14, 54, 12, '-0700')
    command.query['a'] = date1
    command.query['b'] = [date1, date2]
    command.execute(client)
  end

  it 'should form encode parameters when method is POST and no body present' do
    stub_request(:post, 'https://www.googleapis.com/zoo/animals?a=1&a=2&a=3&b=hello&c=true&d=0')
      .to_return(status: [200, ''])
    command = Google::Apis::Core::HttpCommand.new(:post, 'https://www.googleapis.com/zoo/animals')
    command.query['a'] = [1, 2, 3]
    command.query['b'] = 'hello'
    command.query['c'] = nil
    command.query['d'] = 0
    command.execute(client)
  end

  it 'should prepend user query parameters from options and not remove initial query parameters' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals?a=1&a=2&a=3&b=false&foo=bar')
      .to_return(status: [200, ''])
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals?foo=bar')
    command.options.query = {
      'a' => [1, 2, 3],
      'b' => false
    }
    command.execute(client)
  end

  it 'should raise transmission error instead of socket error' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_raise(SocketError)
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
  end

  it 'should raise transmission error instead of connection failure' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_raise(Faraday::ConnectionFailed)
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
  end

  it 'should raise transmission error instead of SSL failure' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_raise(Faraday::SSLError)
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
  end

  it 'should raise transmission error instead of connection timeout' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_raise(Errno::ETIMEDOUT)
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
  end

  it 'should raise transmission error instead of connection refused' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_raise(Errno::ECONNREFUSED)
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
  end

  it 'should raise transmission error for broken network connection' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_raise(Errno::ECONNRESET)
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::TransmissionError)
  end

  it 'should raise rate limit error for 429 status codes' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(status: [429, ''])
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::RateLimitError)
  end

  it 'should raise request timeout error for 408 status codes' do
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(status: [408, ''])
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.options.retries = 0
    expect { command.execute(client) }.to raise_error(Google::Apis::RequestTimeOutError)
  end

  it 'should not normalize unicode values by default' do
    stub_request(:get, 'https://www.googleapis.com/Cafe%CC%81').to_return(status: [200, ''])
    template = Addressable::Template.new('https://www.googleapis.com/{path}')
    command = Google::Apis::Core::HttpCommand.new(:get, template)
    command.params[:path] = "Cafe\u0301"
    command.options.retries = 0
    command.execute(client)
  end

  it 'should normalize unicode values when requested' do
    stub_request(:get, 'https://www.googleapis.com/Caf%C3%A9').to_return(status: [200, ''])
    template = Addressable::Template.new('https://www.googleapis.com/{path}')
    command = Google::Apis::Core::HttpCommand.new(:get, template)
    command.params[:path] = "Cafe\u0301"
    command.options.retries = 0
    command.options.normalize_unicode = true
    command.execute(client)
  end

  it 'should set X-Goog-Api-Version headers when requested' do
    command = Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.set_api_version_header 'v1_20240502'
    stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: %(Api version))
    result = command.execute(client)
    expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
      .with { |req| req.headers['X-Goog-Api-Version'] == 'v1_20240502' }).to have_been_made
    expect(result).to eql 'Api version'
  end

  describe '#safe_pretty_representation' do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    it 'should show fields in a normal object' do
      obj = Google::Apis::SecretmanagerV1::AccessSecretVersionResponse.new
      obj.instance_variable_set(:@payload, 'hello')
      str = command.send(:safe_pretty_representation, obj)
      expect(str).to include('@payload')
      expect(str).not_to include('(fields redacted)')
      expect(str).to include("\n")
    end

    it 'should not show fields in a restricted object' do
      obj = Google::Apis::SecretmanagerV1::SecretPayload.new
      obj.instance_variable_set(:@payload, 'hello')
      str = command.send(:safe_pretty_representation, obj)
      expect(str).not_to include('@payload')
      expect(str).to include('(fields redacted)')
      expect(str).to include("\n")
    end

    it 'should not show fields in a nested restricted object' do
      obj = Google::Apis::SecretmanagerV1::AccessSecretVersionResponse.new
      payload = Google::Apis::SecretmanagerV1::SecretPayload.new
      payload.instance_variable_set(:@data, 'whoops')
      obj.instance_variable_set(:@payload, payload)
      str = command.send(:safe_pretty_representation, obj)
      expect(str).to include('@payload')
      expect(str).not_to include('@data')
      expect(str).to include('(fields redacted)')
      expect(str).to include("\n")
    end
  end

  describe '#safe_single_line_representation' do
    let(:command) do
      Google::Apis::Core::HttpCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    end

    it 'should show fields in a normal object' do
      obj = Google::Apis::SecretmanagerV1::AccessSecretVersionResponse.new
      obj.instance_variable_set(:@payload, 'hello')
      str = command.send(:safe_single_line_representation, obj)
      expect(str).to include('@payload')
      expect(str).not_to include('(fields redacted)')
      expect(str).not_to include("\n")
    end

    it 'should not show fields in a restricted object' do
      obj = Google::Apis::SecretmanagerV1::SecretPayload.new
      obj.instance_variable_set(:@payload, 'hello')
      str = command.send(:safe_single_line_representation, obj)
      expect(str).not_to include('@payload')
      expect(str).to include('(fields redacted)')
      expect(str).not_to include("\n")
    end

    it 'should not show fields in a nested restricted object' do
      obj = Google::Apis::SecretmanagerV1::AccessSecretVersionResponse.new
      payload = Google::Apis::SecretmanagerV1::SecretPayload.new
      payload.instance_variable_set(:@data, 'whoops')
      obj.instance_variable_set(:@payload, payload)
      str = command.send(:safe_single_line_representation, obj)
      expect(str).to include('@payload')
      expect(str).not_to include('@data')
      expect(str).to include('(fields redacted)')
      expect(str).not_to include("\n")
    end
  end

  describe 'path parameter validation' do
    # Runs the command against a stub and returns the path that went out on the wire.
    # WebMock treats '+' and '%2B' as equal, so the assertions check the expanded URL instead.
    def wire_path(command)
      stub_request(:get, /www\.googleapis\.com/).to_return(status: [200, ''])
      command.options.retries = 0
      command.execute(client)
      command.url.path
    end

    context 'with simple path variables' do
      # Source template specification:
      # Pattern: v1/projects/{project}/locations/{location}/webhooks/{webhook}
      # Variable constraints (RFC 6570 simple expansion):
      # - Must not be exactly a traversal segment ('.', '..')
      # - Reserved characters such as '/', '?' and '#' are percent-encoded by Addressable
      let(:template) do
        Addressable::Template.new(
          'https://www.googleapis.com/v1/projects/{project}/locations/{location}/webhooks/{webhook}'
        )
      end

      def webhook_command(webhook)
        command = Google::Apis::Core::HttpCommand.new(:get, template)
        command.params[:project] = 'sys-prod-123'
        command.params[:location] = 'us-central1'
        command.params[:webhook] = webhook
        command
      end

      it 'should allow safe parameter values' do
        expect(wire_path(webhook_command('billing-webhook')))
          .to eq('/v1/projects/sys-prod-123/locations/us-central1/webhooks/billing-webhook')
      end

      it 'should percent-encode slashes in simple parameters on the wire' do
        expect(wire_path(webhook_command('parent/child-webhook')))
          .to eq('/v1/projects/sys-prod-123/locations/us-central1/webhooks/parent%2Fchild-webhook')
      end

      it 'should percent-encode slashes in Cloud Storage object names on the wire' do
        storage_template = Addressable::Template.new('https://www.googleapis.com/storage/v1/b/{bucket}/o/{object}')
        command = Google::Apis::Core::HttpCommand.new(:get, storage_template)
        command.params[:bucket] = 'bk'
        command.params[:object] = 'folder/file.txt'
        expect(wire_path(command)).to eq('/storage/v1/b/bk/o/folder%2Ffile.txt')
      end

      it 'should reject dot or double-dot in simple parameters' do
        command = webhook_command('..')
        command.options.retries = 0
        expect { command.execute(client) }.to raise_error(Google::Apis::ClientError, "Invalid value for webhook '..'.")
      end

      it 'should percent-encode percent signs in simple parameters on the wire' do
        expect(wire_path(webhook_command('%2e%2e')))
          .to eq('/v1/projects/sys-prod-123/locations/us-central1/webhooks/%252e%252e')
        expect(wire_path(webhook_command('%2e')))
          .to eq('/v1/projects/sys-prod-123/locations/us-central1/webhooks/%252e')
      end

      it 'should percent-encode query and fragment characters in simple parameters on the wire' do
        expect(wire_path(webhook_command('billing-webhook?key=val')))
          .to eq('/v1/projects/sys-prod-123/locations/us-central1/webhooks/billing-webhook%3Fkey%3Dval')
        expect(wire_path(webhook_command('billing-webhook#fragment')))
          .to eq('/v1/projects/sys-prod-123/locations/us-central1/webhooks/billing-webhook%23fragment')
      end
    end

    context 'with reserved path variables' do
      # Source template specification:
      # Pattern: v1/{+parent}/indexes
      # Variable constraints (RFC 6570 reserved expansion):
      # - Allows slashes (multiple path segments), including empty segments
      # - Must not contain traversal segments ('.', '..')
      # - Every character except '/' and unreserved characters is percent-encoded
      let(:template) { Addressable::Template.new('https://www.googleapis.com/v1/{+parent}/indexes') }

      def parent_command(parent)
        command = Google::Apis::Core::HttpCommand.new(:get, template)
        command.params[:parent] = parent
        command
      end

      def expect_rejected(parent, message)
        command = parent_command(parent)
        command.options.retries = 0
        expect { command.execute(client) }.to raise_error(Google::Apis::ClientError, message)
      end

      it 'should allow safe double wildcard paths' do
        expect(wire_path(parent_command('projects/sys-prod-123/databases/default/documents/doc-1')))
          .to eq('/v1/projects/sys-prod-123/databases/default/documents/doc-1/indexes')
      end

      it 'should percent-encode query characters in reserved parameters' do
        expect(wire_path(parent_command('projects/sys-prod-123?key=val')))
          .to eq('/v1/projects/sys-prod-123%3Fkey%3Dval/indexes')
      end

      it 'should percent-encode fragment characters in reserved parameters' do
        expect(wire_path(parent_command('projects/sys-prod-123#fragment')))
          .to eq('/v1/projects/sys-prod-123%23fragment/indexes')
      end

      it 'should percent-encode colons in reserved parameters' do
        expect(wire_path(parent_command('projects/p:undelete'))).to eq('/v1/projects/p%3Aundelete/indexes')
      end

      it 'should percent-encode other reserved characters in reserved parameters' do
        expect(wire_path(parent_command('projects/p/topics/a+b@c,d=e')))
          .to eq('/v1/projects/p/topics/a%2Bb%40c%2Cd%3De/indexes')
      end

      it 'should percent-encode braces in reserved parameters' do
        expect(wire_path(parent_command('projects/{x}'))).to eq('/v1/projects/%7Bx%7D/indexes')
      end

      it 'should not normalize unicode in reserved parameters by default' do
        expect(wire_path(parent_command("projects/Cafe\u0301"))).to eq('/v1/projects/Cafe%CC%81/indexes')
      end

      it 'should normalize unicode in reserved parameters when requested' do
        command = parent_command("projects/Cafe\u0301")
        command.options.normalize_unicode = true
        expect(wire_path(command)).to eq('/v1/projects/Caf%C3%A9/indexes')
      end

      it 'should reject relative traversals inside the wildcard' do
        expect_rejected('projects/sys-prod-123/databases/default/documents/doc-1/../../default',
                        "Value for parent must not contain segments that are exactly '..'.")
      end

      it 'should reject traversals escaping the left parameter boundary' do
        expect_rejected('projects/sys-prod-123/databases/default/documents/doc-1/../../../../../../../escape-db',
                        "Value for parent must not contain segments that are exactly '..'.")
      end

      it 'should reject parameter values starting with parent directory traversals' do
        expect_rejected('../escape-db', "Value for parent must not contain segments that are exactly '..'.")
      end

      it 'should reject invalid segments like single dot' do
        expect_rejected('projects/sys-prod-123/./databases/default',
                        "Value for parent must not contain segments that are exactly '.'.")
      end

      it 'should percent-encode percent signs in reserved parameters on the wire' do
        expect(wire_path(parent_command('projects/p/databases/d/documents/doc/%2e%2e/doc2')))
          .to eq('/v1/projects/p/databases/d/documents/doc/%252e%252e/doc2/indexes')
        expect(wire_path(parent_command('projects/p/databases/d/documents/doc/%2e/a')))
          .to eq('/v1/projects/p/databases/d/documents/doc/%252e/a/indexes')
        expect(wire_path(parent_command('projects/p/databases/d/documents/doc/..%2f..%2fescape-db')))
          .to eq('/v1/projects/p/databases/d/documents/doc/..%252f..%252fescape-db/indexes')
        expect(wire_path(parent_command('projects/p/databases/d/documents/doc/%2e%2e%2f%2e%2e%2fescape-db')))
          .to eq('/v1/projects/p/databases/d/documents/doc/%252e%252e%252f%252e%252e%252fescape-db/indexes')
      end

      it 'should allow empty segments in reserved parameters' do
        expect(wire_path(parent_command('projects/sys-prod-123//databases/default')))
          .to eq('/v1/projects/sys-prod-123//databases/default/indexes')
        expect(wire_path(parent_command('projects/sys-prod-123/'))).to eq('/v1/projects/sys-prod-123//indexes')
      end
    end
  end
end
