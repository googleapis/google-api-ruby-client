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
      
      class AirPressure
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CurrentConditionsHistory
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DataSource
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Date
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DateTime
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ForecastDay
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ForecastDayPart
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ForecastHour
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HistoryHour
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpBody
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class IceThickness
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Interval
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LocalizedText
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookupCurrentConditionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookupForecastDaysResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookupForecastHoursResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookupForecastMinutesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookupHistoryHoursResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookupPublicAlertsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MoonEvents
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Precipitation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PrecipitationProbability
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PrecipitationSegment
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PublicAlerts
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QuantitativePrecipitationForecast
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SafetyRecommendation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SunEvents
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Temperature
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TimeZone
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Visibility
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WeatherCondition
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Wind
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WindDirection
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WindSpeed
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AirPressure
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :mean_sea_level_millibars, as: 'meanSeaLevelMillibars'
        end
      end
      
      class CurrentConditionsHistory
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :max_temperature, as: 'maxTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :min_temperature, as: 'minTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :qpf, as: 'qpf', class: Google::Apis::WeatherV1::QuantitativePrecipitationForecast, decorator: Google::Apis::WeatherV1::QuantitativePrecipitationForecast::Representation
      
          property :snow_qpf, as: 'snowQpf', class: Google::Apis::WeatherV1::QuantitativePrecipitationForecast, decorator: Google::Apis::WeatherV1::QuantitativePrecipitationForecast::Representation
      
          property :temperature_change, as: 'temperatureChange', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
        end
      end
      
      class DataSource
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authority_uri, as: 'authorityUri'
          property :name, as: 'name'
          property :publisher, as: 'publisher'
        end
      end
      
      class Date
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :day, as: 'day'
          property :month, as: 'month'
          property :year, as: 'year'
        end
      end
      
      class DateTime
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :day, as: 'day'
          property :hours, as: 'hours'
          property :minutes, as: 'minutes'
          property :month, as: 'month'
          property :nanos, as: 'nanos'
          property :seconds, as: 'seconds'
          property :time_zone, as: 'timeZone', class: Google::Apis::WeatherV1::TimeZone, decorator: Google::Apis::WeatherV1::TimeZone::Representation
      
          property :utc_offset, as: 'utcOffset'
          property :year, as: 'year'
        end
      end
      
      class ForecastDay
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :daytime_forecast, as: 'daytimeForecast', class: Google::Apis::WeatherV1::ForecastDayPart, decorator: Google::Apis::WeatherV1::ForecastDayPart::Representation
      
          property :display_date, as: 'displayDate', class: Google::Apis::WeatherV1::Date, decorator: Google::Apis::WeatherV1::Date::Representation
      
          property :feels_like_max_temperature, as: 'feelsLikeMaxTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :feels_like_min_temperature, as: 'feelsLikeMinTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :full_day_forecast, as: 'fullDayForecast', class: Google::Apis::WeatherV1::ForecastDayPart, decorator: Google::Apis::WeatherV1::ForecastDayPart::Representation
      
          property :interval, as: 'interval', class: Google::Apis::WeatherV1::Interval, decorator: Google::Apis::WeatherV1::Interval::Representation
      
          property :max_heat_index, as: 'maxHeatIndex', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :max_temperature, as: 'maxTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :min_temperature, as: 'minTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :moon_events, as: 'moonEvents', class: Google::Apis::WeatherV1::MoonEvents, decorator: Google::Apis::WeatherV1::MoonEvents::Representation
      
          property :nighttime_forecast, as: 'nighttimeForecast', class: Google::Apis::WeatherV1::ForecastDayPart, decorator: Google::Apis::WeatherV1::ForecastDayPart::Representation
      
          property :sun_events, as: 'sunEvents', class: Google::Apis::WeatherV1::SunEvents, decorator: Google::Apis::WeatherV1::SunEvents::Representation
      
        end
      end
      
      class ForecastDayPart
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cloud_cover, as: 'cloudCover'
          property :ice_thickness, as: 'iceThickness', class: Google::Apis::WeatherV1::IceThickness, decorator: Google::Apis::WeatherV1::IceThickness::Representation
      
          property :interval, as: 'interval', class: Google::Apis::WeatherV1::Interval, decorator: Google::Apis::WeatherV1::Interval::Representation
      
          property :precipitation, as: 'precipitation', class: Google::Apis::WeatherV1::Precipitation, decorator: Google::Apis::WeatherV1::Precipitation::Representation
      
          property :relative_humidity, as: 'relativeHumidity'
          property :thunderstorm_probability, as: 'thunderstormProbability'
          property :uv_index, as: 'uvIndex'
          property :weather_condition, as: 'weatherCondition', class: Google::Apis::WeatherV1::WeatherCondition, decorator: Google::Apis::WeatherV1::WeatherCondition::Representation
      
          property :wind, as: 'wind', class: Google::Apis::WeatherV1::Wind, decorator: Google::Apis::WeatherV1::Wind::Representation
      
        end
      end
      
      class ForecastHour
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :air_pressure, as: 'airPressure', class: Google::Apis::WeatherV1::AirPressure, decorator: Google::Apis::WeatherV1::AirPressure::Representation
      
          property :cloud_cover, as: 'cloudCover'
          property :dew_point, as: 'dewPoint', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :display_date_time, as: 'displayDateTime', class: Google::Apis::WeatherV1::DateTime, decorator: Google::Apis::WeatherV1::DateTime::Representation
      
          property :feels_like_temperature, as: 'feelsLikeTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :heat_index, as: 'heatIndex', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :ice_thickness, as: 'iceThickness', class: Google::Apis::WeatherV1::IceThickness, decorator: Google::Apis::WeatherV1::IceThickness::Representation
      
          property :interval, as: 'interval', class: Google::Apis::WeatherV1::Interval, decorator: Google::Apis::WeatherV1::Interval::Representation
      
          property :is_daytime, as: 'isDaytime'
          property :precipitation, as: 'precipitation', class: Google::Apis::WeatherV1::Precipitation, decorator: Google::Apis::WeatherV1::Precipitation::Representation
      
          property :relative_humidity, as: 'relativeHumidity'
          property :temperature, as: 'temperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :thunderstorm_probability, as: 'thunderstormProbability'
          property :uv_index, as: 'uvIndex'
          property :visibility, as: 'visibility', class: Google::Apis::WeatherV1::Visibility, decorator: Google::Apis::WeatherV1::Visibility::Representation
      
          property :weather_condition, as: 'weatherCondition', class: Google::Apis::WeatherV1::WeatherCondition, decorator: Google::Apis::WeatherV1::WeatherCondition::Representation
      
          property :wet_bulb_temperature, as: 'wetBulbTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :wind, as: 'wind', class: Google::Apis::WeatherV1::Wind, decorator: Google::Apis::WeatherV1::Wind::Representation
      
          property :wind_chill, as: 'windChill', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
        end
      end
      
      class HistoryHour
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :air_pressure, as: 'airPressure', class: Google::Apis::WeatherV1::AirPressure, decorator: Google::Apis::WeatherV1::AirPressure::Representation
      
          property :cloud_cover, as: 'cloudCover'
          property :dew_point, as: 'dewPoint', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :display_date_time, as: 'displayDateTime', class: Google::Apis::WeatherV1::DateTime, decorator: Google::Apis::WeatherV1::DateTime::Representation
      
          property :feels_like_temperature, as: 'feelsLikeTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :heat_index, as: 'heatIndex', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :ice_thickness, as: 'iceThickness', class: Google::Apis::WeatherV1::IceThickness, decorator: Google::Apis::WeatherV1::IceThickness::Representation
      
          property :interval, as: 'interval', class: Google::Apis::WeatherV1::Interval, decorator: Google::Apis::WeatherV1::Interval::Representation
      
          property :is_daytime, as: 'isDaytime'
          property :precipitation, as: 'precipitation', class: Google::Apis::WeatherV1::Precipitation, decorator: Google::Apis::WeatherV1::Precipitation::Representation
      
          property :relative_humidity, as: 'relativeHumidity'
          property :temperature, as: 'temperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :thunderstorm_probability, as: 'thunderstormProbability'
          property :uv_index, as: 'uvIndex'
          property :visibility, as: 'visibility', class: Google::Apis::WeatherV1::Visibility, decorator: Google::Apis::WeatherV1::Visibility::Representation
      
          property :weather_condition, as: 'weatherCondition', class: Google::Apis::WeatherV1::WeatherCondition, decorator: Google::Apis::WeatherV1::WeatherCondition::Representation
      
          property :wet_bulb_temperature, as: 'wetBulbTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :wind, as: 'wind', class: Google::Apis::WeatherV1::Wind, decorator: Google::Apis::WeatherV1::Wind::Representation
      
          property :wind_chill, as: 'windChill', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
        end
      end
      
      class HttpBody
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_type, as: 'contentType'
          property :data, :base64 => true, as: 'data'
          collection :extensions, as: 'extensions'
        end
      end
      
      class IceThickness
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :thickness, as: 'thickness'
          property :unit, as: 'unit'
        end
      end
      
      class Interval
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_time, as: 'endTime'
          property :start_time, as: 'startTime'
        end
      end
      
      class LocalizedText
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language_code, as: 'languageCode'
          property :text, as: 'text'
        end
      end
      
      class LookupCurrentConditionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :air_pressure, as: 'airPressure', class: Google::Apis::WeatherV1::AirPressure, decorator: Google::Apis::WeatherV1::AirPressure::Representation
      
          property :cloud_cover, as: 'cloudCover'
          property :current_conditions_history, as: 'currentConditionsHistory', class: Google::Apis::WeatherV1::CurrentConditionsHistory, decorator: Google::Apis::WeatherV1::CurrentConditionsHistory::Representation
      
          property :current_time, as: 'currentTime'
          property :dew_point, as: 'dewPoint', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :feels_like_temperature, as: 'feelsLikeTemperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :heat_index, as: 'heatIndex', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :is_daytime, as: 'isDaytime'
          property :precipitation, as: 'precipitation', class: Google::Apis::WeatherV1::Precipitation, decorator: Google::Apis::WeatherV1::Precipitation::Representation
      
          property :relative_humidity, as: 'relativeHumidity'
          property :temperature, as: 'temperature', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
          property :thunderstorm_probability, as: 'thunderstormProbability'
          property :time_zone, as: 'timeZone', class: Google::Apis::WeatherV1::TimeZone, decorator: Google::Apis::WeatherV1::TimeZone::Representation
      
          property :uv_index, as: 'uvIndex'
          property :visibility, as: 'visibility', class: Google::Apis::WeatherV1::Visibility, decorator: Google::Apis::WeatherV1::Visibility::Representation
      
          property :weather_condition, as: 'weatherCondition', class: Google::Apis::WeatherV1::WeatherCondition, decorator: Google::Apis::WeatherV1::WeatherCondition::Representation
      
          property :wind, as: 'wind', class: Google::Apis::WeatherV1::Wind, decorator: Google::Apis::WeatherV1::Wind::Representation
      
          property :wind_chill, as: 'windChill', class: Google::Apis::WeatherV1::Temperature, decorator: Google::Apis::WeatherV1::Temperature::Representation
      
        end
      end
      
      class LookupForecastDaysResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :forecast_days, as: 'forecastDays', class: Google::Apis::WeatherV1::ForecastDay, decorator: Google::Apis::WeatherV1::ForecastDay::Representation
      
          property :next_page_token, as: 'nextPageToken'
          property :time_zone, as: 'timeZone', class: Google::Apis::WeatherV1::TimeZone, decorator: Google::Apis::WeatherV1::TimeZone::Representation
      
        end
      end
      
      class LookupForecastHoursResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :forecast_hours, as: 'forecastHours', class: Google::Apis::WeatherV1::ForecastHour, decorator: Google::Apis::WeatherV1::ForecastHour::Representation
      
          property :next_page_token, as: 'nextPageToken'
          property :time_zone, as: 'timeZone', class: Google::Apis::WeatherV1::TimeZone, decorator: Google::Apis::WeatherV1::TimeZone::Representation
      
        end
      end
      
      class LookupForecastMinutesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          property :overall_prediction_timeframe, as: 'overallPredictionTimeframe', class: Google::Apis::WeatherV1::Interval, decorator: Google::Apis::WeatherV1::Interval::Representation
      
          collection :segments, as: 'segments', class: Google::Apis::WeatherV1::PrecipitationSegment, decorator: Google::Apis::WeatherV1::PrecipitationSegment::Representation
      
          property :time_zone, as: 'timeZone', class: Google::Apis::WeatherV1::TimeZone, decorator: Google::Apis::WeatherV1::TimeZone::Representation
      
        end
      end
      
      class LookupHistoryHoursResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :history_hours, as: 'historyHours', class: Google::Apis::WeatherV1::HistoryHour, decorator: Google::Apis::WeatherV1::HistoryHour::Representation
      
          property :next_page_token, as: 'nextPageToken'
          property :time_zone, as: 'timeZone', class: Google::Apis::WeatherV1::TimeZone, decorator: Google::Apis::WeatherV1::TimeZone::Representation
      
        end
      end
      
      class LookupPublicAlertsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          property :region_code, as: 'regionCode'
          collection :weather_alerts, as: 'weatherAlerts', class: Google::Apis::WeatherV1::PublicAlerts, decorator: Google::Apis::WeatherV1::PublicAlerts::Representation
      
        end
      end
      
      class MoonEvents
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :moon_phase, as: 'moonPhase'
          collection :moonrise_times, as: 'moonriseTimes'
          collection :moonset_times, as: 'moonsetTimes'
        end
      end
      
      class Precipitation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :probability, as: 'probability', class: Google::Apis::WeatherV1::PrecipitationProbability, decorator: Google::Apis::WeatherV1::PrecipitationProbability::Representation
      
          property :qpf, as: 'qpf', class: Google::Apis::WeatherV1::QuantitativePrecipitationForecast, decorator: Google::Apis::WeatherV1::QuantitativePrecipitationForecast::Representation
      
          property :snow_qpf, as: 'snowQpf', class: Google::Apis::WeatherV1::QuantitativePrecipitationForecast, decorator: Google::Apis::WeatherV1::QuantitativePrecipitationForecast::Representation
      
        end
      end
      
      class PrecipitationProbability
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :percent, as: 'percent'
          property :type, as: 'type'
        end
      end
      
      class PrecipitationSegment
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :intensity, as: 'intensity'
          property :probability, as: 'probability'
          property :qpf, as: 'qpf', class: Google::Apis::WeatherV1::QuantitativePrecipitationForecast, decorator: Google::Apis::WeatherV1::QuantitativePrecipitationForecast::Representation
      
          property :snowfall_amount, as: 'snowfallAmount', class: Google::Apis::WeatherV1::QuantitativePrecipitationForecast, decorator: Google::Apis::WeatherV1::QuantitativePrecipitationForecast::Representation
      
          property :time_frame, as: 'timeFrame', class: Google::Apis::WeatherV1::Interval, decorator: Google::Apis::WeatherV1::Interval::Representation
      
          property :type, as: 'type'
        end
      end
      
      class PublicAlerts
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :alert_id, as: 'alertId'
          property :alert_title, as: 'alertTitle', class: Google::Apis::WeatherV1::LocalizedText, decorator: Google::Apis::WeatherV1::LocalizedText::Representation
      
          property :area_name, as: 'areaName'
          property :certainty, as: 'certainty'
          property :data_source, as: 'dataSource', class: Google::Apis::WeatherV1::DataSource, decorator: Google::Apis::WeatherV1::DataSource::Representation
      
          property :description, as: 'description'
          property :event_type, as: 'eventType'
          property :expiration_time, as: 'expirationTime'
          collection :instruction, as: 'instruction'
          property :polygon, as: 'polygon'
          collection :safety_recommendations, as: 'safetyRecommendations', class: Google::Apis::WeatherV1::SafetyRecommendation, decorator: Google::Apis::WeatherV1::SafetyRecommendation::Representation
      
          property :severity, as: 'severity'
          property :start_time, as: 'startTime'
          property :timezone_offset, as: 'timezoneOffset'
          property :urgency, as: 'urgency'
        end
      end
      
      class QuantitativePrecipitationForecast
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :quantity, as: 'quantity'
          property :unit, as: 'unit'
        end
      end
      
      class SafetyRecommendation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :directive, as: 'directive'
          property :subtext, as: 'subtext'
        end
      end
      
      class SunEvents
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :sunrise_time, as: 'sunriseTime'
          property :sunset_time, as: 'sunsetTime'
        end
      end
      
      class Temperature
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :degrees, as: 'degrees'
          property :unit, as: 'unit'
        end
      end
      
      class TimeZone
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :version, as: 'version'
        end
      end
      
      class Visibility
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :distance, as: 'distance'
          property :unit, as: 'unit'
        end
      end
      
      class WeatherCondition
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :description, as: 'description', class: Google::Apis::WeatherV1::LocalizedText, decorator: Google::Apis::WeatherV1::LocalizedText::Representation
      
          property :icon_base_uri, as: 'iconBaseUri'
          property :type, as: 'type'
        end
      end
      
      class Wind
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :direction, as: 'direction', class: Google::Apis::WeatherV1::WindDirection, decorator: Google::Apis::WeatherV1::WindDirection::Representation
      
          property :gust, as: 'gust', class: Google::Apis::WeatherV1::WindSpeed, decorator: Google::Apis::WeatherV1::WindSpeed::Representation
      
          property :speed, as: 'speed', class: Google::Apis::WeatherV1::WindSpeed, decorator: Google::Apis::WeatherV1::WindSpeed::Representation
      
        end
      end
      
      class WindDirection
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cardinal, as: 'cardinal'
          property :degrees, as: 'degrees'
        end
      end
      
      class WindSpeed
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :unit, as: 'unit'
          property :value, as: 'value'
        end
      end
    end
  end
end
