# Copyright 2020 Google LLC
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

module Google
  module Apis
    # General options for API requests
    ClientOptions = Struct.new(
      :application_name,
      :application_version,
      :proxy_url,
      :open_timeout_sec,
      :read_timeout_sec,
      :send_timeout_sec,
      :log_http_requests,
      :transparent_gzip_decompression,
      :adapter)

    RequestOptions = Struct.new(
      :authorization,
      :retries,
      :max_elapsed_time,
      :base_interval,
      :max_interval,
      :multiplier,
      :header,
      :normalize_unicode,
      :skip_serialization,
      :skip_deserialization,
      :api_format_version,
      :use_opencensus,
      :quota_project,
      :query,
      :add_invocation_id_header,
      :upload_chunk_size,
      :upload_multipart_threshold
    )

    # General client options
    class ClientOptions
      # @!attribute [rw] application_name
      #   @return [String] Name of the application, for identification in the User-Agent header
      # @!attribute [rw] application_version
      #   @return [String] Version of the application, for identification in the User-Agent header
      # @!attribute [rw] adapter
      #   @return [Symbol, Class, nil] The Faraday adapter for HTTP connections, either a registered
      #     adapter name ([Faraday adapters](https://lostisland.github.io/faraday/#/adapters/index?id=adapters),
      #     for example `:net_http_persistent`) or an adapter class. If `nil` (the
      #     default), Faraday uses `Faraday.default_adapter`, which is `:net_http` unless changed.
      #
      #     Only the default `:net_http` adapter is tested with google-apis-core. Any other adapter
      #     is used at your own risk. It must:
      #
      #     * support response streaming with `on_data`, which media downloads require;
      #     * honor the `open_timeout_sec`, `read_timeout_sec`, `send_timeout_sec` and `proxy_url`
      #       settings;
      #     * raise `Faraday::Error` subclasses for network failures, so that requests are retried;
      #     * be safe to use from several threads at once, because each service shares a single
      #       connection.
      #
      #     If the adapter keeps connections open, don't reuse them across `fork`. Create services
      #     in each process after forking.
      #
      #     Load the adapter (for example `require "faraday/net_http_persistent"`) before the
      #     connection is created. An unregistered name raises `Faraday::Error` at that point.
      #     A service creates its connection once, on first use, so set this option before then.
      #     Each service copies `ClientOptions.default` when it's created, so changing the default
      #     only affects services created afterwards.
      # @!attribute [rw] proxy_url
      #   @return [String] URL of a proxy server
      # @!attribute [rw] log_http_requests
      #   @return [Boolean] True if raw HTTP requests should be logged
      # @!attribute [rw] open_timeout_sec
      #   @return [Integer] How long, in seconds, before failed connections time out
      # @!attribute [rw] send_timeout_sec
      #   @return [Integer] How long, in seconds, before sending data times out
      # @!attribute [rw] read_timeout_sec
      #   @return [Integer] How long, in seconds, before receiving data times out
      # @!attribute [rw] transparent_gzip_decompression
      #   @return [Boolean] DEPRECATED. Gzip decompression is now always on.
      # Get the default options
      # @return [Google::Apis::ClientOptions]
      def self.default
        @options ||= ClientOptions.new
      end
    end

    # Request options
    class RequestOptions
      # @!attribute [rw] authorization
      #   @return [Signet::OAuth2::Client, #apply(Hash)] OAuth2 credentials.
      # @!attribute [rw] retries
      #   @return [Integer] Number of times to retry requests on server error.
      # @!attribute [rw] max_elapsed_time
      #   @return [Integer] Total time in seconds that requests are allowed to keep being retried.
      # @!attribute [rw] base_interval
      #   @return [Float] The initial interval in seconds between tries.
      # @!attribute [rw] max_interval
      #   @return [Integer] The maximum interval in seconds that any individual retry can reach.
      # @!attribute [rw] multiplier
      #   @return [Numeric] Each successive interval grows by this factor. A multipler of 1.5 means the next interval
      #              will be 1.5x the current interval.
      # @!attribute [rw] header
      #   @return [Hash<String,String>] Additional HTTP headers to include in requests.
      # @!attribute [rw] normalize_unicode
      #   @return [Boolean] True if unicode strings should be normalized in path parameters.
      # @!attribute [rw] skip_serialization
      #   @return [Boolean] True if body object should be treated as raw text instead of an object.
      # @!attribute [rw] skip_deserialization
      #   @return [Boolean] True if response should be returned in raw form instead of deserialized.
      # @!attribute [rw] api_format_version
      #   @return [Integer] Version of the error format to request/expect.
      # @!attribute [rw] use_opencensus
      #   @return [Boolean] Whether OpenCensus spans should be generated for requests. Default is true.
      # @!attribute [rw] quota_project
      #   @return [String] Project ID to charge quota, or `nil` to default to the credentials-specified project.
      # @!attribute [rw] query
      #   @return [Hash<String,String>] Additional HTTP URL query parameters to include in requests.
      # @!attribute [rw] add_invocation_id_header
      #   @return [Boolean] True if the header gccl-invocation-id need to be set
      # @!attribute [rw] upload_chunk_size
      #   @return [Integer] The chunk size of storage upload. The default value is 100 MB.
      # @!attribute [rw] upload_multipart_threshold
      #   @return [Integer] Maximum payload size in bytes for single-shot multipart storage uploads.
      #     Uploads larger than this threshold (or larger than a positive `upload_chunk_size`, or with
      #     unknown size) use the resumable upload protocol. The default value is 0 (disabled, always
      #     using resumable uploads); set to a positive byte count (e.g., `5 * 1024 * 1024` for 5 MiB)
      #     to enable single-shot multipart uploads for small payloads.

      # Get the default options
      # @return [Google::Apis::RequestOptions]
      def self.default
        @options ||= RequestOptions.new
      end

      def merge(options)
        return self if options.nil?

        new_options = dup
        members.each do |opt|
          opt = opt.to_sym
          new_options[opt] = options[opt] unless options[opt].nil?
        end
        new_options
      end
    end

    ClientOptions.default.log_http_requests = false
    ClientOptions.default.application_name = 'unknown'
    ClientOptions.default.application_version = '0.0.0'
    ClientOptions.default.transparent_gzip_decompression = true
    RequestOptions.default.retries = 0
    RequestOptions.default.max_elapsed_time = 900
    RequestOptions.default.base_interval = 1
    RequestOptions.default.max_interval = 60
    RequestOptions.default.multiplier = 2
    RequestOptions.default.normalize_unicode = false
    RequestOptions.default.skip_serialization = false
    RequestOptions.default.skip_deserialization = false
    RequestOptions.default.api_format_version = nil
    RequestOptions.default.use_opencensus = true
    RequestOptions.default.quota_project = nil
    RequestOptions.default.add_invocation_id_header = false
    RequestOptions.default.upload_chunk_size = 100 * 1024 * 1024 # 100 MB
    RequestOptions.default.upload_multipart_threshold = 0
  end
end
