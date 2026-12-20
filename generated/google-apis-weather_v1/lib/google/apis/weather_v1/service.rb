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

require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'
require 'google/apis/core/hashable'
require 'google/apis/errors'

module Google
  module Apis
    module WeatherV1
      # Weather API
      #
      # weather.googleapis.com API.
      #
      # @example
      #    require 'google/apis/weather_v1'
      #
      #    Weather = Google::Apis::WeatherV1 # Alias the module
      #    service = Weather::WeatherService.new
      #
      # @see https://developers.google.com/maps/documentation/weather
      class WeatherService < Google::Apis::Core::BaseService
        DEFAULT_ENDPOINT_TEMPLATE = "https://weather.$UNIVERSE_DOMAIN$/"

        # @return [String]
        #  API key. Your API key identifies your project and provides you with API access,
        #  quota, and reports. Required unless you provide an OAuth 2.0 token.
        attr_accessor :key

        # @return [String]
        #  Available to use for quota purposes for server-side applications. Can be any
        #  arbitrary string assigned to a user, but should not exceed 40 characters.
        attr_accessor :quota_user

        def initialize
          super(DEFAULT_ENDPOINT_TEMPLATE, '',
                client_name: 'google-apis-weather_v1',
                client_version: Google::Apis::WeatherV1::GEM_VERSION)
          @batch_path = 'batch'
        end
        
        # Returns the current weather conditions at a given location.
        # @param [String] language_code
        #   Optional. Allows the client to choose the language for the response. If data
        #   cannot be provided for that language, the API uses the closest match. Allowed
        #   values rely on the IETF BCP-47 standard. The default value is "en".
        # @param [Float] location_latitude
        #   The latitude in degrees. It must be in the range [-90.0, +90.0].
        # @param [Float] location_longitude
        #   The longitude in degrees. It must be in the range [-180.0, +180.0].
        # @param [String] units_system
        #   Optional. The units system to use for the returned weather conditions. If not
        #   provided, the returned weather conditions will be in the metric system (
        #   default = METRIC).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::WeatherV1::LookupCurrentConditionsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::WeatherV1::LookupCurrentConditionsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def lookup_current_condition(language_code: nil, location_latitude: nil, location_longitude: nil, units_system: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/currentConditions:lookup', options)
          command.response_representation = Google::Apis::WeatherV1::LookupCurrentConditionsResponse::Representation
          command.response_class = Google::Apis::WeatherV1::LookupCurrentConditionsResponse
          command.query['languageCode'] = language_code unless language_code.nil?
          command.query['location.latitude'] = location_latitude unless location_latitude.nil?
          command.query['location.longitude'] = location_longitude unless location_longitude.nil?
          command.query['unitsSystem'] = units_system unless units_system.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns up to 10 days of daily forecasts at a given location, starting from
        # the current day.
        # @param [Fixnum] days
        #   Optional. Limits the amount of total days to fetch starting from the current
        #   day - a value from 1 to 10 (inclusive). The default value is the maximum
        #   allowed value of 10.
        # @param [String] language_code
        #   Optional. Allows the client to choose the language for the response. If data
        #   cannot be provided for that language, the API uses the closest match. Allowed
        #   values rely on the IETF BCP-47 standard. The default value is "en".
        # @param [Float] location_latitude
        #   The latitude in degrees. It must be in the range [-90.0, +90.0].
        # @param [Float] location_longitude
        #   The longitude in degrees. It must be in the range [-180.0, +180.0].
        # @param [Fixnum] page_size
        #   Optional. The maximum number of daily forecast records to return per page - a
        #   value from 1 to 10 (inclusive). The default value is 5.
        # @param [String] page_token
        #   Optional. A page token received from a previous request. It is used to
        #   retrieve the subsequent page.
        # @param [String] units_system
        #   Optional. The units system to use for the returned weather conditions. If not
        #   provided, the returned weather conditions will be in the metric system (
        #   default = METRIC).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::WeatherV1::LookupForecastDaysResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::WeatherV1::LookupForecastDaysResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def lookup_forecast_day(days: nil, language_code: nil, location_latitude: nil, location_longitude: nil, page_size: nil, page_token: nil, units_system: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/forecast/days:lookup', options)
          command.response_representation = Google::Apis::WeatherV1::LookupForecastDaysResponse::Representation
          command.response_class = Google::Apis::WeatherV1::LookupForecastDaysResponse
          command.query['days'] = days unless days.nil?
          command.query['languageCode'] = language_code unless language_code.nil?
          command.query['location.latitude'] = location_latitude unless location_latitude.nil?
          command.query['location.longitude'] = location_longitude unless location_longitude.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['unitsSystem'] = units_system unless units_system.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns up to 240 hours of hourly forecasts at a given location, starting from
        # the current hour. **Note:** For locations in Japan and South Korea, the
        # maximum available hourly forecast horizon is 72 hours (3 days).
        # @param [Fixnum] hours
        #   Optional. Limits the amount of total hours to fetch starting from the current
        #   hour - a value from 1 to 240 (inclusive). The default is the maximum allowed
        #   value of 240.
        # @param [String] language_code
        #   Optional. Allows the client to choose the language for the response. If data
        #   cannot be provided for that language, the API uses the closest match. Allowed
        #   values rely on the IETF BCP-47 standard. The default value is "en".
        # @param [Float] location_latitude
        #   The latitude in degrees. It must be in the range [-90.0, +90.0].
        # @param [Float] location_longitude
        #   The longitude in degrees. It must be in the range [-180.0, +180.0].
        # @param [Fixnum] page_size
        #   Optional. The maximum number of hourly forecast records to return per page - a
        #   value from 1 to 24 (inclusive). The default is the maximum allowed value of 24.
        # @param [String] page_token
        #   Optional. A page token received from a previous request. It is used to
        #   retrieve the subsequent page.
        # @param [String] units_system
        #   Optional. The units system to use for the returned weather conditions. If not
        #   provided, the returned weather conditions will be in the metric system (
        #   default = METRIC).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::WeatherV1::LookupForecastHoursResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::WeatherV1::LookupForecastHoursResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def lookup_forecast_hour(hours: nil, language_code: nil, location_latitude: nil, location_longitude: nil, page_size: nil, page_token: nil, units_system: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/forecast/hours:lookup', options)
          command.response_representation = Google::Apis::WeatherV1::LookupForecastHoursResponse::Representation
          command.response_class = Google::Apis::WeatherV1::LookupForecastHoursResponse
          command.query['hours'] = hours unless hours.nil?
          command.query['languageCode'] = language_code unless language_code.nil?
          command.query['location.latitude'] = location_latitude unless location_latitude.nil?
          command.query['location.longitude'] = location_longitude unless location_longitude.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['unitsSystem'] = units_system unless units_system.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns minute-level precipitation nowcast events for up to 6 hours.
        # @param [Float] location_latitude
        #   The latitude in degrees. It must be in the range [-90.0, +90.0].
        # @param [Float] location_longitude
        #   The longitude in degrees. It must be in the range [-180.0, +180.0].
        # @param [Fixnum] page_size
        #   Optional. The maximum number of forecast records to return per page.
        # @param [String] page_token
        #   Optional. A page token received from a previous request. It is used to
        #   retrieve the subsequent page.
        # @param [String] units_system
        #   Optional. The units system to use for the returned weather conditions. If not
        #   provided, the returned weather conditions will be in the metric system (
        #   default = METRIC).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::WeatherV1::LookupForecastMinutesResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::WeatherV1::LookupForecastMinutesResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def lookup_forecast_minute(location_latitude: nil, location_longitude: nil, page_size: nil, page_token: nil, units_system: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/forecast/minutes:lookup', options)
          command.response_representation = Google::Apis::WeatherV1::LookupForecastMinutesResponse::Representation
          command.response_class = Google::Apis::WeatherV1::LookupForecastMinutesResponse
          command.query['location.latitude'] = location_latitude unless location_latitude.nil?
          command.query['location.longitude'] = location_longitude unless location_longitude.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['unitsSystem'] = units_system unless units_system.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns up to 24 hours of hourly historical weather data at a given location,
        # starting from the last hour.
        # @param [Fixnum] hours
        #   Optional. Limits the amount of total hours to fetch starting from the last
        #   hour - a from 1 to 24 (inclusive). The default is the maximum allowed value of
        #   24.
        # @param [String] language_code
        #   Optional. Allows the client to choose the language for the response. If data
        #   cannot be provided for that language, the API uses the closest match. Allowed
        #   values rely on the IETF BCP-47 standard. The default value is "en".
        # @param [Float] location_latitude
        #   The latitude in degrees. It must be in the range [-90.0, +90.0].
        # @param [Float] location_longitude
        #   The longitude in degrees. It must be in the range [-180.0, +180.0].
        # @param [Fixnum] page_size
        #   Optional. The maximum number of hourly historical records to return per page -
        #   a value from 1 to 24 (inclusive). The default is the maximum allowed value of
        #   24.
        # @param [String] page_token
        #   Optional. A page token received from a previous request. It is used to
        #   retrieve the subsequent page.
        # @param [String] units_system
        #   Optional. The units system to use for the returned weather conditions. If not
        #   provided, the returned weather conditions will be in the metric system (
        #   default = METRIC).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::WeatherV1::LookupHistoryHoursResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::WeatherV1::LookupHistoryHoursResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def lookup_history_hour(hours: nil, language_code: nil, location_latitude: nil, location_longitude: nil, page_size: nil, page_token: nil, units_system: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/history/hours:lookup', options)
          command.response_representation = Google::Apis::WeatherV1::LookupHistoryHoursResponse::Representation
          command.response_class = Google::Apis::WeatherV1::LookupHistoryHoursResponse
          command.query['hours'] = hours unless hours.nil?
          command.query['languageCode'] = language_code unless language_code.nil?
          command.query['location.latitude'] = location_latitude unless location_latitude.nil?
          command.query['location.longitude'] = location_longitude unless location_longitude.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['unitsSystem'] = units_system unless units_system.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns weather maps for a given location.
        # @param [String] map_type
        #   Required. The type of the weather map. Defines the weather event that the map
        #   will graphically represent.
        # @param [Fixnum] zoom
        #   Required. The map's zoom level. Defines how large or small the contents of a
        #   map appear in a map view. Zoom level 0 is the entire world in a single tile.
        #   Zoom level 1 is the entire world in 4 tiles. Zoom level 2 is the entire world
        #   in 16 tiles. Zoom level 16 is the entire world in 65,536 tiles. Allowed values:
        #   0-16
        # @param [Fixnum] x
        #   Required. Defines the east-west point in the requested tile. Must be non-
        #   negative.
        # @param [Fixnum] y
        #   Required. Defines the north-south point in the requested tile. Must be non-
        #   negative.
        # @param [String] forecast_time
        #   Optional. The UTC timestamp of the weather map tile to retrieve. If not
        #   provided, defaults to the current time. Must be within the [now, now + 6h]
        #   forecast window; values outside this range return `INVALID_ARGUMENT`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::WeatherV1::HttpBody] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::WeatherV1::HttpBody]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def lookup_map_type_map_tile_map_tile(map_type, zoom, x, y, forecast_time: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/mapTypes/{mapType}/mapTiles/{zoom}/{x}/{y}', options)
          command.response_representation = Google::Apis::WeatherV1::HttpBody::Representation
          command.response_class = Google::Apis::WeatherV1::HttpBody
          command.params['mapType'] = map_type unless map_type.nil?
          command.params['zoom'] = zoom unless zoom.nil?
          command.params['x'] = x unless x.nil?
          command.params['y'] = y unless y.nil?
          command.query['forecastTime'] = forecast_time unless forecast_time.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns public weather alerts for a given location.
        # @param [String] language_code
        #   Optional. Allows the client to choose the language for the response. If data
        #   cannot be provided for that language, the API uses the closest match. Allowed
        #   values rely on the IETF BCP-47 standard. The default value is "en".
        # @param [Float] location_latitude
        #   The latitude in degrees. It must be in the range [-90.0, +90.0].
        # @param [Float] location_longitude
        #   The longitude in degrees. It must be in the range [-180.0, +180.0].
        # @param [Fixnum] page_size
        #   Optional. The maximum number of public weather alert records to return per
        #   page.
        # @param [String] page_token
        #   Optional. A page token received from a previous `LookupPublicAlerts` call.
        #   Provide this to retrieve the subsequent page. When paginating, all other
        #   parameters provided to `LookupPublicAlerts` must match the call that provided
        #   the page token.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::WeatherV1::LookupPublicAlertsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::WeatherV1::LookupPublicAlertsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def lookup_public_alert(language_code: nil, location_latitude: nil, location_longitude: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/publicAlerts:lookup', options)
          command.response_representation = Google::Apis::WeatherV1::LookupPublicAlertsResponse::Representation
          command.response_class = Google::Apis::WeatherV1::LookupPublicAlertsResponse
          command.query['languageCode'] = language_code unless language_code.nil?
          command.query['location.latitude'] = location_latitude unless location_latitude.nil?
          command.query['location.longitude'] = location_longitude unless location_longitude.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end

        protected

        def apply_command_defaults(command)
          command.query['key'] = key unless key.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
        end
      end
    end
  end
end
