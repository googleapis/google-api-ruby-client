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
    module FirebaseappcheckV1beta
      
      # An app's App Attest configuration object. This configuration controls certain
      # properties of the `AppCheckToken` returned by ExchangeAppAttestAttestation and
      # ExchangeAppAttestAssertion, such as its ttl. Note that the Team ID registered
      # with your app is used as part of the validation process. Please register it
      # via the Firebase Console or programmatically via the [Firebase Management
      # Service](https://firebase.google.com/docs/projects/api/reference/rest/v1beta1/
      # projects.iosApps/patch).
      class GoogleFirebaseAppcheckV1betaAppAttestConfig
        include Google::Apis::Core::Hashable
      
        # This checksum is computed by the server based on the value of other fields,
        # and may be sent on update and delete requests to ensure the client has an up-
        # to-date value before proceeding. This etag is strongly validated as defined by
        # RFC 7232.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Required. The relative resource name of the App Attest configuration object,
        # in the format: ``` projects/`project_number`/apps/`app_id`/appAttestConfig ```
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Specifies the duration for which App Check tokens exchanged from App Attest
        # artifacts will be valid. If unset, a default value of 1 hour is assumed. Must
        # be between 30 minutes and 7 days, inclusive.
        # Corresponds to the JSON property `tokenTtl`
        # @return [String]
        attr_accessor :token_ttl
      
        # Output only. Timestamp when this App Attest configuration object was most
        # recently updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @etag = args[:etag] if args.key?(:etag)
          @name = args[:name] if args.key?(:name)
          @token_ttl = args[:token_ttl] if args.key?(:token_ttl)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Encapsulates an *App Check token*, which are used to access backend services
      # protected by App Check.
      class GoogleFirebaseAppcheckV1betaAppCheckToken
        include Google::Apis::Core::Hashable
      
        # The App Check token. App Check tokens are signed [JWTs](https://www.rfc-editor.
        # org/info/rfc7519/) containing claims that identify the attested app and GCP
        # project. This token is used to access Google services protected by App Check.
        # These tokens can also be [verified by your own custom backends](https://
        # firebase.google.com/docs/app-check/custom-resource-backend) using the Firebase
        # Admin SDK or third-party libraries.
        # Corresponds to the JSON property `attestationToken`
        # @return [String]
        attr_accessor :attestation_token
      
        # The App Check token. App Check tokens are signed [JWTs](https://www.rfc-editor.
        # org/info/rfc7519/) containing claims that identify the attested app and GCP
        # project. This token is used to access Google services protected by App Check.
        # These tokens can also be [verified by your own custom backends](https://
        # firebase.google.com/docs/app-check/custom-resource-backend) using the Firebase
        # Admin SDK or third-party libraries.
        # Corresponds to the JSON property `token`
        # @return [String]
        attr_accessor :token
      
        # The duration from the time this token is minted until its expiration. This
        # field is intended to ease client-side token management, since the client may
        # have clock skew, but is still able to accurately measure a duration.
        # Corresponds to the JSON property `ttl`
        # @return [String]
        attr_accessor :ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attestation_token = args[:attestation_token] if args.key?(:attestation_token)
          @token = args[:token] if args.key?(:token)
          @ttl = args[:ttl] if args.key?(:ttl)
        end
      end
      
      # Encapsulates an *App Check token*, which are used to access Firebase services
      # protected by App Check.
      class GoogleFirebaseAppcheckV1betaAttestationTokenResponse
        include Google::Apis::Core::Hashable
      
        # An App Check token. App Check tokens are signed [JWTs](https://www.rfc-editor.
        # org/info/rfc7519/) containing claims that identify the attested app and
        # Firebase project. This token is used to access Firebase services protected by
        # App Check.
        # Corresponds to the JSON property `attestationToken`
        # @return [String]
        attr_accessor :attestation_token
      
        # The duration from the time this token is minted until its expiration. This
        # field is intended to ease client-side token management, since the client may
        # have clock skew, but is still able to accurately measure a duration.
        # Corresponds to the JSON property `ttl`
        # @return [String]
        attr_accessor :ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attestation_token = args[:attestation_token] if args.key?(:attestation_token)
          @ttl = args[:ttl] if args.key?(:ttl)
        end
      end
      
      # An **enforcement automation** is useful for automatically enforcing a service
      # or a resource policy within a service when a certain condition is met. For
      # example, you may create an automation that automatically turns on enforcement
      # for your Cloud Firestore service at a specified timestamp in the future. For
      # your security, an automation object may be created by the system in order to
      # protect sensitive services by default. These *system-created* automations can
      # be opted out, if you so choose, by calling the SuspendAutomation method on
      # them. Suspending a system-created automation is not recommended, but is
      # supported for advanced use cases. The system will not execute nor modify any
      # suspended automations. Also, system-created automations **cannot** be deleted,
      # but can be freely modified, which is also not recommended, as the system may
      # later overwrite your changes with its own default settings without notice (
      # assuming it has not been suspended). An automation's condition is evaluated
      # periodically; the frequency of this periodic evaluation depends on the exact
      # condition. While the details are unspecified, evaluations will be conducted
      # reasonably frequently so that a satisfied condition will be detected in a
      # timely fashion. Once a condition has been detected to be satisfied, the
      # enforcement action will be executed immediately. Currently, the only
      # enforcement action supported is to **enforce** App Check protections on the
      # associated parent service or parent resource policy. Once executed, the
      # automation becomes immutable, and serves as a historical record of that
      # execution. Its `update_time` field will be populated with the timestamp at
      # which the execution occurred, and its `state` field will be set to `SUCCEEDED`.
      # Successful automations not created by the system can still be deleted. If,
      # during the evaluation or execution of an automation, App Check discovers that
      # it is no longer possible for the service or resource to receive App Check
      # protection, App Check may suspend your automation without warning. For example,
      # if you have disabled a service, or have deleted all resources within a
      # service, and that service does not support storing your App Check preferences
      # while it is in such a state, then an automation created for this service may
      # be suspended. Please ensure that the service or resource is correctly
      # configured and operating normally throughout the lifetime of the automation to
      # avoid suspension.
      class GoogleFirebaseAppcheckV1betaAutomation
        include Google::Apis::Core::Hashable
      
        # Output only. Timestamp at which this automation object was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # This checksum is computed by the server based on the value of other fields,
        # and may be sent on update and delete requests to ensure the client has an up-
        # to-date value before proceeding. This etag is strongly validated as defined by
        # RFC 7232.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Identifier. The relative resource name of the automation object, in one of the
        # following supported formats: ``` projects/`project_number`/services/`
        # service_id`/automations/`automation_id` projects/`project_number`/services/`
        # service_id`/resourcePolicies/`resource_policy_id`/automations/`automation_id` `
        # ``
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The original creator of this automation object.
        # Corresponds to the JSON property `origin`
        # @return [String]
        attr_accessor :origin
      
        # Output only. The state that this automation object is currently in.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # A condition that is satisfied if the current time is greater than or equal to
        # the specified timestamp.
        # Corresponds to the JSON property `triggerTime`
        # @return [String]
        attr_accessor :trigger_time
      
        # Output only. Timestamp at which this automation object was most recently
        # updated, either by the system or by the user. If this automation has already
        # been executed, this field indicates the exact timestamp at which it was
        # executed.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @etag = args[:etag] if args.key?(:etag)
          @name = args[:name] if args.key?(:name)
          @origin = args[:origin] if args.key?(:origin)
          @state = args[:state] if args.key?(:state)
          @trigger_time = args[:trigger_time] if args.key?(:trigger_time)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Response message for the BatchGetAppAttestConfigs method.
      class GoogleFirebaseAppcheckV1betaBatchGetAppAttestConfigsResponse
        include Google::Apis::Core::Hashable
      
        # AppAttestConfigs retrieved.
        # Corresponds to the JSON property `configs`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaAppAttestConfig>]
        attr_accessor :configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @configs = args[:configs] if args.key?(:configs)
        end
      end
      
      # Response message for the BatchGetDeviceCheckConfigs method.
      class GoogleFirebaseAppcheckV1betaBatchGetDeviceCheckConfigsResponse
        include Google::Apis::Core::Hashable
      
        # DeviceCheckConfigs retrieved.
        # Corresponds to the JSON property `configs`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaDeviceCheckConfig>]
        attr_accessor :configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @configs = args[:configs] if args.key?(:configs)
        end
      end
      
      # Response message for the BatchGetPlayIntegrityConfigs method.
      class GoogleFirebaseAppcheckV1betaBatchGetPlayIntegrityConfigsResponse
        include Google::Apis::Core::Hashable
      
        # PlayIntegrityConfigs retrieved.
        # Corresponds to the JSON property `configs`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaPlayIntegrityConfig>]
        attr_accessor :configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @configs = args[:configs] if args.key?(:configs)
        end
      end
      
      # Response message for the BatchGetRecaptchaConfigs method.
      class GoogleFirebaseAppcheckV1betaBatchGetRecaptchaConfigsResponse
        include Google::Apis::Core::Hashable
      
        # RecaptchaConfigs retrieved.
        # Corresponds to the JSON property `configs`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaRecaptchaConfig>]
        attr_accessor :configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @configs = args[:configs] if args.key?(:configs)
        end
      end
      
      # Response message for the BatchGetRecaptchaEnterpriseConfigs method.
      class GoogleFirebaseAppcheckV1betaBatchGetRecaptchaEnterpriseConfigsResponse
        include Google::Apis::Core::Hashable
      
        # RecaptchaEnterpriseConfigs retrieved.
        # Corresponds to the JSON property `configs`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaRecaptchaEnterpriseConfig>]
        attr_accessor :configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @configs = args[:configs] if args.key?(:configs)
        end
      end
      
      # Response message for the BatchGetRecaptchaV3Configs method.
      class GoogleFirebaseAppcheckV1betaBatchGetRecaptchaV3ConfigsResponse
        include Google::Apis::Core::Hashable
      
        # RecaptchaV3Configs retrieved.
        # Corresponds to the JSON property `configs`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaRecaptchaV3Config>]
        attr_accessor :configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @configs = args[:configs] if args.key?(:configs)
        end
      end
      
      # Request message for the BatchUpdateResourcePolicies method.
      class GoogleFirebaseAppcheckV1betaBatchUpdateResourcePoliciesRequest
        include Google::Apis::Core::Hashable
      
        # Required. The request messages specifying the ResourcePolicy objects to update.
        # A maximum of 100 objects can be updated in a batch.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaUpdateResourcePolicyRequest>]
        attr_accessor :requests
      
        # Optional. A comma-separated list of names of fields in the ResourcePolicy
        # objects to update. Example: `enforcement_mode`. If this field is present, the `
        # update_mask` field in the UpdateResourcePolicyRequest messages must all match
        # this field, or the entire batch fails and no updates will be committed.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Response message for the BatchUpdateResourcePolicies method.
      class GoogleFirebaseAppcheckV1betaBatchUpdateResourcePoliciesResponse
        include Google::Apis::Core::Hashable
      
        # ResourcePolicy objects after the updates have been applied.
        # Corresponds to the JSON property `resourcePolicies`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaResourcePolicy>]
        attr_accessor :resource_policies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @resource_policies = args[:resource_policies] if args.key?(:resource_policies)
        end
      end
      
      # Request message for the BatchUpdateServices method.
      class GoogleFirebaseAppcheckV1betaBatchUpdateServicesRequest
        include Google::Apis::Core::Hashable
      
        # Required. The request messages specifying the Services to update. A maximum of
        # 100 objects can be updated in a batch.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaUpdateServiceRequest>]
        attr_accessor :requests
      
        # Optional. A comma-separated list of names of fields in the Services to update.
        # Example: `display_name`. If the `update_mask` field is set in both this
        # request and any of the UpdateServiceRequest messages, they must match or the
        # entire batch fails and no updates will be committed.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Response message for the BatchUpdateServices method.
      class GoogleFirebaseAppcheckV1betaBatchUpdateServicesResponse
        include Google::Apis::Core::Hashable
      
        # Service objects after the updates have been applied.
        # Corresponds to the JSON property `services`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaService>]
        attr_accessor :services
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @services = args[:services] if args.key?(:services)
        end
      end
      
      # A *debug token* is a secret used during the development or integration testing
      # of an app. It essentially allows the development or integration testing to
      # bypass app attestation while still allowing App Check to enforce protection on
      # supported production Firebase services.
      class GoogleFirebaseAppcheckV1betaDebugToken
        include Google::Apis::Core::Hashable
      
        # Required. A human readable display name used to identify this debug token.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # This checksum is computed by the server based on the value of other fields,
        # and may be sent on update and delete requests to ensure the client has an up-
        # to-date value before proceeding. This etag is strongly validated as defined by
        # RFC 7232.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Required. The relative resource name of the debug token, in the format: ```
        # projects/`project_number`/apps/`app_id`/debugTokens/`debug_token_id` ```
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Input only. Immutable. The secret token itself. Must be provided
        # during creation, and must be a UUID4, case insensitive. This field is
        # immutable once set, and cannot be provided during a UpdateDebugToken request.
        # You can, however, delete this debug token using DeleteDebugToken to revoke it.
        # For security reasons, this field will never be populated in any response.
        # Corresponds to the JSON property `token`
        # @return [String]
        attr_accessor :token
      
        # Output only. Timestamp when this debug token was most recently updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @display_name = args[:display_name] if args.key?(:display_name)
          @etag = args[:etag] if args.key?(:etag)
          @name = args[:name] if args.key?(:name)
          @token = args[:token] if args.key?(:token)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # An app's DeviceCheck configuration object. This configuration is used by
      # ExchangeDeviceCheckToken to validate device tokens issued to apps by
      # DeviceCheck. It also controls certain properties of the returned `
      # AppCheckToken`, such as its ttl. Note that the Team ID registered with your
      # app is used as part of the validation process. Please register it via the
      # Firebase Console or programmatically via the [Firebase Management Service](
      # https://firebase.google.com/docs/projects/api/reference/rest/v1beta1/projects.
      # iosApps/patch).
      class GoogleFirebaseAppcheckV1betaDeviceCheckConfig
        include Google::Apis::Core::Hashable
      
        # Required. The key identifier of a private key enabled with DeviceCheck,
        # created in your Apple Developer account.
        # Corresponds to the JSON property `keyId`
        # @return [String]
        attr_accessor :key_id
      
        # Required. The relative resource name of the DeviceCheck configuration object,
        # in the format: ``` projects/`project_number`/apps/`app_id`/deviceCheckConfig ``
        # `
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Input only. The contents of the private key (`.p8`) file associated
        # with the key specified by `key_id`. For security reasons, this field will
        # never be populated in any response.
        # Corresponds to the JSON property `privateKey`
        # @return [String]
        attr_accessor :private_key
      
        # Output only. Whether the `private_key` field was previously set. Since we will
        # never return the `private_key` field, this field is the only way to find out
        # whether it was previously set.
        # Corresponds to the JSON property `privateKeySet`
        # @return [Boolean]
        attr_accessor :private_key_set
        alias_method :private_key_set?, :private_key_set
      
        # Specifies the duration for which App Check tokens exchanged from DeviceCheck
        # tokens will be valid. If unset, a default value of 1 hour is assumed. Must be
        # between 30 minutes and 7 days, inclusive.
        # Corresponds to the JSON property `tokenTtl`
        # @return [String]
        attr_accessor :token_ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @key_id = args[:key_id] if args.key?(:key_id)
          @name = args[:name] if args.key?(:name)
          @private_key = args[:private_key] if args.key?(:private_key)
          @private_key_set = args[:private_key_set] if args.key?(:private_key_set)
          @token_ttl = args[:token_ttl] if args.key?(:token_ttl)
        end
      end
      
      # Request message for the ExchangeAppAttestAssertion method.
      class GoogleFirebaseAppcheckV1betaExchangeAppAttestAssertionRequest
        include Google::Apis::Core::Hashable
      
        # Required. The artifact returned by a previous call to
        # ExchangeAppAttestAttestation.
        # Corresponds to the JSON property `artifact`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :artifact
      
        # Required. The CBOR-encoded assertion returned by the client-side App Attest
        # API.
        # Corresponds to the JSON property `assertion`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :assertion
      
        # Required. A one-time challenge returned by an immediately prior call to
        # GenerateAppAttestChallenge.
        # Corresponds to the JSON property `challenge`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :challenge
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @artifact = args[:artifact] if args.key?(:artifact)
          @assertion = args[:assertion] if args.key?(:assertion)
          @challenge = args[:challenge] if args.key?(:challenge)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
        end
      end
      
      # Request message for the ExchangeAppAttestAttestation method.
      class GoogleFirebaseAppcheckV1betaExchangeAppAttestAttestationRequest
        include Google::Apis::Core::Hashable
      
        # Required. The App Attest statement returned by the client-side App Attest API.
        # This is a base64url encoded CBOR object in the JSON response.
        # Corresponds to the JSON property `attestationStatement`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :attestation_statement
      
        # Required. A one-time challenge returned by an immediately prior call to
        # GenerateAppAttestChallenge.
        # Corresponds to the JSON property `challenge`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :challenge
      
        # Required. The key ID generated by App Attest for the client app.
        # Corresponds to the JSON property `keyId`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :key_id
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attestation_statement = args[:attestation_statement] if args.key?(:attestation_statement)
          @challenge = args[:challenge] if args.key?(:challenge)
          @key_id = args[:key_id] if args.key?(:key_id)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
        end
      end
      
      # Response message for the ExchangeAppAttestAttestation method.
      class GoogleFirebaseAppcheckV1betaExchangeAppAttestAttestationResponse
        include Google::Apis::Core::Hashable
      
        # Encapsulates an *App Check token*, which are used to access backend services
        # protected by App Check.
        # Corresponds to the JSON property `appCheckToken`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaAppCheckToken]
        attr_accessor :app_check_token
      
        # An artifact that can be used in future calls to ExchangeAppAttestAssertion.
        # Corresponds to the JSON property `artifact`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :artifact
      
        # Encapsulates an *App Check token*, which are used to access Firebase services
        # protected by App Check.
        # Corresponds to the JSON property `attestationToken`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaAttestationTokenResponse]
        attr_accessor :attestation_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_check_token = args[:app_check_token] if args.key?(:app_check_token)
          @artifact = args[:artifact] if args.key?(:artifact)
          @attestation_token = args[:attestation_token] if args.key?(:attestation_token)
        end
      end
      
      # Request message for the ExchangeCustomToken method.
      class GoogleFirebaseAppcheckV1betaExchangeCustomTokenRequest
        include Google::Apis::Core::Hashable
      
        # Required. A custom token signed using your project's Admin SDK service account
        # credentials.
        # Corresponds to the JSON property `customToken`
        # @return [String]
        attr_accessor :custom_token
      
        # Optional. When `limited_use` is set to `true`, this field specifies the
        # desired `jti` claim (Section 4.1.7 of RFC 7519) in the returned App Check
        # token. *Limited use* App Check tokens with the same `jti` will be counted as
        # the same token for the purposes of replay protection. An error is returned if
        # this field is specified without setting `limited_use` to `true`. The size of
        # this field is limited to 250 bytes. If specified, its length must be at least
        # 16 bytes. If this field is omitted or is empty and `limited_use` is set to `
        # true`, a randomly generated `jti` claim with length between 16 and 250 bytes (
        # inclusive) will be used in the returned App Check token. Leaving this field
        # empty is only recommended if your custom attestation provider itself is not
        # vulnerable to replay attacks. When `limited_use` is set to `false`, the
        # presence and the contents of the `jti` claim in the returned App Check token
        # are unspecified. To ensure that the returned App Check token is eligible for
        # limited-use functionality, set `limited_use` to `true`.
        # Corresponds to the JSON property `jti`
        # @return [String]
        attr_accessor :jti
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_token = args[:custom_token] if args.key?(:custom_token)
          @jti = args[:jti] if args.key?(:jti)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
        end
      end
      
      # Request message for the ExchangeDebugToken method.
      class GoogleFirebaseAppcheckV1betaExchangeDebugTokenRequest
        include Google::Apis::Core::Hashable
      
        # Required. A debug token secret. This string must match a debug token secret
        # previously created using CreateDebugToken.
        # Corresponds to the JSON property `debugToken`
        # @return [String]
        attr_accessor :debug_token
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @debug_token = args[:debug_token] if args.key?(:debug_token)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
        end
      end
      
      # Request message for the ExchangeDeviceCheckToken method.
      class GoogleFirebaseAppcheckV1betaExchangeDeviceCheckTokenRequest
        include Google::Apis::Core::Hashable
      
        # Required. The `device_token` as returned by Apple's client-side [DeviceCheck
        # API](https://developer.apple.com/documentation/devicecheck/dcdevice). This is
        # the base64 encoded `Data` (Swift) or `NSData` (ObjC) object.
        # Corresponds to the JSON property `deviceToken`
        # @return [String]
        attr_accessor :device_token
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_token = args[:device_token] if args.key?(:device_token)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
        end
      end
      
      # Request message for the ExchangePlayIntegrityToken method.
      class GoogleFirebaseAppcheckV1betaExchangePlayIntegrityTokenRequest
        include Google::Apis::Core::Hashable
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        # Required. The [integrity verdict response token from Play Integrity](https://
        # developer.android.com/google/play/integrity/verdict#decrypt-verify) issued to
        # your app.
        # Corresponds to the JSON property `playIntegrityToken`
        # @return [String]
        attr_accessor :play_integrity_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
          @play_integrity_token = args[:play_integrity_token] if args.key?(:play_integrity_token)
        end
      end
      
      # Request message for the ExchangeRecaptchaEnterpriseToken method.
      class GoogleFirebaseAppcheckV1betaExchangeRecaptchaEnterpriseTokenRequest
        include Google::Apis::Core::Hashable
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        # Required. The reCAPTCHA token as returned by the [reCAPTCHA Enterprise
        # JavaScript API](https://cloud.google.com/recaptcha-enterprise/docs/instrument-
        # web-pages).
        # Corresponds to the JSON property `recaptchaEnterpriseToken`
        # @return [String]
        attr_accessor :recaptcha_enterprise_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
          @recaptcha_enterprise_token = args[:recaptcha_enterprise_token] if args.key?(:recaptcha_enterprise_token)
        end
      end
      
      # Request message for the ExchangeRecaptchaToken method.
      class GoogleFirebaseAppcheckV1betaExchangeRecaptchaTokenRequest
        include Google::Apis::Core::Hashable
      
        # Required. The reCAPTCHA token as returned by the [reCAPTCHA v3 JavaScript API](
        # https://developers.google.com/recaptcha/docs/v3).
        # Corresponds to the JSON property `recaptchaToken`
        # @return [String]
        attr_accessor :recaptcha_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @recaptcha_token = args[:recaptcha_token] if args.key?(:recaptcha_token)
        end
      end
      
      # Request message for the ExchangeRecaptchaV3Token method.
      class GoogleFirebaseAppcheckV1betaExchangeRecaptchaV3TokenRequest
        include Google::Apis::Core::Hashable
      
        # Specifies whether this attestation is for use in a *limited use* (`true`) or *
        # session based* (`false`) context. To enable this attestation to be used with
        # the *replay protection* feature, set this to `true`. The default value is `
        # false`.
        # Corresponds to the JSON property `limitedUse`
        # @return [Boolean]
        attr_accessor :limited_use
        alias_method :limited_use?, :limited_use
      
        # Required. The reCAPTCHA token as returned by the [reCAPTCHA v3 JavaScript API](
        # https://developers.google.com/recaptcha/docs/v3).
        # Corresponds to the JSON property `recaptchaV3Token`
        # @return [String]
        attr_accessor :recaptcha_v3_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @limited_use = args[:limited_use] if args.key?(:limited_use)
          @recaptcha_v3_token = args[:recaptcha_v3_token] if args.key?(:recaptcha_v3_token)
        end
      end
      
      # Request message for the GenerateAppAttestChallenge method.
      class GoogleFirebaseAppcheckV1betaGenerateAppAttestChallengeRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response message for the GenerateAppAttestChallenge method.
      class GoogleFirebaseAppcheckV1betaGenerateAppAttestChallengeResponse
        include Google::Apis::Core::Hashable
      
        # A one-time use challenge for the client to pass to the App Attest API.
        # Corresponds to the JSON property `challenge`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :challenge
      
        # The duration from the time this challenge is minted until its expiration. This
        # field is intended to ease client-side token management, since the client may
        # have clock skew, but is still able to accurately measure a duration.
        # Corresponds to the JSON property `ttl`
        # @return [String]
        attr_accessor :ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @challenge = args[:challenge] if args.key?(:challenge)
          @ttl = args[:ttl] if args.key?(:ttl)
        end
      end
      
      # Request message for the GeneratePlayIntegrityChallenge method.
      class GoogleFirebaseAppcheckV1betaGeneratePlayIntegrityChallengeRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response message for the GeneratePlayIntegrityChallenge method.
      class GoogleFirebaseAppcheckV1betaGeneratePlayIntegrityChallengeResponse
        include Google::Apis::Core::Hashable
      
        # A one-time use [challenge](https://developer.android.com/google/play/integrity/
        # verdict#protect-against-replay-attacks) for the client to pass to the Play
        # Integrity API.
        # Corresponds to the JSON property `challenge`
        # @return [String]
        attr_accessor :challenge
      
        # The duration from the time this challenge is minted until its expiration. This
        # field is intended to ease client-side token management, since the client may
        # have clock skew, but is still able to accurately measure a duration.
        # Corresponds to the JSON property `ttl`
        # @return [String]
        attr_accessor :ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @challenge = args[:challenge] if args.key?(:challenge)
          @ttl = args[:ttl] if args.key?(:ttl)
        end
      end
      
      # Configuration for a limited-use App Check token.
      class GoogleFirebaseAppcheckV1betaLimitedUseConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Specifies the desired `jti` claim (Section 4.1.7 of RFC 7519) in the
        # returned App Check token. Limited-use App Check tokens with the same `jti`
        # will be counted as the same token for the purposes of replay protection. The
        # size of this field is limited to 250 bytes. If specified, its length must be
        # at least 16 bytes. If this field is omitted or is empty, a randomly generated `
        # jti` claim with length between 16 and 250 bytes (inclusive) will be used in
        # the returned App Check token. Leaving this field empty is only recommended if
        # your custom attestation provider itself is not vulnerable to replay attacks.
        # Corresponds to the JSON property `jti`
        # @return [String]
        attr_accessor :jti
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @jti = args[:jti] if args.key?(:jti)
        end
      end
      
      # Response message for the ListAutomations method.
      class GoogleFirebaseAppcheckV1betaListAutomationsResponse
        include Google::Apis::Core::Hashable
      
        # The Automations retrieved.
        # Corresponds to the JSON property `automations`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaAutomation>]
        attr_accessor :automations
      
        # If the result list is too large to fit in a single response, then a token is
        # returned. If the string is empty or omitted, then this response is the last
        # page of results. This token can be used in a subsequent call to
        # ListAutomations to find the next group of Automations. Page tokens are short-
        # lived and should not be persisted.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @automations = args[:automations] if args.key?(:automations)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response message for the ListDebugTokens method.
      class GoogleFirebaseAppcheckV1betaListDebugTokensResponse
        include Google::Apis::Core::Hashable
      
        # The DebugTokens retrieved.
        # Corresponds to the JSON property `debugTokens`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaDebugToken>]
        attr_accessor :debug_tokens
      
        # If the result list is too large to fit in a single response, then a token is
        # returned. If the string is empty or omitted, then this response is the last
        # page of results. This token can be used in a subsequent call to
        # ListDebugTokens to find the next group of DebugTokens. Page tokens are short-
        # lived and should not be persisted.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @debug_tokens = args[:debug_tokens] if args.key?(:debug_tokens)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response message for the ListResourcePolicies method.
      class GoogleFirebaseAppcheckV1betaListResourcePoliciesResponse
        include Google::Apis::Core::Hashable
      
        # If the result list is too large to fit in a single response, then a token is
        # returned. If the string is empty or omitted, then this response is the last
        # page of results. This token can be used in a subsequent call to
        # ListResourcePolicies to find the next group of ResourcePolicy objects. Page
        # tokens are short-lived and should not be persisted.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The ResourcePolicy objects retrieved.
        # Corresponds to the JSON property `resourcePolicies`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaResourcePolicy>]
        attr_accessor :resource_policies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @resource_policies = args[:resource_policies] if args.key?(:resource_policies)
        end
      end
      
      # Response message for the ListServices method.
      class GoogleFirebaseAppcheckV1betaListServicesResponse
        include Google::Apis::Core::Hashable
      
        # If the result list is too large to fit in a single response, then a token is
        # returned. If the string is empty or omitted, then this response is the last
        # page of results. This token can be used in a subsequent call to ListServices
        # to find the next group of Services. Page tokens are short-lived and should not
        # be persisted.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The Services retrieved.
        # Corresponds to the JSON property `services`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaService>]
        attr_accessor :services
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @services = args[:services] if args.key?(:services)
        end
      end
      
      # Request message for the MintAppCheckToken method.
      class GoogleFirebaseAppcheckV1betaMintAppCheckTokenRequest
        include Google::Apis::Core::Hashable
      
        # Configuration for a limited-use App Check token.
        # Corresponds to the JSON property `limitedUseConfig`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaLimitedUseConfig]
        attr_accessor :limited_use_config
      
        # Optional. If specified, the returned App Check token will be a session token,
        # valid for the specified duration. Must be between 30 minutes and 7 days,
        # inclusive.
        # Corresponds to the JSON property `tokenTtl`
        # @return [String]
        attr_accessor :token_ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @limited_use_config = args[:limited_use_config] if args.key?(:limited_use_config)
          @token_ttl = args[:token_ttl] if args.key?(:token_ttl)
        end
      end
      
      # Response message for the MintAppCheckToken method.
      class GoogleFirebaseAppcheckV1betaMintAppCheckTokenResponse
        include Google::Apis::Core::Hashable
      
        # The App Check token, used to access backend services protected by App Check.
        # App Check tokens are signed [JWTs](https://tools.ietf.org/html/rfc7519)
        # containing claims that identify the attested app and GCP project. This token
        # is used to access Google services protected by App Check. These tokens can
        # also be [verified by your own custom backends](https://firebase.google.com/
        # docs/app-check/custom-resource-backend) using the Firebase Admin SDK or third-
        # party libraries.
        # Corresponds to the JSON property `token`
        # @return [String]
        attr_accessor :token
      
        # The duration from the time this token is minted until its expiration. This
        # field is intended to ease client-side token management, since the client may
        # have clock skew, but is still able to accurately measure a duration.
        # Corresponds to the JSON property `ttl`
        # @return [String]
        attr_accessor :ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @token = args[:token] if args.key?(:token)
          @ttl = args[:ttl] if args.key?(:ttl)
        end
      end
      
      # An app's Play Integrity configuration object. This configuration controls
      # certain properties of the `AppCheckToken` returned by
      # ExchangePlayIntegrityToken, such as its ttl. Note that your registered SHA-256
      # certificate fingerprints are used to validate tokens issued by the Play
      # Integrity API; please register them via the Firebase Console or
      # programmatically via the [Firebase Management Service](https://firebase.google.
      # com/docs/projects/api/reference/rest/v1beta1/projects.androidApps.sha/create).
      class GoogleFirebaseAppcheckV1betaPlayIntegrityConfig
        include Google::Apis::Core::Hashable
      
        # A settings object specifying account requirements for Android devices running
        # your app. These settings correspond to requirements on the [**account details**
        # field](https://developer.android.com/google/play/integrity/verdicts#account-
        # details-field) obtained from the Play Integrity API. See the [default
        # responses table](https://developer.android.com/google/play/integrity/setup#
        # default) for a quick summary. The default values for these settings work for
        # most apps, and are recommended.
        # Corresponds to the JSON property `accountDetails`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaPlayIntegrityConfigAccountDetails]
        attr_accessor :account_details
      
        # A settings object specifying application integrity requirements for Android
        # devices running your app. These settings correspond to requirements on the [**
        # application integrity** field](https://developer.android.com/google/play/
        # integrity/verdicts#application-integrity-field) obtained from the Play
        # Integrity API. See the [default responses table](https://developer.android.com/
        # google/play/integrity/setup#default) for a quick summary. The default values
        # for these settings work for most apps, and are recommended.
        # Corresponds to the JSON property `appIntegrity`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaPlayIntegrityConfigAppIntegrity]
        attr_accessor :app_integrity
      
        # A settings object specifying device integrity requirements for Android devices
        # running your app. These settings correspond to requirements on the [**device
        # integrity** field](https://developer.android.com/google/play/integrity/
        # verdicts#device-integrity-field) obtained from the Play Integrity API. See the
        # [default responses table](https://developer.android.com/google/play/integrity/
        # setup#default) for a quick summary. Warning: There are also [conditional](
        # https://developer.android.com/google/play/integrity/setup#conditional) as well
        # as [optional](https://developer.android.com/google/play/integrity/setup#
        # optional_device_information) responses that you can receive, but requires
        # additional explicit opt-in from you. The App Check API is **not** responsible
        # for any such opt-ins. The default values for these settings work for most apps,
        # and are recommended.
        # Corresponds to the JSON property `deviceIntegrity`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaPlayIntegrityConfigDeviceIntegrity]
        attr_accessor :device_integrity
      
        # Required. The relative resource name of the Play Integrity configuration
        # object, in the format: ``` projects/`project_number`/apps/`app_id`/
        # playIntegrityConfig ```
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Specifies the duration for which App Check tokens exchanged from Play
        # Integrity tokens will be valid. If unset, a default value of 1 hour is assumed.
        # Must be between 30 minutes and 7 days, inclusive.
        # Corresponds to the JSON property `tokenTtl`
        # @return [String]
        attr_accessor :token_ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @account_details = args[:account_details] if args.key?(:account_details)
          @app_integrity = args[:app_integrity] if args.key?(:app_integrity)
          @device_integrity = args[:device_integrity] if args.key?(:device_integrity)
          @name = args[:name] if args.key?(:name)
          @token_ttl = args[:token_ttl] if args.key?(:token_ttl)
        end
      end
      
      # A settings object specifying account requirements for Android devices running
      # your app. These settings correspond to requirements on the [**account details**
      # field](https://developer.android.com/google/play/integrity/verdicts#account-
      # details-field) obtained from the Play Integrity API. See the [default
      # responses table](https://developer.android.com/google/play/integrity/setup#
      # default) for a quick summary. The default values for these settings work for
      # most apps, and are recommended.
      class GoogleFirebaseAppcheckV1betaPlayIntegrityConfigAccountDetails
        include Google::Apis::Core::Hashable
      
        # Specifies whether the caller must have received the [`LICENSED` verdict](https:
        # //developer.android.com/google/play/integrity/verdicts#account-details-field).
        # For additional details about scenarios where your users will receive this `
        # LICENSED` label, see [the default responses table](https://developer.android.
        # com/google/play/integrity/setup#default). If set to `true`, apps without the `
        # LICENSED` app licensing verdict will be rejected. If set to `false`, any app
        # licensing verdict is allowed. The default value is `false`.
        # Corresponds to the JSON property `requireLicensed`
        # @return [Boolean]
        attr_accessor :require_licensed
        alias_method :require_licensed?, :require_licensed
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @require_licensed = args[:require_licensed] if args.key?(:require_licensed)
        end
      end
      
      # A settings object specifying application integrity requirements for Android
      # devices running your app. These settings correspond to requirements on the [**
      # application integrity** field](https://developer.android.com/google/play/
      # integrity/verdicts#application-integrity-field) obtained from the Play
      # Integrity API. See the [default responses table](https://developer.android.com/
      # google/play/integrity/setup#default) for a quick summary. The default values
      # for these settings work for most apps, and are recommended.
      class GoogleFirebaseAppcheckV1betaPlayIntegrityConfigAppIntegrity
        include Google::Apis::Core::Hashable
      
        # Specifies whether your running app is allowed to have the `
        # UNRECOGNIZED_VERSION` [app recognition verdict](https://developer.android.com/
        # google/play/integrity/verdicts#application-integrity-field). Note that the app
        # recognition verdict `PLAY_RECOGNIZED` is a strong, comprehensive integrity
        # signal that takes into account various other signals, including conditional
        # and optional device integrity responses that you have opted into. If your app
        # is published off-Play, this field should be set to `true` to allow instances
        # of your app installed from off-Play sources to function. If set to `false`,
        # only `PLAY_RECOGNIZED` verdicts are allowed, and both `UNRECOGNIZED_VERSION`
        # and `UNEVALUATED` will be rejected. If set to `true`, any app recognition
        # verdict is allowed. The default value is `false`.
        # Corresponds to the JSON property `allowUnrecognizedVersion`
        # @return [Boolean]
        attr_accessor :allow_unrecognized_version
        alias_method :allow_unrecognized_version?, :allow_unrecognized_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_unrecognized_version = args[:allow_unrecognized_version] if args.key?(:allow_unrecognized_version)
        end
      end
      
      # A settings object specifying device integrity requirements for Android devices
      # running your app. These settings correspond to requirements on the [**device
      # integrity** field](https://developer.android.com/google/play/integrity/
      # verdicts#device-integrity-field) obtained from the Play Integrity API. See the
      # [default responses table](https://developer.android.com/google/play/integrity/
      # setup#default) for a quick summary. Warning: There are also [conditional](
      # https://developer.android.com/google/play/integrity/setup#conditional) as well
      # as [optional](https://developer.android.com/google/play/integrity/setup#
      # optional_device_information) responses that you can receive, but requires
      # additional explicit opt-in from you. The App Check API is **not** responsible
      # for any such opt-ins. The default values for these settings work for most apps,
      # and are recommended.
      class GoogleFirebaseAppcheckV1betaPlayIntegrityConfigDeviceIntegrity
        include Google::Apis::Core::Hashable
      
        # Specifies the minimum device integrity level in order for the device to be
        # considered valid. Any device with a device recognition verdict lower than this
        # level will be rejected. If this is unspecified, the default level is `
        # NO_INTEGRITY`.
        # Corresponds to the JSON property `minDeviceRecognitionLevel`
        # @return [String]
        attr_accessor :min_device_recognition_level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @min_device_recognition_level = args[:min_device_recognition_level] if args.key?(:min_device_recognition_level)
        end
      end
      
      # A JWK as specified by [section 4 of RFC 7517](https://www.rfc-editor.org/info/
      # rfc7517/#section-4) and [section 6.3.1 of RFC 7518](https://www.rfc-editor.org/
      # info/rfc7518/#section-6.3.1).
      class GoogleFirebaseAppcheckV1betaPublicJwk
        include Google::Apis::Core::Hashable
      
        # See [section 4.4 of RFC 7517](https://www.rfc-editor.org/info/rfc7517/#section-
        # 4.4).
        # Corresponds to the JSON property `alg`
        # @return [String]
        attr_accessor :alg
      
        # See [section 6.3.1.2 of RFC 7518](https://www.rfc-editor.org/info/rfc7518/#
        # section-6.3.1.2).
        # Corresponds to the JSON property `e`
        # @return [String]
        attr_accessor :e
      
        # See [section 4.5 of RFC 7517](https://www.rfc-editor.org/info/rfc7517/#section-
        # 4.5).
        # Corresponds to the JSON property `kid`
        # @return [String]
        attr_accessor :kid
      
        # See [section 4.1 of RFC 7517](https://www.rfc-editor.org/info/rfc7517/#section-
        # 4.1).
        # Corresponds to the JSON property `kty`
        # @return [String]
        attr_accessor :kty
      
        # See [section 6.3.1.1 of RFC 7518](https://www.rfc-editor.org/info/rfc7518/#
        # section-6.3.1.1).
        # Corresponds to the JSON property `n`
        # @return [String]
        attr_accessor :n
      
        # See [section 4.2 of RFC 7517](https://www.rfc-editor.org/info/rfc7517/#section-
        # 4.2).
        # Corresponds to the JSON property `use`
        # @return [String]
        attr_accessor :use
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alg = args[:alg] if args.key?(:alg)
          @e = args[:e] if args.key?(:e)
          @kid = args[:kid] if args.key?(:kid)
          @kty = args[:kty] if args.key?(:kty)
          @n = args[:n] if args.key?(:n)
          @use = args[:use] if args.key?(:use)
        end
      end
      
      # The currently active set of public keys that can be used to verify App Check
      # tokens. This object is a JWK set as specified by [section 5 of RFC 7517](https:
      # //www.rfc-editor.org/info/rfc7517#section-5). For security, the response **
      # must not** be cached for longer than six hours.
      class GoogleFirebaseAppcheckV1betaPublicJwkSet
        include Google::Apis::Core::Hashable
      
        # The set of public keys. See [section 5.1 of RFC 7517](https://www.rfc-editor.
        # org/info/rfc7517#section-5).
        # Corresponds to the JSON property `keys`
        # @return [Array<Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaPublicJwk>]
        attr_accessor :keys
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @keys = args[:keys] if args.key?(:keys)
        end
      end
      
      # An app's reCAPTCHA v3 configuration object. This configuration is used by
      # ExchangeRecaptchaToken to validate reCAPTCHA tokens issued to apps by
      # reCAPTCHA v3. It also controls certain properties of the returned `
      # AppCheckToken`, such as its ttl.
      class GoogleFirebaseAppcheckV1betaRecaptchaConfig
        include Google::Apis::Core::Hashable
      
        # Specifies a minimum score required for a reCAPTCHA token to be considered
        # valid. If its score is greater than or equal to this value, it will be
        # accepted; otherwise, it will be rejected. The value must be between 0.0 and 1.
        # 0. The default value is 0.5.
        # Corresponds to the JSON property `minValidScore`
        # @return [Float]
        attr_accessor :min_valid_score
      
        # Required. The relative resource name of the reCAPTCHA v3 configuration object,
        # in the format: ``` projects/`project_number`/apps/`app_id`/recaptchaConfig ```
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Input only. The site secret used to identify your service for
        # reCAPTCHA v3 verification. For security reasons, this field will never be
        # populated in any response.
        # Corresponds to the JSON property `siteSecret`
        # @return [String]
        attr_accessor :site_secret
      
        # Output only. Whether the `site_secret` field was previously set. Since we will
        # never return the `site_secret` field, this field is the only way to find out
        # whether it was previously set.
        # Corresponds to the JSON property `siteSecretSet`
        # @return [Boolean]
        attr_accessor :site_secret_set
        alias_method :site_secret_set?, :site_secret_set
      
        # Specifies the duration for which App Check tokens exchanged from reCAPTCHA
        # tokens will be valid. If unset, a default value of 1 day is assumed. Must be
        # between 30 minutes and 7 days, inclusive.
        # Corresponds to the JSON property `tokenTtl`
        # @return [String]
        attr_accessor :token_ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @min_valid_score = args[:min_valid_score] if args.key?(:min_valid_score)
          @name = args[:name] if args.key?(:name)
          @site_secret = args[:site_secret] if args.key?(:site_secret)
          @site_secret_set = args[:site_secret_set] if args.key?(:site_secret_set)
          @token_ttl = args[:token_ttl] if args.key?(:token_ttl)
        end
      end
      
      # An app's reCAPTCHA Enterprise configuration object. This configuration is used
      # by ExchangeRecaptchaEnterpriseToken to validate reCAPTCHA tokens issued to
      # apps by reCAPTCHA Enterprise. It also controls certain properties of the
      # returned `AppCheckToken`, such as its ttl.
      class GoogleFirebaseAppcheckV1betaRecaptchaEnterpriseConfig
        include Google::Apis::Core::Hashable
      
        # Required. The relative resource name of the reCAPTCHA Enterprise configuration
        # object, in the format: ``` projects/`project_number`/apps/`app_id`/
        # recaptchaEnterpriseConfig ```
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # A settings object specifying risk tolerance and requirements for your
        # application. These settings correspond to requirements on the [**`riskAnalysis`
        # **](https://cloud.google.com/recaptcha/docs/interpret-assessment-website#
        # interpret_assessment) tuple in the assessment obtained from reCAPTCHA
        # Enterprise. The default values for these settings work for most apps, and are
        # recommended.
        # Corresponds to the JSON property `riskAnalysis`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaRecaptchaEnterpriseConfigRiskAnalysis]
        attr_accessor :risk_analysis
      
        # The score-based site key [created in reCAPTCHA Enterprise](https://cloud.
        # google.com/recaptcha-enterprise/docs/create-key#creating_a_site_key) used to [
        # invoke reCAPTCHA and generate the reCAPTCHA tokens](https://cloud.google.com/
        # recaptcha-enterprise/docs/instrument-web-pages) for your application.
        # Important: This is *not* the `site_secret` (as it is in reCAPTCHA v3), but
        # rather your score-based reCAPTCHA Enterprise site key.
        # Corresponds to the JSON property `siteKey`
        # @return [String]
        attr_accessor :site_key
      
        # Specifies the duration for which App Check tokens exchanged from reCAPTCHA
        # Enterprise tokens will be valid. If unset, a default value of 1 hour is
        # assumed. Must be between 30 minutes and 7 days, inclusive.
        # Corresponds to the JSON property `tokenTtl`
        # @return [String]
        attr_accessor :token_ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @risk_analysis = args[:risk_analysis] if args.key?(:risk_analysis)
          @site_key = args[:site_key] if args.key?(:site_key)
          @token_ttl = args[:token_ttl] if args.key?(:token_ttl)
        end
      end
      
      # A settings object specifying risk tolerance and requirements for your
      # application. These settings correspond to requirements on the [**`riskAnalysis`
      # **](https://cloud.google.com/recaptcha/docs/interpret-assessment-website#
      # interpret_assessment) tuple in the assessment obtained from reCAPTCHA
      # Enterprise. The default values for these settings work for most apps, and are
      # recommended.
      class GoogleFirebaseAppcheckV1betaRecaptchaEnterpriseConfigRiskAnalysis
        include Google::Apis::Core::Hashable
      
        # Specifies a minimum score required for a reCAPTCHA token to be considered
        # valid. If its score is greater than or equal to this value, it will be
        # accepted; otherwise, it will be rejected. The value must be between 0.0 and 1.
        # 0. The default value is 0.5.
        # Corresponds to the JSON property `minValidScore`
        # @return [Float]
        attr_accessor :min_valid_score
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @min_valid_score = args[:min_valid_score] if args.key?(:min_valid_score)
        end
      end
      
      # An app's reCAPTCHA v3 configuration object. This configuration is used by
      # ExchangeRecaptchaV3Token to validate reCAPTCHA tokens issued to apps by
      # reCAPTCHA v3. It also controls certain properties of the returned `
      # AppCheckToken`, such as its ttl.
      class GoogleFirebaseAppcheckV1betaRecaptchaV3Config
        include Google::Apis::Core::Hashable
      
        # Specifies a minimum score required for a reCAPTCHA token to be considered
        # valid. If its score is greater than or equal to this value, it will be
        # accepted; otherwise, it will be rejected. The value must be between 0.0 and 1.
        # 0. The default value is 0.5.
        # Corresponds to the JSON property `minValidScore`
        # @return [Float]
        attr_accessor :min_valid_score
      
        # Required. The relative resource name of the reCAPTCHA v3 configuration object,
        # in the format: ``` projects/`project_number`/apps/`app_id`/recaptchaV3Config ``
        # `
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Input only. The site secret used to identify your service for
        # reCAPTCHA v3 verification. For security reasons, this field will never be
        # populated in any response.
        # Corresponds to the JSON property `siteSecret`
        # @return [String]
        attr_accessor :site_secret
      
        # Output only. Whether the `site_secret` field was previously set. Since we will
        # never return the `site_secret` field, this field is the only way to find out
        # whether it was previously set.
        # Corresponds to the JSON property `siteSecretSet`
        # @return [Boolean]
        attr_accessor :site_secret_set
        alias_method :site_secret_set?, :site_secret_set
      
        # Specifies the duration for which App Check tokens exchanged from reCAPTCHA
        # tokens will be valid. If unset, a default value of 1 day is assumed. Must be
        # between 30 minutes and 7 days, inclusive.
        # Corresponds to the JSON property `tokenTtl`
        # @return [String]
        attr_accessor :token_ttl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @min_valid_score = args[:min_valid_score] if args.key?(:min_valid_score)
          @name = args[:name] if args.key?(:name)
          @site_secret = args[:site_secret] if args.key?(:site_secret)
          @site_secret_set = args[:site_secret_set] if args.key?(:site_secret_set)
          @token_ttl = args[:token_ttl] if args.key?(:token_ttl)
        end
      end
      
      # App Check enforcement policy for a specific resource of a Google service
      # supported by App Check. Note that this policy will override the service-level
      # configuration.
      class GoogleFirebaseAppcheckV1betaResourcePolicy
        include Google::Apis::Core::Hashable
      
        # Required. The baseline protection EnforcementMode for this resource. This will
        # override the service-level baseline protection EnforcementMode.
        # Corresponds to the JSON property `enforcementMode`
        # @return [String]
        attr_accessor :enforcement_mode
      
        # This checksum is computed by the server based on the value of other fields,
        # and may be sent on update and delete requests to ensure the client has an up-
        # to-date value before proceeding. This etag is strongly validated as defined by
        # RFC 7232.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Required. Identifier. The relative name of the resource policy object, in the
        # format: ``` projects/`project_number`/services/`service_id`/resourcePolicies/`
        # resource_policy_id` ``` Note that the `service_id` element must be a supported
        # service ID. Currently, the following service IDs are supported: * `oauth2.
        # googleapis.com` (Google Identity for iOS) `resource_policy_id` is a system-
        # generated UID.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Service specific name of the resource object to which this policy
        # applies, in the format: * **iOS OAuth clients** (Google Identity for iOS): `//
        # oauth2.googleapis.com/projects/`project_number`/oauthClients/`oauth_client_id``
        # Note that the resource must belong to the service specified in the `name` and
        # be from the same project as this policy, but the resource is allowed to be
        # missing at the time of creation of this policy; in that case, we make a best-
        # effort attempt at respecting this policy, but it may not have any effect until
        # the resource is fully created.
        # Corresponds to the JSON property `targetResource`
        # @return [String]
        attr_accessor :target_resource
      
        # Output only. Timestamp when this resource policy configuration object was most
        # recently updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enforcement_mode = args[:enforcement_mode] if args.key?(:enforcement_mode)
          @etag = args[:etag] if args.key?(:etag)
          @name = args[:name] if args.key?(:name)
          @target_resource = args[:target_resource] if args.key?(:target_resource)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # The enforcement configuration for a Firebase service supported by App Check.
      class GoogleFirebaseAppcheckV1betaService
        include Google::Apis::Core::Hashable
      
        # Required. The baseline protection EnforcementMode for this service.
        # Corresponds to the JSON property `enforcementMode`
        # @return [String]
        attr_accessor :enforcement_mode
      
        # This checksum is computed by the server based on the value of other fields,
        # and may be sent on update and delete requests to ensure the client has an up-
        # to-date value before proceeding. This etag is strongly validated as defined by
        # RFC 7232.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Required. The relative resource name of the service configuration object, in
        # the format: ``` projects/`project_number`/services/`service_id` ``` Note that
        # the `service_id` element must be a supported service ID. Currently, the
        # following service IDs are supported. Firebase and Google Cloud services: * `
        # identitytoolkit.googleapis.com` (Firebase Authentication) * `
        # firebasedataconnect.googleapis.com` (Firebase SQL Connect) * `firestore.
        # googleapis.com` (Cloud Firestore) * `firebasedatabase.googleapis.com` (
        # Firebase Realtime Database) * `firebasestorage.googleapis.com` (Cloud Storage
        # for Firebase) * `firebaseml.googleapis.com` (Firebase AI Logic) Google Maps
        # Platform services: * `maps-backend.googleapis.com` (Maps JavaScript API) * `
        # places.googleapis.com` (Places API (New)) Other supported Google services: * `
        # oauth2.googleapis.com` (Google Identity for iOS) Note: While all the supported
        # `service_id`s may appear to be subdomains of `googleapis.com`, the `service_id`
        # has no semantic meaning beyond identifying the service to App Check. It is
        # not intended to represent the actual domain to which your apps send traffic,
        # nor is it necessarily the API that should be enabled to use the service. For
        # information on using these Google services, consult their documentation.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. The replay protection EnforcementMode for this service. Note that
        # this field cannot be set to a level higher than that of baseline protection.
        # For example, if the enforcement mode for baseline protection is set to `
        # UNENFORCED`, this field cannot be set to `ENFORCED`. In order to enforce
        # replay protection, you must first enforce App Check's baseline protection. An
        # HTTP 400 error will be returned in this case. By default, this field is set to
        # `OFF`. Setting this field to `UNENFORCED` or `ENFORCED` is considered opting
        # into replay protection. Opting in can impact your requests by adding some
        # latency and sometimes cost (depending on your attestation provider). To opt
        # out of replay protection after opting in, set this field to `OFF`.
        # Corresponds to the JSON property `replayProtection`
        # @return [String]
        attr_accessor :replay_protection
      
        # Output only. Timestamp when this service configuration object was most
        # recently updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enforcement_mode = args[:enforcement_mode] if args.key?(:enforcement_mode)
          @etag = args[:etag] if args.key?(:etag)
          @name = args[:name] if args.key?(:name)
          @replay_protection = args[:replay_protection] if args.key?(:replay_protection)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Request message for the UpdateResourcePolicy method as well as an individual
      # update message for the BatchUpdateResourcePolicies method.
      class GoogleFirebaseAppcheckV1betaUpdateResourcePolicyRequest
        include Google::Apis::Core::Hashable
      
        # App Check enforcement policy for a specific resource of a Google service
        # supported by App Check. Note that this policy will override the service-level
        # configuration.
        # Corresponds to the JSON property `resourcePolicy`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaResourcePolicy]
        attr_accessor :resource_policy
      
        # Required. A comma-separated list of names of fields in the ResourcePolicy to
        # update. Example: `enforcement_mode`.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @resource_policy = args[:resource_policy] if args.key?(:resource_policy)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Request message for the UpdateService method as well as an individual update
      # message for the BatchUpdateServices method.
      class GoogleFirebaseAppcheckV1betaUpdateServiceRequest
        include Google::Apis::Core::Hashable
      
        # The enforcement configuration for a Firebase service supported by App Check.
        # Corresponds to the JSON property `service`
        # @return [Google::Apis::FirebaseappcheckV1beta::GoogleFirebaseAppcheckV1betaService]
        attr_accessor :service
      
        # Required. A comma-separated list of names of fields in the Service to update.
        # Example: `enforcement_mode`.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @service = args[:service] if args.key?(:service)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Request message for the VerifyAppCheckToken method.
      class GoogleFirebaseAppcheckV1betaVerifyAppCheckTokenRequest
        include Google::Apis::Core::Hashable
      
        # Required. The App Check token to verify. App Check tokens exchanged from the
        # SafetyNet provider are not supported; an HTTP 400 error will be returned.
        # Corresponds to the JSON property `appCheckToken`
        # @return [String]
        attr_accessor :app_check_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_check_token = args[:app_check_token] if args.key?(:app_check_token)
        end
      end
      
      # Response message for the VerifyAppCheckToken method.
      class GoogleFirebaseAppcheckV1betaVerifyAppCheckTokenResponse
        include Google::Apis::Core::Hashable
      
        # Whether this token was already consumed. If this is the first time this method
        # has seen the given App Check token, this field will be omitted from the
        # response. The given token will then be marked as `already_consumed` (set to `
        # true`) for all future invocations of this method for that token. Note that if
        # the given App Check token is invalid, an HTTP 403 error is returned instead of
        # a response containing this field, regardless whether the token was already
        # consumed.
        # Corresponds to the JSON property `alreadyConsumed`
        # @return [Boolean]
        attr_accessor :already_consumed
        alias_method :already_consumed?, :already_consumed
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @already_consumed = args[:already_consumed] if args.key?(:already_consumed)
        end
      end
      
      # A generic empty message that you can re-use to avoid defining duplicated empty
      # messages in your APIs. A typical example is to use it as the request or the
      # response type of an API method. For instance: service Foo ` rpc Bar(google.
      # protobuf.Empty) returns (google.protobuf.Empty); `
      class GoogleProtobufEmpty
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
    end
  end
end
