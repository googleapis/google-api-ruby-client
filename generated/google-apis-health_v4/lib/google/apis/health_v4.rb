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

require 'google/apis/health_v4/service.rb'
require 'google/apis/health_v4/classes.rb'
require 'google/apis/health_v4/representations.rb'
require 'google/apis/health_v4/gem_version.rb'

module Google
  module Apis
    # Google Health API
    #
    # The Google Health API lets you view and manage health and fitness metrics and
    # measurement data.
    #
    # @see https://developers.google.com/health
    module HealthV4
      # Version of the Google Health API this client connects to.
      # This is NOT the gem version.
      VERSION = 'V4'

      # See, edit, configure, and delete your Google Cloud data and see the email address for your Google Account.
      AUTH_CLOUD_PLATFORM = 'https://www.googleapis.com/auth/cloud-platform'

      # See your Google Health activity and fitness data
      AUTH_GOOGLEHEALTH_ACTIVITY_AND_FITNESS_READONLY = 'https://www.googleapis.com/auth/googlehealth.activity_and_fitness.readonly'

      # Add activity and fitness data to Google Health, and edit or delete the data it adds.
      AUTH_GOOGLEHEALTH_ACTIVITY_AND_FITNESS_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.activity_and_fitness.writeonly'

      # See your Google Health ECG data
      AUTH_GOOGLEHEALTH_ECG_READONLY = 'https://www.googleapis.com/auth/googlehealth.ecg.readonly'

      # See your Google Health health metrics and measurement data
      AUTH_GOOGLEHEALTH_HEALTH_METRICS_AND_MEASUREMENTS_READONLY = 'https://www.googleapis.com/auth/googlehealth.health_metrics_and_measurements.readonly'

      # Add health metric and measurements data to Google Health, and edit or delete the data it adds.
      AUTH_GOOGLEHEALTH_HEALTH_METRICS_AND_MEASUREMENTS_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.health_metrics_and_measurements.writeonly'

      # See your Google Health Irregular Rhythm Notifications data
      AUTH_GOOGLEHEALTH_IRN_READONLY = 'https://www.googleapis.com/auth/googlehealth.irn.readonly'

      # See exercise GPS location data in Google Health
      AUTH_GOOGLEHEALTH_LOCATION_READONLY = 'https://www.googleapis.com/auth/googlehealth.location.readonly'

      # See your Google Health logged symptoms data
      AUTH_GOOGLEHEALTH_LOGGED_SYMPTOMS_READONLY = 'https://www.googleapis.com/auth/googlehealth.logged_symptoms.readonly'

      # Add logged symptoms data to Google Health, and edit or delete the data it adds
      AUTH_GOOGLEHEALTH_LOGGED_SYMPTOMS_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.logged_symptoms.writeonly'

      # See your Google Health mindfulness data
      AUTH_GOOGLEHEALTH_MINDFULNESS_READONLY = 'https://www.googleapis.com/auth/googlehealth.mindfulness.readonly'

      # Add mindfulness data to Google Health, and edit or delete the data it adds
      AUTH_GOOGLEHEALTH_MINDFULNESS_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.mindfulness.writeonly'

      # Add nutrition data to Google Health, and edit or delete the data it adds.
      AUTH_GOOGLEHEALTH_NUTRITION_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.nutrition.writeonly'

      # See your Google Health pregnancy data
      AUTH_GOOGLEHEALTH_PREGNANCY_READONLY = 'https://www.googleapis.com/auth/googlehealth.pregnancy.readonly'

      # Add pregnancy data to Google Health, and edit or delete the data it adds
      AUTH_GOOGLEHEALTH_PREGNANCY_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.pregnancy.writeonly'

      # See your Google Health profile data
      AUTH_GOOGLEHEALTH_PROFILE_READONLY = 'https://www.googleapis.com/auth/googlehealth.profile.readonly'

      # Add profile data to Google Health, and edit or delete the data it adds.
      AUTH_GOOGLEHEALTH_PROFILE_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.profile.writeonly'

      # See your Google Health reproductive health data
      AUTH_GOOGLEHEALTH_REPRODUCTIVE_HEALTH_READONLY = 'https://www.googleapis.com/auth/googlehealth.reproductive_health.readonly'

      # Add reproductive health data to Google Health, and edit or delete the data it adds
      AUTH_GOOGLEHEALTH_REPRODUCTIVE_HEALTH_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.reproductive_health.writeonly'

      # See your Google Health settings
      AUTH_GOOGLEHEALTH_SETTINGS_READONLY = 'https://www.googleapis.com/auth/googlehealth.settings.readonly'

      # Add settings data to Google Health, and edit or delete the data it adds.
      AUTH_GOOGLEHEALTH_SETTINGS_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.settings.writeonly'

      # See your Google Health sexual health data
      AUTH_GOOGLEHEALTH_SEXUAL_HEALTH_READONLY = 'https://www.googleapis.com/auth/googlehealth.sexual_health.readonly'

      # Add sexual health data to Google Health, and edit or delete the data it adds
      AUTH_GOOGLEHEALTH_SEXUAL_HEALTH_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.sexual_health.writeonly'

      # See your Google Health sleep data
      AUTH_GOOGLEHEALTH_SLEEP_READONLY = 'https://www.googleapis.com/auth/googlehealth.sleep.readonly'

      # Add sleep data to Google Health, and edit or delete the data it adds.
      AUTH_GOOGLEHEALTH_SLEEP_WRITEONLY = 'https://www.googleapis.com/auth/googlehealth.sleep.writeonly'
    end
  end
end
