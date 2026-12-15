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
require_relative 'shared_upload_url_examples'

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
    let(:emulator_command_url) { 'http://localhost:9000/zoo/animals' }
    let(:emulator_start_url) { 'http://localhost:9000/zoo/animals?uploadType=resumable' }
    let(:follow_up_method) { :put }

    def build_upload_command(target_url)
      cmd = Google::Apis::Core::StorageUploadCommand.new(:post, target_url)
      cmd.upload_source = file
      cmd.upload_content_type = 'text/plain'
      cmd
    end

    def start_response_headers(upload_url)
      upload_url.nil? ? {} : { 'Location' => upload_url }
    end

    def final_response_headers(upload_url = nil)
      upload_url.nil? ? {} : { 'Location' => upload_url }
    end

    it_behaves_like 'upload URL scheme validation'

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
  end

  describe 'multipart upload' do
    let(:multipart_url) { 'https://www.googleapis.com/zoo/animals?uploadType=multipart' }
    let(:resumable_url) { 'https://www.googleapis.com/zoo/animals?uploadType=resumable' }

    def build_multipart_command(source, content_type: 'text/plain', body: nil, query: {}, retries: 0, threshold: 5 * 1024 * 1024)
      cmd = Google::Apis::Core::StorageUploadCommand.new(:post, 'https://www.googleapis.com/zoo/animals')
      cmd.upload_source = source
      cmd.upload_content_type = content_type
      cmd.body = body unless body.nil?
      cmd.query.merge!(query)
      cmd.options.retries = retries
      cmd.options.upload_multipart_threshold = threshold
      cmd
    end

    it 'uploads a small payload in a single multipart POST with metadata, headers, query params, and span' do
      captured = nil
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?name=dir/hello.txt&uploadType=multipart')
        .with { |req| captured = req; true }
        .to_return(status: 200, headers: { 'Content-Type' => 'application/json' }, body: '{"name":"dir/hello.txt"}')

      io = StringIO.new('Hello multipart!')
      cmd = build_multipart_command(
        io,
        body: { 'metadata' => { 'author' => 'José' }, 'crc32c' => 'AAAAAA==' }.to_json,
        query: { 'name' => 'dir/hello.txt' }
      )
      cmd.options.header = { 'x-goog-encryption-algorithm' => 'AES256' }

      OpenCensus::Trace.start_request_trace do |span_context|
        expect(cmd.execute(client)).to eq('{"name":"dir/hello.txt"}')
        expect(span_context.build_contained_spans.size).to eq(1)
      end

      expect(a_request(:post, /uploadType=resumable/)).not_to have_been_made
      expect(captured.headers['Content-Type']).to start_with('multipart/related; boundary=')
      expect(captured.headers['Content-Length']).to eq(captured.body.bytesize.to_s)
      expect(captured.headers['X-Goog-Encryption-Algorithm']).to eq('AES256')
      expect(captured.body.b).to include('"author":"José"'.b, 'Hello multipart!'.b)
      expect(io.closed?).to be false
    end

    it 'streams binary files from a path and encoded File without transcoding' do
      binary_bytes = "\xFF\xD8\xFF\xE0\x00\x80\xFE\r\n".b
      captured = []
      stub_request(:post, multipart_url)
        .with { |req| captured << req; true }
        .to_return(status: 200, body: 'OK')

      Tempfile.open(['binary', '.jpg']) do |tmpfile|
        tmpfile.binmode
        tmpfile.write(binary_bytes)
        tmpfile.flush

        build_multipart_command(tmpfile.path, content_type: nil).execute(client)

        File.open(tmpfile.path, 'rb:UTF-8:US-ASCII') do |encoded_file|
          build_multipart_command(encoded_file, content_type: 'image/jpeg').execute(client)
          expect(encoded_file.closed?).to be false
        end
      end

      expect(captured.size).to eq(2)
      captured.each do |req|
        expect(req.body.b).to include('Content-Type: image/jpeg'.b, binary_bytes)
      end
    end

    it 'defaults blank content_type to application/octet-stream for empty uploads' do
      captured = nil
      stub_request(:post, multipart_url)
        .with { |req| captured = req; true }
        .to_return(status: 200, body: 'OK')

      build_multipart_command(StringIO.new(''), content_type: '').execute(client)

      expect(captured.body).to include('Content-Type: application/octet-stream', '{}')
    end

    it 'falls back to resumable above threshold, above upload_chunk_size, when disabled, at non-zero pos, or with non-idempotent retries' do
      multipart_bodies = []
      resumable_puts = []
      stub_request(:post, multipart_url)
        .with { |req| multipart_bodies << req.body; true }
        .to_return(status: 200, body: 'OK')
      stub_request(:post, resumable_url)
        .to_return(headers: { 'Location' => 'https://www.googleapis.com/zoo/session' }, body: '')
      stub_request(:put, 'https://www.googleapis.com/zoo/session')
        .with { |req| resumable_puts << req.body; true }
        .to_return(status: 200, body: 'OK')

      at_limit = build_multipart_command(StringIO.new('a' * 16), threshold: 16)
      at_limit.options.upload_chunk_size = 0
      at_limit.execute(client)

      over_limit = build_multipart_command(StringIO.new('b' * 17), threshold: 16)
      over_limit.options.upload_chunk_size = 0
      over_limit.execute(client)

      over_chunk = build_multipart_command(StringIO.new('c' * 17), threshold: 32)
      over_chunk.options.upload_chunk_size = 16
      over_chunk.execute(client)

      build_multipart_command(StringIO.new('disabled'), threshold: 0).execute(client)
      build_multipart_command(StringIO.new('retried'), retries: 2).execute(client)

      seeked = StringIO.new('prefix-body')
      seeked.read(7)
      build_multipart_command(seeked).execute(client)

      expect(multipart_bodies.size).to eq(1)
      expect(multipart_bodies.first).to include('a' * 16)
      expect(resumable_puts).to eq(['b' * 17, 'c' * 16, 'disabled', 'retried', 'body'])
      expect(a_request(:post, resumable_url)).to have_been_made.times(5)
    end

    it 'retries transient 503 with metadata and payload when ifGenerationMatch is set' do
      bodies = []
      url_with_precondition = 'https://www.googleapis.com/zoo/animals?ifGenerationMatch=0&uploadType=multipart'
      stub_request(:post, url_with_precondition)
        .with { |req| bodies << req.body; true }
        .to_return({ status: 503, body: 'Unavailable' }, { status: 200, body: 'OK' })

      cmd = build_multipart_command(
        StringIO.new('hello'),
        body: '{"crc32c":"AAAAAA=="}',
        query: { 'ifGenerationMatch' => 0 },
        retries: 2
      )
      cmd.options.base_interval = 0.001
      expect(cmd.execute(client)).to eq('OK')
      expect(bodies.size).to eq(2)
      expect(bodies).to all(include('{"crc32c":"AAAAAA=="}', 'hello'))
    end

    it 'does not retry 400 errors even when ifGenerationMatch and retries are set' do
      url_with_precondition = 'https://www.googleapis.com/zoo/animals?ifGenerationMatch=0&uploadType=multipart'
      stub_request(:post, url_with_precondition).to_return(status: 400, body: 'Bad MD5')

      cmd = build_multipart_command(StringIO.new('hello'), query: { 'ifGenerationMatch' => 0 }, retries: 2)
      expect { cmd.execute(client) }.to raise_error(Google::Apis::ClientError)
      expect(a_request(:post, url_with_precondition)).to have_been_made.once
    end

    it 'refreshes authorization once on 401 and resends payload even with retries disabled' do
      auth_headers = []
      bodies = []
      auth_calls = 0
      auth = Object.new
      auth.define_singleton_method(:apply!) do |headers|
        auth_calls += 1
        headers['Authorization'] = "Bearer token-#{auth_calls}"
      end
      stub_request(:post, multipart_url)
        .with { |req| auth_headers << req.headers['Authorization']; bodies << req.body; true }
        .to_return({ status: 401, body: 'Unauthorized' }, { status: 200, body: 'OK' })

      cmd = build_multipart_command(StringIO.new('hello'), retries: 0)
      cmd.options.authorization = auth
      expect(cmd.execute(client)).to eq('OK')
      expect(auth_headers).to eq(['Bearer token-1', 'Bearer token-2'])
      expect(bodies.size).to eq(2)
      expect(bodies).to all(include('hello'))
    end
  end

  describe '308 status handling' do
    let(:file) { StringIO.new(+'Hello world') }

    it 'rejects initiation 308 without retries and raises sanitized RedirectError' do
      command.options.retries = 2
      stub_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')
        .to_return(
          status: [308, 'Permanent Redirect'],
          headers: { 'Location' => 'https://other.example.com/upload/session' },
          body: 'redirected'
        )

      err = nil
      begin
        command.execute(client)
      rescue Google::Apis::RedirectError => e
        err = e
      end

      expect(err).to be_a(Google::Apis::RedirectError)
      expect(err.message).to eq('Unexpected redirect (HTTP 308)')
      expect(err.message).not_to include('other.example.com')
      expect(err.message).not_to include('redirected')
      expect(a_request(:post, 'https://www.googleapis.com/zoo/animals?uploadType=resumable')).to have_been_made.once
    end

    it 'accepts check_status(308) when upload_url is established and rejects when nil or empty' do
      command.instance_variable_set(:@upload_url, 'https://www.googleapis.com/upload/session-1')
      expect { command.check_status(308, {}, '') }.not_to raise_error

      command.instance_variable_set(:@upload_url, nil)
      expect { command.check_status(308, { 'Location' => 'https://other.example.com' }, '') }
        .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 308)')

      command.instance_variable_set(:@upload_url, '')
      expect { command.check_status(308, { 'Location' => 'https://other.example.com' }, '') }
        .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 308)')
    end
  end

  describe 'two-origin redirect rejection on default client' do
    let(:file) { StringIO.new(+'0123456789') }
    let(:start_url) { 'https://www.googleapis.com/zoo/animals?uploadType=resumable' }
    let(:session_url) { 'https://www.googleapis.com/upload/session-1' }
    let(:origin_b_url) { 'https://other.example.com/session' }

    it 'rejects initiation 302 without contacting origin B or retrying' do
      command.options.retries = 2
      stub_request(:post, start_url)
        .to_return(status: [302, 'Found'], headers: { 'Location' => origin_b_url }, body: 'redirect')
      stub_request(:any, origin_b_url).to_return(body: 'unused')

      err = nil
      begin
        command.execute(client)
      rescue Google::Apis::RedirectError => e
        err = e
      end

      expect(err).to be_a(Google::Apis::RedirectError)
      expect(err.message).to eq('Unexpected redirect (HTTP 302)')
      expect(err.message).not_to include('other.example.com')
      expect(a_request(:post, start_url)).to have_been_made.once
      expect(a_request(:any, origin_b_url)).not_to have_been_made
    end

    [301, 302, 303, 307].each do |status_code|
      it sprintf('rejects chunk HTTP %d without contacting origin B while chunk 308 succeeds', status_code) do
        command.options.upload_chunk_size = 5
        command.options.retries = 2
        stub_request(:post, start_url)
          .to_return(headers: { 'Location' => session_url }, body: '')
        stub_request(:put, session_url)
          .with(headers: { 'Content-Range' => 'bytes 0-4/10' })
          .to_return(status: [status_code, 'Redirect'], headers: { 'Location' => origin_b_url }, body: 'redirect')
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
        expect(a_request(:put, session_url)).to have_been_made.once
        expect(a_request(:any, origin_b_url)).not_to have_been_made
      end
    end
  end
end
