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

    it 'should not expose verify_upload_url_scheme as a public method' do
      expect(described_class.public_instance_methods(true)).not_to include(:verify_upload_url_scheme)
    end

    context 'when https start returns an http upload URL' do
      let(:downgraded_url) { 'http://upload.example.com/session' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => downgraded_url })
        stub_request(:post, downgraded_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should raise ClientError without retrying or contacting the http URL' do
        expect(command.options.retries).to be > 0
        expect { command.execute(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:post, start_url)).to have_been_made.once
        expect(a_request(:post, downgraded_url)).not_to have_been_made
      end
    end

    context 'when https start omits X-Goog-Upload-URL' do
      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active' }, body: '')
      end

      it 'should raise ClientError without retrying or making a follow-up request' do
        expect(command.options.retries).to be > 0
        expect { command.execute(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:post, start_url)).to have_been_made.once
        expect(a_request(:any, /.*/)).to have_been_made.once
      end
    end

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

    context 'when start returns retriable 500 with active status and an http upload URL' do
      let(:downgraded_url) { 'http://upload.example.com/session-bad' }
      let(:retry_session_url) { 'https://www.googleapis.com/upload/session-ok' }

      before(:example) do
        command.options.base_interval = 0
        command.options.max_interval = 0
        stub_request(:post, start_url)
          .to_return(status: [500, 'Server error'],
                     headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => downgraded_url })
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => retry_session_url })
        stub_request(:post, downgraded_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'WRONG')
        stub_request(:post, retry_session_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should raise ServerError rather than masking 500 as ClientError' do
        command.options.retries = 0
        expect { command.execute(client) }.to raise_error(Google::Apis::ServerError)
        expect(a_request(:post, downgraded_url)).not_to have_been_made
      end

      it 'should retry start cleanly and complete over https' do
        command.options.retries = 1
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:post, start_url)
          .with { |req| req.headers['X-Goog-Upload-Command'] == 'start' }).to have_been_made.twice
        expect(a_request(:post, downgraded_url)).not_to have_been_made
        expect(a_request(:post, retry_session_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when https start returns an invalid or non-https upload URL' do
      [
        'HTTP://upload.example.com/session',
        'https:/no-host',
        'https:opaque',
        'ftp://upload.example.com/session',
        'file:///etc/passwd',
        'javascript:alert(1)',
        '//other.host/upload',
        '/relative/path',
        '',
        'https://bad host/upload',
        'https://upload.example.com/bad path',
        'https://[invalid/u',
        'https://good.com\\@evil.com/u',
        'https://user@/',
        'https://:443/u',
        'https:///evil.example',
        'https:\\\\evil.example/u',
        ' http://evil.example/u'
      ].each do |invalid_url|
        it "should reject #{invalid_url.inspect} with ClientError" do
          stub_request(:post, start_url)
            .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => invalid_url })
          expect { command.execute(client) }
            .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
          expect(a_request(:post, start_url)).to have_been_made.once
        end
      end

      it 'should reject an explicit [nil] X-Goog-Upload-URL header array' do
        command.prepare!
        headers = { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => [nil] }
        expect { command.process_response(200, headers, '') }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
      end

      [
        ' http://evil.example/u',
        ' https://upload.example.com/session',
        'https://upload.example.com/session ',
        "https://upload.example.com/session\r\nX-Injected: 1",
        "https://upload.example.com/session?a=1\r\nb=2",
        "https://evil.com\u0000/upload"
      ].each do |raw_invalid_url|
        it "should reject malformed #{raw_invalid_url.inspect} in process_response" do
          command.prepare!
          headers = { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => raw_invalid_url }
          expect { command.process_response(200, headers, '') }
            .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        end
      end
    end

    context 'when https start returns an uppercase HTTPS upload URL' do
      let(:uppercase_url) { 'HTTPS://other.example.com/upload?UploadId=AbC' }
      let(:normalized_url) { 'https://other.example.com/upload?UploadId=AbC' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => uppercase_url })
        stub_request(:post, normalized_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should normalize the scheme to lowercase while preserving query case' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:post, normalized_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when https start returns a cross-host https upload URL' do
      let(:other_host_url) { 'https://other.example.com/upload' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => other_host_url })
        stub_request(:post, other_host_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should allow cross-host https upload URLs' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:post, other_host_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when https start returns an IPv6 https upload URL' do
      let(:ipv6_url) { 'https://[::1]:8443/upload' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => ipv6_url })
        stub_request(:post, ipv6_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should allow IPv6 https upload URLs' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:post, ipv6_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when final response includes a non-https or relative X-Goog-Upload-URL' do
      let(:session_url) { 'https://www.googleapis.com/upload/session-1' }

      ['http://upload.example.com/done', '/relative/done'].each do |final_url|
        it "should succeed without rejecting #{final_url.inspect}" do
          stub_request(:post, start_url)
            .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => session_url })
          stub_request(:post, session_url)
            .to_return(headers: { 'X-Goog-Upload-Status' => 'final', 'X-Goog-Upload-URL' => final_url }, body: 'OK')

          expect(command.execute(client)).to eq('OK')
          expect(a_request(:post, session_url).with(body: 'Hello world')).to have_been_made.once
        end
      end
    end

    context 'when initiated over http against a local emulator' do
      let(:emulator_start_url) { 'http://localhost:9000/zoo/animals' }
      let(:emulator_session_url) { 'http://localhost:9000/session' }
      let(:command) do
        cmd = Google::Apis::Core::ResumableUploadCommand.new(:post, emulator_start_url)
        cmd.upload_source = StringIO.new(+'Hello world')
        cmd.upload_content_type = 'text/plain'
        cmd
      end

      before(:example) do
        stub_request(:post, emulator_start_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => emulator_session_url })
        stub_request(:post, emulator_session_url)
          .to_return(headers: { 'X-Goog-Upload-Status' => 'final' }, body: 'OK')
      end

      it 'should allow http upload URLs' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:post, emulator_session_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when process_response is invoked directly before prepare!' do
      it 'should validate against a host-variable Addressable::Template without crashing' do
        cmd = Google::Apis::Core::ResumableUploadCommand.new(:post, 'https://{host}/upload')
        bad_headers = { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => 'http://upload.example.com/session' }
        expect { cmd.process_response(200, bad_headers, '') }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        ok_headers = { 'X-Goog-Upload-Status' => 'active', 'X-Goog-Upload-URL' => 'https://upload.example.com/session' }
        expect(cmd.process_response(200, ok_headers, 'OK')).to eq('OK')
        expect(cmd.instance_variable_get(:@upload_url)).to eq('https://upload.example.com/session')
      end
    end
  end
end
