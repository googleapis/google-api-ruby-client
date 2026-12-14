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
require 'google/apis/core/upload'
require 'google/apis/core/json_representation'
require_relative 'shared_upload_url_examples'

RSpec.describe Google::Apis::Core::RawUploadCommand do
  include TestHelpers
  include_context 'HTTP client'

  let(:command) do
    command = Google::Apis::Core::RawUploadCommand.new(:post, 'https://www.googleapis.com/zoo/animals')
    command.upload_source = file
    command.upload_content_type = 'text/plain'
    command
  end

  shared_examples 'should upload' do
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals').to_return(body: '')
    end

    it 'should send content' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with(body: "Hello world")).to have_been_made
    end

    it 'should send upload protocol' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with { |req| req.headers['X-Goog-Upload-Protocol'] == 'raw' }).to have_been_made
    end

    it 'should send content-type header' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with { |req| req.headers['X-Goog-Upload-Header-Content-Type'] == 'text/plain' }).to have_been_made
    end
  end

  context('with StringIO input') do
    let(:file) { StringIO.new(+"Hello world") }
    include_examples 'should upload'
  end

  context('with IO input') do
    let(:file) { File.open(File.join(FIXTURES_DIR, 'files', 'test.txt'), 'r') }
    include_examples 'should upload'

    it 'should not close stream' do
      expect(file.closed?).to be false
    end
  end

  context('with Tempfile input') do
    let(:file) do
      temp_file = Tempfile.new("tempfile")
      temp_file.write("Hello world")
      temp_file.rewind
      temp_file
    end
    include_examples 'should upload'

    it 'should not close stream' do
      expect(file.closed?).to be false
    end
  end

  context('with file path input') do
    let(:file) { File.join(FIXTURES_DIR, 'files', 'test.txt') }
    include_examples 'should upload'
  end

  context('with invalid input') do
    let(:file) { -> {} }
    it 'should raise client error' do
      expect { command.execute(client) }.to raise_error(Google::Apis::ClientError)
    end
  end
end

RSpec.describe Google::Apis::Core::MultipartUploadCommand do
  include TestHelpers
  include_context 'HTTP client'

  let(:command) do
    command = Google::Apis::Core::MultipartUploadCommand.new(:post, 'https://www.googleapis.com/zoo/animals')
    command.upload_source = StringIO.new(+'Hello world')
    command.upload_content_type = 'text/plain'
    command.body = 'metadata'
    command
  end

  before(:example) do
    stub_request(:post, 'https://www.googleapis.com/zoo/animals').to_return(body: %(Hello world))
    allow(Digest::SHA1).to receive(:hexdigest).and_return('123abc')
  end

  it 'should send content' do
    expected_body = <<EOF.gsub(/\n/, "\r\n")
--123abc
Content-Type: application/json

metadata
--123abc
Content-Type: text/plain
Content-Length: 11
Content-Transfer-Encoding: binary

Hello world
--123abc--

EOF
    command.execute(client)
    expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
      .with(body: expected_body)).to have_been_made
  end

  it 'should send upload protocol' do
    command.execute(client)
    expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
      .with { |req| req.headers['X-Goog-Upload-Protocol'] == 'multipart' }).to have_been_made
  end
end

RSpec.describe Google::Apis::Core::ResumableUploadCommand do
  include TestHelpers
  include_context 'HTTP client'

  let(:command) do
    command = Google::Apis::Core::ResumableUploadCommand.new(:post, 'https://www.googleapis.com/zoo/animals')
    command.upload_source = StringIO.new(+'Hello world')
    command.upload_content_type = 'text/plain'
    command
  end

  context 'with uninterrupted upload' do
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals')
        .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => 'https://www.googleapis.com/zoo/animals' })
        .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: %(OK))
    end

    it 'should send upload protocol' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with { |req| req.headers['X-Goog-Upload-Protocol'] == 'resumable' }).to have_been_made
    end

    it 'should send start command' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with { |req| req.headers['X-Goog-Upload-Command'] == 'start' }).to have_been_made
    end

    it 'should send upload command' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with { |req| req.headers['X-Goog-Upload-Command'].include?('upload') }).to have_been_made
    end

    it 'should send upload content' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with(body: 'Hello world')).to have_been_made
    end

    it 'should generate a proper opencensus span' do
      OpenCensus::Trace.start_request_trace do |span_context|
        command.execute(client)
        spans = span_context.build_contained_spans
        expect(spans.size).to eql 1
        span = spans.first
        expect(span.name.value).to eql '/zoo/animals'
      end
    end
  end

  context 'with retriable error on start' do
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals')
        .to_timeout
        .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => 'https://www.googleapis.com/zoo/animals' })
        .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-Size-Received' => '6' })
        .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: %(OK))
    end

    it 'should retry start command and continue' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with(body: 'Hello world')).to have_been_made
    end
  end

  context 'with non-retriable authorization error on start' do
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals')
        .to_return(status: [401, 'unauthorized'], headers: { 'X-Goog-Upload-Status' => 'final' }, body: %(unauthorized))
    end

    it 'should propagate the original error' do
      expect { command.execute(client) }.to raise_error Google::Apis::AuthorizationError
    end
  end

  context 'with interruption' do
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals')
        .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => 'https://www.googleapis.com/zoo/animals' })
        .to_return(status: [500, 'Server error'])
        .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-Size-Received' => '6' })
        .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: %(OK))
    end

    it 'should send remaining upload content after failure' do
      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
        .with(body: 'world')).to have_been_made
    end
  end

  context 'with cancelled upload' do
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals')
        .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => 'https://www.googleapis.com/zoo/animals' })
        .to_return(status: [500, 'Server error'])
        .to_return(headers: { 'X-Goog-Upload-Status' => 'cancelled' })
    end

    it 'should raise error' do
      expect { command.execute(client) }.to raise_error Google::Apis::ClientError
    end
  end

  describe 'upload URL scheme validation' do
    let(:start_url) { 'https://www.googleapis.com/zoo/animals' }
    let(:emulator_command_url) { 'http://localhost:9000/zoo/animals' }
    let(:emulator_start_url) { emulator_command_url }
    let(:follow_up_method) { :post }

    def build_upload_command(target_url)
      cmd = Google::Apis::Core::ResumableUploadCommand.new(:post, target_url)
      cmd.upload_source = StringIO.new(+'Hello world')
      cmd.upload_content_type = 'text/plain'
      cmd
    end

    def start_response_headers(upload_url)
      headers = { 'X-Goog-Upload-Status' => 'active' }
      headers['X-Goog-Upload-URL'] = upload_url unless upload_url.nil?
      headers
    end

    def final_response_headers(upload_url = nil)
      headers = { 'X-Goog-Upload-Status' => 'final' }
      headers['X-Goog-Upload-URL'] = upload_url unless upload_url.nil?
      headers
    end

    it_behaves_like 'upload URL scheme validation'

    context 'when retry query after interruption returns an http upload URL' do
      let(:session_url) { 'https://www.googleapis.com/upload/session-1' }
      let(:downgraded_url) { 'http://upload.example.com/session-2' }

      before(:example) do
        command.options.base_interval = 0
        command.options.max_interval = 0
        stub_request(:post, start_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => session_url })
        stub_request(:post, session_url)
          .to_return(status: [500, 'Server error'])
          .to_return(headers: {
                       'X-Goog-Upload-Status' => 'active',
                       'X-Goog-Upload-Size-Received' => '6',
                       'X-Goog-Upload-URL' => downgraded_url
                     })
        stub_request(:post, downgraded_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should raise ClientError and send no follow-up upload request' do
        expect { command.execute(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:post, session_url)
          .with { |req| req.headers['X-Goog-Upload-Command'] == 'query' }).to have_been_made.once
        expect(a_request(:post, session_url)
          .with { |req| req.headers['X-Goog-Upload-Command'].include?('upload') }).to have_been_made.once
        expect(a_request(:post, downgraded_url)).not_to have_been_made
      end
    end

    context 'when start returns retriable 500 with active status and an https upload URL' do
      let(:failed_session_url) { 'https://www.googleapis.com/upload/session-1' }
      let(:retry_session_url) { 'https://www.googleapis.com/upload/session-2' }

      before(:example) do
        command.options.base_interval = 0
        command.options.max_interval = 0
        stub_request(:post, start_url)
          .to_return(status: [500, 'Server error'],
                     headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => failed_session_url })
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => retry_session_url })
        stub_request(:post, failed_session_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'WRONG')
        stub_request(:post, retry_session_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should raise ServerError when retries are disabled' do
        command.options.retries = 0
        expect { command.execute(client) }.to raise_error(Google::Apis::ServerError)
        expect(a_request(:post, failed_session_url)).not_to have_been_made
      end

      it 'should retry start cleanly without advancing state to active' do
        command.options.retries = 1
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:post, start_url)
          .with { |req| req.headers['X-Goog-Upload-Command'] == 'start' }).to have_been_made.twice
        expect(a_request(:post, failed_session_url)).not_to have_been_made
        expect(a_request(:post, retry_session_url).with(body: 'Hello world')).to have_been_made.once
      end
    end
  end

  describe 'redirect handling' do
    let(:start_url) { 'https://www.googleapis.com/zoo/animals' }

    let(:no_redirect_client) do
      Faraday.new do |conn|
        conn.adapter Faraday.default_adapter
      end
    end

    let(:redirect_client) do
      Faraday.new do |conn|
        conn.response :follow_redirects_google_apis_core, limit: 2
        conn.adapter Faraday.default_adapter
      end
    end

    it 'raises non-retryable sanitized RedirectError when start hits RedirectLimitReached' do
      command.options.retries = 2
      stub_request(:any, start_url)
        .to_return(
          status: [302, 'Found'],
          headers: { 'Location' => start_url },
          body: 'loop'
        )

      err = nil
      begin
        command.execute(redirect_client)
      rescue Google::Apis::RedirectError => e
        err = e
      end

      expect(err).to be_a(Google::Apis::RedirectError)
      expect(err.message).to eq('Too many redirects')
      expect(err.message).not_to include('googleapis.com')
      expect(a_request(:post, start_url)).to have_been_made.once
      expect(a_request(:get, start_url)).to have_been_made.twice
    end

    %w[cancelled final].each do |upload_status|
      it sprintf('raises sanitized RedirectError on 302 with X-Goog-Upload-Status: %s', upload_status) do
        command.options.retries = 2
        stub_request(:post, start_url)
          .to_return(
            status: [302, 'Found'],
            headers: {
              'Location' => 'https://other.example.com/upload',
              'X-Goog-Upload-Status' => upload_status,
              'X-Goog-Upload-Size-Received' => 'not-an-integer'
            },
            body: 'raw redirect body'
          )

        err = nil
        begin
          command.execute(no_redirect_client)
        rescue Google::Apis::RedirectError => e
          err = e
        end

        expect(err).to be_a(Google::Apis::RedirectError)
        expect(err.message).to eq('Unexpected redirect (HTTP 302)')
        expect(err.message).not_to include('raw redirect body')
        expect(err.message).not_to include('other.example.com')
        expect(a_request(:post, start_url)).to have_been_made.once
      end
    end

    it 'does not mutate @state or @offset in process_response on 302' do
      command.prepare!
      expect do
        command.process_response(
          302,
          {
            'Location' => 'https://other.example.com/upload',
            'X-Goog-Upload-Status' => 'final',
            'X-Goog-Upload-Size-Received' => 'invalid'
          },
          'raw body'
        )
      end.to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 302)')

      expect(command.instance_variable_get(:@state)).to eq(:start)
      expect(command.instance_variable_get(:@offset)).to eq(0)
    end

    [302, 308].each do |status_code|
      it sprintf('raises non-retryable RedirectError on start HTTP %d on default client', status_code) do
        command.options.retries = 2
        origin_b_url = 'https://other.example.com/upload'
        stub_request(:post, start_url)
          .to_return(
            status: [status_code, 'Redirect'],
            headers: { 'Location' => origin_b_url },
            body: 'redirected'
          )
        stub_request(:any, origin_b_url).to_return(body: 'unused')

        err = nil
        begin
          command.execute(client)
        rescue Google::Apis::RedirectError => e
          err = e
        end

        expect(err).to be_a(Google::Apis::RedirectError)
        expect(err.message).to eq(sprintf('Unexpected redirect (HTTP %d)', status_code))
        expect(err.message).not_to include('other.example.com')
        expect(a_request(:post, start_url)).to have_been_made.once
        expect(a_request(:any, origin_b_url)).not_to have_been_made
      end
    end
  end
end
