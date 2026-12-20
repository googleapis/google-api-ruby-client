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

require 'google/apis/colaboratory_v1/service.rb'
require 'google/apis/colaboratory_v1/classes.rb'
require 'google/apis/colaboratory_v1/representations.rb'
require 'google/apis/colaboratory_v1/gem_version.rb'

module Google
  module Apis
    # Colab API
    #
    # The Colab API lets you programmatically manage Colab runtimes.
    #
    # @see https://developers.google.com/colab/api/reference/rest
    module ColaboratoryV1
      # Version of the Colab API this client connects to.
      # This is NOT the gem version.
      VERSION = 'V1'

      # Read, write, and delete your Colab resources
      AUTH_COLABORATORY = 'https://www.googleapis.com/auth/colaboratory'
    end
  end
end
