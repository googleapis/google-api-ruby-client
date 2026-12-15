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

require 'addressable/uri'
require "faraday"
require "faraday/follow_redirects"
require 'uri'

module Google
  module Apis
    module Core
      # Redirect-following middleware that validates target URLs, enforces
      # RFC 9110 method and body rules, skips 308 (used by Cloud Storage
      # resumable uploads), and restricts cross-origin redirects unless
      # `allow_cross_origin: true` is passed. Cross-origin hops forward only
      # `Accept`, `Accept-Encoding`, `Accept-Language`, `Range`, and
      # `User-Agent`.
      #
      # @example Allowing cross-origin bodyless GET/HEAD redirects
      #   faraday.response :follow_redirects_google_apis_core,
      #                    limit: 5, allow_cross_origin: true
      class FollowRedirectsMiddleware < Faraday::Middleware
        # Default middleware options.
        DEFAULT_OPTIONS = {
          limit: 3,
          callback: nil,
          allow_cross_origin: false
        }.freeze

        SUPPORTED_OPTIONS = DEFAULT_OPTIONS.keys.freeze
        private_constant :SUPPORTED_OPTIONS

        ALLOWED_METHODS = %i[head options get post put patch delete].freeze
        private_constant :ALLOWED_METHODS

        REDIRECT_CODES = [301, 302, 303, 307].freeze
        private_constant :REDIRECT_CODES

        ENV_TO_CLEAR = %i[status response response_headers response_body reason_phrase].freeze
        private_constant :ENV_TO_CLEAR

        URI_UNSAFE = %r{[^\-_.!~*'()a-zA-Z\d;/?:@&=+$,\[\]%]}.freeze
        private_constant :URI_UNSAFE

        ALLOWED_SCHEMES = %w[http https].freeze
        private_constant :ALLOWED_SCHEMES

        INVALID_LOCATION_PATTERN = /\A[[:space:]]|[[:space:]]\z|[[:cntrl:]]/.freeze
        private_constant :INVALID_LOCATION_PATTERN

        CROSS_ORIGIN_ALLOWED_METHODS = %i[get head].freeze
        private_constant :CROSS_ORIGIN_ALLOWED_METHODS

        LEGACY_REDIRECT_ALLOWED_METHODS = %i[get head post].freeze
        private_constant :LEGACY_REDIRECT_ALLOWED_METHODS

        ENTITY_FRAMING_HEADERS = %w[
          content-length
          content-type
          transfer-encoding
          x-http-method-override
        ].freeze
        private_constant :ENTITY_FRAMING_HEADERS

        CONDITIONAL_HEADERS = %w[
          if-match
          if-none-match
          if-modified-since
          if-unmodified-since
          if-range
        ].freeze
        private_constant :CONDITIONAL_HEADERS

        CROSS_ORIGIN_ALLOWED_HEADERS = %w[
          accept
          accept-encoding
          accept-language
          range
          user-agent
        ].freeze
        private_constant :CROSS_ORIGIN_ALLOWED_HEADERS

        # Initialize the redirect middleware.
        #
        # @param [#call, nil] app Next middleware in the Faraday stack.
        # @param [Hash] options Middleware options.
        # @option options [Integer] :limit (3) Maximum number of redirects to follow.
        # @option options [#call, nil] :callback (nil) Optional callback invoked with
        #   `(response_env, new_request_env)` before each redirect request.
        # @option options [Boolean] :allow_cross_origin (false) Whether to follow
        #   cross-origin bodyless `GET` and `HEAD` redirects.
        # @raise [ArgumentError] if `options` is invalid, contains unsupported keys,
        #   or `:limit` is not an `Integer`.
        def initialize(app = nil, options = {})
          options = {} if options.nil?
          raise ArgumentError, 'options must be a Hash' unless options.is_a?(Hash)

          unknown = options.keys - SUPPORTED_OPTIONS
          unless unknown.empty?
            raise ArgumentError, sprintf('Unsupported option(s): %s', unknown.map(&:inspect).join(', '))
          end
          raise ArgumentError, 'limit must be an Integer' if options.key?(:limit) && !options[:limit].is_a?(Integer)

          super(app, DEFAULT_OPTIONS.merge(options))
        end

        # Execute the request and follow allowed redirects up to the configured limit.
        #
        # @param [Faraday::Env] env Request environment.
        # @return [Faraday::Response] Final HTTP response.
        # @raise [Faraday::FollowRedirects::RedirectLimitReached] if an allowed redirect
        #   would exceed the configured `:limit`.
        def call(env)
          perform_with_redirection(env, @options[:limit])
        end

        private

        def perform_with_redirection(env, follows, crossed_origin: false)
          request_body = env[:body]
          response = @app.call(env)

          response.on_complete do |response_env|
            next unless follow_redirect?(response_env, response)

            target_url = resolve_redirect_target(response_env[:url], response['location'])
            next unless target_url

            target_crossed = crossed_origin || !same_origin?(response_env[:url], target_url)
            next if target_crossed && @options[:allow_cross_origin] != true
            next unless allowed_redirect_method?(response_env[:method], response.status, target_crossed, request_body)

            raise Faraday::FollowRedirects::RedirectLimitReached, response if follows <= 0

            new_request_env = build_redirect_env(
              response_env,
              request_body,
              response,
              target_url,
              cross_origin: target_crossed
            )
            @options[:callback]&.call(response_env, new_request_env)
            response = perform_with_redirection(new_request_env, follows - 1, crossed_origin: target_crossed)
          end

          response
        end

        def follow_redirect?(env, response)
          REDIRECT_CODES.include?(response.status) && ALLOWED_METHODS.include?(env[:method])
        end

        def build_redirect_env(response_env, request_body, response, target_url, cross_origin:)
          new_env = response_env.dup
          ENV_TO_CLEAR.each { |key| new_env.delete(key) }
          new_env[:url] = normalize_scheme(target_url)

          convert_to_get = convert_to_get?(response_env[:method], response.status)
          if convert_to_get
            new_env[:method] = :get
            new_env[:body] = nil
            new_env[:request_body] = nil
          else
            new_env[:body] = request_body
          end

          clean_redirect_headers!(new_env, strip_entity_headers: convert_to_get, cross_origin: cross_origin)
          new_env
        end

        def allowed_redirect_method?(method, status, cross_origin, request_body)
          if cross_origin
            return CROSS_ORIGIN_ALLOWED_METHODS.include?(method) && !non_empty_body?(request_body)
          end

          case status
          when 303
            true
          when 301, 302
            LEGACY_REDIRECT_ALLOWED_METHODS.include?(method)
          when 307
            true
          else
            false
          end
        end

        def convert_to_get?(method, status)
          return false if CROSS_ORIGIN_ALLOWED_METHODS.include?(method)

          status == 303 || ((status == 301 || status == 302) && method == :post)
        end

        def clean_redirect_headers!(env, strip_entity_headers:, cross_origin:)
          headers = env[:request_headers]
          return unless headers

          duped = nil
          headers.keys.each do |name|
            downcased = name.to_s.downcase
            remove = if cross_origin
                       !CROSS_ORIGIN_ALLOWED_HEADERS.include?(downcased)
                     else
                       CONDITIONAL_HEADERS.include?(downcased) ||
                         (strip_entity_headers && ENTITY_FRAMING_HEADERS.include?(downcased))
                     end
            next unless remove

            duped ||= (env[:request_headers] = headers.dup)
            duped.delete(name)
          end
        end

        def non_empty_body?(body)
          !(body.nil? || (body.is_a?(String) && body.empty?))
        end

        def same_origin?(from, to)
          from_key = origin_key(from)
          to_key = origin_key(to)
          !from_key.nil? && from_key == to_key
        end

        def origin_key(uri)
          return nil unless uri && uri.scheme && uri.host && !uri.host.empty?
          return nil unless ALLOWED_SCHEMES.include?(uri.scheme.downcase)
          return nil unless uri.port.nil? || (uri.port.is_a?(Integer) && (1..65_535).cover?(uri.port))

          addr = uri.is_a?(Addressable::URI) ? uri : Addressable::URI.parse(uri.to_s)
          origin = addr.origin
          return nil if origin.nil? || origin == 'null'

          trailing_dot = Addressable::URI.unencode_component(addr.host.to_s.strip).end_with?('.')
          [origin, trailing_dot]
        rescue Addressable::URI::InvalidURIError,
               Addressable::IDNA::InvalidLabel,
               Addressable::IDNA::PunycodeBadInput,
               Addressable::IDNA::PunycodeBigOutput,
               Addressable::IDNA::PunycodeOverflow,
               ArgumentError,
               EncodingError
          nil
        end

        def resolve_redirect_target(from_url, location)
          return nil unless from_url
          return nil unless location.is_a?(String) && !location.empty?
          return nil unless location.valid_encoding?
          return nil if location.match?(INVALID_LOCATION_PATTERN)

          from_scheme = from_url.scheme&.downcase
          return nil unless ALLOWED_SCHEMES.include?(from_scheme)

          escaped = safe_escape(location)
          return nil if escaped.empty?

          _, raw_userinfo, raw_host, raw_port, = URI::RFC3986_PARSER.split(escaped)
          return nil if escaped.start_with?('//') && raw_host.to_s.empty?
          return nil unless raw_userinfo.nil?
          return nil unless valid_raw_port?(raw_port)

          target_url = from_url + escaped
          return nil unless valid_target_url?(from_scheme, target_url)

          target_url
        rescue URI::Error, Addressable::URI::InvalidURIError, ArgumentError, EncodingError
          nil
        end

        def valid_target_url?(from_scheme, target_url)
          target_scheme = target_url.scheme&.downcase
          return false unless ALLOWED_SCHEMES.include?(target_scheme)
          return false if from_scheme == 'https' && target_scheme != 'https'
          return false if target_url.host.to_s.empty?
          return false if userinfo_present?(target_url)

          port = target_url.port
          return false if port && (!port.is_a?(Integer) || !(1..65_535).cover?(port))

          true
        end

        def valid_raw_port?(raw_port)
          return true if raw_port.nil? || raw_port.empty?

          raw_port.match?(/\A\d+\z/) && (1..65_535).cover?(raw_port.to_i)
        end

        def userinfo_present?(uri)
          (uri.respond_to?(:userinfo) && !uri.userinfo.nil?) ||
            (uri.respond_to?(:user) && !uri.user.nil?) ||
            (uri.respond_to?(:password) && !uri.password.nil?)
        end

        def normalize_scheme(url)
          if url&.scheme && url.scheme != 'http' && url.scheme != 'https'
            url.scheme = url.scheme.downcase
          end
          url
        end

        def safe_escape(uri)
          uri = uri.split('#', 2)[0]
          uri.to_s.gsub(URI_UNSAFE) do |match|
            "%#{match.unpack('H2' * match.bytesize).join('%').upcase}"
          end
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
