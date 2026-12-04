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
require 'google/apis/core/storage_upload'
require 'google/apis/core/json_representation'

RSpec.describe Google::Apis::Core::StorageUploadCommand do
  include TestHelpers
  include_context 'HTTP client'

  let(:command) do
    command = Google::Apis::Core::StorageUploadCommand.new(:post, 'https://www.googleapis.com/zoo/animals')
    command.upload_source = file
    command.upload_content_type = 'text/plain'
    command
  end

  shared_examples 'should upload' do
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
    end

    before(:example) do
      stub_request(:put, 'https://www.googleapis.com/zoo/animals')
        .to_return(body: %(OK))
    end

    it 'should send upload command' do
      allow(client).to receive(:put).and_call_original
      expect(client).to receive(:put).with(anything, kind_of(StringIO), kind_of(Hash))

      command.execute(client)
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')).to have_been_made

      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .with { |req| req.headers['Content-Type'].include?('application/json') }).to have_been_made

      expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')).to have_been_made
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

  shared_examples 'should upload content' do
    it 'should send upload content' do
      command.execute(client)
      expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
        .with(body: 'Hello world')).to have_been_made
    end

    it 'should include an Accept-Encoding header in the outgoing request' do
      command.execute(client)
      expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
        .with { |req| req.headers['Accept-Encoding'].include?('gzip') }).to have_been_made
    end
  end

  context('with StringIO input') do
    let(:file) { StringIO.new(+"Hello world") }
    include_examples 'should upload'
    include_examples 'should upload content'
  end

  context('with empty StringIO input') do
    let(:file) { StringIO.new(+"") }
    include_examples 'should upload'
  end

  context('with IO input') do
    let(:file) { File.open(File.join(FIXTURES_DIR, 'files', 'test.txt'), 'r') }
    include_examples 'should upload'
    include_examples 'should upload content'

    it 'should not close stream' do
      expect(file.closed?).to be false
    end
  end

  context 'with empty Tempfile' do
    let(:file) { Tempfile.new {} }
    include_examples 'should upload'    
  end

  context('with file path input') do
    let(:file) { File.join(FIXTURES_DIR, 'files', 'test.txt') }
    include_examples 'should upload'
    include_examples 'should upload content'
  end

  context('with files larger than 100 MB') do
    let(:file) { StringIO.new(+"Hello world" * 2 )}
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
    end

    before(:example) do
      stub_request(:put, 'https://www.googleapis.com/zoo/animals')
        .with(headers: { 'Content-Range' => 'bytes 0-10/22' })
        .to_return(status: [308, 'Resume Incomplete'])
    end

    before(:example) do
      stub_request(:put, 'https://www.googleapis.com/zoo/animals')
        .with(headers: { 'Content-Range' => 'bytes 11-21/22' })
        .to_return(body: %(OK))
    end

    it 'should make requests multiple times' do
      command.options.upload_chunk_size = 11
      command.execute(client)
      expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
        .with(body: "Hello world")).to have_been_made.twice
    end
  end

  context('restart resumable upload with upload_url') do
    let(:file) { StringIO.new('Hello world' * 3) }
    let(:upload_id) { 'TestId' }
    let(:upload_url) { "https://www.googleapis.com/zoo/animals?uploadType=resumable&upload_id=#{upload_id}" }

    before(:example) do
      stub_request(:put, upload_url)
        .with(
          headers: {
            'Content-Length' => '0',
            'Content-Range' => 'bytes */33'
          }
        )
        .to_return(
          status: [308, 'Resume Incomplete'],
          headers: { 'Range' => 'bytes=0-21' }
        )
    end

    before(:example) do
      stub_request(:put, upload_url)
        .with(headers: { 'Content-Range' => 'bytes 22-32/33' })
        .to_return(body: %(OK))
    end

    it 'should restart a resumable upload' do
      command.options.upload_chunk_size = 11
      command.upload_id = upload_id
      command.execute(client)
      expect(a_request(:put, upload_url)
        .with(body: 'Hello world')).to have_been_made
    end
  end

  context('should not restart resumable upload if upload is completed') do
    let(:file) { StringIO.new('Hello world' * 3) }
    let(:upload_id) { 'TestId' }
    let(:upload_url) { "https://www.googleapis.com/zoo/animals?uploadType=resumable&upload_id=#{upload_id}" }

    before(:example) do
      stub_request(:put, upload_url)
        .with(
          headers: {
            'Content-Length' => '0',
            'Content-Range' => 'bytes */33'
          }
        )
        .to_return(status: 200, headers: { 'Range' => 'bytes=0-32' })
    end

    before(:example) do
      stub_request(:put, upload_url)
        .with(headers: { 'Content-Range' => 'bytes */33' })
        .to_return(status: 200)
    end

    it 'should not restart a upload' do
      command.options.upload_chunk_size = 11
      command.upload_id = upload_id

      command.execute(client)
      expect(a_request(:put, upload_url)
        .with(body: 'Hello world')).to have_not_been_made
    end
  end

  context('delete resumable upload with upload_id') do
    let(:file) { StringIO.new('Hello world' * 3) }
    let(:upload_id) { 'TestId' }
    let(:upload_url) { "https://www.googleapis.com/zoo/animals?uploadType=resumable&upload_id=#{upload_id}" }


    before(:example) do
      stub_request(:delete, upload_url)
        .with(headers: { 'Content-Length' => '0' })
        .to_return(status: [499])
    end

    before(:example) do
      stub_request(:put, upload_url)
        .with(
          headers: {
            'Content-Length' => '0',
            'Content-Range' => 'bytes */33'
          }
        )
        .to_return(status: [499])
    end

    it 'should cancel a resumable upload' do
      command.options.upload_chunk_size = 11
      command.upload_id = upload_id
      command.delete_upload = true
      command.execute(client)
      expect(a_request(:delete, upload_url)).to have_been_made
      expect(command).to be_truthy
    end

    it 'should not call resumable upload when upload is cancelled' do
      command.options.upload_chunk_size = 11
      command.upload_id = upload_id
      command.delete_upload = true
      command.execute(client)
      expect(a_request(:put, upload_url)
        .with(body: 'Hello world')).to have_not_been_made
    end
  end

  context('with chunking disabled') do
    let!(:file) { StringIO.new(+"Hello world")}
    include_examples 'should upload'

    it 'should upload content in one request' do
      expect(StringIO).not_to receive(:new)

      command.options.upload_chunk_size = 0
      command.execute(client)
      expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
        .with(body: "Hello world")).to have_been_made
    end
  end

  context 'with retriable error on start' do
    let(:file) { StringIO.new "Hello world"}
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .to_timeout
        .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
    end

    before(:example) do
      stub_request(:put, 'https://www.googleapis.com/zoo/animals')
        .to_timeout
        .to_return(body: %(OK))
    end

    it 'should retry resumable initiation and continue' do
      command.execute(client)
      expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
        .with(body: 'Hello world')).to have_been_made.twice
    end
  end

  context 'with non-retriable authorization error on start' do
    let(:file) { StringIO.new }
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .to_return(status: [401, 'Unauthorized'], body: %(Unauthorized))
    end

    it 'should propagate the original error' do
      expect { command.execute(client) }.to raise_error Google::Apis::AuthorizationError
    end
  end

  context('with invalid input') do
    let(:file) { -> {} }
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .to_return(status: [400, 'Invalid request'])
    end
    
    it 'should raise client error' do
      expect { command.execute(client) }.to raise_error(Google::Apis::ClientError)
    end
  end

  context 'with interruption' do
    let(:file) { StringIO.new }
    before(:example) do
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .to_return(status: [500, 'Server error'])
    end

    it 'should send remaining upload content after failure' do
      expect { command.execute(client) }.to raise_error Google::Apis::ServerError
    end
  end
  context 'when uploading with md5 checksum' do

    let(:file) { StringIO.new(file_content) }
    let(:md5_checksum) {"md5_checksum" }
    let(:body_with_md5) { { "md5Hash" => md5_checksum }.to_json }

    context 'with single shot upload' do
      let(:file_content) { "Hello world" }

      before(:example) do
        command.body = body_with_md5
        allow(command).to receive(:formatted_checksum_header).and_call_original

        stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['X-Goog-Hash'] == "md5=#{md5_checksum}" }
          .to_return(body: %(OK))
      end

      it 'should not include X-Goog-Hash header during initiation' do
        command.execute(client)
        expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .with { |req| req.headers['X-Goog-Hash'] == "md5=#{md5_checksum}" }).to_not have_been_made
      end

      it 'calls formatted_checksum_header and returns correct value' do
        expect(command.formatted_checksum_header).to eq("md5=#{md5_checksum}")
      end
    end

    context 'with chunked upload' do
      let(:file_content) { "Hello world" * 2 }

      before(:example) do
        command.body = body_with_md5
        allow(command).to receive(:formatted_checksum_header).and_call_original

        stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with(headers: { 'Content-Range' => 'bytes 0-10/22' })
          .to_return(status: [308, 'Resume Incomplete'])
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with(headers: { 
            'Content-Range' => 'bytes 11-21/22',
            'X-Goog-Hash' => "md5=#{md5_checksum}"
          })
          .to_return(body: %(OK))
      end

      it 'should not include X-Goog-Hash header during initiation' do
        command.options.upload_chunk_size = 11
        command.execute(client)
        expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .with { |req| req.headers['X-Goog-Hash'] == "md5=#{md5_checksum}" }).to_not have_been_made
      end

      it 'includes md5 checksum in X-Goog-Hash header only in the last chunk' do
        command.options.upload_chunk_size = 11
        command.execute(client)
        
        # First chunk should NOT have the X-Goog-Hash header
        expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Content-Range'] == 'bytes 0-10/22' && !req.headers.key?('X-Goog-Hash') }).to have_been_made
        
          # Last chunk should have the X-Goog-Hash header
        expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Content-Range'] == 'bytes 11-21/22' && req.headers['X-Goog-Hash'] == "md5=#{md5_checksum}" }).to have_been_made
      end
    end
  end

  context 'when uploading with crc32c checksum' do

    let(:file) { StringIO.new(file_content) }
    let(:crc32c_checksum) { "abc_checksum" }
    let(:body_with_crc32c) { { "crc32c" => crc32c_checksum }.to_json }

    context 'with single shot upload' do
      let(:file_content) { "Hello world" }

      before(:example) do
        command.body = body_with_crc32c
        allow(command).to receive(:formatted_checksum_header).and_call_original

        stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum}" }
          .to_return(body: %(OK))
      end

      it 'should not include X-Goog-Hash header during initiation' do
        command.execute(client)
        expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .with { |req| req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum}" }).to_not have_been_made
      end

      it 'calls formatted_checksum_header and returns correct value' do
        expect(command.formatted_checksum_header).to eq("crc32c=#{crc32c_checksum}")
      end
    end

    context 'with chunked upload' do
      let(:file_content) { "Hello world" * 2 }

      before(:example) do
        command.body = body_with_crc32c
        allow(command).to receive(:formatted_checksum_header).and_call_original

        stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with(headers: { 'Content-Range' => 'bytes 0-10/22' })
          .to_return(status: [308, 'Resume Incomplete'])
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with(headers: { 
            'Content-Range' => 'bytes 11-21/22',
            'X-Goog-Hash' => "crc32c=#{crc32c_checksum}"
          })
          .to_return(body: %(OK))
      end

      it 'should not include X-Goog-Hash header during initiation' do
        command.options.upload_chunk_size = 11
        command.execute(client)
        expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .with { |req| req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum}" }).to_not have_been_made
      end

      it 'includes md5 checksum in X-Goog-Hash header only in the last chunk' do
        command.options.upload_chunk_size = 11
        command.execute(client)
        
        # First chunk should NOT have the X-Goog-Hash header
        expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Content-Range'] == 'bytes 0-10/22' && !req.headers.key?('X-Goog-Hash') }).to have_been_made
        
          # Last chunk should have the X-Goog-Hash header
        expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Content-Range'] == 'bytes 11-21/22' && req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum}" }).to have_been_made
      end

    end
  end

  context 'when uploading with md5 and crc32c checksum' do
     let(:file) { StringIO.new(file_content) }
     let(:md5_checksum) { "md5_checksum"}
     let(:crc32c_checksum) { "crc32c_checksum" }
     let(:body_with_md5_crc32c) { { "md5Hash" => md5_checksum, "crc32c" => crc32c_checksum }.to_json }

    context 'with single shot upload' do
      let(:file_content) { "Hello world" }

      before(:example) do
        command.body = body_with_md5_crc32c
        allow(command).to receive(:formatted_checksum_header).and_call_original
        stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum},md5=#{md5_checksum}" }
          .to_return(body: %(OK))
      end

      it 'should not include X-Goog-Hash header during initiation' do
        command.execute(client)
        expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .with { |req| req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum},md5=#{md5_checksum}" }).to_not have_been_made
      end

      it 'calls formatted_checksum_header and returns correct value' do
        expect(command.formatted_checksum_header).to eq("crc32c=#{crc32c_checksum},md5=#{md5_checksum}")
      end
    end

    context 'with chunked upload' do
      let(:file_content) { "Hello world" * 2 }
    
      before(:example) do
        command.body = body_with_md5_crc32c
        allow(command).to receive(:formatted_checksum_header).and_call_original

        stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/animals' }, body: %(OK))
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with(headers: { 'Content-Range' => 'bytes 0-10/22' })
          .to_return(status: [308, 'Resume Incomplete'])
        stub_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with(headers: { 
            'Content-Range' => 'bytes 11-21/22',
            'X-Goog-Hash' => "crc32c=#{crc32c_checksum},md5=#{md5_checksum}"
          })
          .to_return(body: %(OK))
      end

      it 'should not includeX-Goog-Hash header during initiation' do
        command.options.upload_chunk_size = 11
        command.execute(client)
        expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
          .with { |req| req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum},md5=#{md5_checksum}" }).to_not have_been_made
      end

      it 'includes md5 and crc32c checksum in X-Goog-Hash header only in the last chunk' do
        command.options.upload_chunk_size = 11
        command.execute(client)
        
        # First chunk should NOT have the X-Goog-Hash header
        expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Content-Range'] == 'bytes 0-10/22' && !req.headers.key?('X-Goog-Hash') }).to have_been_made
        
          # Last chunk should have the X-Goog-Hash header
        expect(a_request(:put, 'https://www.googleapis.com/zoo/animals')
          .with { |req| req.headers['Content-Range'] == 'bytes 11-21/22' && req.headers['X-Goog-Hash'] == "crc32c=#{crc32c_checksum},md5=#{md5_checksum}" }).to have_been_made
      end

    end
  end

  describe 'upload URL scheme validation' do
    let(:file) { StringIO.new(+'Hello world') }
    let(:start_url) { 'https://www.googleapis.com/zoo/animals?uploadType=resumable' }

    it 'should not expose verify_upload_url_scheme as a public method' do
      expect(described_class.public_instance_methods(true)).not_to include(:verify_upload_url_scheme)
    end

    context 'when https start returns an http Location' do
      let(:downgraded_url) { 'http://upload.example.com/session' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'Location' => downgraded_url }, body: '')
        stub_request(:put, downgraded_url)
          .to_return(body: 'OK')
      end

      it 'should raise ClientError without retrying or sending a PUT to the http URL' do
        expect(command.options.retries).to be > 0
        expect { command.execute(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:post, start_url)).to have_been_made.once
        expect(a_request(:put, downgraded_url)).not_to have_been_made
      end
    end

    context 'when https initiation omits Location' do
      before(:example) do
        stub_request(:post, start_url).to_return(body: '')
      end

      it 'should raise ClientError without retrying or making a follow-up PUT' do
        expect(command.options.retries).to be > 0
        expect { command.execute(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:post, start_url)).to have_been_made.once
        expect(a_request(:any, /.*/)).to have_been_made.once
      end

      it 'should raise ClientError in send_upload_command when upload_url is nil' do
        command.prepare!
        command.instance_variable_set(:@upload_chunk_size, 0)
        expect { command.send_upload_command(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:any, /.*/)).not_to have_been_made
      end
    end

    context 'when multi-chunk 308 response returns an http Location' do
      let(:file) { StringIO.new(+'Hello world' * 2) }
      let(:session_url) { 'https://www.googleapis.com/upload/session-1' }
      let(:downgraded_url) { 'http://upload.example.com/session-2' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'Location' => session_url }, body: '')
        stub_request(:put, session_url)
          .with(headers: { 'Content-Range' => 'bytes 0-10/22' })
          .to_return(status: [308, 'Resume Incomplete'], headers: { 'Location' => downgraded_url })
        stub_request(:put, session_url)
          .with(headers: { 'Content-Range' => 'bytes 11-21/22' })
          .to_return(body: 'OK')
        stub_request(:put, downgraded_url)
          .to_return(body: 'OK')
      end

      it 'should raise ClientError and send no subsequent PUT requests' do
        command.options.upload_chunk_size = 11
        expect { command.execute(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:put, session_url)).to have_been_made.once
        expect(a_request(:put, downgraded_url)).not_to have_been_made
      end
    end

    context 'when start returns retriable 500 with an http Location' do
      let(:downgraded_url) { 'http://upload.example.com/session-bad' }
      let(:retry_session_url) { 'https://www.googleapis.com/upload/session-ok' }

      before(:example) do
        command.options.base_interval = 0
        command.options.max_interval = 0
        stub_request(:post, start_url)
          .to_return(status: [500, 'Server error'], headers: { 'Location' => downgraded_url })
          .to_return(headers: { 'Location' => retry_session_url }, body: '')
        stub_request(:put, downgraded_url).to_return(body: 'WRONG')
        stub_request(:put, retry_session_url).to_return(body: 'OK')
      end

      it 'should raise ServerError rather than masking 500 as ClientError' do
        command.options.retries = 0
        expect { command.execute(client) }.to raise_error(Google::Apis::ServerError)
        expect(a_request(:put, downgraded_url)).not_to have_been_made
      end

      it 'should retry start cleanly and complete over https' do
        command.options.retries = 1
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:post, start_url)).to have_been_made.twice
        expect(a_request(:put, downgraded_url)).not_to have_been_made
        expect(a_request(:put, retry_session_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when https start returns an invalid or non-https Location' do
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
            .to_return(headers: { 'Location' => invalid_url }, body: '')
          expect { command.execute(client) }
            .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
          expect(a_request(:post, start_url)).to have_been_made.once
        end
      end

      it 'should reject an explicit [nil] Location header array' do
        command.prepare!
        expect { command.process_response(200, { 'Location' => [nil] }, '') }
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
          expect { command.process_response(200, { 'Location' => raw_invalid_url }, '') }
            .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        end
      end
    end

    context 'when https start returns an uppercase HTTPS Location' do
      let(:uppercase_url) { 'HTTPS://other.example.com/upload?UploadId=AbC' }
      let(:normalized_url) { 'https://other.example.com/upload?UploadId=AbC' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'Location' => uppercase_url }, body: '')
        stub_request(:put, normalized_url)
          .to_return(body: 'OK')
      end

      it 'should normalize the scheme to lowercase while preserving query case' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:put, normalized_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when https start returns a cross-host https Location' do
      let(:other_host_url) { 'https://other.example.com/upload' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'Location' => other_host_url }, body: '')
        stub_request(:put, other_host_url)
          .to_return(body: 'OK')
      end

      it 'should allow cross-host https upload URLs' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:put, other_host_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when https start returns an IPv6 https Location' do
      let(:ipv6_url) { 'https://[::1]:8443/upload' }

      before(:example) do
        stub_request(:post, start_url)
          .to_return(headers: { 'Location' => ipv6_url }, body: '')
        stub_request(:put, ipv6_url)
          .to_return(body: 'OK')
      end

      it 'should allow IPv6 https upload URLs' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:put, ipv6_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when final 200 response includes a non-https or relative Location' do
      let(:session_url) { 'https://www.googleapis.com/upload/session-1' }

      ['http://upload.example.com/done', '/relative/done'].each do |final_location|
        it "should succeed without rejecting #{final_location.inspect}" do
          stub_request(:post, start_url)
            .to_return(headers: { 'Location' => session_url }, body: '')
          stub_request(:put, session_url)
            .to_return(headers: { 'Location' => final_location }, body: 'OK')

          expect(command.execute(client)).to eq('OK')
          expect(a_request(:put, session_url).with(body: 'Hello world')).to have_been_made.once
        end
      end
    end

    context 'when initiated over http against a local emulator' do
      let(:emulator_start_url) { 'http://localhost:9000/zoo/animals?uploadType=resumable' }
      let(:emulator_session_url) { 'http://localhost:9000/session' }
      let(:command) do
        cmd = Google::Apis::Core::StorageUploadCommand.new(:post, 'http://localhost:9000/zoo/animals')
        cmd.upload_source = file
        cmd.upload_content_type = 'text/plain'
        cmd
      end

      before(:example) do
        stub_request(:post, emulator_start_url)
          .to_return(headers: { 'Location' => emulator_session_url }, body: '')
        stub_request(:put, emulator_session_url)
          .to_return(body: 'OK')
      end

      it 'should allow http Location URLs' do
        expect(command.execute(client)).to eq('OK')
        expect(a_request(:put, emulator_session_url).with(body: 'Hello world')).to have_been_made.once
      end
    end

    context 'when process_response is invoked directly before prepare!' do
      it 'should validate against a plain Addressable::Template without crashing' do
        cmd = Google::Apis::Core::StorageUploadCommand.new(:post, 'https://www.googleapis.com/zoo/animals')
        expect { cmd.process_response(200, { 'Location' => 'http://upload.example.com/session' }, '') }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(cmd.process_response(200, { 'Location' => 'https://upload.example.com/session' }, 'OK')).to eq('OK')
        expect(cmd.instance_variable_get(:@upload_url)).to eq('https://upload.example.com/session')
      end

      it 'should validate against a host-variable Addressable::Template without crashing' do
        cmd = Google::Apis::Core::StorageUploadCommand.new(:post, 'https://{host}/upload')
        expect { cmd.process_response(200, { 'Location' => 'http://upload.example.com/session' }, '') }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(cmd.process_response(200, { 'Location' => 'https://upload.example.com/session' }, 'OK')).to eq('OK')
        expect(cmd.instance_variable_get(:@upload_url)).to eq('https://upload.example.com/session')
      end
    end
  end
end
