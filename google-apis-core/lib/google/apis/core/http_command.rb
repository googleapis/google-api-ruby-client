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

require 'addressable/uri'
require 'addressable/template'
require 'uri'
require 'google/apis/options'
require 'google/apis/errors'
require 'retriable'
require 'google/apis/core/faraday_integration'
require 'google/apis/core/logging'
require 'pp'

module Google
  module Apis
    module Core
      # Command for HTTP request/response.
      class HttpCommand
        include Logging

        RETRIABLE_ERRORS = [Google::Apis::ServerError,
                            Google::Apis::RateLimitError,
                            Google::Apis::TransmissionError,
                            Google::Apis::RequestTimeOutError].freeze

        begin
          require 'opencensus'
          OPENCENSUS_AVAILABLE = true
        rescue LoadError
          OPENCENSUS_AVAILABLE = false
        end

        # Request options
        # @return [Google::Apis::RequestOptions]
        attr_accessor :options

        # HTTP request URL
        # @return [String, Addressable::URI]
        attr_accessor :url

        # HTTP headers
        # @return [Hash]
        attr_accessor :header

        # Request body
        # @return [#read]
        attr_accessor :body

        # HTTP method
        # @return [symbol]
        attr_accessor :method

        # Faraday connection
        # @return [Faraday::Connection]
        attr_accessor :connection

        # Query params
        # @return [Hash]
        attr_accessor :query

        # Path params for URL Template
        # @return [Hash]
        attr_accessor :params

        # @param [symbol] method
        #   HTTP method
        # @param [String,Addressable::URI, Addressable::Template] url
        #   HTTP URL or template
        # @param [String, #read] body
        #   Request body
        def initialize(method, url, body: nil)
          self.options = Google::Apis::RequestOptions.default.dup
          self.url = url
          self.url = Addressable::Template.new(url) if url.is_a?(String)
          self.method = method
          self.header = {}
          self.body = body
          self.query = {}
          self.params = {}
          @opencensus_span = nil
          if OPENCENSUS_AVAILABLE
            logger.warn  'OpenCensus support is now deprecated. ' +
                         'Please refer https://github.com/googleapis/google-api-ruby-client#tracing for migrating to use OpenTelemetry.'

          end
        end

        # Execute the command, retrying as necessary
        #
        # @param [Faraday::Connection] client
        #   Faraday connection
        # @yield [result, err] Result or error if block supplied
        # @return [Object]
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def execute(client, &block)
          prepare!
          opencensus_begin_span
          do_retry :execute_once, client, &block
        ensure
          opencensus_end_span
          @http_res = nil
          release!
        end

        def do_retry(func, client)
          Retriable.retriable tries: options.retries + 1,
                              max_elapsed_time: options.max_elapsed_time,
                              base_interval: options.base_interval,
                              max_interval: options.max_interval,
                              multiplier: options.multiplier,
                              on: RETRIABLE_ERRORS do |try|
            # This 2nd level retriable only catches auth errors, and supports 1 retry, which allows
            # auth to be re-attempted without having to retry all sorts of other failures like
            # NotFound, etc
            auth_tries = (try == 1 && authorization_refreshable? ? 2 : 1)
            Retriable.retriable tries: auth_tries,
                                on: [Google::Apis::AuthorizationError, Signet::AuthorizationError, Signet::RemoteServerError, Signet::UnexpectedStatusError],
                                on_retry: proc { |*| refresh_authorization } do
              send(func, client).tap do |result|
                yield result, nil if block_given?
              end
            end
          end
        rescue StandardError => e
          if block_given?
            yield nil, e
          else
            raise e
          end
        end

        # Refresh the authorization authorization after a 401 error
        #
        # @private
        # @return [void]
        def refresh_authorization
          # Handled implicitly by auth lib, here in case need to override
          logger.debug('Retrying after authentication failure')
        end

        # Check if attached credentials can be automatically refreshed
        # @return [Boolean]
        def authorization_refreshable?
          options.authorization.respond_to?(:apply!)
        end

        # Prepare the request (e.g. calculate headers, add query params, serialize data, etc) before sending
        #
        # @private
        # @return [void]
        # @raise [Google::Apis::ClientError] If path parameter validation fails.
        def prepare!
          normalize_unicode = true
          if options
            header.update(options.header) if options.header
            query.update(options.query) if options.query
            normalize_unicode = options.normalize_unicode
          end
          if url.is_a?(Addressable::Template)
            validate_path_parameters!
            self.url = encode_reserved_parameters(url, normalize_unicode).expand(params, nil, normalize_unicode)
          end
          url.query_values = normalize_query_values(query).merge(url.query_values || {})

          if allow_form_encoding?
            @form_encoded = true
            self.body = Addressable::URI.form_encode(url.query_values(Array))
            self.header['Content-Type'] = 'application/x-www-form-urlencoded; charset=UTF-8'
          else
            @form_encoded = false
          end

          self.body = '' if self.body.nil? && %i[post put patch].include?(method)
          if defined?(::Google::Apis::Core::CompositeIO) && body.is_a?(::Google::Apis::Core::CompositeIO)
            header['Content-Length'] ||= body.size.to_s
          end
        end

        # Release any resources used by this command
        # @private
        # @return [void]
        def release!; end

        # Check the response and either decode body or raise error
        #
        # @param [Fixnum] status
        #   HTTP status code of response
        # @param [Hash] header
        #   Response headers
        # @param [String, #read] body
        #  Response body
        # @return [Object]
        #   Response object
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def process_response(status, header, body)
          check_status(status, header, body)
          decode_response_body(Array(header['Content-Type']).first, body)
        end

        # Check the response and raise error if needed
        #
        # @param [Fixnum] status
        #   HTTP status code of response
        # @param [Hash] header
        #   HTTP response headers
        # @param [String] body
        #   HTTP response body
        # @param [String] message
        #   Error message text
        # @return [void]
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        # @raise [Google::Apis::RedirectError] An unexpected redirect response was received
        def check_status(status, header = nil, body = nil, message = nil)
          # TODO: 304 Not Modified depends on context...
          case status
          when 200...300
            nil
          when 300..303, 305..399
            message ||= sprintf('Unexpected redirect (HTTP %d)', status)
            raise Google::Apis::RedirectError.new(message, status_code: status, header: header, body: body)
          when 401
            message ||= 'Unauthorized'
            raise Google::Apis::AuthorizationError.new(message, status_code: status, header: header, body: body)
          when 429
            message ||= 'Rate limit exceeded'
            raise Google::Apis::RateLimitError.new(message, status_code: status, header: header, body: body)
          when 408
            message ||= 'Request time out'
            raise Google::Apis::RequestTimeOutError.new(message, status_code: status, header: header, body: body)
          when 304, 400, 402...500
            message ||= 'Invalid request'
            raise Google::Apis::ClientError.new(message, status_code: status, header: header, body: body)
          when 500...600
            message ||= 'Server error'
            raise Google::Apis::ServerError.new(message, status_code: status, header: header, body: body)
          else
            logger.warn(sprintf('Encountered unexpected status code %s', status))
            message ||= 'Unknown error'
            raise Google::Apis::TransmissionError.new(message, status_code: status, header: header, body: body)
          end
        end

        # Process the actual response body. Intended to be overridden by subclasses
        #
        # @param [String] _content_type
        #  Content type of body
        # @param [String, #read] body
        #  Response body
        # @return [Object]
        def decode_response_body(_content_type, body)
          body
        end

        # Process a success response
        # @param [Object] result
        #  Result object
        # @return [Object] result if no block given
        # @yield [result, nil] if block given
        def success(result, &block)
          logger.debug { sprintf('Success - %s', safe_pretty_representation(result)) }
          block.call(result, nil) if block_given?
          result
        end

        # Process an error response
        # @param [StandardError] err
        #  Error object
        # @param [Boolean] rethrow
        #  True if error should be raised again after handling
        # @return [void]
        # @yield [nil, err] if block given
        # @raise [StandardError] if no block
        def error(err, rethrow: false, &block)
          logger.debug { sprintf('Error - %s', PP.pp(err, +'')) }
          if err.is_a?(Faraday::FollowRedirects::RedirectLimitReached)
            response = err.respond_to?(:response) ? err.response : nil
            if response.is_a?(Hash)
              status = response[:status]
              headers = response[:response_headers]
              res_body = response[:body]
            else
              status = response.respond_to?(:status) ? response.status : nil
              headers = response.respond_to?(:headers) ? response.headers : nil
              res_body = response.respond_to?(:body) ? response.body : nil
            end
            err = Google::Apis::RedirectError.new(
              'Too many redirects',
              status_code: status,
              header: headers,
              body: res_body
            )
          elsif err.is_a?(Faraday::Error) ||
                err.is_a?(SocketError) ||
                err.is_a?(Errno::ECONNREFUSED) ||
                err.is_a?(Errno::ETIMEDOUT) ||
                err.is_a?(Errno::ECONNRESET)
            err = Google::Apis::TransmissionError.new(err)
          end
          block.call(nil, err) if block_given?
          raise err if rethrow || block.nil?
        end

        # Execute the command once.
        #
        # @private
        # @param [Faraday::Connection] client
        #   Faraday connection
        # @return [Object]
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def execute_once(client)
          body.rewind if body.respond_to?(:rewind)
          begin
            logger.debug { sprintf('Sending HTTP %s %s', method, url) }
            request_header = header.dup
            apply_request_options(request_header)

            @http_res = client.run_request(method, url.to_s, body, request_header)

            logger.debug { @http_res.status }
            logger.debug { safe_single_line_representation @http_res }
            response = process_response(@http_res.status.to_i, @http_res.headers, @http_res.body)
            success(response)
          rescue StandardError => e
            logger.debug { sprintf('Caught error %s', e) }
            error(e, rethrow: true)
          end
        end

        # Update the request with any specified options.
        # @param [Hash] req_header
        #  HTTP headers
        # @return [void]
        def apply_request_options(req_header)
          if options.authorization.respond_to?(:apply!)
            options.authorization.apply!(req_header)
          elsif options.authorization.is_a?(String)
            req_header['Authorization'] = sprintf('Bearer %s', options.authorization)
          end
          req_header.update(header)
        end

        def allow_form_encoding?
          %i[post put].include?(method) && body.nil?
        end

        # Set the API version header for the service if not empty.
        # @return [void]
        def set_api_version_header(api_version)
          self.header['X-Goog-Api-Version'] = api_version unless api_version.empty?
        end

        private

        UNSAFE_CLASS_NAMES = [
          'Google::Apis::CloudkmsV1::DecryptResponse',
          'Google::Apis::SecretmanagerV1::SecretPayload',
          'Google::Apis::SecretmanagerV1beta1::SecretPayload'
        ].freeze

        # Matches the two URI template expressions Discovery documents use: simple ({var})
        # and reserved ({+var}). Group 1 is '+' for reserved expansion, group 2 the name.
        TEMPLATE_VAR_PATTERN = /\{(\+?)(\w+)\}/.freeze

        module RedactingPPMethods
          def pp_object(obj)
            return super unless UNSAFE_CLASS_NAMES.include? obj.class.name

            object_address_group obj do
              text '(fields redacted)'
            end
          end
        end

        class RedactingPP < PP
          include RedactingPPMethods
        end

        class RedactingSingleLine < PP::SingleLine
          include RedactingPPMethods
        end

        def safe_pretty_representation(obj)
          out = +''
          printer = RedactingPP.new out, 79
          printer.guard_inspect_key { printer.pp obj }
          printer.flush
          out << "\n"
        end

        def safe_single_line_representation(obj)
          out = +''
          printer = RedactingSingleLine.new out
          printer.guard_inspect_key { printer.pp obj }
          printer.flush
          out
        end

        def opencensus_begin_span
          return unless OPENCENSUS_AVAILABLE && options.use_opencensus
          return if @opencensus_span
          return unless OpenCensus::Trace.span_context

          @opencensus_span = OpenCensus::Trace.start_span url.path.to_s
          @opencensus_span.kind = OpenCensus::Trace::SpanBuilder::CLIENT
          @opencensus_span.put_attribute 'http.host', url.host.to_s
          @opencensus_span.put_attribute 'http.method', method.to_s.upcase
          @opencensus_span.put_attribute 'http.path', url.path.to_s
          sent_size =
            if body.respond_to? :bytesize
              body.bytesize
            elsif body.nil?
              0
            end
          if sent_size
            @opencensus_span.put_message_event OpenCensus::Trace::SpanBuilder::SENT, 1, sent_size
          end

          formatter = OpenCensus::Trace.config.http_formatter
          if formatter.respond_to? :header_name
            header[formatter.header_name] = formatter.serialize @opencensus_span.context.trace_context
          end
        rescue StandardError => e
          # Log exceptions and continue, so opencensus failures don't cause
          # the entire request to fail.
          logger.debug { sprintf('Error opening OpenCensus span: %s', e) }
        end

        def opencensus_end_span
          return unless OPENCENSUS_AVAILABLE
          return unless @opencensus_span
          return unless OpenCensus::Trace.span_context

          if @http_res
            if @http_res.body.respond_to? :bytesize
              @opencensus_span.put_message_event \
                OpenCensus::Trace::SpanBuilder::RECEIVED, 1, @http_res.body.bytesize
            end
            status = @http_res.status.to_i
            if status > 0
              @opencensus_span.set_status map_http_status status
              @opencensus_span.put_attribute 'http.status_code', status
            end
          end

          OpenCensus::Trace.end_span @opencensus_span
          @opencensus_span = nil
        rescue StandardError => e
          # Log exceptions and continue, so failures don't cause leaks by
          # aborting cleanup.
          logger.debug { sprintf('Error finishing OpenCensus span: %s', e) }
        end

        def form_encoded?
          @form_encoded
        end

        def map_http_status(http_status)
          case http_status
          when 200..399 then 0 # OK
          when 400 then 3 # INVALID_ARGUMENT
          when 401 then 16 # UNAUTHENTICATED
          when 403 then 7 # PERMISSION_DENIED
          when 404 then 5 # NOT_FOUND
          when 429 then 8 # RESOURCE_EXHAUSTED
          when 501 then 12 # UNIMPLEMENTED
          when 503 then 14 # UNAVAILABLE
          when 504 then 4 # DEADLINE_EXCEEDED
          else 2 # UNKNOWN
          end
        end

        def normalize_query_values(input)
          input.each_with_object({}) do |(k, v), h|
            h[k] = normalize_query_value(v)
          end
        end

        def normalize_query_value(v)
          case v
          when Array
            v.map { |v2| normalize_query_value(v2) }
          when nil
            nil
          else
            v.to_s
          end
        end

        # Validates user-supplied path parameter values against the URL template specification
        # to prevent directory traversal and parameter injection exploits.
        #
        # Validation rejects only dot segments. Other characters are percent-encoded instead.
        #
        # Validation Mechanism:
        # 1. For simple variables ({var}, standard single-wildcard behavior):
        #    - Rejects if the value is exactly '.' or '..'.
        #    - Reserved characters such as '/', '?' and '#' are percent-encoded by Addressable.
        # 2. For reserved variables ({+var}, double-wildcard behavior):
        #    - Splits the value by slash ('/') and rejects any segment that is exactly '.' or '..'.
        #    - Every character except '/' and unreserved characters is percent-encoded by
        #      #encode_reserved_parameters.
        #
        # @raise [Google::Apis::ClientError] If any validation check fails.
        def validate_path_parameters!
          template_pattern = url.pattern

          variables = template_pattern.scan(TEMPLATE_VAR_PATTERN).map do |operator, var_name|
            { name: var_name, reserved: operator == '+' }
          end

          variables.each do |v|
            var_name = v[:name]
            var_key = params.key?(var_name) ? var_name : var_name.to_sym
            next unless params.key?(var_key)

            value = params[var_key].to_s

            if v[:reserved]
              value.split('/').each do |seg|
                if ['.', '..'].include?(seg)
                  raise Google::Apis::ClientError,
                        "Value for #{var_name} must not contain segments that are exactly '#{seg}'."
                end
              end
            elsif ['.', '..'].include?(value)
              raise Google::Apis::ClientError,
                    "Invalid value for #{var_name} '#{value}'."
            end
          end
        end

        # Substitutes percent-encoded values for reserved ({+var}) variables in the template.
        #
        # Addressable leaves reserved characters such as '+', ':', '?' and '#' literal in a
        # reserved expansion, so they would reach the server unencoded. Only '/' and unreserved
        # characters should stay literal, so these values are encoded here and written into the
        # template's literal text, which Addressable passes through untouched when it expands
        # the rest.
        #
        # @param [Addressable::Template] template
        #   The URL template.
        # @param [Boolean] normalize_unicode
        #   Whether to apply Unicode NFC normalization to the values.
        # @return [Addressable::Template]
        #   A template with reserved variables replaced by their encoded values.
        def encode_reserved_parameters(template, normalize_unicode)
          pattern = template.pattern.dup
          template.pattern.scan(TEMPLATE_VAR_PATTERN).each do |operator, var_name|
            next unless operator == '+'

            var_key = params.key?(var_name) ? var_name : var_name.to_sym
            next unless params.key?(var_key)

            # The encoded value contains no braces, so the new pattern parses cleanly and the
            # value cannot introduce a template expression of its own.
            pattern = pattern.gsub("{+#{var_name}}", encode_reserved_value(params[var_key], normalize_unicode))
          end
          Addressable::Template.new(pattern)
        end

        # Percent-encodes every character except '/' and unreserved characters.
        #
        # @param [Object] value
        #   The parameter value.
        # @param [Boolean] normalize_unicode
        #   Whether to apply Unicode NFC normalization to the value.
        # @return [String]
        #   The encoded value.
        def encode_reserved_value(value, normalize_unicode)
          value = value.to_s
          # Addressable only normalizes values left in the mapping, so normalize here to match.
          value = value.unicode_normalize(:nfc) if normalize_unicode
          # Split on '/' and keep empty segments (-1), so slashes stay literal.
          # Each segment is then fully encoded, including '%' itself (as '%25').
          unreserved = Addressable::URI::CharacterClasses::UNRESERVED
          value.split('/', -1).map { |segment| Addressable::URI.encode_component(segment, unreserved) }.join('/')
        end

        # Verifies that a server-returned upload session URL uses https when the
        # command was initiated over https, preventing scheme downgrade on
        # follow-up upload requests.
        #
        # @param [String] upload_url
        #   Server-returned upload URL from Location or X-Goog-Upload-URL.
        # @return [String]
        #   Validated upload URL, normalized via URI::RFC3986_PARSER (with a
        #   lowercase https scheme for Faraday compatibility) on https commands.
        # @raise [Google::Apis::ClientError]
        #   If the command uses https and the upload URL is not a valid https
        #   URL with a non-empty host.
        def verify_upload_url_scheme(upload_url)
          return upload_url unless url.normalized_scheme == 'https'

          uri = begin
                  URI::RFC3986_PARSER.parse(upload_url)
                rescue URI::Error
                  nil
                end
          unless uri.is_a?(URI::HTTPS) && !uri.host.to_s.empty? &&
                 !upload_url.to_str.match?(/[[:cntrl:][:space:]]/)
            raise Google::Apis::ClientError, 'Upload URL must be a valid https URL'
          end

          uri.to_s
        end
      end
    end
  end
end
