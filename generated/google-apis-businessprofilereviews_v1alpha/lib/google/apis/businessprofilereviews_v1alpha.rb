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

require 'google/apis/businessprofilereviews_v1alpha/service.rb'
require 'google/apis/businessprofilereviews_v1alpha/classes.rb'
require 'google/apis/businessprofilereviews_v1alpha/representations.rb'
require 'google/apis/businessprofilereviews_v1alpha/gem_version.rb'

module Google
  module Apis
    # Business Profile Reviews API
    #
    # The Business Profile Reviews API provides access to the reviews of business
    # locations on Google, their review summaries, and the owners' replies to
    # reviews. Projects that have a quota of 0 after enabling the API need to
    # request Business Profile API access at https://developers.google.com/my-
    # business/content/prereqs#request-access.
    #
    # @see https://developers.google.com/my-business/
    module BusinessprofilereviewsV1alpha
      # Version of the Business Profile Reviews API this client connects to.
      # This is NOT the gem version.
      VERSION = 'V1alpha'
    end
  end
end
