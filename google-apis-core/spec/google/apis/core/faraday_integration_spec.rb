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
require 'google/apis/core/faraday_integration'

RSpec.describe Google::Apis::Core::FollowRedirectsMiddleware do
  let(:auth_and_encryption_headers) do
    {
      'Authorization' => 'Bearer tok-123',
      'Proxy-Authorization' => 'Basic proxy-creds',
      'Cookie' => 'session=abc',
      'X-Goog-Api-Key' => 'api-key-123',
      'X-Goog-Iam-Authorization-Token' => 'iam-tok-123',
      'X-Goog-Iam-Authority-Selector' => 'iam-sel-123',
      'x-goog-encryption-algorithm' => 'AES256',
      'x-goog-encryption-key' => 'base64-key',
      'x-goog-encryption-key-sha256' => 'base64-sha',
      'x-goog-copy-source-encryption-algorithm' => 'AES256',
      'x-goog-copy-source-encryption-key' => 'src-base64-key',
      'x-goog-copy-source-encryption-key-sha256' => 'src-base64-sha'
    }
  end

  let(:non_credential_headers) do
    {
      'X-Custom-Header' => 'custom-val',
      'x-goog-user-project' => 'my-project-123'
    }
  end

  let(:all_headers) { auth_and_encryption_headers.merge(non_credential_headers) }

  def build_connection(options = {}, &stubs_block)
    Faraday.new do |faraday|
      faraday.response :follow_redirects_google_apis_core, { limit: 5 }.merge(options)
      faraday.adapter :test, &stubs_block
    end
  end

  describe 'scheme restrictions' do
    context 'when originating from https://' do
      [
        'http://www.googleapis.com/moved',
        'HTTP://www.googleapis.com/moved',
        'ftp://other.example.com/x',
        'ws://other.example.com/x',
        'gopher://other.example.com/x',
        'file:///path/to/resource',
        'https:foo',
        'https:///other.example.com/x',
        'https://:8080/x',
        '',
        '   ',
        'http://[::1',
        '://invalid',
        "\xFF\xFE".dup.force_encoding('UTF-8'),
        "https://other.example.com/\xFF\xFE".dup.force_encoding('UTF-8')
      ].each do |location|
        it "does not follow redirect to #{location.inspect}" do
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

          response = conn.get('https://www.googleapis.com/start', nil, all_headers)
          expect(response.status).to eq(302)
          expect(follow_up_requests).to eq(0)
        end
      end
    end

    context 'when originating from http://' do
      it 'follows http:// -> http:// same-origin redirect and preserves all headers' do
        captured_headers = nil
        conn = build_connection do |stub|
          stub.get('http://localhost:4443/start') do
            [302, { 'Location' => 'http://localhost:4443/moved' }, '']
          end
          stub.get('http://localhost:4443/moved') do |env|
            captured_headers = env.request_headers.dup
            [200, {}, 'ok']
          end
        end

        response = conn.get('http://localhost:4443/start', nil, all_headers)
        expect(response.status).to eq(200)
        expect(response.body).to eq('ok')
        all_headers.each do |name, value|
          expect(captured_headers[name]).to eq(value)
        end
      end

      it 'follows http:// -> https:// redirect and strips cross-origin auth and encryption headers' do
        captured_headers = nil
        conn = build_connection do |stub|
          stub.get('http://localhost:4443/start') do
            [302, { 'Location' => 'https://localhost:4443/moved' }, '']
          end
          stub.get('https://localhost:4443/moved') do |env|
            captured_headers = env.request_headers.dup
            [200, {}, 'ok']
          end
        end

        response = conn.get('http://localhost:4443/start', nil, all_headers)
        expect(response.status).to eq(200)
        auth_and_encryption_headers.each_key do |name|
          expect(captured_headers.key?(name)).to be false
          expect(captured_headers[name]).to be_nil
        end
        non_credential_headers.each do |name, value|
          expect(captured_headers[name]).to eq(value)
        end
      end

      ['ftp://other.example.com/x', 'http:foo'].each do |location|
        it "does not follow http:// redirect to #{location.inspect}" do
          follow_up_requests = 0
          conn = build_connection do |stub|
            stub.get('http://localhost:4443/start') do
              [302, { 'Location' => location }, '']
            end
            stub.get(/.*/) do
              follow_up_requests += 1
              [200, {}, 'should not reach']
            end
          end

          response = conn.get('http://localhost:4443/start', nil, all_headers)
          expect(response.status).to eq(302)
          expect(follow_up_requests).to eq(0)
        end
      end
    end
  end

  describe 'cross-origin header stripping' do
    {
      'absolute cross-origin URL' => [
        'https://other.example.com/moved',
        'https://other.example.com/moved'
      ],
      'protocol-relative URL' => [
        '//other.example.com/moved',
        'https://other.example.com/moved'
      ],
      'different port on same host' => [
        'https://www.googleapis.com:8443/moved',
        'https://www.googleapis.com:8443/moved'
      ]
    }.each do |label, (location, target_url)|
      it "strips all credential and encryption headers on #{label} while preserving non-credential headers" do
        captured_headers = nil
        conn = build_connection do |stub|
          stub.get('https://www.googleapis.com/start') do
            [302, { 'Location' => location }, '']
          end
          stub.get(target_url) do |env|
            captured_headers = env.request_headers.dup
            [200, {}, 'ok']
          end
        end

        response = conn.get('https://www.googleapis.com/start', nil, all_headers)
        expect(response.status).to eq(200)
        auth_and_encryption_headers.each_key do |name|
          expect(captured_headers.key?(name)).to be(false), "Expected key #{name} to be deleted on #{label}"
          expect(captured_headers.key?(name.downcase)).to be(false)
          expect(captured_headers[name]).to be_nil
        end
        non_credential_headers.each do |name, value|
          expect(captured_headers[name]).to eq(value)
        end
      end
    end

    it 'strips auth and encryption headers case-insensitively' do
      mixed_case_headers = {
        'aUtHoRiZaTiOn' => 'Bearer tok-123',
        'PROXY-AUTHORIZATION' => 'Basic proxy-creds',
        'cookie' => 'session=abc',
        'x-goog-api-key' => 'api-key-123',
        'X-GOOG-IAM-AUTHORIZATION-TOKEN' => 'iam-tok',
        'x-goog-iam-authority-selector' => 'iam-sel',
        'X-GOOG-ENCRYPTION-ALGORITHM' => 'AES256',
        'X-Goog-Encryption-Key' => 'base64-key',
        'X-GOOG-ENCRYPTION-KEY-SHA256' => 'base64-sha',
        'X-GOOG-COPY-SOURCE-ENCRYPTION-ALGORITHM' => 'AES256',
        'X-Goog-Copy-Source-Encryption-Key' => 'src-key',
        'X-GOOG-COPY-SOURCE-ENCRYPTION-KEY-SHA256' => 'src-sha'
      }
      captured_headers = nil
      conn = build_connection do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://other.example.com/moved' }, '']
        end
        stub.get('https://other.example.com/moved') do |env|
          captured_headers = env.request_headers.dup
          [200, {}, 'ok']
        end
      end

      response = conn.get('https://www.googleapis.com/start', nil, mixed_case_headers.merge(non_credential_headers))
      expect(response.status).to eq(200)
      mixed_case_headers.each_key do |name|
        expect(captured_headers.key?(name)).to be(false), "Expected #{name} to be deleted"
        expect(captured_headers[name]).to be_nil
      end
      non_credential_headers.each do |name, value|
        expect(captured_headers[name]).to eq(value)
      end
    end

    it 'keeps stripped headers absent across multi-hop A -> B -> A redirects' do
      hop_b_headers = nil
      hop_a_headers = nil
      conn = build_connection do |stub|
        stub.get('https://www.googleapis.com/start') do
          [302, { 'Location' => 'https://other.example.com/bounce' }, '']
        end
        stub.get('https://other.example.com/bounce') do |env|
          hop_b_headers = env.request_headers.dup
          [302, { 'Location' => 'https://www.googleapis.com/final' }, '']
        end
        stub.get('https://www.googleapis.com/final') do |env|
          hop_a_headers = env.request_headers.dup
          [200, {}, 'done']
        end
      end

      response = conn.get('https://www.googleapis.com/start', nil, all_headers)
      expect(response.status).to eq(200)
      expect(response.body).to eq('done')

      [hop_b_headers, hop_a_headers].each do |headers|
        auth_and_encryption_headers.each_key do |name|
          expect(headers.key?(name)).to be false
          expect(headers[name]).to be_nil
        end
        non_credential_headers.each do |name, value|
          expect(headers[name]).to eq(value)
        end
      end
    end
  end

  describe 'same-origin header preservation' do
    {
      'relative path with leading slash' => ['/moved', 'https://www.googleapis.com/moved'],
      'relative path without leading slash' => ['moved/path', 'https://www.googleapis.com/zoo/moved/path'],
      'explicit default port 443' => ['https://www.googleapis.com:443/moved', 'https://www.googleapis.com/moved'],
      'mixed-case host' => ['https://WWW.GOOGLEAPIS.COM/moved', 'https://WWW.GOOGLEAPIS.COM/moved']
    }.each do |label, (location, target_url)|
      it "preserves all headers on #{label} redirect" do
        captured_headers = nil
        conn = build_connection do |stub|
          stub.get('https://www.googleapis.com/zoo/start') do
            [302, { 'Location' => location }, '']
          end
          stub.get(target_url) do |env|
            captured_headers = env.request_headers.dup
            [200, {}, 'ok']
          end
        end

        response = conn.get('https://www.googleapis.com/zoo/start', nil, all_headers)
        expect(response.status).to eq(200)
        all_headers.each do |name, value|
          expect(captured_headers[name]).to eq(value), "Expected #{name} to be preserved on #{label}"
        end
      end
    end
  end

  describe 'callback chaining and old_env immutability' do
    {
      'absolute cross-origin redirect' => 'https://other.example.com/moved',
      'protocol-relative cross-origin redirect' => '//other.example.com/moved'
    }.each do |label, location|
      it "invokes caller callback with stripped new_env and unmodified old_env on #{label}" do
        seen_old_headers = nil
        seen_new_headers = nil
        caller_callback = proc do |old_env, new_env|
          seen_old_headers = old_env[:request_headers].dup
          seen_new_headers = new_env[:request_headers].dup
        end

        conn = build_connection(callback: caller_callback) do |stub|
          stub.get('https://www.googleapis.com/start') do
            [302, { 'Location' => location }, '']
          end
          stub.get('https://other.example.com/moved') do
            [200, {}, 'ok']
          end
        end

        response = conn.get('https://www.googleapis.com/start', nil, all_headers)
        expect(response.status).to eq(200)

        all_headers.each do |name, value|
          expect(seen_old_headers[name]).to eq(value)
        end
        auth_and_encryption_headers.each_key do |name|
          expect(seen_new_headers.key?(name)).to be false
          expect(seen_new_headers[name]).to be_nil
        end
        non_credential_headers.each do |name, value|
          expect(seen_new_headers[name]).to eq(value)
        end
      end
    end
  end

  describe 'HTTP 308 handling' do
    it 'does not follow 308 redirects' do
      follow_up_requests = 0
      conn = build_connection do |stub|
        stub.put('https://www.googleapis.com/upload') do
          [308, { 'Location' => 'https://www.googleapis.com/other', 'Range' => 'bytes=0-99' }, '']
        end
        stub.get(/.*/) do
          follow_up_requests += 1
          [200, {}, 'should not reach']
        end
      end

      response = conn.put('https://www.googleapis.com/upload')
      expect(response.status).to eq(308)
      expect(follow_up_requests).to eq(0)
    end
  end
end
