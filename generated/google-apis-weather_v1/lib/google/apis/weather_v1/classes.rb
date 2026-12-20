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

require 'date'
require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'
require 'google/apis/core/hashable'
require 'google/apis/errors'

module Google
  module Apis
    module WeatherV1
      
      # Represents the atmospheric air pressure conditions.
      class AirPressure
        include Google::Apis::Core::Hashable
      
        # The mean sea level air pressure in millibars.
        # Corresponds to the JSON property `meanSeaLevelMillibars`
        # @return [Float]
        attr_accessor :mean_sea_level_millibars
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mean_sea_level_millibars = args[:mean_sea_level_millibars] if args.key?(:mean_sea_level_millibars)
        end
      end
      
      # Represents a set of changes in the current conditions over the last 24 hours.
      class CurrentConditionsHistory
        include Google::Apis::Core::Hashable
      
        # Represents a temperature value.
        # Corresponds to the JSON property `maxTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :max_temperature
      
        # Represents a temperature value.
        # Corresponds to the JSON property `minTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :min_temperature
      
        # Represents the expected amount of melted precipitation accumulated over a
        # specified time period over a specified area (reference: https://en.wikipedia.
        # org/wiki/Quantitative_precipitation_forecast) - usually abbreviated QPF for
        # short.
        # Corresponds to the JSON property `qpf`
        # @return [Google::Apis::WeatherV1::QuantitativePrecipitationForecast]
        attr_accessor :qpf
      
        # Represents the expected amount of melted precipitation accumulated over a
        # specified time period over a specified area (reference: https://en.wikipedia.
        # org/wiki/Quantitative_precipitation_forecast) - usually abbreviated QPF for
        # short.
        # Corresponds to the JSON property `snowQpf`
        # @return [Google::Apis::WeatherV1::QuantitativePrecipitationForecast]
        attr_accessor :snow_qpf
      
        # Represents a temperature value.
        # Corresponds to the JSON property `temperatureChange`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :temperature_change
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_temperature = args[:max_temperature] if args.key?(:max_temperature)
          @min_temperature = args[:min_temperature] if args.key?(:min_temperature)
          @qpf = args[:qpf] if args.key?(:qpf)
          @snow_qpf = args[:snow_qpf] if args.key?(:snow_qpf)
          @temperature_change = args[:temperature_change] if args.key?(:temperature_change)
        end
      end
      
      # Represents a link to a data source.
      class DataSource
        include Google::Apis::Core::Hashable
      
        # The URL of the authority's website.
        # Corresponds to the JSON property `authorityUri`
        # @return [String]
        attr_accessor :authority_uri
      
        # Official publisher name. Please note that while this field should be localized,
        # it is not guaranteed that it will be.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. The publisher of the alert.
        # Corresponds to the JSON property `publisher`
        # @return [String]
        attr_accessor :publisher
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @authority_uri = args[:authority_uri] if args.key?(:authority_uri)
          @name = args[:name] if args.key?(:name)
          @publisher = args[:publisher] if args.key?(:publisher)
        end
      end
      
      # Represents a whole or partial calendar date, such as a birthday. The time of
      # day and time zone are either specified elsewhere or are insignificant. The
      # date is relative to the Gregorian Calendar. This can represent one of the
      # following: * A full date, with non-zero year, month, and day values. * A month
      # and day, with a zero year (for example, an anniversary). * A year on its own,
      # with a zero month and a zero day. * A year and month, with a zero day (for
      # example, a credit card expiration date). Related types: * google.type.
      # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
      class Date
        include Google::Apis::Core::Hashable
      
        # Day of a month. Must be from 1 to 31 and valid for the year and month, or 0 to
        # specify a year by itself or a year and month where the day isn't significant.
        # Corresponds to the JSON property `day`
        # @return [Fixnum]
        attr_accessor :day
      
        # Month of a year. Must be from 1 to 12, or 0 to specify a year without a month
        # and day.
        # Corresponds to the JSON property `month`
        # @return [Fixnum]
        attr_accessor :month
      
        # Year of the date. Must be from 1 to 9999, or 0 to specify a date without a
        # year.
        # Corresponds to the JSON property `year`
        # @return [Fixnum]
        attr_accessor :year
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @day = args[:day] if args.key?(:day)
          @month = args[:month] if args.key?(:month)
          @year = args[:year] if args.key?(:year)
        end
      end
      
      # Represents civil time (or occasionally physical time). This type can represent
      # a civil time in one of a few possible ways: * When utc_offset is set and
      # time_zone is unset: a civil time on a calendar day with a particular offset
      # from UTC. * When time_zone is set and utc_offset is unset: a civil time on a
      # calendar day in a particular time zone. * When neither time_zone nor
      # utc_offset is set: a civil time on a calendar day in local time. The date is
      # relative to the Proleptic Gregorian Calendar. If year, month, or day are 0,
      # the DateTime is considered not to have a specific year, month, or day
      # respectively. This type may also be used to represent a physical time if all
      # the date and time fields are set and either case of the `time_offset` oneof is
      # set. Consider using `Timestamp` message for physical time instead. If your use
      # case also would like to store the user's timezone, that can be done in another
      # field. This type is more flexible than some applications may want. Make sure
      # to document and validate your application's limitations.
      class DateTime
        include Google::Apis::Core::Hashable
      
        # Optional. Day of month. Must be from 1 to 31 and valid for the year and month,
        # or 0 if specifying a datetime without a day.
        # Corresponds to the JSON property `day`
        # @return [Fixnum]
        attr_accessor :day
      
        # Optional. Hours of day in 24 hour format. Should be from 0 to 23, defaults to
        # 0 (midnight). An API may choose to allow the value "24:00:00" for scenarios
        # like business closing time.
        # Corresponds to the JSON property `hours`
        # @return [Fixnum]
        attr_accessor :hours
      
        # Optional. Minutes of hour of day. Must be from 0 to 59, defaults to 0.
        # Corresponds to the JSON property `minutes`
        # @return [Fixnum]
        attr_accessor :minutes
      
        # Optional. Month of year. Must be from 1 to 12, or 0 if specifying a datetime
        # without a month.
        # Corresponds to the JSON property `month`
        # @return [Fixnum]
        attr_accessor :month
      
        # Optional. Fractions of seconds in nanoseconds. Must be from 0 to 999,999,999,
        # defaults to 0.
        # Corresponds to the JSON property `nanos`
        # @return [Fixnum]
        attr_accessor :nanos
      
        # Optional. Seconds of minutes of the time. Must normally be from 0 to 59,
        # defaults to 0. An API may allow the value 60 if it allows leap-seconds.
        # Corresponds to the JSON property `seconds`
        # @return [Fixnum]
        attr_accessor :seconds
      
        # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
        # time-zones).
        # Corresponds to the JSON property `timeZone`
        # @return [Google::Apis::WeatherV1::TimeZone]
        attr_accessor :time_zone
      
        # UTC offset. Must be whole seconds, between -18 hours and +18 hours. For
        # example, a UTC offset of -4:00 would be represented as ` seconds: -14400 `.
        # Corresponds to the JSON property `utcOffset`
        # @return [String]
        attr_accessor :utc_offset
      
        # Optional. Year of date. Must be from 1 to 9999, or 0 if specifying a datetime
        # without a year.
        # Corresponds to the JSON property `year`
        # @return [Fixnum]
        attr_accessor :year
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @day = args[:day] if args.key?(:day)
          @hours = args[:hours] if args.key?(:hours)
          @minutes = args[:minutes] if args.key?(:minutes)
          @month = args[:month] if args.key?(:month)
          @nanos = args[:nanos] if args.key?(:nanos)
          @seconds = args[:seconds] if args.key?(:seconds)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
          @utc_offset = args[:utc_offset] if args.key?(:utc_offset)
          @year = args[:year] if args.key?(:year)
        end
      end
      
      # Represents a daily forecast record at a given location.
      class ForecastDay
        include Google::Apis::Core::Hashable
      
        # Represents a forecast record for a part of the day.
        # Corresponds to the JSON property `daytimeForecast`
        # @return [Google::Apis::WeatherV1::ForecastDayPart]
        attr_accessor :daytime_forecast
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `displayDate`
        # @return [Google::Apis::WeatherV1::Date]
        attr_accessor :display_date
      
        # Represents a temperature value.
        # Corresponds to the JSON property `feelsLikeMaxTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :feels_like_max_temperature
      
        # Represents a temperature value.
        # Corresponds to the JSON property `feelsLikeMinTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :feels_like_min_temperature
      
        # Represents a forecast record for a part of the day.
        # Corresponds to the JSON property `fullDayForecast`
        # @return [Google::Apis::WeatherV1::ForecastDayPart]
        attr_accessor :full_day_forecast
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `interval`
        # @return [Google::Apis::WeatherV1::Interval]
        attr_accessor :interval
      
        # Represents a temperature value.
        # Corresponds to the JSON property `maxHeatIndex`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :max_heat_index
      
        # Represents a temperature value.
        # Corresponds to the JSON property `maxTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :max_temperature
      
        # Represents a temperature value.
        # Corresponds to the JSON property `minTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :min_temperature
      
        # Represents the events related to the moon (e.g. moonrise, moonset).
        # Corresponds to the JSON property `moonEvents`
        # @return [Google::Apis::WeatherV1::MoonEvents]
        attr_accessor :moon_events
      
        # Represents a forecast record for a part of the day.
        # Corresponds to the JSON property `nighttimeForecast`
        # @return [Google::Apis::WeatherV1::ForecastDayPart]
        attr_accessor :nighttime_forecast
      
        # Represents the events related to the sun (e.g. sunrise, sunset).
        # Corresponds to the JSON property `sunEvents`
        # @return [Google::Apis::WeatherV1::SunEvents]
        attr_accessor :sun_events
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @daytime_forecast = args[:daytime_forecast] if args.key?(:daytime_forecast)
          @display_date = args[:display_date] if args.key?(:display_date)
          @feels_like_max_temperature = args[:feels_like_max_temperature] if args.key?(:feels_like_max_temperature)
          @feels_like_min_temperature = args[:feels_like_min_temperature] if args.key?(:feels_like_min_temperature)
          @full_day_forecast = args[:full_day_forecast] if args.key?(:full_day_forecast)
          @interval = args[:interval] if args.key?(:interval)
          @max_heat_index = args[:max_heat_index] if args.key?(:max_heat_index)
          @max_temperature = args[:max_temperature] if args.key?(:max_temperature)
          @min_temperature = args[:min_temperature] if args.key?(:min_temperature)
          @moon_events = args[:moon_events] if args.key?(:moon_events)
          @nighttime_forecast = args[:nighttime_forecast] if args.key?(:nighttime_forecast)
          @sun_events = args[:sun_events] if args.key?(:sun_events)
        end
      end
      
      # Represents a forecast record for a part of the day.
      class ForecastDayPart
        include Google::Apis::Core::Hashable
      
        # Average cloud cover percent. **Note:** This field is omitted from the response
        # for locations in Japan and South Korea.
        # Corresponds to the JSON property `cloudCover`
        # @return [Fixnum]
        attr_accessor :cloud_cover
      
        # Represents ice thickness conditions.
        # Corresponds to the JSON property `iceThickness`
        # @return [Google::Apis::WeatherV1::IceThickness]
        attr_accessor :ice_thickness
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `interval`
        # @return [Google::Apis::WeatherV1::Interval]
        attr_accessor :interval
      
        # Represents a set of precipitation values at a given location.
        # Corresponds to the JSON property `precipitation`
        # @return [Google::Apis::WeatherV1::Precipitation]
        attr_accessor :precipitation
      
        # The forecasted percent of relative humidity (values from 0 to 100).
        # Corresponds to the JSON property `relativeHumidity`
        # @return [Fixnum]
        attr_accessor :relative_humidity
      
        # The average thunderstorm probability. **Note:** This field is omitted from the
        # response for locations in Japan and South Korea.
        # Corresponds to the JSON property `thunderstormProbability`
        # @return [Fixnum]
        attr_accessor :thunderstorm_probability
      
        # The maximum forecasted ultraviolet (UV) index.
        # Corresponds to the JSON property `uvIndex`
        # @return [Fixnum]
        attr_accessor :uv_index
      
        # Represents a weather condition for a given location at a given period of time.
        # Disclaimer: Weather icons and condition codes are subject to change. Google
        # may introduce new codes and icons or update existing ones as needed. We
        # encourage you to refer to this documentation regularly for the most up-to-date
        # information.
        # Corresponds to the JSON property `weatherCondition`
        # @return [Google::Apis::WeatherV1::WeatherCondition]
        attr_accessor :weather_condition
      
        # Represents a set of wind properties.
        # Corresponds to the JSON property `wind`
        # @return [Google::Apis::WeatherV1::Wind]
        attr_accessor :wind
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_cover = args[:cloud_cover] if args.key?(:cloud_cover)
          @ice_thickness = args[:ice_thickness] if args.key?(:ice_thickness)
          @interval = args[:interval] if args.key?(:interval)
          @precipitation = args[:precipitation] if args.key?(:precipitation)
          @relative_humidity = args[:relative_humidity] if args.key?(:relative_humidity)
          @thunderstorm_probability = args[:thunderstorm_probability] if args.key?(:thunderstorm_probability)
          @uv_index = args[:uv_index] if args.key?(:uv_index)
          @weather_condition = args[:weather_condition] if args.key?(:weather_condition)
          @wind = args[:wind] if args.key?(:wind)
        end
      end
      
      # Represents an hourly forecast record at a given location.
      class ForecastHour
        include Google::Apis::Core::Hashable
      
        # Represents the atmospheric air pressure conditions.
        # Corresponds to the JSON property `airPressure`
        # @return [Google::Apis::WeatherV1::AirPressure]
        attr_accessor :air_pressure
      
        # The forecasted percentage of the sky covered by clouds (values from 0 to 100).
        # **Note:** This field is omitted from the response for locations in Japan and
        # South Korea.
        # Corresponds to the JSON property `cloudCover`
        # @return [Fixnum]
        attr_accessor :cloud_cover
      
        # Represents a temperature value.
        # Corresponds to the JSON property `dewPoint`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :dew_point
      
        # Represents civil time (or occasionally physical time). This type can represent
        # a civil time in one of a few possible ways: * When utc_offset is set and
        # time_zone is unset: a civil time on a calendar day with a particular offset
        # from UTC. * When time_zone is set and utc_offset is unset: a civil time on a
        # calendar day in a particular time zone. * When neither time_zone nor
        # utc_offset is set: a civil time on a calendar day in local time. The date is
        # relative to the Proleptic Gregorian Calendar. If year, month, or day are 0,
        # the DateTime is considered not to have a specific year, month, or day
        # respectively. This type may also be used to represent a physical time if all
        # the date and time fields are set and either case of the `time_offset` oneof is
        # set. Consider using `Timestamp` message for physical time instead. If your use
        # case also would like to store the user's timezone, that can be done in another
        # field. This type is more flexible than some applications may want. Make sure
        # to document and validate your application's limitations.
        # Corresponds to the JSON property `displayDateTime`
        # @return [Google::Apis::WeatherV1::DateTime]
        attr_accessor :display_date_time
      
        # Represents a temperature value.
        # Corresponds to the JSON property `feelsLikeTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :feels_like_temperature
      
        # Represents a temperature value.
        # Corresponds to the JSON property `heatIndex`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :heat_index
      
        # Represents ice thickness conditions.
        # Corresponds to the JSON property `iceThickness`
        # @return [Google::Apis::WeatherV1::IceThickness]
        attr_accessor :ice_thickness
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `interval`
        # @return [Google::Apis::WeatherV1::Interval]
        attr_accessor :interval
      
        # True if this hour is between the local sunrise (inclusive) and sunset (
        # exclusive) times. Otherwise, it is nighttime (between the sunset and the next
        # sunrise). Note: this hour will be considered as daytime or nighttime if the
        # interval intersects with the local sunrise and sunset times respectively (e.g.:
        # if the interval is from 5am to 6am and sunrise is at 5:59am, then is_daytime
        # will be true).
        # Corresponds to the JSON property `isDaytime`
        # @return [Boolean]
        attr_accessor :is_daytime
        alias_method :is_daytime?, :is_daytime
      
        # Represents a set of precipitation values at a given location.
        # Corresponds to the JSON property `precipitation`
        # @return [Google::Apis::WeatherV1::Precipitation]
        attr_accessor :precipitation
      
        # The forecasted percent of relative humidity (values from 0 to 100).
        # Corresponds to the JSON property `relativeHumidity`
        # @return [Fixnum]
        attr_accessor :relative_humidity
      
        # Represents a temperature value.
        # Corresponds to the JSON property `temperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :temperature
      
        # The forecasted thunderstorm probability (values from 0 to 100). **Note:** This
        # field is omitted from the response for locations in Japan and South Korea.
        # Corresponds to the JSON property `thunderstormProbability`
        # @return [Fixnum]
        attr_accessor :thunderstorm_probability
      
        # The forecasted ultraviolet (UV) index.
        # Corresponds to the JSON property `uvIndex`
        # @return [Fixnum]
        attr_accessor :uv_index
      
        # Represents visibility conditions, the distance at which objects can be
        # discerned.
        # Corresponds to the JSON property `visibility`
        # @return [Google::Apis::WeatherV1::Visibility]
        attr_accessor :visibility
      
        # Represents a weather condition for a given location at a given period of time.
        # Disclaimer: Weather icons and condition codes are subject to change. Google
        # may introduce new codes and icons or update existing ones as needed. We
        # encourage you to refer to this documentation regularly for the most up-to-date
        # information.
        # Corresponds to the JSON property `weatherCondition`
        # @return [Google::Apis::WeatherV1::WeatherCondition]
        attr_accessor :weather_condition
      
        # Represents a temperature value.
        # Corresponds to the JSON property `wetBulbTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :wet_bulb_temperature
      
        # Represents a set of wind properties.
        # Corresponds to the JSON property `wind`
        # @return [Google::Apis::WeatherV1::Wind]
        attr_accessor :wind
      
        # Represents a temperature value.
        # Corresponds to the JSON property `windChill`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :wind_chill
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @air_pressure = args[:air_pressure] if args.key?(:air_pressure)
          @cloud_cover = args[:cloud_cover] if args.key?(:cloud_cover)
          @dew_point = args[:dew_point] if args.key?(:dew_point)
          @display_date_time = args[:display_date_time] if args.key?(:display_date_time)
          @feels_like_temperature = args[:feels_like_temperature] if args.key?(:feels_like_temperature)
          @heat_index = args[:heat_index] if args.key?(:heat_index)
          @ice_thickness = args[:ice_thickness] if args.key?(:ice_thickness)
          @interval = args[:interval] if args.key?(:interval)
          @is_daytime = args[:is_daytime] if args.key?(:is_daytime)
          @precipitation = args[:precipitation] if args.key?(:precipitation)
          @relative_humidity = args[:relative_humidity] if args.key?(:relative_humidity)
          @temperature = args[:temperature] if args.key?(:temperature)
          @thunderstorm_probability = args[:thunderstorm_probability] if args.key?(:thunderstorm_probability)
          @uv_index = args[:uv_index] if args.key?(:uv_index)
          @visibility = args[:visibility] if args.key?(:visibility)
          @weather_condition = args[:weather_condition] if args.key?(:weather_condition)
          @wet_bulb_temperature = args[:wet_bulb_temperature] if args.key?(:wet_bulb_temperature)
          @wind = args[:wind] if args.key?(:wind)
          @wind_chill = args[:wind_chill] if args.key?(:wind_chill)
        end
      end
      
      # Represents an hourly history record at a given location.
      class HistoryHour
        include Google::Apis::Core::Hashable
      
        # Represents the atmospheric air pressure conditions.
        # Corresponds to the JSON property `airPressure`
        # @return [Google::Apis::WeatherV1::AirPressure]
        attr_accessor :air_pressure
      
        # The historical percentage of the sky covered by clouds (values from 0 to 100).
        # Corresponds to the JSON property `cloudCover`
        # @return [Fixnum]
        attr_accessor :cloud_cover
      
        # Represents a temperature value.
        # Corresponds to the JSON property `dewPoint`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :dew_point
      
        # Represents civil time (or occasionally physical time). This type can represent
        # a civil time in one of a few possible ways: * When utc_offset is set and
        # time_zone is unset: a civil time on a calendar day with a particular offset
        # from UTC. * When time_zone is set and utc_offset is unset: a civil time on a
        # calendar day in a particular time zone. * When neither time_zone nor
        # utc_offset is set: a civil time on a calendar day in local time. The date is
        # relative to the Proleptic Gregorian Calendar. If year, month, or day are 0,
        # the DateTime is considered not to have a specific year, month, or day
        # respectively. This type may also be used to represent a physical time if all
        # the date and time fields are set and either case of the `time_offset` oneof is
        # set. Consider using `Timestamp` message for physical time instead. If your use
        # case also would like to store the user's timezone, that can be done in another
        # field. This type is more flexible than some applications may want. Make sure
        # to document and validate your application's limitations.
        # Corresponds to the JSON property `displayDateTime`
        # @return [Google::Apis::WeatherV1::DateTime]
        attr_accessor :display_date_time
      
        # Represents a temperature value.
        # Corresponds to the JSON property `feelsLikeTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :feels_like_temperature
      
        # Represents a temperature value.
        # Corresponds to the JSON property `heatIndex`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :heat_index
      
        # Represents ice thickness conditions.
        # Corresponds to the JSON property `iceThickness`
        # @return [Google::Apis::WeatherV1::IceThickness]
        attr_accessor :ice_thickness
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `interval`
        # @return [Google::Apis::WeatherV1::Interval]
        attr_accessor :interval
      
        # True if this hour is between the local sunrise (inclusive) and sunset (
        # exclusive) times. Otherwise, it is nighttime (between the sunset and the next
        # sunrise). Note: this hour will be considered as daytime or nighttime if the
        # interval intersects with the local sunrise and sunset times respectively (e.g.:
        # if the interval is from 5am to 6am and sunrise is at 5:59am, then is_daytime
        # will be true).
        # Corresponds to the JSON property `isDaytime`
        # @return [Boolean]
        attr_accessor :is_daytime
        alias_method :is_daytime?, :is_daytime
      
        # Represents a set of precipitation values at a given location.
        # Corresponds to the JSON property `precipitation`
        # @return [Google::Apis::WeatherV1::Precipitation]
        attr_accessor :precipitation
      
        # The historical percent of relative humidity (values from 0 to 100).
        # Corresponds to the JSON property `relativeHumidity`
        # @return [Fixnum]
        attr_accessor :relative_humidity
      
        # Represents a temperature value.
        # Corresponds to the JSON property `temperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :temperature
      
        # The historical thunderstorm probability (values from 0 to 100).
        # Corresponds to the JSON property `thunderstormProbability`
        # @return [Fixnum]
        attr_accessor :thunderstorm_probability
      
        # The historical ultraviolet (UV) index.
        # Corresponds to the JSON property `uvIndex`
        # @return [Fixnum]
        attr_accessor :uv_index
      
        # Represents visibility conditions, the distance at which objects can be
        # discerned.
        # Corresponds to the JSON property `visibility`
        # @return [Google::Apis::WeatherV1::Visibility]
        attr_accessor :visibility
      
        # Represents a weather condition for a given location at a given period of time.
        # Disclaimer: Weather icons and condition codes are subject to change. Google
        # may introduce new codes and icons or update existing ones as needed. We
        # encourage you to refer to this documentation regularly for the most up-to-date
        # information.
        # Corresponds to the JSON property `weatherCondition`
        # @return [Google::Apis::WeatherV1::WeatherCondition]
        attr_accessor :weather_condition
      
        # Represents a temperature value.
        # Corresponds to the JSON property `wetBulbTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :wet_bulb_temperature
      
        # Represents a set of wind properties.
        # Corresponds to the JSON property `wind`
        # @return [Google::Apis::WeatherV1::Wind]
        attr_accessor :wind
      
        # Represents a temperature value.
        # Corresponds to the JSON property `windChill`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :wind_chill
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @air_pressure = args[:air_pressure] if args.key?(:air_pressure)
          @cloud_cover = args[:cloud_cover] if args.key?(:cloud_cover)
          @dew_point = args[:dew_point] if args.key?(:dew_point)
          @display_date_time = args[:display_date_time] if args.key?(:display_date_time)
          @feels_like_temperature = args[:feels_like_temperature] if args.key?(:feels_like_temperature)
          @heat_index = args[:heat_index] if args.key?(:heat_index)
          @ice_thickness = args[:ice_thickness] if args.key?(:ice_thickness)
          @interval = args[:interval] if args.key?(:interval)
          @is_daytime = args[:is_daytime] if args.key?(:is_daytime)
          @precipitation = args[:precipitation] if args.key?(:precipitation)
          @relative_humidity = args[:relative_humidity] if args.key?(:relative_humidity)
          @temperature = args[:temperature] if args.key?(:temperature)
          @thunderstorm_probability = args[:thunderstorm_probability] if args.key?(:thunderstorm_probability)
          @uv_index = args[:uv_index] if args.key?(:uv_index)
          @visibility = args[:visibility] if args.key?(:visibility)
          @weather_condition = args[:weather_condition] if args.key?(:weather_condition)
          @wet_bulb_temperature = args[:wet_bulb_temperature] if args.key?(:wet_bulb_temperature)
          @wind = args[:wind] if args.key?(:wind)
          @wind_chill = args[:wind_chill] if args.key?(:wind_chill)
        end
      end
      
      # Message that represents an arbitrary HTTP body. It should only be used for
      # payload formats that can't be represented as JSON, such as raw binary or an
      # HTML page. This message can be used both in streaming and non-streaming API
      # methods in the request as well as the response. It can be used as a top-level
      # request field, which is convenient if one wants to extract parameters from
      # either the URL or HTTP template into the request fields and also want access
      # to the raw HTTP body. Example: message GetResourceRequest ` // A unique
      # request id. string request_id = 1; // The raw HTTP body is bound to this field.
      # google.api.HttpBody http_body = 2; ` service ResourceService ` rpc
      # GetResource(GetResourceRequest) returns (google.api.HttpBody); rpc
      # UpdateResource(google.api.HttpBody) returns (google.protobuf.Empty); ` Example
      # with streaming methods: service CaldavService ` rpc GetCalendar(stream google.
      # api.HttpBody) returns (stream google.api.HttpBody); rpc UpdateCalendar(stream
      # google.api.HttpBody) returns (stream google.api.HttpBody); ` Use of this type
      # only changes how the request and response bodies are handled, all other
      # features will continue to work unchanged.
      class HttpBody
        include Google::Apis::Core::Hashable
      
        # The HTTP Content-Type header value specifying the content type of the body.
        # Corresponds to the JSON property `contentType`
        # @return [String]
        attr_accessor :content_type
      
        # The HTTP request/response body as raw binary.
        # Corresponds to the JSON property `data`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :data
      
        # Application specific response metadata. Must be set in the first response for
        # streaming APIs.
        # Corresponds to the JSON property `extensions`
        # @return [Array<Hash<String,Object>>]
        attr_accessor :extensions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @content_type = args[:content_type] if args.key?(:content_type)
          @data = args[:data] if args.key?(:data)
          @extensions = args[:extensions] if args.key?(:extensions)
        end
      end
      
      # Represents ice thickness conditions.
      class IceThickness
        include Google::Apis::Core::Hashable
      
        # The ice thickness value.
        # Corresponds to the JSON property `thickness`
        # @return [Float]
        attr_accessor :thickness
      
        # The code that represents the unit used to measure the ice thickness.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @thickness = args[:thickness] if args.key?(:thickness)
          @unit = args[:unit] if args.key?(:unit)
        end
      end
      
      # Represents a time interval, encoded as a Timestamp start (inclusive) and a
      # Timestamp end (exclusive). The start must be less than or equal to the end.
      # When the start equals the end, the interval is empty (matches no time). When
      # both start and end are unspecified, the interval matches any time.
      class Interval
        include Google::Apis::Core::Hashable
      
        # Optional. Exclusive end of the interval. If specified, a Timestamp matching
        # this interval will have to be before the end.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Optional. Inclusive start of the interval. If specified, a Timestamp matching
        # this interval will have to be the same or after the start.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_time = args[:end_time] if args.key?(:end_time)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # Localized variant of a text in a particular language.
      class LocalizedText
        include Google::Apis::Core::Hashable
      
        # The text's BCP-47 language code, such as "en-US" or "sr-Latn". For more
        # information, see http://www.unicode.org/reports/tr35/#
        # Unicode_locale_identifier.
        # Corresponds to the JSON property `languageCode`
        # @return [String]
        attr_accessor :language_code
      
        # Localized string in the language corresponding to language_code below.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language_code = args[:language_code] if args.key?(:language_code)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # Response for the LookupCurrentConditions RPC - represents the current weather
      # conditions at the requested location.
      class LookupCurrentConditionsResponse
        include Google::Apis::Core::Hashable
      
        # Represents the atmospheric air pressure conditions.
        # Corresponds to the JSON property `airPressure`
        # @return [Google::Apis::WeatherV1::AirPressure]
        attr_accessor :air_pressure
      
        # The current percentage of the sky covered by clouds (values from 0 to 100). **
        # Note:** This field is omitted from the response for locations in Japan and
        # South Korea.
        # Corresponds to the JSON property `cloudCover`
        # @return [Fixnum]
        attr_accessor :cloud_cover
      
        # Represents a set of changes in the current conditions over the last 24 hours.
        # Corresponds to the JSON property `currentConditionsHistory`
        # @return [Google::Apis::WeatherV1::CurrentConditionsHistory]
        attr_accessor :current_conditions_history
      
        # Current time (UTC) associated with the returned data.
        # Corresponds to the JSON property `currentTime`
        # @return [String]
        attr_accessor :current_time
      
        # Represents a temperature value.
        # Corresponds to the JSON property `dewPoint`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :dew_point
      
        # Represents a temperature value.
        # Corresponds to the JSON property `feelsLikeTemperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :feels_like_temperature
      
        # Represents a temperature value.
        # Corresponds to the JSON property `heatIndex`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :heat_index
      
        # True if the current time at the requested location is between the local
        # sunrise (inclusive) and the sunset (exclusive) times. Otherwise, it is
        # nighttime (between the sunset and the next sunrise).
        # Corresponds to the JSON property `isDaytime`
        # @return [Boolean]
        attr_accessor :is_daytime
        alias_method :is_daytime?, :is_daytime
      
        # Represents a set of precipitation values at a given location.
        # Corresponds to the JSON property `precipitation`
        # @return [Google::Apis::WeatherV1::Precipitation]
        attr_accessor :precipitation
      
        # The current percent of relative humidity (values from 0 to 100).
        # Corresponds to the JSON property `relativeHumidity`
        # @return [Fixnum]
        attr_accessor :relative_humidity
      
        # Represents a temperature value.
        # Corresponds to the JSON property `temperature`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :temperature
      
        # The current thunderstorm probability (values from 0 to 100). **Note:** This
        # field is omitted from the response for locations in Japan and South Korea.
        # Corresponds to the JSON property `thunderstormProbability`
        # @return [Fixnum]
        attr_accessor :thunderstorm_probability
      
        # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
        # time-zones).
        # Corresponds to the JSON property `timeZone`
        # @return [Google::Apis::WeatherV1::TimeZone]
        attr_accessor :time_zone
      
        # The current ultraviolet (UV) index.
        # Corresponds to the JSON property `uvIndex`
        # @return [Fixnum]
        attr_accessor :uv_index
      
        # Represents visibility conditions, the distance at which objects can be
        # discerned.
        # Corresponds to the JSON property `visibility`
        # @return [Google::Apis::WeatherV1::Visibility]
        attr_accessor :visibility
      
        # Represents a weather condition for a given location at a given period of time.
        # Disclaimer: Weather icons and condition codes are subject to change. Google
        # may introduce new codes and icons or update existing ones as needed. We
        # encourage you to refer to this documentation regularly for the most up-to-date
        # information.
        # Corresponds to the JSON property `weatherCondition`
        # @return [Google::Apis::WeatherV1::WeatherCondition]
        attr_accessor :weather_condition
      
        # Represents a set of wind properties.
        # Corresponds to the JSON property `wind`
        # @return [Google::Apis::WeatherV1::Wind]
        attr_accessor :wind
      
        # Represents a temperature value.
        # Corresponds to the JSON property `windChill`
        # @return [Google::Apis::WeatherV1::Temperature]
        attr_accessor :wind_chill
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @air_pressure = args[:air_pressure] if args.key?(:air_pressure)
          @cloud_cover = args[:cloud_cover] if args.key?(:cloud_cover)
          @current_conditions_history = args[:current_conditions_history] if args.key?(:current_conditions_history)
          @current_time = args[:current_time] if args.key?(:current_time)
          @dew_point = args[:dew_point] if args.key?(:dew_point)
          @feels_like_temperature = args[:feels_like_temperature] if args.key?(:feels_like_temperature)
          @heat_index = args[:heat_index] if args.key?(:heat_index)
          @is_daytime = args[:is_daytime] if args.key?(:is_daytime)
          @precipitation = args[:precipitation] if args.key?(:precipitation)
          @relative_humidity = args[:relative_humidity] if args.key?(:relative_humidity)
          @temperature = args[:temperature] if args.key?(:temperature)
          @thunderstorm_probability = args[:thunderstorm_probability] if args.key?(:thunderstorm_probability)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
          @uv_index = args[:uv_index] if args.key?(:uv_index)
          @visibility = args[:visibility] if args.key?(:visibility)
          @weather_condition = args[:weather_condition] if args.key?(:weather_condition)
          @wind = args[:wind] if args.key?(:wind)
          @wind_chill = args[:wind_chill] if args.key?(:wind_chill)
        end
      end
      
      # Response for the LookupForecastDays RPC.
      class LookupForecastDaysResponse
        include Google::Apis::Core::Hashable
      
        # The daily forecast records, according to the number of days and page size
        # specified in the request.
        # Corresponds to the JSON property `forecastDays`
        # @return [Array<Google::Apis::WeatherV1::ForecastDay>]
        attr_accessor :forecast_days
      
        # The token to retrieve the next page.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
        # time-zones).
        # Corresponds to the JSON property `timeZone`
        # @return [Google::Apis::WeatherV1::TimeZone]
        attr_accessor :time_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @forecast_days = args[:forecast_days] if args.key?(:forecast_days)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
        end
      end
      
      # Response for the LookupForecastHours RPC.
      class LookupForecastHoursResponse
        include Google::Apis::Core::Hashable
      
        # The hourly forecast records, according to the number of hours and page size
        # specified in the request.
        # Corresponds to the JSON property `forecastHours`
        # @return [Array<Google::Apis::WeatherV1::ForecastHour>]
        attr_accessor :forecast_hours
      
        # The token to retrieve the next page. **Note:** For locations in Japan and
        # South Korea, pagination terminates after 72 hours of forecast data have been
        # returned.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
        # time-zones).
        # Corresponds to the JSON property `timeZone`
        # @return [Google::Apis::WeatherV1::TimeZone]
        attr_accessor :time_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @forecast_hours = args[:forecast_hours] if args.key?(:forecast_hours)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
        end
      end
      
      # Response for the LookupForecastMinutes RPC.
      class LookupForecastMinutesResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `overallPredictionTimeframe`
        # @return [Google::Apis::WeatherV1::Interval]
        attr_accessor :overall_prediction_timeframe
      
        # The minute-level prediction segments.
        # Corresponds to the JSON property `segments`
        # @return [Array<Google::Apis::WeatherV1::PrecipitationSegment>]
        attr_accessor :segments
      
        # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
        # time-zones).
        # Corresponds to the JSON property `timeZone`
        # @return [Google::Apis::WeatherV1::TimeZone]
        attr_accessor :time_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @overall_prediction_timeframe = args[:overall_prediction_timeframe] if args.key?(:overall_prediction_timeframe)
          @segments = args[:segments] if args.key?(:segments)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
        end
      end
      
      # Response for the LookupHistoryHours RPC.
      class LookupHistoryHoursResponse
        include Google::Apis::Core::Hashable
      
        # The hourly historical records, according to the number of hours and page size
        # specified in the request.
        # Corresponds to the JSON property `historyHours`
        # @return [Array<Google::Apis::WeatherV1::HistoryHour>]
        attr_accessor :history_hours
      
        # The token to retrieve the next page.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
        # time-zones).
        # Corresponds to the JSON property `timeZone`
        # @return [Google::Apis::WeatherV1::TimeZone]
        attr_accessor :time_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @history_hours = args[:history_hours] if args.key?(:history_hours)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
        end
      end
      
      # Response for the LookupPublicAlerts RPC.
      class LookupPublicAlertsResponse
        include Google::Apis::Core::Hashable
      
        # A token that can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The ISO_3166-1 alpha-2 code of the region corresponding to the location
        # provided in the request. The region is stated using ISO_3166-1_alpha-2.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # The public weather alert records, according to the number of alerts and page
        # size specified in the request.
        # Corresponds to the JSON property `weatherAlerts`
        # @return [Array<Google::Apis::WeatherV1::PublicAlerts>]
        attr_accessor :weather_alerts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @region_code = args[:region_code] if args.key?(:region_code)
          @weather_alerts = args[:weather_alerts] if args.key?(:weather_alerts)
        end
      end
      
      # Represents the events related to the moon (e.g. moonrise, moonset).
      class MoonEvents
        include Google::Apis::Core::Hashable
      
        # Optional. The moon phase (a.k.a. lunar phase).
        # Corresponds to the JSON property `moonPhase`
        # @return [String]
        attr_accessor :moon_phase
      
        # The time when the upper limb of the moon appears above the horizon (see https:/
        # /en.wikipedia.org/wiki/Moonrise_and_moonset). NOTE: For most cases, there'll
        # be a single moon rise time per day. In other cases, the list might be empty (e.
        # g. when the moon rises after next day midnight). However, in unique cases (e.g.
        # in polar regions), the list may contain more than one value. In these cases,
        # the values are sorted in ascending order.
        # Corresponds to the JSON property `moonriseTimes`
        # @return [Array<String>]
        attr_accessor :moonrise_times
      
        # The time when the upper limb of the moon disappears below the horizon (see
        # https://en.wikipedia.org/wiki/Moonrise_and_moonset). NOTE: For most cases,
        # there'll be a single moon set time per day. In other cases, the list might be
        # empty (e.g. when the moon sets after next day midnight). However, in unique
        # cases (e.g. in polar regions), the list may contain more than one value. In
        # these cases, the values are sorted in ascending order.
        # Corresponds to the JSON property `moonsetTimes`
        # @return [Array<String>]
        attr_accessor :moonset_times
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @moon_phase = args[:moon_phase] if args.key?(:moon_phase)
          @moonrise_times = args[:moonrise_times] if args.key?(:moonrise_times)
          @moonset_times = args[:moonset_times] if args.key?(:moonset_times)
        end
      end
      
      # Represents a set of precipitation values at a given location.
      class Precipitation
        include Google::Apis::Core::Hashable
      
        # Represents the probability of precipitation at a given location.
        # Corresponds to the JSON property `probability`
        # @return [Google::Apis::WeatherV1::PrecipitationProbability]
        attr_accessor :probability
      
        # Represents the expected amount of melted precipitation accumulated over a
        # specified time period over a specified area (reference: https://en.wikipedia.
        # org/wiki/Quantitative_precipitation_forecast) - usually abbreviated QPF for
        # short.
        # Corresponds to the JSON property `qpf`
        # @return [Google::Apis::WeatherV1::QuantitativePrecipitationForecast]
        attr_accessor :qpf
      
        # Represents the expected amount of melted precipitation accumulated over a
        # specified time period over a specified area (reference: https://en.wikipedia.
        # org/wiki/Quantitative_precipitation_forecast) - usually abbreviated QPF for
        # short.
        # Corresponds to the JSON property `snowQpf`
        # @return [Google::Apis::WeatherV1::QuantitativePrecipitationForecast]
        attr_accessor :snow_qpf
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @probability = args[:probability] if args.key?(:probability)
          @qpf = args[:qpf] if args.key?(:qpf)
          @snow_qpf = args[:snow_qpf] if args.key?(:snow_qpf)
        end
      end
      
      # Represents the probability of precipitation at a given location.
      class PrecipitationProbability
        include Google::Apis::Core::Hashable
      
        # A percentage from 0 to 100 that indicates the chances of precipitation.
        # Corresponds to the JSON property `percent`
        # @return [Fixnum]
        attr_accessor :percent
      
        # Optional. A code that indicates the type of precipitation.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @percent = args[:percent] if args.key?(:percent)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Represents a segment of precipitation forecast data.
      class PrecipitationSegment
        include Google::Apis::Core::Hashable
      
        # Precipitation intensity of the segment.
        # Corresponds to the JSON property `intensity`
        # @return [String]
        attr_accessor :intensity
      
        # The chance of precipitation. Values are in percentages ranging from 0 to 100.
        # Corresponds to the JSON property `probability`
        # @return [Fixnum]
        attr_accessor :probability
      
        # Represents the expected amount of melted precipitation accumulated over a
        # specified time period over a specified area (reference: https://en.wikipedia.
        # org/wiki/Quantitative_precipitation_forecast) - usually abbreviated QPF for
        # short.
        # Corresponds to the JSON property `qpf`
        # @return [Google::Apis::WeatherV1::QuantitativePrecipitationForecast]
        attr_accessor :qpf
      
        # Represents the expected amount of melted precipitation accumulated over a
        # specified time period over a specified area (reference: https://en.wikipedia.
        # org/wiki/Quantitative_precipitation_forecast) - usually abbreviated QPF for
        # short.
        # Corresponds to the JSON property `snowfallAmount`
        # @return [Google::Apis::WeatherV1::QuantitativePrecipitationForecast]
        attr_accessor :snowfall_amount
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `timeFrame`
        # @return [Google::Apis::WeatherV1::Interval]
        attr_accessor :time_frame
      
        # The type of precipitation.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @intensity = args[:intensity] if args.key?(:intensity)
          @probability = args[:probability] if args.key?(:probability)
          @qpf = args[:qpf] if args.key?(:qpf)
          @snowfall_amount = args[:snowfall_amount] if args.key?(:snowfall_amount)
          @time_frame = args[:time_frame] if args.key?(:time_frame)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Represents the public weather alerts.
      class PublicAlerts
        include Google::Apis::Core::Hashable
      
        # The unique identifier for this alert.
        # Corresponds to the JSON property `alertId`
        # @return [String]
        attr_accessor :alert_id
      
        # Localized variant of a text in a particular language.
        # Corresponds to the JSON property `alertTitle`
        # @return [Google::Apis::WeatherV1::LocalizedText]
        attr_accessor :alert_title
      
        # The name of the area where the alert is issued.
        # Corresponds to the JSON property `areaName`
        # @return [String]
        attr_accessor :area_name
      
        # Optional. The certainty of the alert.
        # Corresponds to the JSON property `certainty`
        # @return [String]
        attr_accessor :certainty
      
        # Represents a link to a data source.
        # Corresponds to the JSON property `dataSource`
        # @return [Google::Apis::WeatherV1::DataSource]
        attr_accessor :data_source
      
        # The latest text describing the alert as issued by the official authority.
        # Please note that while this field should be localized, it is not guaranteed
        # that it will be.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Optional. The type of weather event.
        # Corresponds to the JSON property `eventType`
        # @return [String]
        attr_accessor :event_type
      
        # The expiration time of the event.
        # Corresponds to the JSON property `expirationTime`
        # @return [String]
        attr_accessor :expiration_time
      
        # Instructions recommended by the publisher. Please note that while this field
        # should be localized, it is not guaranteed that it will be.
        # Corresponds to the JSON property `instruction`
        # @return [Array<String>]
        attr_accessor :instruction
      
        # A GeoJSON representation of the areas where the alert is issued. The GeoJSON
        # data must be in RFC 7946 format and represent either a Polygon (for a single
        # contiguous area) or a MultiPolygon (for multiple distinct areas). Example: ` "
        # type": "Polygon", "coordinates": [ [ [-1, -1], [-1, 0], [0, 0], [-1, -1] ] ] `
        # A sample MultiPolygon GeoJson string looks like: ` "type": "MultiPolygon", "
        # coordinates": [ [ [0, 0], [-1, 0], [-1, 1], [0, 0] ], [ [0, 0], [-2, 0], [-2,
        # 2], [0, 0] ] ] `
        # Corresponds to the JSON property `polygon`
        # @return [String]
        attr_accessor :polygon
      
        # Safety recommendations directive to the user, these can be provided by the
        # publisher or other authorities.
        # Corresponds to the JSON property `safetyRecommendations`
        # @return [Array<Google::Apis::WeatherV1::SafetyRecommendation>]
        attr_accessor :safety_recommendations
      
        # Optional. The severity level of the alert.
        # Corresponds to the JSON property `severity`
        # @return [String]
        attr_accessor :severity
      
        # The start time of the event.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        # The time zone offset from UTC for the location of the alert. The value is
        # formatted as a string ending in 's', e.g., "-14400s" for 4 hours behind UTC.
        # Corresponds to the JSON property `timezoneOffset`
        # @return [String]
        attr_accessor :timezone_offset
      
        # Optional. The urgency of the alert.
        # Corresponds to the JSON property `urgency`
        # @return [String]
        attr_accessor :urgency
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alert_id = args[:alert_id] if args.key?(:alert_id)
          @alert_title = args[:alert_title] if args.key?(:alert_title)
          @area_name = args[:area_name] if args.key?(:area_name)
          @certainty = args[:certainty] if args.key?(:certainty)
          @data_source = args[:data_source] if args.key?(:data_source)
          @description = args[:description] if args.key?(:description)
          @event_type = args[:event_type] if args.key?(:event_type)
          @expiration_time = args[:expiration_time] if args.key?(:expiration_time)
          @instruction = args[:instruction] if args.key?(:instruction)
          @polygon = args[:polygon] if args.key?(:polygon)
          @safety_recommendations = args[:safety_recommendations] if args.key?(:safety_recommendations)
          @severity = args[:severity] if args.key?(:severity)
          @start_time = args[:start_time] if args.key?(:start_time)
          @timezone_offset = args[:timezone_offset] if args.key?(:timezone_offset)
          @urgency = args[:urgency] if args.key?(:urgency)
        end
      end
      
      # Represents the expected amount of melted precipitation accumulated over a
      # specified time period over a specified area (reference: https://en.wikipedia.
      # org/wiki/Quantitative_precipitation_forecast) - usually abbreviated QPF for
      # short.
      class QuantitativePrecipitationForecast
        include Google::Apis::Core::Hashable
      
        # The amount of precipitation, measured as liquid water equivalent, that has
        # accumulated over a period of time.
        # Corresponds to the JSON property `quantity`
        # @return [Float]
        attr_accessor :quantity
      
        # The code of the unit used to measure the amount of accumulated precipitation.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @quantity = args[:quantity] if args.key?(:quantity)
          @unit = args[:unit] if args.key?(:unit)
        end
      end
      
      # Represents a safety recommendation.
      class SafetyRecommendation
        include Google::Apis::Core::Hashable
      
        # A directive to the user. Please note that while this field should be localized,
        # it is not guaranteed that it will be.
        # Corresponds to the JSON property `directive`
        # @return [String]
        attr_accessor :directive
      
        # An optional subtext for the directive, which may contain additional context
        # for the user. Please note that while this field should be localized, it is not
        # guaranteed that it will be.
        # Corresponds to the JSON property `subtext`
        # @return [String]
        attr_accessor :subtext
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @directive = args[:directive] if args.key?(:directive)
          @subtext = args[:subtext] if args.key?(:subtext)
        end
      end
      
      # Represents the events related to the sun (e.g. sunrise, sunset).
      class SunEvents
        include Google::Apis::Core::Hashable
      
        # The time when the sun rises. NOTE: In some unique cases (e.g. north of the
        # artic circle) there may be no sunrise time for a day. In these cases, this
        # field will be unset.
        # Corresponds to the JSON property `sunriseTime`
        # @return [String]
        attr_accessor :sunrise_time
      
        # The time when the sun sets. NOTE: In some unique cases (e.g. north of the
        # artic circle) there may be no sunset time for a day. In these cases, this
        # field will be unset.
        # Corresponds to the JSON property `sunsetTime`
        # @return [String]
        attr_accessor :sunset_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @sunrise_time = args[:sunrise_time] if args.key?(:sunrise_time)
          @sunset_time = args[:sunset_time] if args.key?(:sunset_time)
        end
      end
      
      # Represents a temperature value.
      class Temperature
        include Google::Apis::Core::Hashable
      
        # The temperature value (in degrees) in the specified unit.
        # Corresponds to the JSON property `degrees`
        # @return [Float]
        attr_accessor :degrees
      
        # Optional. The code for the unit used to measure the temperature value.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @degrees = args[:degrees] if args.key?(:degrees)
          @unit = args[:unit] if args.key?(:unit)
        end
      end
      
      # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
      # time-zones).
      class TimeZone
        include Google::Apis::Core::Hashable
      
        # IANA Time Zone Database time zone. For example "America/New_York".
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Optional. IANA Time Zone Database version number. For example "2019a".
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Represents visibility conditions, the distance at which objects can be
      # discerned.
      class Visibility
        include Google::Apis::Core::Hashable
      
        # The visibility distance in the specified unit.
        # Corresponds to the JSON property `distance`
        # @return [Float]
        attr_accessor :distance
      
        # The code that represents the unit used to measure the distance.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @distance = args[:distance] if args.key?(:distance)
          @unit = args[:unit] if args.key?(:unit)
        end
      end
      
      # Represents a weather condition for a given location at a given period of time.
      # Disclaimer: Weather icons and condition codes are subject to change. Google
      # may introduce new codes and icons or update existing ones as needed. We
      # encourage you to refer to this documentation regularly for the most up-to-date
      # information.
      class WeatherCondition
        include Google::Apis::Core::Hashable
      
        # Localized variant of a text in a particular language.
        # Corresponds to the JSON property `description`
        # @return [Google::Apis::WeatherV1::LocalizedText]
        attr_accessor :description
      
        # The base URI for the icon not including the file type extension. To display
        # the icon, append a theme if desired and the file type extension (`.png` or `.
        # svg`) to this URI. By default, the icon is light themed, but `_dark` can be
        # appended for dark mode. For example: "https://maps.gstatic.com/weather/v1/dust.
        # svg" or "https://maps.gstatic.com/weather/v1/dust_dark.svg", where `
        # icon_base_uri` is "https://maps.gstatic.com/weather/v1/dust". **Note:** For
        # weather condition types returned only in Japan and South Korea, `icon_base_uri`
        # returns the `not_available` icon URI.
        # Corresponds to the JSON property `iconBaseUri`
        # @return [String]
        attr_accessor :icon_base_uri
      
        # The type of weather condition.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @icon_base_uri = args[:icon_base_uri] if args.key?(:icon_base_uri)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Represents a set of wind properties.
      class Wind
        include Google::Apis::Core::Hashable
      
        # Represents the direction from which the wind originates.
        # Corresponds to the JSON property `direction`
        # @return [Google::Apis::WeatherV1::WindDirection]
        attr_accessor :direction
      
        # Represents the speed of the wind.
        # Corresponds to the JSON property `gust`
        # @return [Google::Apis::WeatherV1::WindSpeed]
        attr_accessor :gust
      
        # Represents the speed of the wind.
        # Corresponds to the JSON property `speed`
        # @return [Google::Apis::WeatherV1::WindSpeed]
        attr_accessor :speed
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @direction = args[:direction] if args.key?(:direction)
          @gust = args[:gust] if args.key?(:gust)
          @speed = args[:speed] if args.key?(:speed)
        end
      end
      
      # Represents the direction from which the wind originates.
      class WindDirection
        include Google::Apis::Core::Hashable
      
        # Optional. The code that represents the cardinal direction from which the wind
        # is blowing.
        # Corresponds to the JSON property `cardinal`
        # @return [String]
        attr_accessor :cardinal
      
        # The direction of the wind in degrees (values from 0 to 360).
        # Corresponds to the JSON property `degrees`
        # @return [Fixnum]
        attr_accessor :degrees
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cardinal = args[:cardinal] if args.key?(:cardinal)
          @degrees = args[:degrees] if args.key?(:degrees)
        end
      end
      
      # Represents the speed of the wind.
      class WindSpeed
        include Google::Apis::Core::Hashable
      
        # Optional. The code that represents the unit used to measure the wind speed.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        # The value of the wind speed.
        # Corresponds to the JSON property `value`
        # @return [Float]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @unit = args[:unit] if args.key?(:unit)
          @value = args[:value] if args.key?(:value)
        end
      end
    end
  end
end
