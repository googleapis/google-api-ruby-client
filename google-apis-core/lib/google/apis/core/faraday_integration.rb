# Copyright 2025 Google LLC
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

require "faraday"
require "faraday/follow_redirects"

module Google
  module Apis
    module Core
      # Customized version of the FollowRedirects middleware that does not
      # trigger on 308 (HttpCommand handles 308 for resumable uploads),
      # restricts redirect schemes, and strips authorization and encryption
      # headers on cross-origin redirects.
      class FollowRedirectsMiddleware < Faraday::FollowRedirects::Middleware
        # @private
        CROSS_ORIGIN_STRIPPED_HEADERS = %w[
          authorization
          proxy-authorization
          cookie
          x-goog-api-key
          x-goog-iam-authorization-token
          x-goog-iam-authority-selector
        ].freeze

        # @private
        CROSS_ORIGIN_STRIPPED_HEADER_PREFIXES = %w[
          x-goog-encryption-
          x-goog-copy-source-encryption-
        ].freeze

        def initialize(app, options = {})
          options ||= {}
          caller_callback = options[:callback]
          callback = proc do |old_env, new_env|
            strip_cross_origin_headers(old_env, new_env)
            caller_callback&.call(old_env, new_env)
          end
          super(app, options.merge(callback: callback, clear_authorization_header: false))
        end

        def follow_redirect?(env, response)
          super && response.status != 308 && allowed_redirect_scheme?(env, response)
        end

        private

        def allowed_redirect_scheme?(env, response)
          return false unless env[:url]

          location = response['location']
          return false if location.nil?

          location_str = location.to_s
          return false if !location_str.valid_encoding? || location_str.strip.empty?

          target = env[:url] + safe_escape(location_str)
          return false if target.host.nil? || target.host.empty?

          target_scheme = target.scheme&.downcase
          return false unless %w[http https].include?(target_scheme)
          return target_scheme == 'https' if env[:url].scheme&.downcase == 'https'

          true
        rescue URI::Error, ArgumentError, EncodingError
          false
        end

        def strip_cross_origin_headers(old_env, new_env)
          return if same_origin?(old_env[:url], new_env[:url])
          return unless new_env[:request_headers]

          # Dup headers so old_env[:request_headers] seen by caller_callback stays intact
          # while subsequent hops inherit the stripped headers.
          headers = new_env[:request_headers].dup
          headers.keys.each { |name| headers.delete(name) if stripped_header?(name) }
          new_env[:request_headers] = headers
        end

        def stripped_header?(name)
          downcased = name.to_s.downcase
          CROSS_ORIGIN_STRIPPED_HEADERS.include?(downcased) ||
            CROSS_ORIGIN_STRIPPED_HEADER_PREFIXES.any? { |prefix| downcased.start_with?(prefix) }
        end

        def same_origin?(from, to)
          return false unless from && to

          [from.scheme&.downcase, from.host&.downcase, from.port] ==
            [to.scheme&.downcase, to.host&.downcase, to.port]
        end
      end

      Faraday::Response.register_middleware(follow_redirects_google_apis_core: FollowRedirectsMiddleware)

      # Customized subclass of Faraday::Response with additional capabilities
      # needed by older versions of some downstream dependencies.
      class Response < Faraday::Response
        # Compatibility alias.
        # Earlier versions based on the old `httpclient` gem used `HTTP::Message`,
        # which defined the `header` field that some clients, notably
        # google-cloud-storage, depend on.
        # Faraday's `headers` isn't an exact replacement because its values are
        # single strings whereas `HTTP::Message` values are arrays, but
        # google-cloud-storage already passes the result through `Array()` so this
        # should work sufficiently.
        alias header headers
      end
    end
  end
end
