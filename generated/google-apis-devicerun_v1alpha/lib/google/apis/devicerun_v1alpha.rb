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

require 'google/apis/devicerun_v1alpha/service.rb'
require 'google/apis/devicerun_v1alpha/classes.rb'
require 'google/apis/devicerun_v1alpha/representations.rb'
require 'google/apis/devicerun_v1alpha/gem_version.rb'

module Google
  module Apis
    # Device Run API
    #
    # The Device Run API allows management, scheduling, and execution of automated
    # sessions and workloads across device catalogs.
    #
    # @see https://docs.cloud.google.com/developer-device-platform/device-run
    module DevicerunV1alpha
      # Version of the Device Run API this client connects to.
      # This is NOT the gem version.
      VERSION = 'V1alpha'

      # See, edit, configure, and delete your Google Cloud data and see the email address for your Google Account.
      AUTH_CLOUD_PLATFORM = 'https://www.googleapis.com/auth/cloud-platform'

      # View your data across Google Cloud services and see the email address of your Google Account
      AUTH_CLOUD_PLATFORM_READ_ONLY = 'https://www.googleapis.com/auth/cloud-platform.read-only'

      # See, edit, configure, and delete your Google Cloud Developer Device Platform data and see the email address for your Google Account
      AUTH_DEVELOPER_DEVICE_PLATFORM = 'https://www.googleapis.com/auth/developer-device-platform'

      # See your Google Cloud Developer Device Platform data and the email address of your Google Account
      AUTH_DEVELOPER_DEVICE_PLATFORM_READONLY = 'https://www.googleapis.com/auth/developer-device-platform.readonly'
    end
  end
end
