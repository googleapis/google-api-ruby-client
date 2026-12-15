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
require 'google/apis/options'
require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'

RSpec.describe Google::Apis::Core::BaseService do
  include TestHelpers

  let(:client_version) { "1.2.3" }
  let(:service) { Google::Apis::Core::BaseService.new('https://www.googleapis.com/', '', client_version: client_version) }
  let(:service_ud) { Google::Apis::Core::BaseService.new('https://www.$UNIVERSE_DOMAIN$/', '', client_version: client_version) }
  let(:service_with_base_path) { Google::Apis::Core::BaseService.new('https://www.googleapis.com/', 'my_service/v1/', client_version: client_version) }
  let(:x_goog_api_client_value) { "gl-ruby/#{RUBY_VERSION} gdcl/#{client_version}" }

  before do
    Google::Apis::ClientOptions.default.application_name = 'test'
    Google::Apis::ClientOptions.default.application_version = '1.0'
  end

  it 'should inherit default options' do
    expect(service.client_options.application_name).to eql 'test'
  end

  it 'should include application in user agent' do
    agent = service.send(:user_agent)
    expect(agent).to match /^test\/1.0/
  end

  it 'should include os version in user agent' do
    agent = service.send(:user_agent)
    expect(agent).to match Regexp.new(Regexp.escape(Google::Apis::OS_VERSION))
  end

  it 'should inherit authorization' do
    Google::Apis::RequestOptions.default.authorization = 'a token'
    expect(service.authorization).to eql 'a token'
  end

  it 'should allow overriding authorization' do
    Google::Apis::RequestOptions.default.authorization = 'a token'
    service.authorization = 'another token'
    expect(service.authorization).to eql 'another token'
  end

  shared_examples 'with options' do
    it 'should inherit service options' do
      service.request_options.retries = 2
      expect(command.options.retries).to eql 2
    end

    it 'should include per-request options' do
      expect(command.options.authorization).to eql 'foo'
    end

    it 'should allow per-request options to override service options' do
      service.request_options.authorization = 'bar'
      expect(command.options.authorization).to eql 'foo'
    end
  end

  context 'when making raw http requests' do
    context 'with :get methods' do
      before(:example) do
        stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: 'hello world')
      end

      it 'should return body for get' do
        response = service.http(:get, 'https://www.googleapis.com/zoo/animals')
        expect(response).to eq 'hello world'
      end

      it 'should return allow downloads' do
        response = service.http(:get, 'https://www.googleapis.com/zoo/animals', download_dest: StringIO.new)
        expect(response.string).to eq 'hello world'
      end
    end

    context 'with :post methods' do
      before(:example) do
        stub_request(:post, 'https://www.googleapis.com/zoo/animals').to_return(body: '')
      end

      it 'should post body' do
        service.http(:post, 'https://www.googleapis.com/zoo/animals', body: 'hello')
        expect(a_request(:post, 'https://www.googleapis.com/zoo/animals')
          .with(body: 'hello')).to have_been_made
      end
    end

    context 'with an https root URL' do
      let(:http_url) { 'http://www.googleapis.com/zoo/animals' }
      let(:other_host_url) { 'https://docs.google.com/zoo/animals' }

      before(:example) do
        stub_request(:any, /.*/).to_return(body: 'hello world')
      end

      # Expects the block to raise before any request is sent.
      def expect_rejected(&block)
        expect(&block).to raise_error(
          Google::Apis::ClientError, 'URL must start with https:// because the root URL of the service uses https'
        )
        expect(a_request(:any, /.*/)).not_to have_been_made
      end

      [
        'http://www.googleapis.com/zoo/animals',
        'HTTPS://www.googleapis.com/zoo/animals',
        '/zoo/animals'
      ].each do |url|
        it "should reject #{url.inspect} without sending a request" do
          expect_rejected { service.http(:get, url) }
        end
      end

      it 'should reject an http URL given as an Addressable::URI or Addressable::Template' do
        expect_rejected { service.http(:get, Addressable::URI.parse(http_url)) }
        expect_rejected { service.http(:get, Addressable::Template.new(http_url)) }
      end

      {
        'an Addressable::URI' => Addressable::URI.parse('https://www.googleapis.com/'),
        'an uppercase HTTPS URL' => 'HTTPS://www.googleapis.com/'
      }.each do |description, root_url|
        it "should reject an http URL when the root URL is #{description}" do
          service.root_url = root_url
          expect_rejected { service.http(:get, http_url) }
        end
      end

      it 'should reject an http URL for downloads' do
        expect_rejected { service.http(:get, http_url, download_dest: StringIO.new) }
      end

      it 'should reject an http URL in a batch' do
        expect_rejected { service.batch { |s| s.http(:get, http_url) } }
      end

      it 'should raise the error rather than pass it to a block' do
        expect_rejected { service.http(:get, http_url) { |_result, _err| raise 'block called' } }
      end

      it 'should allow an https URL on another host' do
        expect(service.http(:get, other_host_url)).to eq 'hello world'
        expect(a_request(:get, other_host_url)).to have_been_made.once
      end

      it 'should allow an https URL given as an Addressable::URI or Addressable::Template' do
        expect(service.http(:get, Addressable::URI.parse(other_host_url))).to eq 'hello world'
        expect(service.http(:get, Addressable::Template.new(other_host_url))).to eq 'hello world'
        expect(a_request(:get, other_host_url)).to have_been_made.twice
      end
    end

    context 'with an http root URL' do
      let(:emulator_service) do
        Google::Apis::Core::BaseService.new('http://localhost:9000/', '', client_version: client_version)
      end
      let(:emulator_url) { 'http://localhost:9000/zoo/animals' }

      before(:example) do
        stub_request(:get, emulator_url).to_return(body: 'hello world')
      end

      it 'should allow an http URL' do
        expect(emulator_service.http(:get, emulator_url)).to eq 'hello world'
        expect(a_request(:get, emulator_url)).to have_been_made.once
      end
    end
  end

  context 'with proxy' do

    after(:example) do
      Google::Apis::ClientOptions.default.proxy_url = nil
    end

    it 'should allow proxy URLs as strings' do
      Google::Apis::ClientOptions.default.proxy_url = 'http://gateway.example.com:1234'
      service.client
    end
  end

  context 'with adapter' do
    after(:example) do
      Google::Apis::ClientOptions.default.adapter = nil
    end

    it 'should use the Faraday default adapter when unset' do
      expect(service.client.builder.adapter).to eq(Faraday::Adapter::NetHttp)
    end

    it 'should allow switching the adapter' do
      Google::Apis::ClientOptions.default.adapter = Faraday::Adapter::Test
      expect(service.client).to be_a(Faraday::Connection)
      expect(service.client.builder.adapter).to eq(Faraday::Adapter::Test)
    end
  end

  context 'when making simple commands' do
    let(:command) { service.send(:make_simple_command, :get, 'zoo/animals', authorization: 'foo') }

    it 'should return the correct command type' do
      expect(command).to be_an_instance_of(Google::Apis::Core::ApiCommand)
    end

    it 'should build a correct URL' do
      url = command.url.expand({}).to_s
      expect(url).to eql 'https://www.googleapis.com/zoo/animals'
    end

    it 'should send the command with x-goog-api-client header' do
      stub_request(:get, 'https://www.googleapis.com/zoo/animals').to_return(body: '')
      service.send(:execute_or_queue_command, command)
      expected_headers = {'X-Goog-Api-Client': x_goog_api_client_value}
      expect(a_request(:get, 'https://www.googleapis.com/zoo/animals').with(headers: expected_headers)).to have_been_made
    end

    it "should verify universe domain" do
      service.authorization = OpenStruct.new universe_domain: "mydomain.com"
      cmd = service.send(:make_simple_command, :get, 'zoo/animals', nil)
      expect do
        service.send(:execute_or_queue_command, cmd)
      end.to raise_error(Google::Apis::UniverseDomainError)
      expect(a_request(:any, /.*/)).not_to have_been_made
    end

    it 'should not include Accept-Encoding header' do
      expect(command.options.header&.[]('Accept-Encoding')).to be_nil
    end

    include_examples 'with options'
  end

  context 'when making simple commands with a base path' do
    it 'should return the correct URL for a relative path' do
      command = service_with_base_path.send(:make_simple_command, :get, 'zoo/animals', authorization: 'foo')
      url = command.url.expand({}).to_s
      expect(url).to eql 'https://www.googleapis.com/my_service/v1/zoo/animals'
    end

    it 'should return the correct URL for an absolute path' do
      command = service_with_base_path.send(:make_simple_command, :get, '/zoo/animals', authorization: 'foo')
      url = command.url.expand({}).to_s
      expect(url).to eql 'https://www.googleapis.com/zoo/animals'
    end
  end

  context 'when making download commands' do
    let(:command) { service.send(:make_download_command, :get, 'zoo/animals', authorization: 'foo') }

    it 'should return the correct command type' do
      expect(command).to be_an_instance_of(Google::Apis::Core::DownloadCommand)
    end

    it 'should build a correct URL' do
      url = command.url.expand({}).to_s
      expect(url).to eql 'https://www.googleapis.com/zoo/animals'
    end

    it 'should include alt=media in params' do
      expect(command.query).to include('alt' => 'media')
    end

    it 'should not include Accept-Encoding header' do
      expect(command.options.header&.[]('Accept-Encoding')).to be_nil
    end

    include_examples 'with options'
  end

  context 'when making storage download commands' do
    let(:command) { service.send(:make_storage_download_command, :get, 'zoo/animals', authorization: 'foo') }

    it 'should return the correct command type' do
      expect(command).to be_an_instance_of(Google::Apis::Core::StorageDownloadCommand)
    end

    it 'should build a correct URL' do
      url = command.url.expand({}).to_s
      expect(url).to eql 'https://www.googleapis.com/zoo/animals'
    end

    it 'should include alt=media in params' do
      expect(command.query).to include('alt' => 'media')
    end

    it 'should include Accept-Encoding header' do
      expect(command.options.header['Accept-Encoding']).to eq('gzip')
    end

    ['ACCEPT-ENCODING', 'Accept-Encoding', 'accept-encoding', :'ACCEPT-ENCODING', :'Accept-Encoding', :'accept-encoding'].each do |header_key|
      it "should respect alternative capitalization/type of Accept-Encoding for #{header_key}" do
        cmd = service.send(:make_storage_download_command, :get, 'zoo/animals', header: { header_key => 'identity' })
        expect(cmd.options.header[header_key]).to eq('identity')
        expect(cmd.options.header.keys.count { |k| k.to_s.casecmp('accept-encoding') == 0 }).to eq(1)
      end
    end

    include_examples 'with options'
  end

  context 'when making upload commands' do
    let(:command) { service.send(:make_upload_command, :post, 'zoo/animals', authorization: 'foo') }

    it 'should return the correct command type' do
      expect(command).to be_an_instance_of(Google::Apis::Core::ResumableUploadCommand)
    end

    it 'should build a correct URL' do
      url = command.url.expand({}).to_s
      expect(url).to eql 'https://www.googleapis.com/upload/zoo/animals'
    end

    it 'should not include Accept-Encoding header' do
      expect(command.options.header&.[]('Accept-Encoding')).to be_nil
    end

    include_examples 'with options'
  end

  context 'when making storage upload commands' do
    let(:command) { service.send(:make_storage_upload_command, :post, 'zoo/animals', authorization: 'foo') }

    it 'should return the correct command type' do
      expect(command).to be_an_instance_of(Google::Apis::Core::StorageUploadCommand)
    end

    it 'should build a correct URL' do
      url = command.url.expand({}).to_s
      expect(url).to eql 'https://www.googleapis.com/upload/zoo/animals'
    end

    it 'should include Accept-Encoding header' do
      expect(command.options.header['Accept-Encoding']).to eq('gzip')
    end

    ['ACCEPT-ENCODING', 'Accept-Encoding', 'accept-encoding', :'ACCEPT-ENCODING', :'Accept-Encoding', :'accept-encoding'].each do |header_key|
      it "should respect alternative capitalization/type of Accept-Encoding for #{header_key}" do
        cmd = service.send(:make_storage_upload_command, :post, 'zoo/animals', header: { header_key => 'identity' })
        expect(cmd.options.header[header_key]).to eq('identity')
        expect(cmd.options.header.keys.count { |k| k.to_s.casecmp('accept-encoding') == 0 }).to eq(1)
      end
    end

    include_examples 'with options'
  end

  context 'when making restart resumable upload' do
    let(:bucket_name) { 'test_bucket' }
    let(:file) { StringIO.new('Hello world' * 3) }

    let(:upload_id) { 'foo' }
    let(:command) do
      service.send(
        :restart_resumable_upload,
        bucket_name, file, upload_id,
        options: { upload_chunk_size: 11}
      )
    end
    let(:upload_url) { "https://www.googleapis.com/upload/b/#{bucket_name}/o?uploadType=resumable&upload_id=#{upload_id}"}
    context 'should complete the upload' do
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

      it 'should send request to upload url multiple times' do
        command
        expect(a_request(:put, upload_url)).to have_been_made.twice
      end

      it 'should include an accept-encoding header' do
        command
        expect(a_request(:put, upload_url).with { |req| req.headers['Accept-Encoding'] == 'gzip' }).to have_been_made.twice
      end

    end
    context 'not restart resumable upload if upload is completed' do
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
        command
        expect(a_request(:put, upload_url)).to have_been_made
      end

      it 'should include an accept-encoding header' do
        command
        expect(a_request(:put, upload_url).with { |req| req.headers['Accept-Encoding'] == 'gzip' }).to have_been_made
      end
    end
  end

  context 'delete resumable upload with upload_id' do
    let(:bucket_name) { 'test_bucket' }
    let(:upload_id) { 'foo' }
    let(:command) do
      service.send(
        :delete_resumable_upload,
        bucket_name, upload_id,
        options: { upload_chunk_size: 11}
      )
    end

    let(:upload_url) { "https://www.googleapis.com/upload/b/#{bucket_name}/o?uploadType=resumable&upload_id=#{upload_id}" }
    before(:example) do
      stub_request(:delete, upload_url)
        .with(headers: { 'Content-Length' => '0' })
        .to_return(status: [499])
    end

    it 'should cancel a resumable upload' do
      command
      expect(a_request(:delete, upload_url)).to have_been_made
      expect(command).to be_truthy
    end
  end

  context 'with batch' do
    before(:example) do
      response = <<EOF.gsub(/\n/, "\r\n")
--batch123
Content-Type: application/http

HTTP/1.1 200 OK
Content-Type: text/plain; charset=UTF-8

Hello
--batch123--
EOF
      stub_request(:post, 'https://www.googleapis.com/batch')
        .to_return(headers: { 'Content-Type' => 'multipart/mixed; boundary=batch123' }, body: response)
    end

    it 'should add commands to a batch' do
      expect do |b|
        service.batch do |service|
          command = service.send(:make_simple_command, :get, 'zoo/animals', {})
          service.send(:execute_or_queue_command, command, &b)
        end
      end.to yield_with_args('Hello', nil)
    end

    it 'should disallow uploads in batch' do
      expect do |b|
        service.batch do |service|
          command = service.send(:make_upload_command, :post, 'zoo/animals', {})
          service.send(:execute_or_queue_command, command, &b)
        end
      end.to raise_error(Google::Apis::ClientError)
    end

    it 'should disallow downloads in batch' do
      expect do |b|
        service.batch do |service|
          command = service.send(:make_download_command, :get, 'zoo/animals', {})
          service.send(:execute_or_queue_command, command, &b)
        end
      end.to raise_error(Google::Apis::ClientError)
    end

    it 'should prevent mixing services in batch' do
      expect do |b|
        service.batch do |service|
          command = service.send(:make_simple_command, :get, 'zoo/animals', {})
          service.send(:execute_or_queue_command, command, &b)

          service2 = service.dup
          command2 = service.send(:make_simple_command, :get, 'zoo/animals', {})
          service2.send(:execute_or_queue_command, command2, &b)
        end
      end.to raise_error

    end
  end

  context 'with batch uploads' do
    before(:example) do
      allow(SecureRandom).to receive(:uuid).and_return('b1981e17-f622-49af-b2eb-203308b1b17d')
      allow(Digest::SHA1).to receive(:hexdigest).and_return('outer', 'inner')
      response = <<EOF.gsub(/\n/, "\r\n")
--batch123
Content-Type: application/http

HTTP/1.1 200 OK
Content-Type: text/plain; charset=UTF-8

Hello
--batch123--
EOF
      stub_request(:put, 'https://www.googleapis.com/upload/')
        .to_return(headers: { 'Content-Type' => 'multipart/mixed; boundary=batch123' }, body: response)
    end

    it 'should add upload to a batch' do
      expect do |b|
        service.batch_upload do |service|
          command = service.send(:make_upload_command, :post, 'zoo/animals', {})
          command.upload_source = StringIO.new(+'test')
          command.upload_content_type = 'text/plain'
          service.send(:execute_or_queue_command, command, &b)
        end
      end.to yield_with_args('Hello', nil)
    end

    it 'should use multipart upload' do
      expect do |b|
        service.batch_upload do |service|
          command = service.send(:make_upload_command, :post, 'zoo/animals', {})
          command.upload_source = StringIO.new(+'test')
          command.upload_content_type = 'text/plain'
          expect(command).to be_an_instance_of(Google::Apis::Core::MultipartUploadCommand)
          service.send(:execute_or_queue_command, command, &b)
        end
      end.to yield_with_args('Hello', nil)
    end

    it 'should send nested multipart' do
      Google::Apis::RequestOptions.default.authorization = 'a token'
      service.batch_upload do |service|
        command = service.send(:make_upload_command, :post, 'zoo/animals', {})
        command.upload_source = StringIO.new(+'test')
        command.upload_content_type = 'text/plain'
        service.send(:execute_or_queue_command, command)
      end
      expected_body = <<EOF.gsub(/\n/, "\r\n")
--outer
Content-Type: application/http
Content-Id: <b1981e17-f622-49af-b2eb-203308b1b17d\\+0>
Content-Length: \\d+
Content-Transfer-Encoding: binary

POST /upload/zoo/animals\\? HTTP/1\\.1
X-Goog-Api-Client: #{Regexp.escape(x_goog_api_client_value)}
Content-Type: multipart/related; boundary=inner
X-Goog-Upload-Protocol: multipart
Authorization: Bearer a token
Host: www\\.googleapis\\.com

--inner
Content-Type: application/json


--inner
Content-Type: text/plain
Content-Length: 4
Content-Transfer-Encoding: binary

test
--inner--


--outer--

EOF
      expect(a_request(:put, 'https://www.googleapis.com/upload/').with(body: Regexp.new(expected_body))).to have_been_made
    end

    it 'should disallow downloads in batch' do
      expect do |b|
        service.batch_upload do |service|
          command = service.send(:make_download_command, :get, 'zoo/animals', {})
          service.send(:execute_or_queue_command, command, &b)
        end
      end.to raise_error(Google::Apis::ClientError)
    end

    it 'should disallow simple commands in batch' do
      expect do |b|
        service.batch_upload do |service|
          command = service.send(:make_simple_command, :get, 'zoo/animals', {})
          service.send(:execute_or_queue_command, command, &b)
        end
      end.to raise_error(Google::Apis::ClientError)
    end

    context 'with fetch_all' do
      let(:responses) do
        data = {}
        data[nil] = OpenStruct.new(
          next_page_token: 'p1', alt_page_token: 'p2', items: ['a', 'b', 'c'], alt_items: [1, 2, 3], singular: 'foo', hash_: { 'foo' => 1, 'bar' => 2 })
        data['p1'] = OpenStruct.new(
          next_page_token: 'p2', items: ['d', 'e', 'f'], alt_items: [4, 5, 6], singular: 'bar', hash_: nil)
        data['p2'] = OpenStruct.new(
          next_page_token: nil, alt_page_token: nil, items: ['g', 'h', 'i'], alt_items: [7, 8, 9], singular: 'baz', hash_: { 'baz' => 3 })
        data
      end

      let(:items) { service.fetch_all { |token| responses[token] } }

      let(:responses2) do
        data = {}
        data[nil] = OpenStruct.new(
          next_page_token: 'p1', alt_page_token: 'p2', items: ['a', 'b', 'c'], alt_items: [1, 2, 3], singular: 'foo', hash_: { 'foo' => 1, 'bar' => 2 })
        data['p1'] = OpenStruct.new(
          next_page_token: 'p2', items: ['d', 'e', 'f'], alt_items: [4, 5, 6], singular: 'bar', hash_: nil)
        data['p2'] = OpenStruct.new(
          next_page_token: '', alt_page_token: nil, items: ['g', 'h', 'i'], alt_items: [7, 8, 9], singular: 'baz', hash_: { 'baz' => 3 })
        data
      end

      let(:items2) { service.fetch_all { |token| responses2[token] } }

      it 'should fetch pages until next page token is nil' do
        expect(items).to contain_exactly('a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i')
      end

      it 'should fetch pages until next page token is empty' do
        expect(items2).to contain_exactly('a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i')
      end

      it 'should stop on repeated page token' do
        responses['p2'].next_page_token = 'p2'
        expect(items).to contain_exactly('a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i')
      end

      it 'should allow selecting another field for response page token' do
        expect(service.fetch_all(response_page_token: :alt_page_token) { |token| responses[token] }
              ).to contain_exactly('a', 'b', 'c', 'g', 'h', 'i')
      end

      it 'should ignore nil collections' do
        responses['p1'].items = nil
        expect(items).to contain_exactly('a', 'b', 'c', 'g', 'h', 'i')
      end

      it 'should allow selecting another field for items' do
        expect(service.fetch_all(items: :alt_items) { |token| responses[token] } ).to contain_exactly(1, 2, 3, 4, 5, 6, 7, 8, 9)
      end

      it 'should allow iterating over singular items' do
        expect(service.fetch_all(items: :singular) { |token| responses[token] } ).to contain_exactly('foo', 'bar', 'baz')
      end

      it 'should collate hash entries' do
        expect(service.fetch_all(items: :hash_) { |token| responses[token] } ).to contain_exactly(['foo', 1], ['bar', 2], ['baz', 3])
      end

      it 'should allow limiting the number of items to fetch' do
        expect(service.fetch_all(max: 5) { |token| responses[token] } ).to contain_exactly('a', 'b', 'c', 'd', 'e')
      end

      it 'should allow limiting the number of singular items to fetch' do
        expect(service.fetch_all(max: 2, items: :singular) { |token| responses[token] } ).to contain_exactly('foo', 'bar')
      end

      it 'should stop fetching pages once the singular item limit is reached' do
        expect do |b|
          service.fetch_all(max: 2, items: :singular) do |token|
            b.to_proc.call(token)
            responses[token]
          end.count
        end.to yield_successive_args(nil, 'p1')
      end

      it 'should yield no items when max is zero' do
        expect(service.fetch_all(max: 0) { |token| responses[token] }.to_a).to be_empty
        expect(service.fetch_all(max: 0, items: :singular) { |token| responses[token] }.to_a).to be_empty
      end

      it 'should yield the next token' do
        expect do |b|
          service.fetch_all do |token|
            b.to_proc.call(token)
            responses[token]
          end.count
        end.to yield_successive_args(nil, 'p1', 'p2')
      end

      it 'should cache results' do
        count = 0
        items = service.fetch_all do |token|
          count = count + 1
          responses[token]
        end

        items.each{ |i| puts i }
        items.each{ |i| puts i }

        expect(count).to eq 3
      end

      it 'should allow disabling caching' do
        count = 0
        items = service.fetch_all(cache: false) do |token|
          count = count + 1
          responses[token]
        end

        items.each{ |i| puts i }
        items.each{ |i| puts i }

        expect(count).to eq 6
      end
    end
  end

  it "should default to the global universe domain" do
    expect(service_ud.universe_domain).to eql "googleapis.com"
  end

  it "should default to a universe domain from the environment" do
    ENV["GOOGLE_CLOUD_UNIVERSE_DOMAIN"] = "mydomain1.com"
    expect(service_ud.universe_domain).to eql "mydomain1.com"
  ensure
    ENV["GOOGLE_CLOUD_UNIVERSE_DOMAIN"] = nil
  end

  it "should support setting universe domain" do
    service_ud.universe_domain = "mydomain2.com"
    expect(service_ud.universe_domain).to eql "mydomain2.com"
  end

  it "should support setting universe domain to nil" do
    service_ud.universe_domain = "mydomain2.com"
    service_ud.universe_domain = nil
    expect(service_ud.universe_domain).to eql "googleapis.com"
  end

  it "should update root url when universe domain is set" do
    service_ud.universe_domain = "mydomain3.com"
    expect(service_ud.root_url).to eql "https://www.mydomain3.com/"
  end

  it "should initialize root url using the universe domain" do
    ENV["GOOGLE_CLOUD_UNIVERSE_DOMAIN"] = "mydomain4.com"
    expect(service_ud.root_url).to eql "https://www.mydomain4.com/"
  ensure
    ENV["GOOGLE_CLOUD_UNIVERSE_DOMAIN"] = nil
  end

  it "should initialize root url with a static value" do
    expect(service.root_url).to eql "https://www.googleapis.com/"
  end

  it "should initialize root url with a dynamic value" do
    expect(service_ud.root_url).to eql "https://www.googleapis.com/"
  end

  it "should support setting root url to a static value" do
    service_ud.root_url = "https://endpoint1.mydomain5.com/"
    expect(service_ud.root_url).to eql "https://endpoint1.mydomain5.com/"
  end

  it "should support setting root url to Addressable::URI" do
    service_ud.root_url = Addressable::URI.parse("https://endpoint1.mydomain5.com/")
    expect(service_ud.root_url).to be_a(Addressable::URI)
  end

  it "should support setting root url to a dynamic value" do
    service.universe_domain = "mydomain6.com"
    service.root_url = "https://endpoint2.$UNIVERSE_DOMAIN$/"
    expect(service.root_url).to eql "https://endpoint2.mydomain6.com/"
  end

  describe "#verify_universe_domain!" do
    it "should skip universe domain verification if credentials do not have them" do
      service_ud.authorization = "I have no universe domain"
      service_ud.verify_universe_domain!
    end

    it "should verify default universe domain" do
      service_ud.authorization = OpenStruct.new universe_domain: "googleapis.com"
      service_ud.verify_universe_domain!
    end

    it "should raise on universe domain mismatch" do
      service_ud.authorization = OpenStruct.new universe_domain: "mydomain.com"
      expect do
        service_ud.verify_universe_domain!
      end.to raise_error(Google::Apis::UniverseDomainError)
    end

    it "skips universe domain lookup when disable_universe_domain_check is true" do
      auth = Class.new do
        def disable_universe_domain_check
          true
        end

        def universe_domain
          raise "universe_domain must not be called when check is disabled"
        end
      end.new

      service_ud.universe_domain = "mydomain.com"
      service_ud.authorization = auth
      expect(service_ud.verify_universe_domain!).to be(true)
    end

    it "skips universe domain lookup for GCECredentials and wrapped Credentials" do
      gce = Google::Auth::GCECredentials.new
      expect(gce).not_to receive(:universe_domain)
      service_ud.universe_domain = "mydomain.com"
      service_ud.authorization = gce
      expect(service_ud.verify_universe_domain!).to be(true)

      wrapped = Google::Auth::Credentials.new(gce, project_id: "test-project")
      expect(wrapped).not_to receive(:universe_domain)
      service_ud.authorization = wrapped
      expect(service_ud.verify_universe_domain!).to be(true)
    end

    [false, nil].each do |flag|
      it "enforces universe domain check when disable_universe_domain_check is #{flag.inspect}" do
        service_ud.authorization = OpenStruct.new(
          universe_domain: "mydomain.com",
          disable_universe_domain_check: flag
        )
        expect do
          service_ud.verify_universe_domain!
        end.to raise_error(Google::Apis::UniverseDomainError)

        service_ud.authorization = OpenStruct.new(
          universe_domain: "googleapis.com",
          disable_universe_domain_check: flag
        )
        expect(service_ud.verify_universe_domain!).to be(true)
      end
    end
  end

  describe "universe domain verification across request paths" do
    let(:matching_default_auth) { OpenStruct.new(universe_domain: "googleapis.com") }
    let(:matching_custom_auth) { OpenStruct.new(universe_domain: "mydomain.com") }
    let(:mismatched_auth) { OpenStruct.new(universe_domain: "other.example.com") }
    let(:plain_token_auth) { "plain-token" }

    let(:batch_response_body) do
      <<~EOF.gsub(/\n/, "\r\n")
        --batch123
        Content-Type: application/http

        HTTP/1.1 200 OK
        Content-Type: text/plain; charset=UTF-8

        Hello
        --batch123--
      EOF
    end

    around(:example) do |example|
      original_default_auth = Google::Apis::RequestOptions.default.authorization
      Google::Apis::RequestOptions.default.authorization = nil
      example.run
    ensure
      Google::Apis::RequestOptions.default.authorization = original_default_auth
    end

    def build_command(target_service, factory_method, auth)
      http_method = factory_method.to_s.include?("upload") ? :post : :get
      cmd = target_service.send(factory_method, http_method, "zoo/animals", authorization: auth)
      if cmd.respond_to?(:upload_source=)
        cmd.upload_source = StringIO.new(+"payload")
        cmd.upload_content_type = "text/plain"
      end
      cmd
    end

    context "with per-request options[:authorization] mismatch" do
      %i[
        make_simple_command
        make_download_command
        make_upload_command
        make_storage_upload_command
        make_storage_download_command
      ].each do |factory_method|
        it "raises UniverseDomainError and sends 0 HTTP requests for #{factory_method}" do
          stub_request(:any, %r{^https://www\.googleapis\.com/}).to_return(status: 200, body: "ok")

          cmd = build_command(service, factory_method, mismatched_auth)
          expect do
            service.send(:execute_or_queue_command, cmd)
          end.to raise_error(Google::Apis::UniverseDomainError)
          expect(a_request(:any, /.*/)).not_to have_been_made
        end
      end
    end

    context "with service.http" do
      before(:example) do
        stub_request(:get, "https://www.googleapis.com/zoo/animals").to_return(status: 200, body: "ok")
      end

      it "raises UniverseDomainError on service-level authorization mismatch with 0 requests" do
        service.authorization = mismatched_auth
        expect do
          service.http(:get, "https://www.googleapis.com/zoo/animals")
        end.to raise_error(Google::Apis::UniverseDomainError)
        expect(a_request(:any, /.*/)).not_to have_been_made
      end

      it "raises UniverseDomainError on per-request options[:authorization] mismatch with 0 requests" do
        expect do
          service.http(:get, "https://www.googleapis.com/zoo/animals", options: { authorization: mismatched_auth })
        end.to raise_error(Google::Apis::UniverseDomainError)
        expect(a_request(:any, /.*/)).not_to have_been_made
      end

      it "raises UniverseDomainError on download_dest path for both service-level and per-request mismatches" do
        service.authorization = mismatched_auth
        expect do
          service.http(:get, "https://www.googleapis.com/zoo/animals", download_dest: StringIO.new)
        end.to raise_error(Google::Apis::UniverseDomainError)

        service.authorization = nil
        expect do
          service.http(
            :get,
            "https://www.googleapis.com/zoo/animals",
            download_dest: StringIO.new,
            options: { authorization: mismatched_auth }
          )
        end.to raise_error(Google::Apis::UniverseDomainError)
        expect(a_request(:any, /.*/)).not_to have_been_made
      end
    end

    context "with service.batch" do
      before(:example) do
        stub_request(:post, "https://www.googleapis.com/batch")
          .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)
      end

      it "raises on outer batch authorization mismatch with 0 requests and clean thread state" do
        expect do |b|
          expect { service.batch(authorization: mismatched_auth, &b) }
            .to raise_error(Google::Apis::UniverseDomainError)
        end.not_to yield_control

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil

        expect do |b|
          service.batch do |s|
            cmd = s.send(:make_simple_command, :get, "zoo/animals", {})
            s.send(:execute_or_queue_command, cmd, &b)
          end
        end.to yield_with_args("Hello", nil)
      end

      it "raises on inner queued call per-request authorization mismatch with 0 requests" do
        expect do
          service.batch do |s|
            cmd = s.send(:make_simple_command, :get, "zoo/animals", authorization: mismatched_auth)
            s.send(:execute_or_queue_command, cmd)
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end

      it "raises when service.authorization is mutated mid-batch before execute" do
        expect do
          service.batch do |s|
            cmd = s.send(:make_simple_command, :get, "zoo/animals", {})
            s.send(:execute_or_queue_command, cmd)
            s.authorization = mismatched_auth
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end

      it "raises when outer batch has matching auth and inner inherited-options call sees mid-batch mutation" do
        expect do
          service.batch(authorization: matching_default_auth) do |s|
            cmd = s.send(:make_simple_command, :get, "zoo/animals", nil)
            s.send(:execute_or_queue_command, cmd)
            s.authorization = mismatched_auth
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end

      it "raises when service.universe_domain is changed mid-batch before execute" do
        service.authorization = matching_default_auth
        expect do
          service.batch do |s|
            cmd = s.send(:make_simple_command, :get, "zoo/animals", {})
            s.send(:execute_or_queue_command, cmd)
            s.universe_domain = "mydomain.com"
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end

      it "raises when both universe_domain and authorization are changed mid-batch before execute" do
        expect do
          service.batch do |s|
            cmd = s.send(:make_simple_command, :get, "zoo/animals", {})
            s.send(:execute_or_queue_command, cmd)
            s.universe_domain = "mydomain.com"
            s.authorization = matching_custom_auth
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end

      it "clears thread-local batch call tracking when invalid queued command is rescued" do
        expect do
          service.batch do |s|
            invalid_cmd = s.send(:make_download_command, :get, "zoo/animals", {})
            begin
              s.send(:execute_or_queue_command, invalid_cmd)
            rescue Google::Apis::ClientError
              # Expected rejection for media command inside batch.
            end
          end
        end.to raise_error(Google::Apis::BatchError)

        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil

        expect do |b|
          service.batch do |s|
            valid_cmd = s.send(:make_simple_command, :get, "zoo/animals", {})
            s.send(:execute_or_queue_command, valid_cmd, &b)
            invalid_cmd = s.send(:make_download_command, :get, "zoo/animals", {})
            begin
              s.send(:execute_or_queue_command, invalid_cmd)
            rescue Google::Apis::ClientError
              # Rejected invalid command must not stay in tracked calls.
            end
          end
        end.to yield_with_args("Hello", nil)

        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end
    end

    context "with service.batch_upload" do
      before(:example) do
        stub_request(:put, "https://www.googleapis.com/upload/")
          .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)
      end

      it "raises on outer batch_upload authorization mismatch with 0 requests and clean thread state" do
        expect do |b|
          expect { service.batch_upload(authorization: mismatched_auth, &b) }
            .to raise_error(Google::Apis::UniverseDomainError)
        end.not_to yield_control

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil

        expect do |b|
          service.batch_upload do |s|
            cmd = build_command(s, :make_upload_command, nil)
            s.send(:execute_or_queue_command, cmd, &b)
          end
        end.to yield_with_args("Hello", nil)
      end

      it "raises on inner queued upload per-request authorization mismatch with 0 requests" do
        expect do
          service.batch_upload do |s|
            cmd = build_command(s, :make_upload_command, mismatched_auth)
            s.send(:execute_or_queue_command, cmd)
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end

      it "raises when service.authorization is mutated mid-batch_upload before execute" do
        expect do
          service.batch_upload do |s|
            cmd = build_command(s, :make_upload_command, nil)
            s.send(:execute_or_queue_command, cmd)
            s.authorization = mismatched_auth
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end

      it "raises when both universe_domain and authorization are changed mid-batch_upload before execute" do
        expect do
          service.batch_upload do |s|
            cmd = build_command(s, :make_upload_command, nil)
            s.send(:execute_or_queue_command, cmd)
            s.universe_domain = "mydomain.com"
            s.authorization = matching_custom_auth
          end
        end.to raise_error(Google::Apis::UniverseDomainError)

        expect(a_request(:any, /.*/)).not_to have_been_made
        expect(Thread.current[:google_api_batch]).to be_nil
        expect(Thread.current[:google_api_batch_service]).to be_nil
      end
    end

    context "with matching or unannotated credentials" do
      {
        "matching default universe credentials" => {
          universe: nil, auth_key: :matching_default_auth, host: "www.googleapis.com"
        },
        "matching custom universe credentials" => {
          universe: "mydomain.com", auth_key: :matching_custom_auth, host: "www.mydomain.com"
        },
        "credentials without #universe_domain" => {
          universe: "mydomain.com", auth_key: :plain_token_auth, host: "www.mydomain.com"
        }
      }.each do |label, cfg|
        it "succeeds across per-request, http, batch, and batch_upload for #{label}" do
          target = cfg[:universe] ? service_ud : service
          target.universe_domain = cfg[:universe] if cfg[:universe]
          auth = send(cfg[:auth_key])
          host = cfg[:host]

          stub_request(:get, "https://#{host}/zoo/animals").to_return(status: 200, body: "ok")
          stub_request(:post, "https://#{host}/batch")
            .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)
          stub_request(:put, "https://#{host}/upload/")
            .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)

          cmd = target.send(:make_simple_command, :get, "zoo/animals", authorization: auth)
          expect(target.send(:execute_or_queue_command, cmd)).to eq("ok")

          expect(target.http(:get, "https://#{host}/zoo/animals", options: { authorization: auth })).to eq("ok")

          expect do |b|
            target.batch(authorization: auth) do |s|
              batch_cmd = s.send(:make_simple_command, :get, "zoo/animals", authorization: auth)
              s.send(:execute_or_queue_command, batch_cmd, &b)
            end
          end.to yield_with_args("Hello", nil)

          expect do |b|
            target.batch_upload(authorization: auth) do |s|
              upload_cmd = build_command(s, :make_upload_command, auth)
              s.send(:execute_or_queue_command, upload_cmd, &b)
            end
          end.to yield_with_args("Hello", nil)
        end
      end
    end

    context "when overriding mismatched default or service authorization per request" do
      def stub_all_command_endpoints
        stub_request(:get, "https://www.googleapis.com/zoo/animals").to_return(status: 200, body: "ok")
        stub_request(:get, "https://www.googleapis.com/zoo/animals?alt=media").to_return(status: 200, body: "ok")
        stub_request(:post, "https://www.googleapis.com/upload/zoo/animals")
          .to_return(headers: { "x-goog-upload-status" => "final" }, body: "ok")
        stub_request(:post, "https://www.googleapis.com/upload/zoo/animals?uploadType=resumable")
          .to_return(headers: { "Location" => "https://www.googleapis.com/upload/session-1" }, body: "ok")
        stub_request(:put, "https://www.googleapis.com/upload/session-1").to_return(status: 200, body: "ok")
        stub_request(:post, "https://www.googleapis.com/batch")
          .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)
      end

      {
        "mismatched service.authorization" => false,
        "mismatched RequestOptions.default.authorization" => true
      }.each do |label, use_default_auth|
        it "succeeds across all 5 command factories, http, and batch when overriding #{label}" do
          stub_all_command_endpoints

          if use_default_auth
            Google::Apis::RequestOptions.default.authorization = mismatched_auth
            target = Google::Apis::Core::BaseService.new(
              "https://www.googleapis.com/", "", client_version: client_version
            )
          else
            target = service
            target.authorization = mismatched_auth
          end

          %i[
            make_simple_command
            make_download_command
            make_upload_command
            make_storage_upload_command
            make_storage_download_command
          ].each do |factory_method|
            cmd = build_command(target, factory_method, matching_default_auth)
            expect(target.send(:execute_or_queue_command, cmd)).not_to be_nil
          end

          response = target.http(
            :get, "https://www.googleapis.com/zoo/animals", options: { authorization: matching_default_auth }
          )
          expect(response).to eq("ok")

          expect do |b|
            target.batch(authorization: matching_default_auth) do |s|
              batch_cmd = s.send(:make_simple_command, :get, "zoo/animals", authorization: matching_default_auth)
              s.send(:execute_or_queue_command, batch_cmd, &b)
            end
          end.to yield_with_args("Hello", nil)
        end
      end
    end

    context "with disable_universe_domain_check" do
      def build_disabled_check_auth
        Class.new do
          def disable_universe_domain_check
            true
          end

          def universe_domain
            raise "universe_domain must not be called when check is disabled"
          end

          def apply!(headers)
            headers["Authorization"] = "Bearer gce-token"
          end
        end.new
      end

      [nil, "mydomain.com"].each do |custom_universe|
        label = custom_universe || "googleapis.com"

        it "skips universe_domain lookup across per-request, http, batch, and batch_upload on #{label}" do
          target = custom_universe ? service_ud : service
          target.universe_domain = custom_universe if custom_universe
          host = custom_universe ? "www.mydomain.com" : "www.googleapis.com"
          auth = build_disabled_check_auth

          stub_request(:get, "https://#{host}/zoo/animals").to_return(status: 200, body: "ok")
          stub_request(:post, "https://#{host}/batch")
            .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)
          stub_request(:put, "https://#{host}/upload/")
            .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)

          cmd = target.send(:make_simple_command, :get, "zoo/animals", authorization: auth)
          expect(target.send(:execute_or_queue_command, cmd)).to eq("ok")

          expect(target.http(:get, "https://#{host}/zoo/animals", options: { authorization: auth })).to eq("ok")

          expect do |b|
            target.batch(authorization: auth) do |s|
              batch_cmd = s.send(:make_simple_command, :get, "zoo/animals", authorization: auth)
              s.send(:execute_or_queue_command, batch_cmd, &b)
            end
          end.to yield_with_args("Hello", nil)

          expect do |b|
            target.batch_upload(authorization: auth) do |s|
              upload_cmd = build_command(s, :make_upload_command, auth)
              s.send(:execute_or_queue_command, upload_cmd, &b)
            end
          end.to yield_with_args("Hello", nil)
        end
      end

      [false, nil].each do |flag|
        it "enforces mismatch and allows match when disable_universe_domain_check is #{flag.inspect}" do
          mismatched = OpenStruct.new(universe_domain: "other.example.com", disable_universe_domain_check: flag)
          matching = OpenStruct.new(universe_domain: "googleapis.com", disable_universe_domain_check: flag)

          stub_request(:get, "https://www.googleapis.com/zoo/animals").to_return(status: 200, body: "ok")
          stub_request(:post, "https://www.googleapis.com/batch")
            .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)
          stub_request(:put, "https://www.googleapis.com/upload/")
            .to_return(headers: { "Content-Type" => "multipart/mixed; boundary=batch123" }, body: batch_response_body)

          cmd = service.send(:make_simple_command, :get, "zoo/animals", authorization: mismatched)
          expect do
            service.send(:execute_or_queue_command, cmd)
          end.to raise_error(Google::Apis::UniverseDomainError)

          expect do
            service.http(:get, "https://www.googleapis.com/zoo/animals", options: { authorization: mismatched })
          end.to raise_error(Google::Apis::UniverseDomainError)

          expect do |b|
            expect { service.batch(authorization: mismatched, &b) }
              .to raise_error(Google::Apis::UniverseDomainError)
          end.not_to yield_control
          expect(Thread.current[:google_api_batch]).to be_nil
          expect(Thread.current[:google_api_batch_service]).to be_nil

          expect do
            service.batch do |s|
              batch_cmd = s.send(:make_simple_command, :get, "zoo/animals", authorization: mismatched)
              s.send(:execute_or_queue_command, batch_cmd)
            end
          end.to raise_error(Google::Apis::UniverseDomainError)
          expect(Thread.current[:google_api_batch]).to be_nil
          expect(Thread.current[:google_api_batch_service]).to be_nil

          expect do |b|
            expect { service.batch_upload(authorization: mismatched, &b) }
              .to raise_error(Google::Apis::UniverseDomainError)
          end.not_to yield_control
          expect(Thread.current[:google_api_batch]).to be_nil
          expect(Thread.current[:google_api_batch_service]).to be_nil

          expect do
            service.batch_upload do |s|
              upload_cmd = build_command(s, :make_upload_command, mismatched)
              s.send(:execute_or_queue_command, upload_cmd)
            end
          end.to raise_error(Google::Apis::UniverseDomainError)
          expect(Thread.current[:google_api_batch]).to be_nil
          expect(Thread.current[:google_api_batch_service]).to be_nil
          expect(a_request(:any, /.*/)).not_to have_been_made

          ok_cmd = service.send(:make_simple_command, :get, "zoo/animals", authorization: matching)
          expect(service.send(:execute_or_queue_command, ok_cmd)).to eq("ok")
          expect(service.http(:get, "https://www.googleapis.com/zoo/animals", options: { authorization: matching }))
            .to eq("ok")

          expect do |b|
            service.batch(authorization: matching) do |s|
              batch_cmd = s.send(:make_simple_command, :get, "zoo/animals", authorization: matching)
              s.send(:execute_or_queue_command, batch_cmd, &b)
            end
          end.to yield_with_args("Hello", nil)

          expect do |b|
            service.batch_upload(authorization: matching) do |s|
              upload_cmd = build_command(s, :make_upload_command, matching)
              s.send(:execute_or_queue_command, upload_cmd, &b)
            end
          end.to yield_with_args("Hello", nil)
        end
      end
    end
  end

  describe 'redirect handling' do
    let(:origin_a) { 'https://www.googleapis.com' }
    let(:origin_b) { 'https://other.example.com' }

    it 'excludes FollowRedirectsMiddleware from the default Faraday middleware stack' do
      handlers = service.client.builder.handlers
      expect(handlers).not_to include(Google::Apis::Core::FollowRedirectsMiddleware)
    end

    [301, 302, 303, 307, 308].each do |status_code|
      it sprintf('refuses cross-origin HTTP %d by default without retrying or contacting origin B', status_code) do
        stub_request(:get, "#{origin_a}/items")
          .to_return(
            status: [status_code, 'Redirect'],
            headers: { 'Location' => "#{origin_b}/target" },
            body: '<html>moved</html>'
          )
        stub_request(:get, "#{origin_b}/target").to_return(body: 'target')

        cmd = service.send(:make_simple_command, :get, 'items', nil)
        cmd.options.authorization = 'token-123'
        cmd.options.retries = 2
        cmd.header['X-Goog-Api-Key'] = 'key-123'
        cmd.header['x-goog-encryption-key'] = 'enc-123'

        err = nil
        begin
          service.send(:execute_or_queue_command, cmd)
        rescue Google::Apis::RedirectError => e
          err = e
        end

        expect(err).to be_a(Google::Apis::RedirectError)
        expect(err.message).to eq(sprintf('Unexpected redirect (HTTP %d)', status_code))
        expect(err.message).not_to include('other.example.com')
        expect(err.message).not_to include('<html>')
        expect(a_request(:get, "#{origin_a}/items")
          .with(headers: {
                  'Authorization' => 'Bearer token-123',
                  'X-Goog-Api-Key' => 'key-123',
                  'X-Goog-Encryption-Key' => 'enc-123'
                })).to have_been_made.once
        expect(a_request(:get, "#{origin_b}/target")).not_to have_been_made
      end

      it sprintf('refuses relative Location on HTTP %d by default without retrying', status_code) do
        stub_request(:get, "#{origin_a}/items")
          .to_return(
            status: [status_code, 'Redirect'],
            headers: { 'Location' => '/moved' },
            body: 'moved'
          )
        stub_request(:get, "#{origin_a}/moved").to_return(body: 'moved target')

        cmd = service.send(:make_simple_command, :get, 'items', nil)
        cmd.options.retries = 2

        expect { service.send(:execute_or_queue_command, cmd) }
          .to raise_error(Google::Apis::RedirectError, sprintf('Unexpected redirect (HTTP %d)', status_code))
        expect(a_request(:get, "#{origin_a}/items")).to have_been_made.once
        expect(a_request(:get, "#{origin_a}/moved")).not_to have_been_made
      end
    end

    it 'refuses HTTP 302 in BaseService#http by default without contacting origin B' do
      stub_request(:get, "#{origin_a}/export")
        .to_return(
          status: [302, 'Found'],
          headers: { 'Location' => "#{origin_b}/target" },
          body: 'redirect'
        )
      stub_request(:get, "#{origin_b}/target").to_return(body: 'target')

      service.authorization = 'token-123'
      service.request_options.retries = 2

      expect { service.http(:get, "#{origin_a}/export") }
        .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 302)')
      expect(a_request(:get, "#{origin_a}/export")).to have_been_made.once
      expect(a_request(:get, "#{origin_b}/target")).not_to have_been_made
    end

    it 'follows 302 while refusing 308 when FollowRedirectsMiddleware is explicitly enabled' do
      stub_request(:get, "#{origin_a}/items")
        .to_return(status: [302, 'Found'], headers: { 'Location' => "#{origin_a}/target" }, body: 'redirect')
      stub_request(:get, "#{origin_a}/target").to_return(body: 'followed-ok')
      stub_request(:get, "#{origin_a}/permanent")
        .to_return(status: [308, 'Permanent Redirect'], headers: { 'Location' => "#{origin_a}/other" }, body: 'perm')
      stub_request(:get, "#{origin_a}/other").to_return(body: 'unused')

      service.client.response :follow_redirects_google_apis_core, limit: 5

      ok_cmd = service.send(:make_simple_command, :get, 'items', nil)
      expect(service.send(:execute_or_queue_command, ok_cmd)).to eq('followed-ok')
      expect(a_request(:get, "#{origin_a}/items")).to have_been_made.once
      expect(a_request(:get, "#{origin_a}/target")).to have_been_made.once

      perm_cmd = service.send(:make_simple_command, :get, 'permanent', nil)
      expect { service.send(:execute_or_queue_command, perm_cmd) }
        .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 308)')
      expect(a_request(:get, "#{origin_a}/permanent")).to have_been_made.once
      expect(a_request(:get, "#{origin_a}/other")).not_to have_been_made
    end
  end
end
