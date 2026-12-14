# Copyright 2022 Google Inc.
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
require 'google/apis/core/storage_download'
require 'google/apis/core/json_representation'
require 'tempfile'
require 'tmpdir'

RSpec.describe Google::Apis::Core::StorageDownloadCommand do
  include TestHelpers
  include_context 'HTTP client'

  let(:command) do
    command = Google::Apis::Core::StorageDownloadCommand.new(:get, 'https://www.googleapis.com/zoo/animals')
    command.download_dest = dest
    command
  end

  shared_examples 'should download' do
    context 'with successful response' do
      before(:example) do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
          .to_return(headers: { 'Content-Type' => 'application/json' }, body: %(Hello world))
      end

      it 'should not include a range header' do
        command.execute(client)
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
          .with { |req| !req.headers.key?('Range') }
              ).to have_been_made
      end

      it 'should include an Accept-Encoding header for media downloads' do
        command.execute(client)
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Accept-Encoding'].include?('gzip') }).to have_been_made
      end

      it 'should receive content' do
        expect(received).to eql 'Hello world'
      end
    end

    context 'with error' do
      before(:example) do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
            .to_return(status: [404, 'Not Found'], body: '')
      end

      it 'should raise error' do
        expect {received}.to raise_error(Google::Apis::ClientError)
      end
    end

    context 'with disconnects' do
      before(:example) do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
          .to_return(body: ['Hello ', Timeout::Error])
          .to_return(status: [206, 'Partial content'], body: 'world')
      end

      it 'should receive entire content' do
        expect(received).to eql('Hello world')
      end
    end

    context 'with disconnects and no partial response' do
      before(:example) do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
            .to_return(body: ['Hello ', Timeout::Error])
            .to_return(body: 'Hello world')
      end

      it 'should receive entire content' do
        expect(received).to eql('Hello world')
      end
    end

    context 'with redirect' do
      before(:example) do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
          .to_return(
            status: [302, 'Content moved'],
            headers: { 'Location' => 'https://content.googleapis.com/files/12345' },
            body: %(Content moved)
          )
        stub_request(:get, 'https://content.googleapis.com/files/12345')
          .to_return(headers: { 'Content-Type' => 'application/json' }, body: %(Hello world))
      end

      it 'should raise RedirectError and not follow redirect' do
        command.options.retries = 2
        expect { received }.to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 302)')
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')).to have_been_made.once
        expect(a_request(:get, 'https://content.googleapis.com/files/12345')).not_to have_been_made
      end
    end

    context 'with 308 redirect' do
      before(:example) do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
          .to_return(
            status: [308, 'Permanent Redirect'],
            headers: { 'Location' => 'https://content.googleapis.com/files/12345' },
            body: %(Content moved)
          )
        stub_request(:get, 'https://content.googleapis.com/files/12345')
          .to_return(headers: { 'Content-Type' => 'application/json' }, body: %(Hello world))
      end

      it 'should raise RedirectError and not follow redirect' do
        command.options.retries = 2
        expect { received }.to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 308)')
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')).to have_been_made.once
        expect(a_request(:get, 'https://content.googleapis.com/files/12345')).not_to have_been_made
      end
    end
  end

  context 'with filename destination' do
    let(:dest) { File.join(Dir.mktmpdir, 'test.txt') }
    let(:received) do
      command.execute(client)
      File.read(dest)
    end

    include_examples 'should download'
  end

  context 'with default destination' do
    let(:dest) { nil }
    let(:received) { command.execute(client)[0].string }
    include_examples 'should download'
  end

  context 'with IO destination' do
    let(:dest) { Tempfile.new('test') }
    let(:received) do
      command.execute(client)
      dest.rewind
      dest.read
    end

    include_examples 'should download'
  end

  context 'with #write destination' do
    let(:dest) { WritableIO.new(StringIO.new) }
    let(:received) { command.execute(client)[0].io.string }

    include_examples 'should download'

    WritableIO = Struct.new(:io) do
      def write(data)
        io.write(data)
      end
    end
  end

  context 'with streaming response' do
    let(:dest) { Tempfile.new('test') }
    let(:received) do
      command.execute(client)
      dest.rewind
      dest.read
    end

    it 'should receive content' do
      response = Faraday::Response.new(status: 200, body: 'Hello world')
      expect(client).to receive(:get) do |_url, _params, _headers, &block|
        request = Faraday::Request.new
        request.options = Faraday::RequestOptions.new
        block.call(request)
        request.options.on_data.call('Hello world', 11, nil)
        response
      end
      expect(received).to eql 'Hello world'
    end
  end

  context 'when server responds with non-2xx status and error body' do
    let(:dest) { StringIO.new }

    it 'does not write error body to destination IO' do
      command.options.retries = 0
      response = Faraday::Response.new(status: 503, body: 'Service Unavailable')
      expect(client).to receive(:get) do |_url, _params, _headers, &block|
        request = Faraday::Request.new
        request.options = Faraday::RequestOptions.new
        block.call(request)
        request.options.on_data.call('Service Unavailable', 19, response)
        response
      end
      expect { command.execute(client) }.to raise_error(Google::Apis::ServerError)
      expect(dest.string).to be_empty
    end
  end

  context 'when server responds with redirect status' do
    let(:dest) { StringIO.new(+'') }

    [301, 302, 303, 307, 308].each do |status_code|
      it sprintf('raises sanitized RedirectError and writes 0 bytes on HTTP %d', status_code) do
        command.options.retries = 2
        stub_request(:get, 'https://www.googleapis.com/zoo/animals')
          .to_return(
            status: [status_code, 'Redirect'],
            headers: { 'Location' => 'https://other.example.com/files/12345' },
            body: 'Content moved'
          )
        stub_request(:get, 'https://other.example.com/files/12345')
          .to_return(headers: { 'Content-Type' => 'application/json' }, body: 'Hello world')

        err = nil
        begin
          command.execute(client)
        rescue Google::Apis::RedirectError => e
          err = e
        end

        expect(err).to be_a(Google::Apis::RedirectError)
        expect(err.message).to eq(sprintf('Unexpected redirect (HTTP %d)', status_code))
        expect(err.message).not_to include('other.example.com')
        expect(err.message).not_to include('Content moved')
        expect(dest.string).to be_empty
        expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')).to have_been_made.once
        expect(a_request(:get, 'https://other.example.com/files/12345')).not_to have_been_made
      end
    end

    it 'follows 302 redirect when follow_redirects_google_apis_core is explicitly enabled' do
      client.response :follow_redirects_google_apis_core, limit: 5
      stub_request(:get, 'https://www.googleapis.com/zoo/animals')
        .to_return(
          status: [302, 'Found'],
          headers: { 'Location' => 'https://www.googleapis.com/files/12345' },
          body: 'Content moved'
        )
      stub_request(:get, 'https://www.googleapis.com/files/12345')
        .to_return(headers: { 'Content-Type' => 'application/json' }, body: 'Hello world')

      io, = command.execute(client)
      expect(io.string).to eq('Hello world')
      expect(a_request(:get, 'https://www.googleapis.com/zoo/animals')).to have_been_made.once
      expect(a_request(:get, 'https://www.googleapis.com/files/12345')).to have_been_made.once
    end
  end
end
