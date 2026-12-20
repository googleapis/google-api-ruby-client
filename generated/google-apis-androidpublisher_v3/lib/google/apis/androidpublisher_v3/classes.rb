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
    module AndroidpublisherV3
      
      # Represents an Abi.
      class Abi
        include Google::Apis::Core::Hashable
      
        # Alias for an abi.
        # Corresponds to the JSON property `alias`
        # @return [String]
        attr_accessor :alias
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alias = args[:alias] if args.key?(:alias)
        end
      end
      
      # Targeting based on Abi.
      class AbiTargeting
        include Google::Apis::Core::Hashable
      
        # Targeting of other sibling directories that were in the Bundle. For main
        # splits this is targeting of other main splits.
        # Corresponds to the JSON property `alternatives`
        # @return [Array<Google::Apis::AndroidpublisherV3::Abi>]
        attr_accessor :alternatives
      
        # Value of an abi.
        # Corresponds to the JSON property `value`
        # @return [Array<Google::Apis::AndroidpublisherV3::Abi>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alternatives = args[:alternatives] if args.key?(:alternatives)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Represents a targeting rule of the form: User never had `scope` before.
      class AcquisitionTargetingRule
        include Google::Apis::Core::Hashable
      
        # Defines the scope of subscriptions which a targeting rule can match to target
        # offers to users based on past or current entitlement.
        # Corresponds to the JSON property `scope`
        # @return [Google::Apis::AndroidpublisherV3::TargetingRuleScope]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # Request message for ActivateBasePlan.
      class ActivateBasePlanRequest
        include Google::Apis::Core::Hashable
      
        # Required. The unique base plan ID of the base plan to activate.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The parent app (package name) of the base plan to activate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent subscription (ID) of the base plan to activate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Request to activate targeting for a specific offer.
      class ActivateOfferTargetingRequest
        include Google::Apis::Core::Hashable
      
        # Required. The specific discounted offer ID to target for base item. Required.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
        end
      end
      
      # Response for ActivateOfferTargeting.
      class ActivateOfferTargetingResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request message for ActivateOneTimeProductOffer.
      class ActivateOneTimeProductOfferRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this update. Defaults
        # to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The offer ID of the offer to activate.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to activate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the offer to activate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The parent purchase option (ID) of the offer to activate.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Request message for UpdatePurchaseOptionState.
      class ActivatePurchaseOptionRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The parent app (package name) of the purchase option to activate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the purchase option to activate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The purchase option ID of the purchase option to activate.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Request message for ActivateSubscriptionOffer.
      class ActivateSubscriptionOfferRequest
        include Google::Apis::Core::Hashable
      
        # Required. The parent base plan (ID) of the offer to activate.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The unique offer ID of the offer to activate.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to activate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent subscription (ID) of the offer to activate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Request message for AddTargeting.
      class AddTargetingRequest
        include Google::Apis::Core::Hashable
      
        # Update type for targeting. Note it is always a subset Targeting.
        # Corresponds to the JSON property `targetingUpdate`
        # @return [Google::Apis::AndroidpublisherV3::TargetingUpdate]
        attr_accessor :targeting_update
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @targeting_update = args[:targeting_update] if args.key?(:targeting_update)
        end
      end
      
      # Response message for AddTargeting.
      class AddTargetingResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Object representation to describe all set of users.
      class AllUsers
        include Google::Apis::Core::Hashable
      
        # Required. Set to true if all set of users are needed.
        # Corresponds to the JSON property `isAllUsersRequested`
        # @return [Boolean]
        attr_accessor :is_all_users_requested
        alias_method :is_all_users_requested?, :is_all_users_requested
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_all_users_requested = args[:is_all_users_requested] if args.key?(:is_all_users_requested)
        end
      end
      
      # Android api level targeting data for app recovery action targeting.
      class AndroidSdks
        include Google::Apis::Core::Hashable
      
        # Android api levels of devices targeted by recovery action. See https://
        # developer.android.com/guide/topics/manifest/uses-sdk-element#ApiLevels for
        # different api levels in android.
        # Corresponds to the JSON property `sdkLevels`
        # @return [Array<Fixnum>]
        attr_accessor :sdk_levels
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @sdk_levels = args[:sdk_levels] if args.key?(:sdk_levels)
        end
      end
      
      # Information about an APK. The resource for ApksService.
      class Apk
        include Google::Apis::Core::Hashable
      
        # Represents the binary payload of an APK.
        # Corresponds to the JSON property `binary`
        # @return [Google::Apis::AndroidpublisherV3::ApkBinary]
        attr_accessor :binary
      
        # The version code of the APK, as specified in the manifest file.
        # Corresponds to the JSON property `versionCode`
        # @return [Fixnum]
        attr_accessor :version_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @binary = args[:binary] if args.key?(:binary)
          @version_code = args[:version_code] if args.key?(:version_code)
        end
      end
      
      # Represents the binary payload of an APK.
      class ApkBinary
        include Google::Apis::Core::Hashable
      
        # A sha1 hash of the APK payload, encoded as a hex string and matching the
        # output of the sha1sum command.
        # Corresponds to the JSON property `sha1`
        # @return [String]
        attr_accessor :sha1
      
        # A sha256 hash of the APK payload, encoded as a hex string and matching the
        # output of the sha256sum command.
        # Corresponds to the JSON property `sha256`
        # @return [String]
        attr_accessor :sha256
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @sha1 = args[:sha1] if args.key?(:sha1)
          @sha256 = args[:sha256] if args.key?(:sha256)
        end
      end
      
      # Description of the created apks.
      class ApkDescription
        include Google::Apis::Core::Hashable
      
        # Holds data specific to Split APKs.
        # Corresponds to the JSON property `assetSliceMetadata`
        # @return [Google::Apis::AndroidpublisherV3::SplitApkMetadata]
        attr_accessor :asset_slice_metadata
      
        # Holds data specific to Split APKs.
        # Corresponds to the JSON property `instantApkMetadata`
        # @return [Google::Apis::AndroidpublisherV3::SplitApkMetadata]
        attr_accessor :instant_apk_metadata
      
        # Path of the Apk, will be in the following format: .apk where DownloadId is the
        # ID used to download the apk using GeneratedApks.Download API.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        # Holds data specific to Split APKs.
        # Corresponds to the JSON property `splitApkMetadata`
        # @return [Google::Apis::AndroidpublisherV3::SplitApkMetadata]
        attr_accessor :split_apk_metadata
      
        # Holds data specific to Standalone APKs.
        # Corresponds to the JSON property `standaloneApkMetadata`
        # @return [Google::Apis::AndroidpublisherV3::StandaloneApkMetadata]
        attr_accessor :standalone_apk_metadata
      
        # Represents a set of apk-level targetings.
        # Corresponds to the JSON property `targeting`
        # @return [Google::Apis::AndroidpublisherV3::ApkTargeting]
        attr_accessor :targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @asset_slice_metadata = args[:asset_slice_metadata] if args.key?(:asset_slice_metadata)
          @instant_apk_metadata = args[:instant_apk_metadata] if args.key?(:instant_apk_metadata)
          @path = args[:path] if args.key?(:path)
          @split_apk_metadata = args[:split_apk_metadata] if args.key?(:split_apk_metadata)
          @standalone_apk_metadata = args[:standalone_apk_metadata] if args.key?(:standalone_apk_metadata)
          @targeting = args[:targeting] if args.key?(:targeting)
        end
      end
      
      # A set of apks representing a module.
      class ApkSet
        include Google::Apis::Core::Hashable
      
        # Description of the generated apks.
        # Corresponds to the JSON property `apkDescription`
        # @return [Array<Google::Apis::AndroidpublisherV3::ApkDescription>]
        attr_accessor :apk_description
      
        # Metadata of a module.
        # Corresponds to the JSON property `moduleMetadata`
        # @return [Google::Apis::AndroidpublisherV3::ModuleMetadata]
        attr_accessor :module_metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apk_description = args[:apk_description] if args.key?(:apk_description)
          @module_metadata = args[:module_metadata] if args.key?(:module_metadata)
        end
      end
      
      # Represents a set of apk-level targetings.
      class ApkTargeting
        include Google::Apis::Core::Hashable
      
        # Targeting based on Abi.
        # Corresponds to the JSON property `abiTargeting`
        # @return [Google::Apis::AndroidpublisherV3::AbiTargeting]
        attr_accessor :abi_targeting
      
        # Targeting based on language.
        # Corresponds to the JSON property `languageTargeting`
        # @return [Google::Apis::AndroidpublisherV3::LanguageTargeting]
        attr_accessor :language_targeting
      
        # Targeting based on multiple abis.
        # Corresponds to the JSON property `multiAbiTargeting`
        # @return [Google::Apis::AndroidpublisherV3::MultiAbiTargeting]
        attr_accessor :multi_abi_targeting
      
        # Targeting based on screen density.
        # Corresponds to the JSON property `screenDensityTargeting`
        # @return [Google::Apis::AndroidpublisherV3::ScreenDensityTargeting]
        attr_accessor :screen_density_targeting
      
        # Targeting based on sdk version.
        # Corresponds to the JSON property `sdkVersionTargeting`
        # @return [Google::Apis::AndroidpublisherV3::SdkVersionTargeting]
        attr_accessor :sdk_version_targeting
      
        # Targeting by a texture compression format.
        # Corresponds to the JSON property `textureCompressionFormatTargeting`
        # @return [Google::Apis::AndroidpublisherV3::TextureCompressionFormatTargeting]
        attr_accessor :texture_compression_format_targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @abi_targeting = args[:abi_targeting] if args.key?(:abi_targeting)
          @language_targeting = args[:language_targeting] if args.key?(:language_targeting)
          @multi_abi_targeting = args[:multi_abi_targeting] if args.key?(:multi_abi_targeting)
          @screen_density_targeting = args[:screen_density_targeting] if args.key?(:screen_density_targeting)
          @sdk_version_targeting = args[:sdk_version_targeting] if args.key?(:sdk_version_targeting)
          @texture_compression_format_targeting = args[:texture_compression_format_targeting] if args.key?(:texture_compression_format_targeting)
        end
      end
      
      # Request to create a new externally hosted APK.
      class ApksAddExternallyHostedRequest
        include Google::Apis::Core::Hashable
      
        # Defines an APK available for this application that is hosted externally and
        # not uploaded to Google Play. This function is only available to organizations
        # using Managed Play whose application is configured to restrict distribution to
        # the organizations.
        # Corresponds to the JSON property `externallyHostedApk`
        # @return [Google::Apis::AndroidpublisherV3::ExternallyHostedApk]
        attr_accessor :externally_hosted_apk
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @externally_hosted_apk = args[:externally_hosted_apk] if args.key?(:externally_hosted_apk)
        end
      end
      
      # Response for creating a new externally hosted APK.
      class ApksAddExternallyHostedResponse
        include Google::Apis::Core::Hashable
      
        # Defines an APK available for this application that is hosted externally and
        # not uploaded to Google Play. This function is only available to organizations
        # using Managed Play whose application is configured to restrict distribution to
        # the organizations.
        # Corresponds to the JSON property `externallyHostedApk`
        # @return [Google::Apis::AndroidpublisherV3::ExternallyHostedApk]
        attr_accessor :externally_hosted_apk
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @externally_hosted_apk = args[:externally_hosted_apk] if args.key?(:externally_hosted_apk)
        end
      end
      
      # Response listing all APKs.
      class ApksListResponse
        include Google::Apis::Core::Hashable
      
        # All APKs.
        # Corresponds to the JSON property `apks`
        # @return [Array<Google::Apis::AndroidpublisherV3::Apk>]
        attr_accessor :apks
      
        # The kind of this response ("androidpublisher#apksListResponse").
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apks = args[:apks] if args.key?(:apks)
          @kind = args[:kind] if args.key?(:kind)
        end
      end
      
      # Contact information for the app.
      class AppContactInformation
        include Google::Apis::Core::Hashable
      
        # The contact email for this app. Always set.
        # Corresponds to the JSON property `contactEmail`
        # @return [String]
        attr_accessor :contact_email
      
        # The contact phone for this app. Optionally provided by the developer.
        # Corresponds to the JSON property `phoneNumber`
        # @return [String]
        attr_accessor :phone_number
      
        # The contact website url for this app. Optionally provided by the developer.
        # Corresponds to the JSON property `websiteUrl`
        # @return [String]
        attr_accessor :website_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contact_email = args[:contact_email] if args.key?(:contact_email)
          @phone_number = args[:phone_number] if args.key?(:phone_number)
          @website_url = args[:website_url] if args.key?(:website_url)
        end
      end
      
      # The app details. The resource for DetailsService.
      class AppDetails
        include Google::Apis::Core::Hashable
      
        # The user-visible support email for this app.
        # Corresponds to the JSON property `contactEmail`
        # @return [String]
        attr_accessor :contact_email
      
        # The user-visible support telephone number for this app.
        # Corresponds to the JSON property `contactPhone`
        # @return [String]
        attr_accessor :contact_phone
      
        # The user-visible website for this app.
        # Corresponds to the JSON property `contactWebsite`
        # @return [String]
        attr_accessor :contact_website
      
        # Default language code, in BCP 47 format (eg "en-US").
        # Corresponds to the JSON property `defaultLanguage`
        # @return [String]
        attr_accessor :default_language
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contact_email = args[:contact_email] if args.key?(:contact_email)
          @contact_phone = args[:contact_phone] if args.key?(:contact_phone)
          @contact_website = args[:contact_website] if args.key?(:contact_website)
          @default_language = args[:default_language] if args.key?(:default_language)
        end
      end
      
      # An app edit. The resource for EditsService.
      class AppEdit
        include Google::Apis::Core::Hashable
      
        # Output only. The time (as seconds since Epoch) at which the edit will expire
        # and will be no longer valid for use.
        # Corresponds to the JSON property `expiryTimeSeconds`
        # @return [String]
        attr_accessor :expiry_time_seconds
      
        # Output only. Identifier of the edit. Can be used in subsequent API calls.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expiry_time_seconds = args[:expiry_time_seconds] if args.key?(:expiry_time_seconds)
          @id = args[:id] if args.key?(:id)
        end
      end
      
      # Information about an app recovery action.
      class AppRecoveryAction
        include Google::Apis::Core::Hashable
      
        # ID corresponding to the app recovery action.
        # Corresponds to the JSON property `appRecoveryId`
        # @return [Fixnum]
        attr_accessor :app_recovery_id
      
        # Timestamp of when the app recovery action is canceled by the developer. Only
        # set if the recovery action has been canceled.
        # Corresponds to the JSON property `cancelTime`
        # @return [String]
        attr_accessor :cancel_time
      
        # Timestamp of when the app recovery action is created by the developer. It is
        # always set after creation of the recovery action.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Timestamp of when the app recovery action is deployed to the users. Only set
        # if the recovery action has been deployed.
        # Corresponds to the JSON property `deployTime`
        # @return [String]
        attr_accessor :deploy_time
      
        # Timestamp of when the developer last updated recovery action. In case the
        # action is cancelled, it corresponds to cancellation time. It is always set
        # after creation of the recovery action.
        # Corresponds to the JSON property `lastUpdateTime`
        # @return [String]
        attr_accessor :last_update_time
      
        # Data related to Remote In-App Update action such as recovered user count,
        # affected user count etc.
        # Corresponds to the JSON property `remoteInAppUpdateData`
        # @return [Google::Apis::AndroidpublisherV3::RemoteInAppUpdateData]
        attr_accessor :remote_in_app_update_data
      
        # The status of the recovery action.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # Targeting details for a recovery action such as regions, android sdk levels,
        # app versions etc.
        # Corresponds to the JSON property `targeting`
        # @return [Google::Apis::AndroidpublisherV3::Targeting]
        attr_accessor :targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_recovery_id = args[:app_recovery_id] if args.key?(:app_recovery_id)
          @cancel_time = args[:cancel_time] if args.key?(:cancel_time)
          @create_time = args[:create_time] if args.key?(:create_time)
          @deploy_time = args[:deploy_time] if args.key?(:deploy_time)
          @last_update_time = args[:last_update_time] if args.key?(:last_update_time)
          @remote_in_app_update_data = args[:remote_in_app_update_data] if args.key?(:remote_in_app_update_data)
          @status = args[:status] if args.key?(:status)
          @targeting = args[:targeting] if args.key?(:targeting)
        end
      end
      
      # An installable set of active APKs. All APKs in this set should belong to the
      # same version of the app. A set of APKs might only contain 1 APK if the app in
      # question publishes using APKs. If the app uses app bundles (or a similar
      # technology), this set should contain all APKs (even optional ones) that might
      # be installed for this app. A set of APKs should be installable together. If
      # certain APKs are exclusive to one another and cannot be installed together,
      # then a separate AppStoreAppActiveApkSet should be created.
      class AppStoreAppActiveApkSet
        include Google::Apis::Core::Hashable
      
        # Optional. Whether all APKs referenced in this active APK set are published on
        # Play Store (or derived from an app bundle published on Play Store). When this
        # is set, version_code must be provided.
        # Corresponds to the JSON property `alreadyPublishedOnPlay`
        # @return [Boolean]
        attr_accessor :already_published_on_play
        alias_method :already_published_on_play?, :already_published_on_play
      
        # Required. The ID for the main base application module. Example: base.apk or
        # app.apk.
        # Corresponds to the JSON property `baseApkId`
        # @return [String]
        attr_accessor :base_apk_id
      
        # Optional. IDs for split modules that might be installed in combination with
        # the base APK. Can be empty if app bundles (or a similar technology) are not
        # used. Example: config.en.apk.
        # Corresponds to the JSON property `splitApkId`
        # @return [Array<String>]
        attr_accessor :split_apk_id
      
        # Optional. Version code for the version this APK set represents.
        # Corresponds to the JSON property `versionCode`
        # @return [Fixnum]
        attr_accessor :version_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @already_published_on_play = args[:already_published_on_play] if args.key?(:already_published_on_play)
          @base_apk_id = args[:base_apk_id] if args.key?(:base_apk_id)
          @split_apk_id = args[:split_apk_id] if args.key?(:split_apk_id)
          @version_code = args[:version_code] if args.key?(:version_code)
        end
      end
      
      # Information about active APKs of an app store hosted app.
      class AppStoreAppActiveApks
        include Google::Apis::Core::Hashable
      
        # Required. List specifying which APK sets are distributed together. This list
        # should contain all APKs that you're distributing for this app. Add an entry
        # for each individual installable set of APKs.
        # Corresponds to the JSON property `activeApkSets`
        # @return [Array<Google::Apis::AndroidpublisherV3::AppStoreAppActiveApkSet>]
        attr_accessor :active_apk_sets
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @active_apk_sets = args[:active_apk_sets] if args.key?(:active_apk_sets)
        end
      end
      
      # Details about the app.
      class AppStoreAppDetails
        include Google::Apis::Core::Hashable
      
        # Required. The app developer's contact email address.
        # Corresponds to the JSON property `contactEmail`
        # @return [String]
        attr_accessor :contact_email
      
        # Required. The app developer's name.
        # Corresponds to the JSON property `developerName`
        # @return [String]
        attr_accessor :developer_name
      
        # Optional. Website link for the developer or app.
        # Corresponds to the JSON property `developerWebsite`
        # @return [String]
        attr_accessor :developer_website
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contact_email = args[:contact_email] if args.key?(:contact_email)
          @developer_name = args[:developer_name] if args.key?(:developer_name)
          @developer_website = args[:developer_website] if args.key?(:developer_website)
        end
      end
      
      # A policy declaration with its responses.
      class AppStoreAppPolicyDeclaration
        include Google::Apis::Core::Hashable
      
        # Required. ID of the policy declaration.
        # Corresponds to the JSON property `declarationId`
        # @return [String]
        attr_accessor :declaration_id
      
        # Required. Responses provided for this declaration.
        # Corresponds to the JSON property `responses`
        # @return [Array<Google::Apis::AndroidpublisherV3::PolicyResponse>]
        attr_accessor :responses
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @declaration_id = args[:declaration_id] if args.key?(:declaration_id)
          @responses = args[:responses] if args.key?(:responses)
        end
      end
      
      # A localized store listing. These are the details about the app as shown in
      # your app store.
      class AppStoreAppStoreListing
        include Google::Apis::Core::Hashable
      
        # Required. Image ID generated from UploadImage for the main app icon.
        # Corresponds to the JSON property `appIconId`
        # @return [String]
        attr_accessor :app_icon_id
      
        # Required. The title of the app.
        # Corresponds to the JSON property `appName`
        # @return [String]
        attr_accessor :app_name
      
        # Required. Comprehensive description text about the app.
        # Corresponds to the JSON property `fullDescription`
        # @return [String]
        attr_accessor :full_description
      
        # Required. Language code (e.g., "en-US") of the listing.
        # Corresponds to the JSON property `languageCode`
        # @return [String]
        attr_accessor :language_code
      
        # Required. Multiple image IDs for screenshot galleries.
        # Corresponds to the JSON property `screenshotId`
        # @return [Array<String>]
        attr_accessor :screenshot_id
      
        # Optional. Quick summary about the app.
        # Corresponds to the JSON property `shortDescription`
        # @return [String]
        attr_accessor :short_description
      
        # Optional. Link to a video about the app.
        # Corresponds to the JSON property `videoLink`
        # @return [String]
        attr_accessor :video_link
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_icon_id = args[:app_icon_id] if args.key?(:app_icon_id)
          @app_name = args[:app_name] if args.key?(:app_name)
          @full_description = args[:full_description] if args.key?(:full_description)
          @language_code = args[:language_code] if args.key?(:language_code)
          @screenshot_id = args[:screenshot_id] if args.key?(:screenshot_id)
          @short_description = args[:short_description] if args.key?(:short_description)
          @video_link = args[:video_link] if args.key?(:video_link)
        end
      end
      
      # Data format for a list of app versions.
      class AppVersionList
        include Google::Apis::Core::Hashable
      
        # List of app version codes.
        # Corresponds to the JSON property `versionCodes`
        # @return [Array<Fixnum>]
        attr_accessor :version_codes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @version_codes = args[:version_codes] if args.key?(:version_codes)
        end
      end
      
      # Data format for a continuous range of app versions.
      class AppVersionRange
        include Google::Apis::Core::Hashable
      
        # Highest app version in the range, inclusive.
        # Corresponds to the JSON property `versionCodeEnd`
        # @return [Fixnum]
        attr_accessor :version_code_end
      
        # Lowest app version in the range, inclusive.
        # Corresponds to the JSON property `versionCodeStart`
        # @return [Fixnum]
        attr_accessor :version_code_start
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @version_code_end = args[:version_code_end] if args.key?(:version_code_end)
          @version_code_start = args[:version_code_start] if args.key?(:version_code_start)
        end
      end
      
      # Deprecated: subscription archiving is not supported.
      class ArchiveSubscriptionRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Summary of an artifact.
      class ArtifactSummary
        include Google::Apis::Core::Hashable
      
        # Artifact's version code
        # Corresponds to the JSON property `versionCode`
        # @return [Fixnum]
        attr_accessor :version_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @version_code = args[:version_code] if args.key?(:version_code)
        end
      end
      
      # Metadata of an asset module.
      class AssetModuleMetadata
        include Google::Apis::Core::Hashable
      
        # Indicates the delivery type for persistent install.
        # Corresponds to the JSON property `deliveryType`
        # @return [String]
        attr_accessor :delivery_type
      
        # Module name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @delivery_type = args[:delivery_type] if args.key?(:delivery_type)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Set of asset slices belonging to a single asset module.
      class AssetSliceSet
        include Google::Apis::Core::Hashable
      
        # Asset slices.
        # Corresponds to the JSON property `apkDescription`
        # @return [Array<Google::Apis::AndroidpublisherV3::ApkDescription>]
        attr_accessor :apk_description
      
        # Metadata of an asset module.
        # Corresponds to the JSON property `assetModuleMetadata`
        # @return [Google::Apis::AndroidpublisherV3::AssetModuleMetadata]
        attr_accessor :asset_module_metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apk_description = args[:apk_description] if args.key?(:apk_description)
          @asset_module_metadata = args[:asset_module_metadata] if args.key?(:asset_module_metadata)
        end
      end
      
      # Represents a base plan that automatically renews at the end of its
      # subscription period.
      class AutoRenewingBasePlanType
        include Google::Apis::Core::Hashable
      
        # Optional. Custom account hold period of the subscription, specified in ISO
        # 8601 format. Acceptable values must be in days and between P0D and P60D. An
        # empty field represents a recommended account hold, calculated as 60 days minus
        # grace period. The sum of gracePeriodDuration and accountHoldDuration must be
        # between P30D and P60D days, inclusive.
        # Corresponds to the JSON property `accountHoldDuration`
        # @return [String]
        attr_accessor :account_hold_duration
      
        # Required. Immutable. Subscription period, specified in ISO 8601 format. For a
        # list of acceptable billing periods, refer to the help center. The duration is
        # immutable after the base plan is created.
        # Corresponds to the JSON property `billingPeriodDuration`
        # @return [String]
        attr_accessor :billing_period_duration
      
        # Grace period of the subscription, specified in ISO 8601 format. Acceptable
        # values must be in days and between P0D and the lesser of 30D and base plan
        # billing period. If not specified, a default value will be used based on the
        # billing period. The sum of gracePeriodDuration and accountHoldDuration must be
        # between P30D and P60D days, inclusive.
        # Corresponds to the JSON property `gracePeriodDuration`
        # @return [String]
        attr_accessor :grace_period_duration
      
        # Whether the renewing base plan is backward compatible. The backward compatible
        # base plan is returned by the Google Play Billing Library deprecated method
        # querySkuDetailsAsync(). Only one renewing base plan can be marked as legacy
        # compatible for a given subscription.
        # Corresponds to the JSON property `legacyCompatible`
        # @return [Boolean]
        attr_accessor :legacy_compatible
        alias_method :legacy_compatible?, :legacy_compatible
      
        # Subscription offer id which is legacy compatible. The backward compatible
        # subscription offer is returned by the Google Play Billing Library deprecated
        # method querySkuDetailsAsync(). Only one subscription offer can be marked as
        # legacy compatible for a given renewing base plan. To have no Subscription
        # offer as legacy compatible set this field as empty string.
        # Corresponds to the JSON property `legacyCompatibleSubscriptionOfferId`
        # @return [String]
        attr_accessor :legacy_compatible_subscription_offer_id
      
        # The proration mode for the base plan determines what happens when a user
        # switches to this plan from another base plan. If unspecified, defaults to
        # CHARGE_ON_NEXT_BILLING_DATE.
        # Corresponds to the JSON property `prorationMode`
        # @return [String]
        attr_accessor :proration_mode
      
        # Whether users should be able to resubscribe to this base plan in Google Play
        # surfaces. Defaults to RESUBSCRIBE_STATE_ACTIVE if not specified.
        # Corresponds to the JSON property `resubscribeState`
        # @return [String]
        attr_accessor :resubscribe_state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @account_hold_duration = args[:account_hold_duration] if args.key?(:account_hold_duration)
          @billing_period_duration = args[:billing_period_duration] if args.key?(:billing_period_duration)
          @grace_period_duration = args[:grace_period_duration] if args.key?(:grace_period_duration)
          @legacy_compatible = args[:legacy_compatible] if args.key?(:legacy_compatible)
          @legacy_compatible_subscription_offer_id = args[:legacy_compatible_subscription_offer_id] if args.key?(:legacy_compatible_subscription_offer_id)
          @proration_mode = args[:proration_mode] if args.key?(:proration_mode)
          @resubscribe_state = args[:resubscribe_state] if args.key?(:resubscribe_state)
        end
      end
      
      # Information related to an auto renewing plan.
      class AutoRenewingPlan
        include Google::Apis::Core::Hashable
      
        # If the subscription is currently set to auto-renew, e.g. the user has not
        # canceled the subscription
        # Corresponds to the JSON property `autoRenewEnabled`
        # @return [Boolean]
        attr_accessor :auto_renew_enabled
        alias_method :auto_renew_enabled?, :auto_renew_enabled
      
        # Information to a installment plan.
        # Corresponds to the JSON property `installmentDetails`
        # @return [Google::Apis::AndroidpublisherV3::InstallmentPlan]
        attr_accessor :installment_details
      
        # Information related to a plan transition.
        # Corresponds to the JSON property `planTransitionDetails`
        # @return [Google::Apis::AndroidpublisherV3::PlanTransitionDetails]
        attr_accessor :plan_transition_details
      
        # Price change related information of a subscription item.
        # Corresponds to the JSON property `priceChangeDetails`
        # @return [Google::Apis::AndroidpublisherV3::SubscriptionItemPriceChangeDetails]
        attr_accessor :price_change_details
      
        # Information related to a price step-up that requires user consent.
        # Corresponds to the JSON property `priceStepUpConsentDetails`
        # @return [Google::Apis::AndroidpublisherV3::PriceStepUpConsentDetails]
        attr_accessor :price_step_up_consent_details
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `recurringPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :recurring_price
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_renew_enabled = args[:auto_renew_enabled] if args.key?(:auto_renew_enabled)
          @installment_details = args[:installment_details] if args.key?(:installment_details)
          @plan_transition_details = args[:plan_transition_details] if args.key?(:plan_transition_details)
          @price_change_details = args[:price_change_details] if args.key?(:price_change_details)
          @price_step_up_consent_details = args[:price_step_up_consent_details] if args.key?(:price_step_up_consent_details)
          @recurring_price = args[:recurring_price] if args.key?(:recurring_price)
        end
      end
      
      # Details of a base price pricing phase.
      class BaseDetails
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # A single base plan for a subscription.
      class BasePlan
        include Google::Apis::Core::Hashable
      
        # Represents a base plan that automatically renews at the end of its
        # subscription period.
        # Corresponds to the JSON property `autoRenewingBasePlanType`
        # @return [Google::Apis::AndroidpublisherV3::AutoRenewingBasePlanType]
        attr_accessor :auto_renewing_base_plan_type
      
        # Required. Immutable. The unique identifier of this base plan. Must be unique
        # within the subscription, and conform with RFC-1034. That is, this ID can only
        # contain lower-case letters (a-z), numbers (0-9), and hyphens (-), and be at
        # most 63 characters.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Represents an installments base plan where a user commits to a specified
        # number of payments.
        # Corresponds to the JSON property `installmentsBasePlanType`
        # @return [Google::Apis::AndroidpublisherV3::InstallmentsBasePlanType]
        attr_accessor :installments_base_plan_type
      
        # List of up to 20 custom tags specified for this base plan, and returned to the
        # app through the billing library. Subscription offers for this base plan will
        # also receive these offer tags in the billing library.
        # Corresponds to the JSON property `offerTags`
        # @return [Array<Google::Apis::AndroidpublisherV3::OfferTag>]
        attr_accessor :offer_tags
      
        # Pricing information for any new locations Play may launch in.
        # Corresponds to the JSON property `otherRegionsConfig`
        # @return [Google::Apis::AndroidpublisherV3::OtherRegionsBasePlanConfig]
        attr_accessor :other_regions_config
      
        # Represents a base plan that does not automatically renew at the end of the
        # base plan, and must be manually renewed by the user.
        # Corresponds to the JSON property `prepaidBasePlanType`
        # @return [Google::Apis::AndroidpublisherV3::PrepaidBasePlanType]
        attr_accessor :prepaid_base_plan_type
      
        # Region-specific information for this base plan.
        # Corresponds to the JSON property `regionalConfigs`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalBasePlanConfig>]
        attr_accessor :regional_configs
      
        # Output only. The state of the base plan, i.e. whether it's active. Draft and
        # inactive base plans can be activated or deleted. Active base plans can be made
        # inactive. Inactive base plans can be canceled. This field cannot be changed by
        # updating the resource. Use the dedicated endpoints instead.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Configuration for a transition target base plan.
        # Corresponds to the JSON property `transitionTargetConfig`
        # @return [Google::Apis::AndroidpublisherV3::TransitionTargetConfig]
        attr_accessor :transition_target_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_renewing_base_plan_type = args[:auto_renewing_base_plan_type] if args.key?(:auto_renewing_base_plan_type)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @installments_base_plan_type = args[:installments_base_plan_type] if args.key?(:installments_base_plan_type)
          @offer_tags = args[:offer_tags] if args.key?(:offer_tags)
          @other_regions_config = args[:other_regions_config] if args.key?(:other_regions_config)
          @prepaid_base_plan_type = args[:prepaid_base_plan_type] if args.key?(:prepaid_base_plan_type)
          @regional_configs = args[:regional_configs] if args.key?(:regional_configs)
          @state = args[:state] if args.key?(:state)
          @transition_target_config = args[:transition_target_config] if args.key?(:transition_target_config)
        end
      end
      
      # Details about base price offer phase.
      class BasePriceOfferPhase
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request message for BatchDeleteOneTimeProductOffers.
      class BatchDeleteOneTimeProductOffersRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of delete requests of up to 100 elements. All requests must
        # correspond to different offers.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeleteOneTimeProductOfferRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Request message for BatchDeleteOneTimeProduct.
      class BatchDeleteOneTimeProductsRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of delete requests of up to 100 elements. All requests must
        # delete different one-time products.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeleteOneTimeProductRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Request message for BatchDeletePurchaseOption.
      class BatchDeletePurchaseOptionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of delete requests of up to 100 elements. All requests must
        # delete purchase options from different one-time products.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeletePurchaseOptionRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Request message for the BatchGetOneTimeProductOffers endpoint.
      class BatchGetOneTimeProductOffersRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of get requests of up to 100 elements. All requests must
        # retrieve different offers.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::GetOneTimeProductOfferRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for the BatchGetOneTimeProductOffers endpoint.
      class BatchGetOneTimeProductOffersResponse
        include Google::Apis::Core::Hashable
      
        # The list of requested one-time product offers, in the same order as the
        # request.
        # Corresponds to the JSON property `oneTimeProductOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductOffer>]
        attr_accessor :one_time_product_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @one_time_product_offers = args[:one_time_product_offers] if args.key?(:one_time_product_offers)
        end
      end
      
      # Response message for the BatchGetOneTimeProducts endpoint.
      class BatchGetOneTimeProductsResponse
        include Google::Apis::Core::Hashable
      
        # The list of requested one-time products, in the same order as the request.
        # Corresponds to the JSON property `oneTimeProducts`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProduct>]
        attr_accessor :one_time_products
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @one_time_products = args[:one_time_products] if args.key?(:one_time_products)
        end
      end
      
      # Response for the orders.batchGet API.
      class BatchGetOrdersResponse
        include Google::Apis::Core::Hashable
      
        # Details for the requested order IDs.
        # Corresponds to the JSON property `orders`
        # @return [Array<Google::Apis::AndroidpublisherV3::Order>]
        attr_accessor :orders
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @orders = args[:orders] if args.key?(:orders)
        end
      end
      
      # Request message for BatchGetSubscriptionOffers endpoint.
      class BatchGetSubscriptionOffersRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of update requests of up to 100 elements. All requests must
        # update different subscriptions.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::GetSubscriptionOfferRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchGetSubscriptionOffers endpoint.
      class BatchGetSubscriptionOffersResponse
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `subscriptionOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::SubscriptionOffer>]
        attr_accessor :subscription_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subscription_offers = args[:subscription_offers] if args.key?(:subscription_offers)
        end
      end
      
      # Response message for BatchGetSubscriptions endpoint.
      class BatchGetSubscriptionsResponse
        include Google::Apis::Core::Hashable
      
        # The list of requested subscriptions, in the same order as the request.
        # Corresponds to the JSON property `subscriptions`
        # @return [Array<Google::Apis::AndroidpublisherV3::Subscription>]
        attr_accessor :subscriptions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subscriptions = args[:subscriptions] if args.key?(:subscriptions)
        end
      end
      
      # Request message for BatchMigrateBasePlanPrices.
      class BatchMigrateBasePlanPricesRequest
        include Google::Apis::Core::Hashable
      
        # Required. Up to 100 price migration requests. All requests must update
        # different base plans.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::MigrateBasePlanPricesRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchMigrateBasePlanPrices.
      class BatchMigrateBasePlanPricesResponse
        include Google::Apis::Core::Hashable
      
        # Contains one response per requested price migration, in the same order as the
        # request.
        # Corresponds to the JSON property `responses`
        # @return [Array<Google::Apis::AndroidpublisherV3::MigrateBasePlanPricesResponse>]
        attr_accessor :responses
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @responses = args[:responses] if args.key?(:responses)
        end
      end
      
      # Request message for BatchUpdateBasePlanStates.
      class BatchUpdateBasePlanStatesRequest
        include Google::Apis::Core::Hashable
      
        # Required. The update request list of up to 100 elements. All requests must
        # update different base plans.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdateBasePlanStateRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdateBasePlanStates.
      class BatchUpdateBasePlanStatesResponse
        include Google::Apis::Core::Hashable
      
        # The list of updated subscriptions. This list will match the requests one to
        # one, in the same order.
        # Corresponds to the JSON property `subscriptions`
        # @return [Array<Google::Apis::AndroidpublisherV3::Subscription>]
        attr_accessor :subscriptions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subscriptions = args[:subscriptions] if args.key?(:subscriptions)
        end
      end
      
      # Request message for BatchUpdateOneTimeProductOfferStates.
      class BatchUpdateOneTimeProductOfferStatesRequest
        include Google::Apis::Core::Hashable
      
        # Required. The update request list of up to 100 elements. All requests must
        # update different offers.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdateOneTimeProductOfferStateRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdateOneTimeProductOfferStates.
      class BatchUpdateOneTimeProductOfferStatesResponse
        include Google::Apis::Core::Hashable
      
        # The updated one-time product offers list, in the same order as the request.
        # Corresponds to the JSON property `oneTimeProductOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductOffer>]
        attr_accessor :one_time_product_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @one_time_product_offers = args[:one_time_product_offers] if args.key?(:one_time_product_offers)
        end
      end
      
      # Request message for BatchUpdateOneTimeProductOffers.
      class BatchUpdateOneTimeProductOffersRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of update requests of up to 100 elements. All requests must
        # update different offers.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdateOneTimeProductOfferRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdateOneTimeProductOffers.
      class BatchUpdateOneTimeProductOffersResponse
        include Google::Apis::Core::Hashable
      
        # The list of updated one-time product offers, in the same order as the request.
        # Corresponds to the JSON property `oneTimeProductOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductOffer>]
        attr_accessor :one_time_product_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @one_time_product_offers = args[:one_time_product_offers] if args.key?(:one_time_product_offers)
        end
      end
      
      # Request message for BatchUpdateOneTimeProduct.
      class BatchUpdateOneTimeProductsRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of update requests of up to 100 elements. All requests must
        # update different one-time products.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdateOneTimeProductRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdateOneTimeProduct.
      class BatchUpdateOneTimeProductsResponse
        include Google::Apis::Core::Hashable
      
        # The list of updated one-time products list, in the same order as the request.
        # Corresponds to the JSON property `oneTimeProducts`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProduct>]
        attr_accessor :one_time_products
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @one_time_products = args[:one_time_products] if args.key?(:one_time_products)
        end
      end
      
      # Request message for BatchUpdatePurchaseOptionStates.
      class BatchUpdatePurchaseOptionStatesRequest
        include Google::Apis::Core::Hashable
      
        # Required. The update request list of up to 100 elements. All requests must
        # update different purchase options.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdatePurchaseOptionStateRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdatePurchaseOptionStates.
      class BatchUpdatePurchaseOptionStatesResponse
        include Google::Apis::Core::Hashable
      
        # The list of updated one-time products. This list will match the requests one
        # to one, in the same order.
        # Corresponds to the JSON property `oneTimeProducts`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProduct>]
        attr_accessor :one_time_products
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @one_time_products = args[:one_time_products] if args.key?(:one_time_products)
        end
      end
      
      # Request message for BatchUpdateSubscriptionOfferStates.
      class BatchUpdateSubscriptionOfferStatesRequest
        include Google::Apis::Core::Hashable
      
        # Required. The update request list of up to 100 elements. All requests must
        # update different offers.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdateSubscriptionOfferStateRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdateSubscriptionOfferStates.
      class BatchUpdateSubscriptionOfferStatesResponse
        include Google::Apis::Core::Hashable
      
        # The updated subscription offers list.
        # Corresponds to the JSON property `subscriptionOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::SubscriptionOffer>]
        attr_accessor :subscription_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subscription_offers = args[:subscription_offers] if args.key?(:subscription_offers)
        end
      end
      
      # Request message for BatchUpdateSubscriptionOffers.
      class BatchUpdateSubscriptionOffersRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of update requests of up to 100 elements. All requests must
        # update different subscription offers.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdateSubscriptionOfferRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdateSubscriptionOffers.
      class BatchUpdateSubscriptionOffersResponse
        include Google::Apis::Core::Hashable
      
        # The updated subscription offers list.
        # Corresponds to the JSON property `subscriptionOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::SubscriptionOffer>]
        attr_accessor :subscription_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subscription_offers = args[:subscription_offers] if args.key?(:subscription_offers)
        end
      end
      
      # Request message for BatchUpdateSubscription.
      class BatchUpdateSubscriptionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. A list of update requests of up to 100 elements. All requests must
        # update different subscriptions.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::UpdateSubscriptionRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchUpdateSubscription.
      class BatchUpdateSubscriptionsResponse
        include Google::Apis::Core::Hashable
      
        # The updated subscriptions list.
        # Corresponds to the JSON property `subscriptions`
        # @return [Array<Google::Apis::AndroidpublisherV3::Subscription>]
        attr_accessor :subscriptions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subscriptions = args[:subscriptions] if args.key?(:subscriptions)
        end
      end
      
      # Information about an app bundle. The resource for BundlesService.
      class Bundle
        include Google::Apis::Core::Hashable
      
        # A sha1 hash of the upload payload, encoded as a hex string and matching the
        # output of the sha1sum command.
        # Corresponds to the JSON property `sha1`
        # @return [String]
        attr_accessor :sha1
      
        # A sha256 hash of the upload payload, encoded as a hex string and matching the
        # output of the sha256sum command.
        # Corresponds to the JSON property `sha256`
        # @return [String]
        attr_accessor :sha256
      
        # The version code of the Android App Bundle, as specified in the Android App
        # Bundle's base module APK manifest file.
        # Corresponds to the JSON property `versionCode`
        # @return [Fixnum]
        attr_accessor :version_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @sha1 = args[:sha1] if args.key?(:sha1)
          @sha256 = args[:sha256] if args.key?(:sha256)
          @version_code = args[:version_code] if args.key?(:version_code)
        end
      end
      
      # Response listing all app bundles.
      class BundlesListResponse
        include Google::Apis::Core::Hashable
      
        # All app bundles.
        # Corresponds to the JSON property `bundles`
        # @return [Array<Google::Apis::AndroidpublisherV3::Bundle>]
        attr_accessor :bundles
      
        # The kind of this response ("androidpublisher#bundlesListResponse").
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bundles = args[:bundles] if args.key?(:bundles)
          @kind = args[:kind] if args.key?(:kind)
        end
      end
      
      # Address information for the customer, for use in tax computation.
      class BuyerAddress
        include Google::Apis::Core::Hashable
      
        # Two letter country code based on ISO-3166-1 Alpha-2 (UN country codes).
        # Corresponds to the JSON property `buyerCountry`
        # @return [String]
        attr_accessor :buyer_country
      
        # Postal code of an address. When Google is the Merchant of Record for the order,
        # this information is not included.
        # Corresponds to the JSON property `buyerPostcode`
        # @return [String]
        attr_accessor :buyer_postcode
      
        # Top-level administrative subdivision of the buyer address country. When Google
        # is the Merchant of Record for the order, this information is not included.
        # Corresponds to the JSON property `buyerState`
        # @return [String]
        attr_accessor :buyer_state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @buyer_country = args[:buyer_country] if args.key?(:buyer_country)
          @buyer_postcode = args[:buyer_postcode] if args.key?(:buyer_postcode)
          @buyer_state = args[:buyer_state] if args.key?(:buyer_state)
        end
      end
      
      # Request message for CancelAppRecovery.
      class CancelAppRecoveryRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response message for CancelAppRecovery.
      class CancelAppRecoveryResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request message for CancelOneTimeProductOffer.
      class CancelOneTimeProductOfferRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this update. Defaults
        # to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The offer ID of the offer to cancel.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to cancel.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the offer to cancel.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The parent purchase option (ID) of the offer to cancel.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Request for the purchases.subscriptionsv2.cancelplantransition API.
      class CancelPlanTransitionRequest
        include Google::Apis::Core::Hashable
      
        # If set, the API will fail if the etag does not match the latest etag for this
        # subscription. The etag is retrieved from purchases.subscriptionsv2.get: https:/
        # /developers.google.com/android-publisher/api-ref/rest/v3/purchases.
        # subscriptionsv2/get
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Required. The subscription product (for example, 'premium_plan') for which an
        # in process plan transition should be canceled.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @etag = args[:etag] if args.key?(:etag)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Response for the purchases.subscriptionsv2.cancelplantransition API.
      class CancelPlanTransitionResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request for the purchases.subscriptionsv2.cancel API.
      class CancelSubscriptionPurchaseRequest
        include Google::Apis::Core::Hashable
      
        # Cancellation context of the purchases.subscriptionsv2.cancel API.
        # Corresponds to the JSON property `cancellationContext`
        # @return [Google::Apis::AndroidpublisherV3::CancellationContext]
        attr_accessor :cancellation_context
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cancellation_context = args[:cancellation_context] if args.key?(:cancellation_context)
        end
      end
      
      # Response for the purchases.subscriptionsv2.cancel API.
      class CancelSubscriptionPurchaseResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Result of the cancel survey when the subscription was canceled by the user.
      class CancelSurveyResult
        include Google::Apis::Core::Hashable
      
        # The reason the user selected in the cancel survey.
        # Corresponds to the JSON property `reason`
        # @return [String]
        attr_accessor :reason
      
        # Only set for CANCEL_SURVEY_REASON_OTHERS. This is the user's freeform response
        # to the survey.
        # Corresponds to the JSON property `reasonUserInput`
        # @return [String]
        attr_accessor :reason_user_input
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @reason = args[:reason] if args.key?(:reason)
          @reason_user_input = args[:reason_user_input] if args.key?(:reason_user_input)
        end
      end
      
      # Information specific to a subscription in the SUBSCRIPTION_STATE_CANCELED or
      # SUBSCRIPTION_STATE_EXPIRED state.
      class CanceledStateContext
        include Google::Apis::Core::Hashable
      
        # Information specific to cancellations initiated by developers.
        # Corresponds to the JSON property `developerInitiatedCancellation`
        # @return [Google::Apis::AndroidpublisherV3::DeveloperInitiatedCancellation]
        attr_accessor :developer_initiated_cancellation
      
        # Information specific to cancellations caused by subscription replacement.
        # Corresponds to the JSON property `replacementCancellation`
        # @return [Google::Apis::AndroidpublisherV3::ReplacementCancellation]
        attr_accessor :replacement_cancellation
      
        # Information specific to cancellations initiated by Google system.
        # Corresponds to the JSON property `systemInitiatedCancellation`
        # @return [Google::Apis::AndroidpublisherV3::SystemInitiatedCancellation]
        attr_accessor :system_initiated_cancellation
      
        # Information specific to cancellations initiated by users.
        # Corresponds to the JSON property `userInitiatedCancellation`
        # @return [Google::Apis::AndroidpublisherV3::UserInitiatedCancellation]
        attr_accessor :user_initiated_cancellation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @developer_initiated_cancellation = args[:developer_initiated_cancellation] if args.key?(:developer_initiated_cancellation)
          @replacement_cancellation = args[:replacement_cancellation] if args.key?(:replacement_cancellation)
          @system_initiated_cancellation = args[:system_initiated_cancellation] if args.key?(:system_initiated_cancellation)
          @user_initiated_cancellation = args[:user_initiated_cancellation] if args.key?(:user_initiated_cancellation)
        end
      end
      
      # Cancellation context of the purchases.subscriptionsv2.cancel API.
      class CancellationContext
        include Google::Apis::Core::Hashable
      
        # Required. The type of cancellation for the purchased subscription.
        # Corresponds to the JSON property `cancellationType`
        # @return [String]
        attr_accessor :cancellation_type
      
        # Optional. The ETag representing the subscription state. If provided, the
        # cancellation will only proceed if it matches the current server state.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cancellation_type = args[:cancellation_type] if args.key?(:cancellation_type)
          @etag = args[:etag] if args.key?(:etag)
        end
      end
      
      # Details of when the order was canceled.
      class CancellationEvent
        include Google::Apis::Core::Hashable
      
        # The time when the order was canceled.
        # Corresponds to the JSON property `eventTime`
        # @return [String]
        attr_accessor :event_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @event_time = args[:event_time] if args.key?(:event_time)
        end
      end
      
      # LINT.IfChange A view of a Google Play app within the Catalog Export for app
      # stores.
      class CatalogAppView
        include Google::Apis::Core::Hashable
      
        # Active versions of the app mapped from `android:versionName` manifest
        # attributes.
        # Corresponds to the JSON property `activeVersionNames`
        # @return [Array<String>]
        attr_accessor :active_version_names
      
        # The category of the app.
        # Corresponds to the JSON property `appCategory`
        # @return [String]
        attr_accessor :app_category
      
        # Contact information for the app.
        # Corresponds to the JSON property `appContactInformation`
        # @return [Google::Apis::AndroidpublisherV3::AppContactInformation]
        attr_accessor :app_contact_information
      
        # The subcategory of the app e.g. "GAME_ACTION".
        # Corresponds to the JSON property `appSubcategory`
        # @return [String]
        attr_accessor :app_subcategory
      
        # The token used for delivery of the app with the Google Play Inline Install API.
        # The token is unique per Play app and per third-party app store combination
        # and has a limited validity period of 7 days.
        # Corresponds to the JSON property `deliveryToken`
        # @return [String]
        attr_accessor :delivery_token
      
        # The developer details of a Google Play app.
        # Corresponds to the JSON property `developerDetails`
        # @return [Google::Apis::AndroidpublisherV3::DeveloperDetails]
        attr_accessor :developer_details
      
        # The app may specify multiple sets of device compatibility requirements, and a
        # device is considered compatible with the app if it satisfies at least one of `
        # DeviceCompatibilityRequirements`.
        # Corresponds to the JSON property `deviceCompatibilityRequirements`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceCompatibilityRequirements>]
        attr_accessor :device_compatibility_requirements
      
        # List of devices excluded from the app's distribution even if they are
        # otherwise compatible with the requirements from
        # device_compatibility_requirements. These are OR-ed, i.e. a device is excluded
        # if it matches any of the identifiers.
        # Corresponds to the JSON property `excludedDevicesByIdentifier`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceIdentifier>]
        attr_accessor :excluded_devices_by_identifier
      
        # List of devices excluded from the app's distribution even if they are
        # otherwise compatible with the requirements from
        # device_compatibility_requirements. A device is excluded if it matches any of
        # given the selectors.
        # Corresponds to the JSON property `excludedDevicesBySelector`
        # @return [Array<Google::Apis::AndroidpublisherV3::CatalogDeviceSelector>]
        attr_accessor :excluded_devices_by_selector
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `firstReleaseDate`
        # @return [Google::Apis::AndroidpublisherV3::Date]
        attr_accessor :first_release_date
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `firstReleaseDateInTheUnitedStates`
        # @return [Google::Apis::AndroidpublisherV3::Date]
        attr_accessor :first_release_date_in_the_united_states
      
        # Whether the app has ads.
        # Corresponds to the JSON property `hasInAppAds`
        # @return [Boolean]
        attr_accessor :has_in_app_ads
        alias_method :has_in_app_ads?, :has_in_app_ads
      
        # Whether the app has in-app purchases through Google Play.
        # Corresponds to the JSON property `hasInAppPurchases`
        # @return [Boolean]
        attr_accessor :has_in_app_purchases
        alias_method :has_in_app_purchases?, :has_in_app_purchases
      
        # The IARC certificate ID for the app.
        # Corresponds to the JSON property `iarcCertificateId`
        # @return [String]
        attr_accessor :iarc_certificate_id
      
        # Whether the app is targeted to an adult-only (18+) audience.
        # Corresponds to the JSON property `isAdultOnlyAudience`
        # @return [Boolean]
        attr_accessor :is_adult_only_audience
        alias_method :is_adult_only_audience?, :is_adult_only_audience
      
        # The timestamp when the app was last published.
        # Corresponds to the JSON property `lastPublishTime`
        # @return [String]
        attr_accessor :last_publish_time
      
        # The localized store listings of an app.
        # Corresponds to the JSON property `localizedStoreListings`
        # @return [Google::Apis::AndroidpublisherV3::LocalizedStoreListings]
        attr_accessor :localized_store_listings
      
        # The package name of the app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required permissions declared by the app which apply for all Android SDK
        # versions.
        # Corresponds to the JSON property `permissions`
        # @return [Array<Google::Apis::AndroidpublisherV3::CatalogPermission>]
        attr_accessor :permissions
      
        # Required permissions declared by the app which apply for Android SDK versions
        # SDK 23 and above.
        # Corresponds to the JSON property `permissionsSdk23`
        # @return [Array<Google::Apis::AndroidpublisherV3::CatalogPermission>]
        attr_accessor :permissions_sdk23
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `priceInTheUnitedStates`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :price_in_the_united_states
      
        # The URL of the app's privacy policy.
        # Corresponds to the JSON property `privacyPolicyUrl`
        # @return [String]
        attr_accessor :privacy_policy_url
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `salePriceInTheUnitedStates`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :sale_price_in_the_united_states
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @active_version_names = args[:active_version_names] if args.key?(:active_version_names)
          @app_category = args[:app_category] if args.key?(:app_category)
          @app_contact_information = args[:app_contact_information] if args.key?(:app_contact_information)
          @app_subcategory = args[:app_subcategory] if args.key?(:app_subcategory)
          @delivery_token = args[:delivery_token] if args.key?(:delivery_token)
          @developer_details = args[:developer_details] if args.key?(:developer_details)
          @device_compatibility_requirements = args[:device_compatibility_requirements] if args.key?(:device_compatibility_requirements)
          @excluded_devices_by_identifier = args[:excluded_devices_by_identifier] if args.key?(:excluded_devices_by_identifier)
          @excluded_devices_by_selector = args[:excluded_devices_by_selector] if args.key?(:excluded_devices_by_selector)
          @first_release_date = args[:first_release_date] if args.key?(:first_release_date)
          @first_release_date_in_the_united_states = args[:first_release_date_in_the_united_states] if args.key?(:first_release_date_in_the_united_states)
          @has_in_app_ads = args[:has_in_app_ads] if args.key?(:has_in_app_ads)
          @has_in_app_purchases = args[:has_in_app_purchases] if args.key?(:has_in_app_purchases)
          @iarc_certificate_id = args[:iarc_certificate_id] if args.key?(:iarc_certificate_id)
          @is_adult_only_audience = args[:is_adult_only_audience] if args.key?(:is_adult_only_audience)
          @last_publish_time = args[:last_publish_time] if args.key?(:last_publish_time)
          @localized_store_listings = args[:localized_store_listings] if args.key?(:localized_store_listings)
          @package_name = args[:package_name] if args.key?(:package_name)
          @permissions = args[:permissions] if args.key?(:permissions)
          @permissions_sdk23 = args[:permissions_sdk23] if args.key?(:permissions_sdk23)
          @price_in_the_united_states = args[:price_in_the_united_states] if args.key?(:price_in_the_united_states)
          @privacy_policy_url = args[:privacy_policy_url] if args.key?(:privacy_policy_url)
          @sale_price_in_the_united_states = args[:sale_price_in_the_united_states] if args.key?(:sale_price_in_the_united_states)
        end
      end
      
      # Defines a device selector for a device. A device is considered matched if it
      # matches any of given the selectors.
      class CatalogDeviceSelector
        include Google::Apis::Core::Hashable
      
        # The device type selector.
        # Corresponds to the JSON property `deviceTypeSelector`
        # @return [String]
        attr_accessor :device_type_selector
      
        # Defines a RAM selector for a device.
        # Corresponds to the JSON property `ramSelector`
        # @return [Google::Apis::AndroidpublisherV3::RamSelector]
        attr_accessor :ram_selector
      
        # The SOC selectors. A device matches the device selector if it matches any of
        # the SOC selectors.
        # Corresponds to the JSON property `socSelectors`
        # @return [Array<Google::Apis::AndroidpublisherV3::SocSelector>]
        attr_accessor :soc_selectors
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_type_selector = args[:device_type_selector] if args.key?(:device_type_selector)
          @ram_selector = args[:ram_selector] if args.key?(:ram_selector)
          @soc_selectors = args[:soc_selectors] if args.key?(:soc_selectors)
        end
      end
      
      # A permission declared by an app.
      class CatalogPermission
        include Google::Apis::Core::Hashable
      
        # The `maxSdkVersion` attribute indicating up to which Android SDK version the
        # permission is requested.
        # Corresponds to the JSON property `maxSdkVersion`
        # @return [Fixnum]
        attr_accessor :max_sdk_version
      
        # The `name` attribute indicating the permission name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_sdk_version = args[:max_sdk_version] if args.key?(:max_sdk_version)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Defines a range of SDK versions. A device is considered compatible uf its\ SDK
      # version falls within the min_sdk_version and max_sdk_version range.
      class CatalogSdkVersion
        include Google::Apis::Core::Hashable
      
        # The maximum SDK version required for the app (inclusive).
        # Corresponds to the JSON property `maxSdkVersion`
        # @return [Fixnum]
        attr_accessor :max_sdk_version
      
        # The minimum SDK version required for the app (inclusive).
        # Corresponds to the JSON property `minSdkVersion`
        # @return [Fixnum]
        attr_accessor :min_sdk_version
      
        # The target SDK version for the app.
        # Corresponds to the JSON property `targetSdkVersion`
        # @return [Fixnum]
        attr_accessor :target_sdk_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_sdk_version = args[:max_sdk_version] if args.key?(:max_sdk_version)
          @min_sdk_version = args[:min_sdk_version] if args.key?(:min_sdk_version)
          @target_sdk_version = args[:target_sdk_version] if args.key?(:target_sdk_version)
        end
      end
      
      # Hash digests of a certificate.
      class CertificateHashes
        include Google::Apis::Core::Hashable
      
        # Hex-encoded MD5 hash of the certificate. example: `43:51:43:A1:B5:FC:8B:B7:0A:
        # 3A:A9:B1:0F:66:73:A8`
        # Corresponds to the JSON property `certificateHashMd5`
        # @return [String]
        attr_accessor :certificate_hash_md5
      
        # Hex-encoded SHA1 hash of the certificate. example: `86:61:97:1A:D5:EF:E5:74:1E:
        # A7:5B:84:7C:68:37:65:CD:94:16:DE`
        # Corresponds to the JSON property `certificateHashSha1`
        # @return [String]
        attr_accessor :certificate_hash_sha1
      
        # Hex-encoded SHA256 hash of the certificate. example: `94:49:C7:F3:A9:3C:F0:C5:
        # 5A:67:5D:DF:1C:83:73:2D:87:D5:62:55:E7:0B:15:0D:9E:6F:3C:F8:63:BB:7F:C1`
        # Corresponds to the JSON property `certificateHashSha256`
        # @return [String]
        attr_accessor :certificate_hash_sha256
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @certificate_hash_md5 = args[:certificate_hash_md5] if args.key?(:certificate_hash_md5)
          @certificate_hash_sha1 = args[:certificate_hash_sha1] if args.key?(:certificate_hash_sha1)
          @certificate_hash_sha256 = args[:certificate_hash_sha256] if args.key?(:certificate_hash_sha256)
        end
      end
      
      # Reference to a private key hosted in developer-managed Google Cloud KMS.
      class CloudKmsKey
        include Google::Apis::Core::Hashable
      
        # Required. Resource identifier of the private key hosted in Google Cloud KMS.
        # The Google Play service account must be granted Decrypt and Sign permissions
        # on this resource. Format: projects//locations//keyRings//cryptoKeys//
        # cryptoKeyVersions/
        # Corresponds to the JSON property `cryptoKeyVersionResource`
        # @return [String]
        attr_accessor :crypto_key_version_resource
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @crypto_key_version_resource = args[:crypto_key_version_resource] if args.key?(:crypto_key_version_resource)
        end
      end
      
      # Cloud KMS key and the certificate associated with the key.
      class CloudKmsKeyAndCert
        include Google::Apis::Core::Hashable
      
        # Reference to a private key hosted in developer-managed Google Cloud KMS.
        # Corresponds to the JSON property `cloudKmsKey`
        # @return [Google::Apis::AndroidpublisherV3::CloudKmsKey]
        attr_accessor :cloud_kms_key
      
        # Required. Certificate associated with the key. The bytes must contain the
        # certificate in PEM format.
        # Corresponds to the JSON property `pemCertificate`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :pem_certificate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_kms_key = args[:cloud_kms_key] if args.key?(:cloud_kms_key)
          @pem_certificate = args[:pem_certificate] if args.key?(:pem_certificate)
        end
      end
      
      # Coarse Geographic location details for where the consumption happened.
      class CoarseLocation
        include Google::Apis::Core::Hashable
      
        # Optional. Highest administrative subdivision which is used for postal
        # addresses of a country or region. For example, this can be a state, a province,
        # an oblast, or a prefecture. For Spain, this is the province and not the
        # autonomous community (for example, "Barcelona" and not "Catalonia"). Many
        # countries don't use an administrative area in postal addresses. For example,
        # in Switzerland, this should be left unpopulated.
        # Corresponds to the JSON property `administrativeArea`
        # @return [String]
        attr_accessor :administrative_area
      
        # Optional. Generally refers to the city or town portion of the address.
        # Examples: US city, IT comune, UK post town. In regions of the world where
        # localities are not well defined or do not fit into this structure well, leave `
        # locality` empty.
        # Corresponds to the JSON property `locality`
        # @return [String]
        attr_accessor :locality
      
        # Required. [CLDR region code](https://cldr.unicode.org/) of the country/region
        # of the address. This value is never inferred and you must ensure the value is
        # correct. Example: "CH" for Switzerland.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # Optional. Sublocality of the address. For example, this can be a neighborhood,
        # borough, or district. For most addresses, you can omit this.
        # Corresponds to the JSON property `sublocality`
        # @return [String]
        attr_accessor :sublocality
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @administrative_area = args[:administrative_area] if args.key?(:administrative_area)
          @locality = args[:locality] if args.key?(:locality)
          @region_code = args[:region_code] if args.key?(:region_code)
          @sublocality = args[:sublocality] if args.key?(:sublocality)
        end
      end
      
      # An entry of conversation between user and developer.
      class Comment
        include Google::Apis::Core::Hashable
      
        # Developer entry from conversation between user and developer.
        # Corresponds to the JSON property `developerComment`
        # @return [Google::Apis::AndroidpublisherV3::DeveloperComment]
        attr_accessor :developer_comment
      
        # User entry from conversation between user and developer.
        # Corresponds to the JSON property `userComment`
        # @return [Google::Apis::AndroidpublisherV3::UserComment]
        attr_accessor :user_comment
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @developer_comment = args[:developer_comment] if args.key?(:developer_comment)
          @user_comment = args[:user_comment] if args.key?(:user_comment)
        end
      end
      
      # Compatible screens as listed in the `compatible-screens` Manifest tag.
      class CompatibleScreen
        include Google::Apis::Core::Hashable
      
        # Screen density.
        # Corresponds to the JSON property `density`
        # @return [String]
        attr_accessor :density
      
        # The screen size.
        # Corresponds to the JSON property `screenSize`
        # @return [String]
        attr_accessor :screen_size
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @density = args[:density] if args.key?(:density)
          @screen_size = args[:screen_size] if args.key?(:screen_size)
        end
      end
      
      # List of events, each representing an instance where the user consumed or used
      # the purchased item or service.
      class ConsumptionUsageEvent
        include Google::Apis::Core::Hashable
      
        # Optional. Free form text that allows developers to provide more info on the
        # item consumed. Maximum length is 5000 characters.
        # Corresponds to the JSON property `consumptionItemDescription`
        # @return [String]
        attr_accessor :consumption_item_description
      
        # Optional. Time when the user consumed, used, downloaded, opened, or streamed
        # the content.
        # Corresponds to the JSON property `consumptionTime`
        # @return [String]
        attr_accessor :consumption_time
      
        # Optional. The IP address from which the consumption occurred.
        # Corresponds to the JSON property `ipAddress`
        # @return [String]
        attr_accessor :ip_address
      
        # Coarse Geographic location details for where the consumption happened.
        # Corresponds to the JSON property `location`
        # @return [Google::Apis::AndroidpublisherV3::CoarseLocation]
        attr_accessor :location
      
        # Optional. Obfuscated string that is uniquely associated with the purchaser's
        # user account in the app. https://developer.android.com/reference/com/android/
        # billingclient/api/BillingFlowParams.Builder#setObfuscatedAccountId(java.lang.
        # String)
        # Corresponds to the JSON property `obfuscatedAccountId`
        # @return [String]
        attr_accessor :obfuscated_account_id
      
        # Optional. Obfuscated string that is uniquely associated with the purchaser's
        # user profile in the app. https://developer.android.com/reference/com/android/
        # billingclient/api/BillingFlowParams.Builder#setObfuscatedProfileId(java.lang.
        # String)
        # Corresponds to the JSON property `obfuscatedProfileId`
        # @return [String]
        attr_accessor :obfuscated_profile_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @consumption_item_description = args[:consumption_item_description] if args.key?(:consumption_item_description)
          @consumption_time = args[:consumption_time] if args.key?(:consumption_time)
          @ip_address = args[:ip_address] if args.key?(:ip_address)
          @location = args[:location] if args.key?(:location)
          @obfuscated_account_id = args[:obfuscated_account_id] if args.key?(:obfuscated_account_id)
          @obfuscated_profile_id = args[:obfuscated_profile_id] if args.key?(:obfuscated_profile_id)
        end
      end
      
      # Request message for ConvertRegionPrices.
      class ConvertRegionPricesRequest
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :price
      
        # Optional. Product tax category code in context. Product tax category
        # determines the transaction tax rates applied to the product that will be
        # factored into the price calculation. If not set, tax rates for the default
        # product tax category will be used. Refer to the [Help Center article](https://
        # support.google.com/googleplay/android-developer/answer/16408159) for more
        # information.
        # Corresponds to the JSON property `productTaxCategoryCode`
        # @return [String]
        attr_accessor :product_tax_category_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @price = args[:price] if args.key?(:price)
          @product_tax_category_code = args[:product_tax_category_code] if args.key?(:product_tax_category_code)
        end
      end
      
      # Response message for ConvertRegionPrices.
      class ConvertRegionPricesResponse
        include Google::Apis::Core::Hashable
      
        # Converted other regions prices.
        # Corresponds to the JSON property `convertedOtherRegionsPrice`
        # @return [Google::Apis::AndroidpublisherV3::ConvertedOtherRegionsPrice]
        attr_accessor :converted_other_regions_price
      
        # Map from region code to converted region price.
        # Corresponds to the JSON property `convertedRegionPrices`
        # @return [Hash<String,Google::Apis::AndroidpublisherV3::ConvertedRegionPrice>]
        attr_accessor :converted_region_prices
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :region_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @converted_other_regions_price = args[:converted_other_regions_price] if args.key?(:converted_other_regions_price)
          @converted_region_prices = args[:converted_region_prices] if args.key?(:converted_region_prices)
          @region_version = args[:region_version] if args.key?(:region_version)
        end
      end
      
      # Converted other regions prices.
      class ConvertedOtherRegionsPrice
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `eurPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :eur_price
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `usdPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :usd_price
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eur_price = args[:eur_price] if args.key?(:eur_price)
          @usd_price = args[:usd_price] if args.key?(:usd_price)
        end
      end
      
      # A converted region price.
      class ConvertedRegionPrice
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :price
      
        # The region code of the region.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `taxAmount`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :tax_amount
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @price = args[:price] if args.key?(:price)
          @region_code = args[:region_code] if args.key?(:region_code)
          @tax_amount = args[:tax_amount] if args.key?(:tax_amount)
        end
      end
      
      # Country targeting specification.
      class CountryTargeting
        include Google::Apis::Core::Hashable
      
        # Countries to target, specified as two letter [CLDR codes](https://unicode.org/
        # cldr/charts/latest/supplemental/territory_containment_un_m_49.html).
        # Corresponds to the JSON property `countries`
        # @return [Array<String>]
        attr_accessor :countries
      
        # Include "rest of world" as well as explicitly targeted countries.
        # Corresponds to the JSON property `includeRestOfWorld`
        # @return [Boolean]
        attr_accessor :include_rest_of_world
        alias_method :include_rest_of_world?, :include_rest_of_world
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @countries = args[:countries] if args.key?(:countries)
          @include_rest_of_world = args[:include_rest_of_world] if args.key?(:include_rest_of_world)
        end
      end
      
      # Request to create a new app record for an app store hosted app.
      class CreateAppStoreHostedAppRequest
        include Google::Apis::Core::Hashable
      
        # Required. Package name of the app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @package_name = args[:package_name] if args.key?(:package_name)
        end
      end
      
      # Response for creating a new app record for an app store hosted app.
      class CreateAppStoreHostedAppResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request message for CreateDraftAppRecovery.
      class CreateDraftAppRecoveryRequest
        include Google::Apis::Core::Hashable
      
        # Object representation for Remote in-app update action type.
        # Corresponds to the JSON property `remoteInAppUpdate`
        # @return [Google::Apis::AndroidpublisherV3::RemoteInAppUpdate]
        attr_accessor :remote_in_app_update
      
        # Targeting details for a recovery action such as regions, android sdk levels,
        # app versions etc.
        # Corresponds to the JSON property `targeting`
        # @return [Google::Apis::AndroidpublisherV3::Targeting]
        attr_accessor :targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @remote_in_app_update = args[:remote_in_app_update] if args.key?(:remote_in_app_update)
          @targeting = args[:targeting] if args.key?(:targeting)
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
      
      # Request message for DeactivateBasePlan.
      class DeactivateBasePlanRequest
        include Google::Apis::Core::Hashable
      
        # Required. The unique base plan ID of the base plan to deactivate.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The parent app (package name) of the base plan to deactivate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent subscription (ID) of the base plan to deactivate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Request to deactivate targeting for a specific offer.
      class DeactivateOfferTargetingRequest
        include Google::Apis::Core::Hashable
      
        # Required. The specific discounted offer ID to target for base item. Required.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
        end
      end
      
      # Response for DeactivateOfferTargeting.
      class DeactivateOfferTargetingResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request message for DeactivateOneTimeProductOffer.
      class DeactivateOneTimeProductOfferRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this update. Defaults
        # to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The offer ID of the offer to deactivate.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to deactivate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the offer to deactivate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The parent purchase option (ID) of the offer to deactivate.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Request message for UpdatePurchaseOptionState.
      class DeactivatePurchaseOptionRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The parent app (package name) of the purchase option to deactivate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the purchase option to
        # deactivate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The purchase option ID of the purchase option to deactivate.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Request message for DeactivateSubscriptionOffer.
      class DeactivateSubscriptionOfferRequest
        include Google::Apis::Core::Hashable
      
        # Required. The parent base plan (ID) of the offer to deactivate.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The unique offer ID of the offer to deactivate.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to deactivate.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent subscription (ID) of the offer to deactivate.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Request for the v2 purchases.subscriptions.defer API.
      class DeferSubscriptionPurchaseRequest
        include Google::Apis::Core::Hashable
      
        # Deferral context of the purchases.subscriptionsv2.defer API.
        # Corresponds to the JSON property `deferralContext`
        # @return [Google::Apis::AndroidpublisherV3::DeferralContext]
        attr_accessor :deferral_context
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deferral_context = args[:deferral_context] if args.key?(:deferral_context)
        end
      end
      
      # Response for the v2 purchases.subscriptions.defer API.
      class DeferSubscriptionPurchaseResponse
        include Google::Apis::Core::Hashable
      
        # The new expiry time for each subscription items.
        # Corresponds to the JSON property `itemExpiryTimeDetails`
        # @return [Array<Google::Apis::AndroidpublisherV3::ItemExpiryTimeDetails>]
        attr_accessor :item_expiry_time_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @item_expiry_time_details = args[:item_expiry_time_details] if args.key?(:item_expiry_time_details)
        end
      end
      
      # Deferral context of the purchases.subscriptionsv2.defer API.
      class DeferralContext
        include Google::Apis::Core::Hashable
      
        # Required. The duration by which all subscription items should be deferred.
        # Corresponds to the JSON property `deferDuration`
        # @return [String]
        attr_accessor :defer_duration
      
        # Required. The API will fail if the etag does not match the latest etag for
        # this subscription. The etag is retrieved from purchases.subscriptionsv2.get:
        # https://developers.google.com/android-publisher/api-ref/rest/v3/purchases.
        # subscriptionsv2/get
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # If set to "true", the request is a dry run to validate the effect of Defer,
        # the subscription would not be impacted.
        # Corresponds to the JSON property `validateOnly`
        # @return [Boolean]
        attr_accessor :validate_only
        alias_method :validate_only?, :validate_only
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @defer_duration = args[:defer_duration] if args.key?(:defer_duration)
          @etag = args[:etag] if args.key?(:etag)
          @validate_only = args[:validate_only] if args.key?(:validate_only)
        end
      end
      
      # Information related to deferred item replacement.
      class DeferredItemRemoval
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Information related to deferred item replacement.
      class DeferredItemReplacement
        include Google::Apis::Core::Hashable
      
        # The product_id going to replace the existing product_id.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Used to indicate that the plan transition is definite.
      class DefiniteTransition
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request message for deleting an one-time product offer.
      class DeleteOneTimeProductOfferRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The unique offer ID of the offer to delete.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to delete.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the offer to delete.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The parent purchase option (ID) of the offer to delete.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Request message for deleting a one-time product.
      class DeleteOneTimeProductRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The parent app (package name) of the one-time product to delete.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The one-time product ID of the one-time product to delete.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Request message for deleting a purchase option.
      class DeletePurchaseOptionRequest
        include Google::Apis::Core::Hashable
      
        # Optional. This field has no effect for purchase options with no offers under
        # them. For purchase options with associated offers: * If `force` is set to
        # false (default), an error will be returned. * If `force` is set to true, any
        # associated offers under the purchase option will be deleted.
        # Corresponds to the JSON property `force`
        # @return [Boolean]
        attr_accessor :force
        alias_method :force?, :force
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. The parent app (package name) of the purchase option to delete.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the purchase option to delete.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The purchase option ID of the purchase option to delete.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @force = args[:force] if args.key?(:force)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Represents a deobfuscation file.
      class DeobfuscationFile
        include Google::Apis::Core::Hashable
      
        # The type of the deobfuscation file.
        # Corresponds to the JSON property `symbolType`
        # @return [String]
        attr_accessor :symbol_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @symbol_type = args[:symbol_type] if args.key?(:symbol_type)
        end
      end
      
      # Responses for the upload.
      class DeobfuscationFilesUploadResponse
        include Google::Apis::Core::Hashable
      
        # Represents a deobfuscation file.
        # Corresponds to the JSON property `deobfuscationFile`
        # @return [Google::Apis::AndroidpublisherV3::DeobfuscationFile]
        attr_accessor :deobfuscation_file
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deobfuscation_file = args[:deobfuscation_file] if args.key?(:deobfuscation_file)
        end
      end
      
      # Request message for DeployAppRecovery.
      class DeployAppRecoveryRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response message for DeployAppRecovery.
      class DeployAppRecoveryResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Developer entry from conversation between user and developer.
      class DeveloperComment
        include Google::Apis::Core::Hashable
      
        # A Timestamp represents a point in time independent of any time zone or local
        # calendar, encoded as a count of seconds and fractions of seconds at nanosecond
        # resolution. The count is relative to an epoch at UTC midnight on January 1,
        # 1970.
        # Corresponds to the JSON property `lastModified`
        # @return [Google::Apis::AndroidpublisherV3::Timestamp]
        attr_accessor :last_modified
      
        # The content of the comment, i.e. reply body.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @last_modified = args[:last_modified] if args.key?(:last_modified)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # The developer details of a Google Play app.
      class DeveloperDetails
        include Google::Apis::Core::Hashable
      
        # The physical address of the developer.
        # Corresponds to the JSON property `address`
        # @return [String]
        attr_accessor :address
      
        # The contact email of the developer.
        # Corresponds to the JSON property `contactEmail`
        # @return [String]
        attr_accessor :contact_email
      
        # The developer name of the app.
        # Corresponds to the JSON property `developerName`
        # @return [String]
        attr_accessor :developer_name
      
        # The phone number of the developer.
        # Corresponds to the JSON property `phoneNumber`
        # @return [String]
        attr_accessor :phone_number
      
        # The website of the developer.
        # Corresponds to the JSON property `website`
        # @return [String]
        attr_accessor :website
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @address = args[:address] if args.key?(:address)
          @contact_email = args[:contact_email] if args.key?(:contact_email)
          @developer_name = args[:developer_name] if args.key?(:developer_name)
          @phone_number = args[:phone_number] if args.key?(:phone_number)
          @website = args[:website] if args.key?(:website)
        end
      end
      
      # Information specific to cancellations initiated by developers.
      class DeveloperInitiatedCancellation
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Information about a developer-targeted offer for a subscription line item.
      class DeveloperTargetedOffer
        include Google::Apis::Core::Hashable
      
        # Optional. Time at which the offer targeting was activated.
        # Corresponds to the JSON property `activateTime`
        # @return [String]
        attr_accessor :activate_time
      
        # Optional. The developer-created offer ID targeted for the subscription.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activate_time = args[:activate_time] if args.key?(:activate_time)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
        end
      end
      
      # Defines a set of device compatibility requirements for the app. A device must
      # satisfy all of the requirements in a set to be considered compatible with the
      # app.
      class DeviceCompatibilityRequirements
        include Google::Apis::Core::Hashable
      
        # Compatible screens as listed in the `compatible-screens` Manifest tag.
        # Corresponds to the JSON property `compatibleScreens`
        # @return [Array<Google::Apis::AndroidpublisherV3::CompatibleScreen>]
        attr_accessor :compatible_screens
      
        # Required version of OpenGL ES.
        # Corresponds to the JSON property `glEsVersion`
        # @return [Fixnum]
        attr_accessor :gl_es_version
      
        # Specifies if the app requires a screen.
        # Corresponds to the JSON property `isScreenRequired`
        # @return [Boolean]
        attr_accessor :is_screen_required
        alias_method :is_screen_required?, :is_screen_required
      
        # List of required ABIs (Application Binary Interface), e.g. `armeabi` or `x86`.
        # Corresponds to the JSON property `nativePlatforms`
        # @return [Array<String>]
        attr_accessor :native_platforms
      
        # List of required libraries as declared in the `uses-library` manifest tag.
        # Corresponds to the JSON property `requiredSoftwareLibraries`
        # @return [Array<String>]
        attr_accessor :required_software_libraries
      
        # The system features that the app requires. A device must have all of the
        # system features to be considered compatible with the app.
        # Corresponds to the JSON property `requiredSystemFeatures`
        # @return [Array<String>]
        attr_accessor :required_system_features
      
        # Specifies the minimum smallest width required of the screen.
        # Corresponds to the JSON property `requiresSmallestWidthDp`
        # @return [Fixnum]
        attr_accessor :requires_smallest_width_dp
      
        # Defines a range of SDK versions. A device is considered compatible uf its\ SDK
        # version falls within the min_sdk_version and max_sdk_version range.
        # Corresponds to the JSON property `sdkVersion`
        # @return [Google::Apis::AndroidpublisherV3::CatalogSdkVersion]
        attr_accessor :sdk_version
      
        # Supported gl textures as specified by the `supported-gl-texture` Manifest tag.
        # Corresponds to the JSON property `supportedGlTextures`
        # @return [Array<String>]
        attr_accessor :supported_gl_textures
      
        # Compatible screens as listed in the `supports-screens` Manifest tag.
        # Corresponds to the JSON property `supportedScreens`
        # @return [Array<String>]
        attr_accessor :supported_screens
      
        # Value of `android:use32BitAbi` flag retrieved from the Manifest.
        # Corresponds to the JSON property `use32BitAbi`
        # @return [String]
        attr_accessor :use32_bit_abi
      
        # Lists all configurations marked as required by use of the `uses-configuration`
        # manifest tag. Each instance of this proto represents a single `uses-
        # configuration` entry. See http://developer.android.com/guide/topics/manifest/
        # uses-configuration-element.html
        # Corresponds to the JSON property `usesConfigurations`
        # @return [Array<Google::Apis::AndroidpublisherV3::UsesConfiguration>]
        attr_accessor :uses_configurations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @compatible_screens = args[:compatible_screens] if args.key?(:compatible_screens)
          @gl_es_version = args[:gl_es_version] if args.key?(:gl_es_version)
          @is_screen_required = args[:is_screen_required] if args.key?(:is_screen_required)
          @native_platforms = args[:native_platforms] if args.key?(:native_platforms)
          @required_software_libraries = args[:required_software_libraries] if args.key?(:required_software_libraries)
          @required_system_features = args[:required_system_features] if args.key?(:required_system_features)
          @requires_smallest_width_dp = args[:requires_smallest_width_dp] if args.key?(:requires_smallest_width_dp)
          @sdk_version = args[:sdk_version] if args.key?(:sdk_version)
          @supported_gl_textures = args[:supported_gl_textures] if args.key?(:supported_gl_textures)
          @supported_screens = args[:supported_screens] if args.key?(:supported_screens)
          @use32_bit_abi = args[:use32_bit_abi] if args.key?(:use32_bit_abi)
          @uses_configurations = args[:uses_configurations] if args.key?(:uses_configurations)
        end
      end
      
      # Represents a device feature.
      class DeviceFeature
        include Google::Apis::Core::Hashable
      
        # Name of the feature.
        # Corresponds to the JSON property `featureName`
        # @return [String]
        attr_accessor :feature_name
      
        # The feature version specified by android:glEsVersion or android:version in in
        # the AndroidManifest.
        # Corresponds to the JSON property `featureVersion`
        # @return [Fixnum]
        attr_accessor :feature_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_name = args[:feature_name] if args.key?(:feature_name)
          @feature_version = args[:feature_version] if args.key?(:feature_version)
        end
      end
      
      # Targeting for a device feature.
      class DeviceFeatureTargeting
        include Google::Apis::Core::Hashable
      
        # Represents a device feature.
        # Corresponds to the JSON property `requiredFeature`
        # @return [Google::Apis::AndroidpublisherV3::DeviceFeature]
        attr_accessor :required_feature
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @required_feature = args[:required_feature] if args.key?(:required_feature)
        end
      end
      
      # A group of devices. A group is defined by a set of device selectors. A device
      # belongs to the group if it matches any selector (logical OR).
      class DeviceGroup
        include Google::Apis::Core::Hashable
      
        # Device selectors for this group. A device matching any of the selectors is
        # included in this group.
        # Corresponds to the JSON property `deviceSelectors`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceSelector>]
        attr_accessor :device_selectors
      
        # The name of the group.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_selectors = args[:device_selectors] if args.key?(:device_selectors)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Identifier of a device.
      class DeviceId
        include Google::Apis::Core::Hashable
      
        # Value of Build.BRAND.
        # Corresponds to the JSON property `buildBrand`
        # @return [String]
        attr_accessor :build_brand
      
        # Value of Build.DEVICE.
        # Corresponds to the JSON property `buildDevice`
        # @return [String]
        attr_accessor :build_device
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @build_brand = args[:build_brand] if args.key?(:build_brand)
          @build_device = args[:build_device] if args.key?(:build_device)
        end
      end
      
      # Defines a device identifier for a device.
      class DeviceIdentifier
        include Google::Apis::Core::Hashable
      
        # The brand of the device.
        # Corresponds to the JSON property `deviceBrand`
        # @return [String]
        attr_accessor :device_brand
      
        # The model of the device.
        # Corresponds to the JSON property `deviceModel`
        # @return [String]
        attr_accessor :device_model
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_brand = args[:device_brand] if args.key?(:device_brand)
          @device_model = args[:device_model] if args.key?(:device_model)
        end
      end
      
      # Characteristics of the user's device.
      class DeviceMetadata
        include Google::Apis::Core::Hashable
      
        # Device CPU make, e.g. "Qualcomm"
        # Corresponds to the JSON property `cpuMake`
        # @return [String]
        attr_accessor :cpu_make
      
        # Device CPU model, e.g. "MSM8974"
        # Corresponds to the JSON property `cpuModel`
        # @return [String]
        attr_accessor :cpu_model
      
        # Device class (e.g. tablet)
        # Corresponds to the JSON property `deviceClass`
        # @return [String]
        attr_accessor :device_class
      
        # OpenGL version
        # Corresponds to the JSON property `glEsVersion`
        # @return [Fixnum]
        attr_accessor :gl_es_version
      
        # Device manufacturer (e.g. Motorola)
        # Corresponds to the JSON property `manufacturer`
        # @return [String]
        attr_accessor :manufacturer
      
        # Comma separated list of native platforms (e.g. "arm", "arm7")
        # Corresponds to the JSON property `nativePlatform`
        # @return [String]
        attr_accessor :native_platform
      
        # Device model name (e.g. Droid)
        # Corresponds to the JSON property `productName`
        # @return [String]
        attr_accessor :product_name
      
        # Device RAM in Megabytes, e.g. "2048"
        # Corresponds to the JSON property `ramMb`
        # @return [Fixnum]
        attr_accessor :ram_mb
      
        # Screen density in DPI
        # Corresponds to the JSON property `screenDensityDpi`
        # @return [Fixnum]
        attr_accessor :screen_density_dpi
      
        # Screen height in pixels
        # Corresponds to the JSON property `screenHeightPx`
        # @return [Fixnum]
        attr_accessor :screen_height_px
      
        # Screen width in pixels
        # Corresponds to the JSON property `screenWidthPx`
        # @return [Fixnum]
        attr_accessor :screen_width_px
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cpu_make = args[:cpu_make] if args.key?(:cpu_make)
          @cpu_model = args[:cpu_model] if args.key?(:cpu_model)
          @device_class = args[:device_class] if args.key?(:device_class)
          @gl_es_version = args[:gl_es_version] if args.key?(:gl_es_version)
          @manufacturer = args[:manufacturer] if args.key?(:manufacturer)
          @native_platform = args[:native_platform] if args.key?(:native_platform)
          @product_name = args[:product_name] if args.key?(:product_name)
          @ram_mb = args[:ram_mb] if args.key?(:ram_mb)
          @screen_density_dpi = args[:screen_density_dpi] if args.key?(:screen_density_dpi)
          @screen_height_px = args[:screen_height_px] if args.key?(:screen_height_px)
          @screen_width_px = args[:screen_width_px] if args.key?(:screen_width_px)
        end
      end
      
      # Conditions about a device's RAM capabilities.
      class DeviceRam
        include Google::Apis::Core::Hashable
      
        # Maximum RAM in bytes (bound excluded).
        # Corresponds to the JSON property `maxBytes`
        # @return [Fixnum]
        attr_accessor :max_bytes
      
        # Minimum RAM in bytes (bound included).
        # Corresponds to the JSON property `minBytes`
        # @return [Fixnum]
        attr_accessor :min_bytes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_bytes = args[:max_bytes] if args.key?(:max_bytes)
          @min_bytes = args[:min_bytes] if args.key?(:min_bytes)
        end
      end
      
      # Selector for a device group. A selector consists of a set of conditions on the
      # device that should all match (logical AND) to determine a device group
      # eligibility. For instance, if a selector specifies RAM conditions, device
      # model inclusion and device model exclusion, a device is considered to match if:
      # device matches RAM conditions AND device matches one of the included device
      # models AND device doesn't match excluded device models
      class DeviceSelector
        include Google::Apis::Core::Hashable
      
        # Conditions about a device's RAM capabilities.
        # Corresponds to the JSON property `deviceRam`
        # @return [Google::Apis::AndroidpublisherV3::DeviceRam]
        attr_accessor :device_ram
      
        # Device models excluded by this selector, even if they match all other
        # conditions.
        # Corresponds to the JSON property `excludedDeviceIds`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceId>]
        attr_accessor :excluded_device_ids
      
        # A device that has any of these system features is excluded by this selector,
        # even if it matches all other conditions.
        # Corresponds to the JSON property `forbiddenSystemFeatures`
        # @return [Array<Google::Apis::AndroidpublisherV3::SystemFeature>]
        attr_accessor :forbidden_system_features
      
        # Device models included by this selector.
        # Corresponds to the JSON property `includedDeviceIds`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceId>]
        attr_accessor :included_device_ids
      
        # A device needs to have all these system features to be included by the
        # selector.
        # Corresponds to the JSON property `requiredSystemFeatures`
        # @return [Array<Google::Apis::AndroidpublisherV3::SystemFeature>]
        attr_accessor :required_system_features
      
        # Optional. The SoCs included by this selector. Only works for Android S+
        # devices.
        # Corresponds to the JSON property `systemOnChips`
        # @return [Array<Google::Apis::AndroidpublisherV3::SystemOnChip>]
        attr_accessor :system_on_chips
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_ram = args[:device_ram] if args.key?(:device_ram)
          @excluded_device_ids = args[:excluded_device_ids] if args.key?(:excluded_device_ids)
          @forbidden_system_features = args[:forbidden_system_features] if args.key?(:forbidden_system_features)
          @included_device_ids = args[:included_device_ids] if args.key?(:included_device_ids)
          @required_system_features = args[:required_system_features] if args.key?(:required_system_features)
          @system_on_chips = args[:system_on_chips] if args.key?(:system_on_chips)
        end
      end
      
      # The device spec used to generate a system APK.
      class DeviceSpec
        include Google::Apis::Core::Hashable
      
        # Screen dpi.
        # Corresponds to the JSON property `screenDensity`
        # @return [Fixnum]
        attr_accessor :screen_density
      
        # Supported ABI architectures in the order of preference. The values should be
        # the string as reported by the platform, e.g. "armeabi-v7a", "x86_64".
        # Corresponds to the JSON property `supportedAbis`
        # @return [Array<String>]
        attr_accessor :supported_abis
      
        # All installed locales represented as BCP-47 strings, e.g. "en-US".
        # Corresponds to the JSON property `supportedLocales`
        # @return [Array<String>]
        attr_accessor :supported_locales
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @screen_density = args[:screen_density] if args.key?(:screen_density)
          @supported_abis = args[:supported_abis] if args.key?(:supported_abis)
          @supported_locales = args[:supported_locales] if args.key?(:supported_locales)
        end
      end
      
      # A single device tier. Devices matching any of the device groups in
      # device_group_names are considered to match the tier.
      class DeviceTier
        include Google::Apis::Core::Hashable
      
        # Groups of devices included in this tier. These groups must be defined
        # explicitly under device_groups in this configuration.
        # Corresponds to the JSON property `deviceGroupNames`
        # @return [Array<String>]
        attr_accessor :device_group_names
      
        # The priority level of the tier. Tiers are evaluated in descending order of
        # level: the highest level tier has the highest priority. The highest tier
        # matching a given device is selected for that device. You should use a
        # contiguous range of levels for your tiers in a tier set; tier levels in a tier
        # set must be unique. For instance, if your tier set has 4 tiers (including the
        # global fallback), you should define tiers 1, 2 and 3 in this configuration.
        # Note: tier 0 is implicitly defined as a global fallback and selected for
        # devices that don't match any of the tiers explicitly defined here. You mustn't
        # define level 0 explicitly in this configuration.
        # Corresponds to the JSON property `level`
        # @return [Fixnum]
        attr_accessor :level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_group_names = args[:device_group_names] if args.key?(:device_group_names)
          @level = args[:level] if args.key?(:level)
        end
      end
      
      # Configuration describing device targeting criteria for the content of an app.
      class DeviceTierConfig
        include Google::Apis::Core::Hashable
      
        # Definition of device groups for the app.
        # Corresponds to the JSON property `deviceGroups`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceGroup>]
        attr_accessor :device_groups
      
        # Output only. The device tier config ID.
        # Corresponds to the JSON property `deviceTierConfigId`
        # @return [Fixnum]
        attr_accessor :device_tier_config_id
      
        # A set of device tiers. A tier set determines what variation of app content
        # gets served to a specific device, for device-targeted content. You should
        # assign a priority level to each tier, which determines the ordering by which
        # they are evaluated by Play. See the documentation of DeviceTier.level for more
        # details.
        # Corresponds to the JSON property `deviceTierSet`
        # @return [Google::Apis::AndroidpublisherV3::DeviceTierSet]
        attr_accessor :device_tier_set
      
        # Definition of user country sets for the app.
        # Corresponds to the JSON property `userCountrySets`
        # @return [Array<Google::Apis::AndroidpublisherV3::UserCountrySet>]
        attr_accessor :user_country_sets
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_groups = args[:device_groups] if args.key?(:device_groups)
          @device_tier_config_id = args[:device_tier_config_id] if args.key?(:device_tier_config_id)
          @device_tier_set = args[:device_tier_set] if args.key?(:device_tier_set)
          @user_country_sets = args[:user_country_sets] if args.key?(:user_country_sets)
        end
      end
      
      # A set of device tiers. A tier set determines what variation of app content
      # gets served to a specific device, for device-targeted content. You should
      # assign a priority level to each tier, which determines the ordering by which
      # they are evaluated by Play. See the documentation of DeviceTier.level for more
      # details.
      class DeviceTierSet
        include Google::Apis::Core::Hashable
      
        # Device tiers belonging to the set.
        # Corresponds to the JSON property `deviceTiers`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceTier>]
        attr_accessor :device_tiers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_tiers = args[:device_tiers] if args.key?(:device_tiers)
        end
      end
      
      # Request to enroll an app into Play App Signing using a self-hosted Cloud KMS
      # key.
      class EnrollAppRequest
        include Google::Apis::Core::Hashable
      
        # Enroll an existing app into Play signing.
        # Corresponds to the JSON property `enrollExistingApp`
        # @return [Google::Apis::AndroidpublisherV3::EnrollExistingApp]
        attr_accessor :enroll_existing_app
      
        # Enroll a new app into Play signing.
        # Corresponds to the JSON property `enrollNewApp`
        # @return [Google::Apis::AndroidpublisherV3::EnrollNewApp]
        attr_accessor :enroll_new_app
      
        # The certificate associated with the upload key, in PEM format.
        # Corresponds to the JSON property `pemUploadCertificate`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :pem_upload_certificate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enroll_existing_app = args[:enroll_existing_app] if args.key?(:enroll_existing_app)
          @enroll_new_app = args[:enroll_new_app] if args.key?(:enroll_new_app)
          @pem_upload_certificate = args[:pem_upload_certificate] if args.key?(:pem_upload_certificate)
        end
      end
      
      # Response to enroll an app into Play signing.
      class EnrollAppResponse
        include Google::Apis::Core::Hashable
      
        # Hash digests of a certificate.
        # Corresponds to the JSON property `signingCertificate`
        # @return [Google::Apis::AndroidpublisherV3::CertificateHashes]
        attr_accessor :signing_certificate
      
        # Hash digests of a certificate.
        # Corresponds to the JSON property `uploadCertificate`
        # @return [Google::Apis::AndroidpublisherV3::CertificateHashes]
        attr_accessor :upload_certificate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @signing_certificate = args[:signing_certificate] if args.key?(:signing_certificate)
          @upload_certificate = args[:upload_certificate] if args.key?(:upload_certificate)
        end
      end
      
      # Enroll an existing app into Play signing.
      class EnrollExistingApp
        include Google::Apis::Core::Hashable
      
        # Reference to a private key hosted in developer-managed Google Cloud KMS.
        # Corresponds to the JSON property `cloudKmsKey`
        # @return [Google::Apis::AndroidpublisherV3::CloudKmsKey]
        attr_accessor :cloud_kms_key
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_kms_key = args[:cloud_kms_key] if args.key?(:cloud_kms_key)
        end
      end
      
      # Enroll a new app into Play signing.
      class EnrollNewApp
        include Google::Apis::Core::Hashable
      
        # Cloud KMS key and the certificate associated with the key.
        # Corresponds to the JSON property `cloudKmsKeyAndCert`
        # @return [Google::Apis::AndroidpublisherV3::CloudKmsKeyAndCert]
        attr_accessor :cloud_kms_key_and_cert
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_kms_key_and_cert = args[:cloud_kms_key_and_cert] if args.key?(:cloud_kms_key_and_cert)
        end
      end
      
      # An expansion file. The resource for ExpansionFilesService.
      class ExpansionFile
        include Google::Apis::Core::Hashable
      
        # If set, this field indicates that this APK has an expansion file uploaded to
        # it: this APK does not reference another APK's expansion file. The field's
        # value is the size of the uploaded expansion file in bytes.
        # Corresponds to the JSON property `fileSize`
        # @return [Fixnum]
        attr_accessor :file_size
      
        # If set, this APK's expansion file references another APK's expansion file. The
        # file_size field will not be set.
        # Corresponds to the JSON property `referencesVersion`
        # @return [Fixnum]
        attr_accessor :references_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_size = args[:file_size] if args.key?(:file_size)
          @references_version = args[:references_version] if args.key?(:references_version)
        end
      end
      
      # Response for uploading an expansion file.
      class ExpansionFilesUploadResponse
        include Google::Apis::Core::Hashable
      
        # An expansion file. The resource for ExpansionFilesService.
        # Corresponds to the JSON property `expansionFile`
        # @return [Google::Apis::AndroidpublisherV3::ExpansionFile]
        attr_accessor :expansion_file
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expansion_file = args[:expansion_file] if args.key?(:expansion_file)
        end
      end
      
      # User account identifier in the third-party service.
      class ExternalAccountIdentifiers
        include Google::Apis::Core::Hashable
      
        # User account identifier in the third-party service. Only present if account
        # linking happened as part of the subscription purchase flow.
        # Corresponds to the JSON property `externalAccountId`
        # @return [String]
        attr_accessor :external_account_id
      
        # An obfuscated version of the id that is uniquely associated with the user's
        # account in your app. Present for the following purchases: * If account linking
        # happened as part of the subscription purchase flow. * It was specified using
        # https://developer.android.com/reference/com/android/billingclient/api/
        # BillingFlowParams.Builder#setobfuscatedaccountid when the purchase was made.
        # Corresponds to the JSON property `obfuscatedExternalAccountId`
        # @return [String]
        attr_accessor :obfuscated_external_account_id
      
        # An obfuscated version of the id that is uniquely associated with the user's
        # profile in your app. Only present if specified using https://developer.android.
        # com/reference/com/android/billingclient/api/BillingFlowParams.Builder#
        # setobfuscatedprofileid when the purchase was made.
        # Corresponds to the JSON property `obfuscatedExternalProfileId`
        # @return [String]
        attr_accessor :obfuscated_external_profile_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @external_account_id = args[:external_account_id] if args.key?(:external_account_id)
          @obfuscated_external_account_id = args[:obfuscated_external_account_id] if args.key?(:obfuscated_external_account_id)
          @obfuscated_external_profile_id = args[:obfuscated_external_profile_id] if args.key?(:obfuscated_external_profile_id)
        end
      end
      
      # User account identifier in your app.
      class ExternalAccountIds
        include Google::Apis::Core::Hashable
      
        # Optional. Specifies an optional obfuscated string that is uniquely associated
        # with the purchaser's user account in your app. If you pass this value, Google
        # Play can use it to detect irregular activity. Do not use this field to store
        # any Personally Identifiable Information (PII) such as emails in cleartext.
        # Attempting to store PII in this field will result in purchases being blocked.
        # Google Play recommends that you use either encryption or a one-way hash to
        # generate an obfuscated identifier to send to Google Play. This identifier is
        # limited to 64 characters. This field can only be set for resubscription
        # purchases. See https://developer.android.com/reference/com/android/
        # billingclient/api/BillingFlowParams.Builder#setobfuscatedaccountid to set this
        # field for purchases made using the standard in-app billing flow.
        # Corresponds to the JSON property `obfuscatedAccountId`
        # @return [String]
        attr_accessor :obfuscated_account_id
      
        # Optional. Specifies an optional obfuscated string that is uniquely associated
        # with the purchaser's user profile in your app. If you pass this value, Google
        # Play can use it to detect irregular activity. Do not use this field to store
        # any Personally Identifiable Information (PII) such as emails in cleartext.
        # Attempting to store PII in this field will result in purchases being blocked.
        # Google Play recommends that you use either encryption or a one-way hash to
        # generate an obfuscated identifier to send to Google Play. This identifier is
        # limited to 64 characters. This field can only be set for resubscription
        # purchases. See https://developer.android.com/reference/com/android/
        # billingclient/api/BillingFlowParams.Builder#setobfuscatedprofileid to set this
        # field for purchases made using the standard in-app billing flow.
        # Corresponds to the JSON property `obfuscatedProfileId`
        # @return [String]
        attr_accessor :obfuscated_profile_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @obfuscated_account_id = args[:obfuscated_account_id] if args.key?(:obfuscated_account_id)
          @obfuscated_profile_id = args[:obfuscated_profile_id] if args.key?(:obfuscated_profile_id)
        end
      end
      
      # Reporting details unique to the external content link program.
      class ExternalContentLinkDetails
        include Google::Apis::Core::Hashable
      
        # Optional. The category of the downlaoded app. This must match the category
        # provided in Play Console during the external app verification process. Only
        # required for app installs.
        # Corresponds to the JSON property `externalAppCategory`
        # @return [String]
        attr_accessor :external_app_category
      
        # Optional. The package name of the app downloaded through this transaction.
        # Only required for app installs.
        # Corresponds to the JSON property `installedAppPackage`
        # @return [String]
        attr_accessor :installed_app_package
      
        # Required. The type content being reported by this transaction.
        # Corresponds to the JSON property `linkType`
        # @return [String]
        attr_accessor :link_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @external_app_category = args[:external_app_category] if args.key?(:external_app_category)
          @installed_app_package = args[:installed_app_package] if args.key?(:installed_app_package)
          @link_type = args[:link_type] if args.key?(:link_type)
        end
      end
      
      # Reporting details unique to the external offers program.
      class ExternalOfferDetails
        include Google::Apis::Core::Hashable
      
        # Optional. The external transaction id associated with the app download event
        # through an external link. Required when reporting transactions made in
        # externally installed apps.
        # Corresponds to the JSON property `appDownloadEventExternalTransactionId`
        # @return [String]
        attr_accessor :app_download_event_external_transaction_id
      
        # Optional. The category of the downloaded app though this transaction. This
        # must match the category provided in Play Console during the external app
        # verification process. Only required for app downloads.
        # Corresponds to the JSON property `installedAppCategory`
        # @return [String]
        attr_accessor :installed_app_category
      
        # Optional. The package name of the app downloaded through this transaction.
        # Required when link_type is LINK_TO_APP_DOWNLOAD.
        # Corresponds to the JSON property `installedAppPackage`
        # @return [String]
        attr_accessor :installed_app_package
      
        # Optional. The type of content being reported by this transaction. Required
        # when reporting app downloads or purchased digital content offers made in app
        # installed through Google Play.
        # Corresponds to the JSON property `linkType`
        # @return [String]
        attr_accessor :link_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_download_event_external_transaction_id = args[:app_download_event_external_transaction_id] if args.key?(:app_download_event_external_transaction_id)
          @installed_app_category = args[:installed_app_category] if args.key?(:installed_app_category)
          @installed_app_package = args[:installed_app_package] if args.key?(:installed_app_package)
          @link_type = args[:link_type] if args.key?(:link_type)
        end
      end
      
      # Details of an external subscription.
      class ExternalSubscription
        include Google::Apis::Core::Hashable
      
        # Required. The type of the external subscription.
        # Corresponds to the JSON property `subscriptionType`
        # @return [String]
        attr_accessor :subscription_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subscription_type = args[:subscription_type] if args.key?(:subscription_type)
        end
      end
      
      # The details of an external transaction.
      class ExternalTransaction
        include Google::Apis::Core::Hashable
      
        # Output only. The time when this transaction was created. This is the time when
        # Google was notified of the transaction.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Definition of a price, i.e. currency and units.
        # Corresponds to the JSON property `currentPreTaxAmount`
        # @return [Google::Apis::AndroidpublisherV3::Price]
        attr_accessor :current_pre_tax_amount
      
        # Definition of a price, i.e. currency and units.
        # Corresponds to the JSON property `currentTaxAmount`
        # @return [Google::Apis::AndroidpublisherV3::Price]
        attr_accessor :current_tax_amount
      
        # Reporting details unique to the external content link program.
        # Corresponds to the JSON property `externalContentLinkDetails`
        # @return [Google::Apis::AndroidpublisherV3::ExternalContentLinkDetails]
        attr_accessor :external_content_link_details
      
        # Reporting details unique to the external offers program.
        # Corresponds to the JSON property `externalOfferDetails`
        # @return [Google::Apis::AndroidpublisherV3::ExternalOfferDetails]
        attr_accessor :external_offer_details
      
        # Output only. The id of this transaction. All transaction ids under the same
        # package name must be unique. Set when creating the external transaction.
        # Corresponds to the JSON property `externalTransactionId`
        # @return [String]
        attr_accessor :external_transaction_id
      
        # Represents a one-time transaction.
        # Corresponds to the JSON property `oneTimeTransaction`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeExternalTransaction]
        attr_accessor :one_time_transaction
      
        # Definition of a price, i.e. currency and units.
        # Corresponds to the JSON property `originalPreTaxAmount`
        # @return [Google::Apis::AndroidpublisherV3::Price]
        attr_accessor :original_pre_tax_amount
      
        # Definition of a price, i.e. currency and units.
        # Corresponds to the JSON property `originalTaxAmount`
        # @return [Google::Apis::AndroidpublisherV3::Price]
        attr_accessor :original_tax_amount
      
        # Output only. The resource name of the external transaction. The package name
        # of the application the inapp products were sold (for example, 'com.some.app').
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Represents a transaction that is part of a recurring series of payments. This
        # can be a subscription or a one-time product with multiple payments (such as
        # preorder).
        # Corresponds to the JSON property `recurringTransaction`
        # @return [Google::Apis::AndroidpublisherV3::RecurringExternalTransaction]
        attr_accessor :recurring_transaction
      
        # Represents a transaction performed using a test account. These transactions
        # will not be charged by Google.
        # Corresponds to the JSON property `testPurchase`
        # @return [Google::Apis::AndroidpublisherV3::ExternalTransactionTestPurchase]
        attr_accessor :test_purchase
      
        # Optional. The transaction program code, used to help determine service fee for
        # eligible apps participating in partner programs. Developers participating in
        # the Play Media Experience Program (https://play.google.com/console/about/
        # programs/mediaprogram/) must provide the program code when reporting
        # alternative billing transactions. If you are an eligible developer, please
        # contact your BDM for more information on how to set this field. Note: this
        # field can not be used for external offers transactions.
        # Corresponds to the JSON property `transactionProgramCode`
        # @return [Fixnum]
        attr_accessor :transaction_program_code
      
        # Output only. The current state of the transaction.
        # Corresponds to the JSON property `transactionState`
        # @return [String]
        attr_accessor :transaction_state
      
        # Required. The time when the transaction was completed.
        # Corresponds to the JSON property `transactionTime`
        # @return [String]
        attr_accessor :transaction_time
      
        # User's address for the external transaction.
        # Corresponds to the JSON property `userTaxAddress`
        # @return [Google::Apis::AndroidpublisherV3::ExternalTransactionAddress]
        attr_accessor :user_tax_address
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @current_pre_tax_amount = args[:current_pre_tax_amount] if args.key?(:current_pre_tax_amount)
          @current_tax_amount = args[:current_tax_amount] if args.key?(:current_tax_amount)
          @external_content_link_details = args[:external_content_link_details] if args.key?(:external_content_link_details)
          @external_offer_details = args[:external_offer_details] if args.key?(:external_offer_details)
          @external_transaction_id = args[:external_transaction_id] if args.key?(:external_transaction_id)
          @one_time_transaction = args[:one_time_transaction] if args.key?(:one_time_transaction)
          @original_pre_tax_amount = args[:original_pre_tax_amount] if args.key?(:original_pre_tax_amount)
          @original_tax_amount = args[:original_tax_amount] if args.key?(:original_tax_amount)
          @package_name = args[:package_name] if args.key?(:package_name)
          @recurring_transaction = args[:recurring_transaction] if args.key?(:recurring_transaction)
          @test_purchase = args[:test_purchase] if args.key?(:test_purchase)
          @transaction_program_code = args[:transaction_program_code] if args.key?(:transaction_program_code)
          @transaction_state = args[:transaction_state] if args.key?(:transaction_state)
          @transaction_time = args[:transaction_time] if args.key?(:transaction_time)
          @user_tax_address = args[:user_tax_address] if args.key?(:user_tax_address)
        end
      end
      
      # User's address for the external transaction.
      class ExternalTransactionAddress
        include Google::Apis::Core::Hashable
      
        # Optional. Top-level administrative subdivision of the country/region. Only
        # required for transactions in India. Valid values are "ANDAMAN AND NICOBAR
        # ISLANDS", "ANDHRA PRADESH", "ARUNACHAL PRADESH", "ASSAM", "BIHAR", "CHANDIGARH"
        # , "CHHATTISGARH", "DADRA AND NAGAR HAVELI", "DADRA AND NAGAR HAVELI AND DAMAN
        # AND DIU", "DAMAN AND DIU", "DELHI", "GOA", "GUJARAT", "HARYANA", "HIMACHAL
        # PRADESH", "JAMMU AND KASHMIR", "JHARKHAND", "KARNATAKA", "KERALA", "LADAKH", "
        # LAKSHADWEEP", "MADHYA PRADESH", "MAHARASHTRA", "MANIPUR", "MEGHALAYA", "
        # MIZORAM", "NAGALAND", "ODISHA", "PUDUCHERRY", "PUNJAB", "RAJASTHAN", "SIKKIM",
        # "TAMIL NADU", "TELANGANA", "TRIPURA", "UTTAR PRADESH", "UTTARAKHAND", and "
        # WEST BENGAL".
        # Corresponds to the JSON property `administrativeArea`
        # @return [String]
        attr_accessor :administrative_area
      
        # Required. Two letter region code based on ISO-3166-1 Alpha-2 (UN region codes).
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @administrative_area = args[:administrative_area] if args.key?(:administrative_area)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # Represents a transaction performed using a test account. These transactions
      # will not be charged by Google.
      class ExternalTransactionTestPurchase
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Defines an APK available for this application that is hosted externally and
      # not uploaded to Google Play. This function is only available to organizations
      # using Managed Play whose application is configured to restrict distribution to
      # the organizations.
      class ExternallyHostedApk
        include Google::Apis::Core::Hashable
      
        # The application label.
        # Corresponds to the JSON property `applicationLabel`
        # @return [String]
        attr_accessor :application_label
      
        # A certificate (or array of certificates if a certificate-chain is used) used
        # to sign this APK, represented as a base64 encoded byte array.
        # Corresponds to the JSON property `certificateBase64s`
        # @return [Array<String>]
        attr_accessor :certificate_base64s
      
        # The URL at which the APK is hosted. This must be an https URL.
        # Corresponds to the JSON property `externallyHostedUrl`
        # @return [String]
        attr_accessor :externally_hosted_url
      
        # The sha1 checksum of this APK, represented as a base64 encoded byte array.
        # Corresponds to the JSON property `fileSha1Base64`
        # @return [String]
        attr_accessor :file_sha1_base64
      
        # The sha256 checksum of this APK, represented as a base64 encoded byte array.
        # Corresponds to the JSON property `fileSha256Base64`
        # @return [String]
        attr_accessor :file_sha256_base64
      
        # The file size in bytes of this APK.
        # Corresponds to the JSON property `fileSize`
        # @return [Fixnum]
        attr_accessor :file_size
      
        # The icon image from the APK, as a base64 encoded byte array.
        # Corresponds to the JSON property `iconBase64`
        # @return [String]
        attr_accessor :icon_base64
      
        # The maximum SDK supported by this APK (optional).
        # Corresponds to the JSON property `maximumSdk`
        # @return [Fixnum]
        attr_accessor :maximum_sdk
      
        # The minimum SDK targeted by this APK.
        # Corresponds to the JSON property `minimumSdk`
        # @return [Fixnum]
        attr_accessor :minimum_sdk
      
        # The native code environments supported by this APK (optional).
        # Corresponds to the JSON property `nativeCodes`
        # @return [Array<String>]
        attr_accessor :native_codes
      
        # The package name.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # The features required by this APK (optional).
        # Corresponds to the JSON property `usesFeatures`
        # @return [Array<String>]
        attr_accessor :uses_features
      
        # The permissions requested by this APK.
        # Corresponds to the JSON property `usesPermissions`
        # @return [Array<Google::Apis::AndroidpublisherV3::UsesPermission>]
        attr_accessor :uses_permissions
      
        # The version code of this APK.
        # Corresponds to the JSON property `versionCode`
        # @return [Fixnum]
        attr_accessor :version_code
      
        # The version name of this APK.
        # Corresponds to the JSON property `versionName`
        # @return [String]
        attr_accessor :version_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @application_label = args[:application_label] if args.key?(:application_label)
          @certificate_base64s = args[:certificate_base64s] if args.key?(:certificate_base64s)
          @externally_hosted_url = args[:externally_hosted_url] if args.key?(:externally_hosted_url)
          @file_sha1_base64 = args[:file_sha1_base64] if args.key?(:file_sha1_base64)
          @file_sha256_base64 = args[:file_sha256_base64] if args.key?(:file_sha256_base64)
          @file_size = args[:file_size] if args.key?(:file_size)
          @icon_base64 = args[:icon_base64] if args.key?(:icon_base64)
          @maximum_sdk = args[:maximum_sdk] if args.key?(:maximum_sdk)
          @minimum_sdk = args[:minimum_sdk] if args.key?(:minimum_sdk)
          @native_codes = args[:native_codes] if args.key?(:native_codes)
          @package_name = args[:package_name] if args.key?(:package_name)
          @uses_features = args[:uses_features] if args.key?(:uses_features)
          @uses_permissions = args[:uses_permissions] if args.key?(:uses_permissions)
          @version_code = args[:version_code] if args.key?(:version_code)
          @version_name = args[:version_name] if args.key?(:version_name)
        end
      end
      
      # Details of a free trial pricing phase.
      class FreeTrialDetails
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Details about free trial offer phase.
      class FreeTrialOfferPhase
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # A full refund of the remaining amount of a transaction.
      class FullRefund
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response to list generated APKs.
      class GeneratedApksListResponse
        include Google::Apis::Core::Hashable
      
        # All generated APKs, grouped by the APK signing key.
        # Corresponds to the JSON property `generatedApks`
        # @return [Array<Google::Apis::AndroidpublisherV3::GeneratedApksPerSigningKey>]
        attr_accessor :generated_apks
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @generated_apks = args[:generated_apks] if args.key?(:generated_apks)
        end
      end
      
      # Download metadata for split, standalone and universal APKs, as well as asset
      # pack slices, signed with a given key.
      class GeneratedApksPerSigningKey
        include Google::Apis::Core::Hashable
      
        # SHA256 hash of the APK signing public key certificate.
        # Corresponds to the JSON property `certificateSha256Hash`
        # @return [String]
        attr_accessor :certificate_sha256_hash
      
        # List of asset pack slices which will be served for this app bundle, signed
        # with a key corresponding to certificate_sha256_hash.
        # Corresponds to the JSON property `generatedAssetPackSlices`
        # @return [Array<Google::Apis::AndroidpublisherV3::GeneratedAssetPackSlice>]
        attr_accessor :generated_asset_pack_slices
      
        # Generated recovery apks for recovery actions signed with a key corresponding
        # to certificate_sha256_hash. This includes all generated recovery APKs, also
        # those in draft or cancelled state. This field is not set if no recovery
        # actions were created for this signing key.
        # Corresponds to the JSON property `generatedRecoveryModules`
        # @return [Array<Google::Apis::AndroidpublisherV3::GeneratedRecoveryApk>]
        attr_accessor :generated_recovery_modules
      
        # List of generated split APKs, signed with a key corresponding to
        # certificate_sha256_hash.
        # Corresponds to the JSON property `generatedSplitApks`
        # @return [Array<Google::Apis::AndroidpublisherV3::GeneratedSplitApk>]
        attr_accessor :generated_split_apks
      
        # List of generated standalone APKs, signed with a key corresponding to
        # certificate_sha256_hash.
        # Corresponds to the JSON property `generatedStandaloneApks`
        # @return [Array<Google::Apis::AndroidpublisherV3::GeneratedStandaloneApk>]
        attr_accessor :generated_standalone_apks
      
        # Download metadata for a universal APK.
        # Corresponds to the JSON property `generatedUniversalApk`
        # @return [Google::Apis::AndroidpublisherV3::GeneratedUniversalApk]
        attr_accessor :generated_universal_apk
      
        # Targeting information about the generated apks.
        # Corresponds to the JSON property `targetingInfo`
        # @return [Google::Apis::AndroidpublisherV3::TargetingInfo]
        attr_accessor :targeting_info
      
        # List of generated split APKs without automatic protection, signed with a key
        # corresponding to certificate_sha256_hash. This field is only present if the
        # app uses automatic protection. In this case, `generated_split_apks` contains
        # APKs with automatic protection enabled, whereas this field contains APKs
        # without automatic protection.
        # Corresponds to the JSON property `unprotectedGeneratedSplitApks`
        # @return [Array<Google::Apis::AndroidpublisherV3::GeneratedSplitApk>]
        attr_accessor :unprotected_generated_split_apks
      
        # List of generated standalone APKs without automatic protection, signed with a
        # key corresponding to certificate_sha256_hash. This field is only present if
        # the app uses automatic protection. In this case, `generated_standalone_apks`
        # contains APKs with automatic protection enabled, whereas this field contains
        # APKs without automatic protection.
        # Corresponds to the JSON property `unprotectedGeneratedStandaloneApks`
        # @return [Array<Google::Apis::AndroidpublisherV3::GeneratedStandaloneApk>]
        attr_accessor :unprotected_generated_standalone_apks
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @certificate_sha256_hash = args[:certificate_sha256_hash] if args.key?(:certificate_sha256_hash)
          @generated_asset_pack_slices = args[:generated_asset_pack_slices] if args.key?(:generated_asset_pack_slices)
          @generated_recovery_modules = args[:generated_recovery_modules] if args.key?(:generated_recovery_modules)
          @generated_split_apks = args[:generated_split_apks] if args.key?(:generated_split_apks)
          @generated_standalone_apks = args[:generated_standalone_apks] if args.key?(:generated_standalone_apks)
          @generated_universal_apk = args[:generated_universal_apk] if args.key?(:generated_universal_apk)
          @targeting_info = args[:targeting_info] if args.key?(:targeting_info)
          @unprotected_generated_split_apks = args[:unprotected_generated_split_apks] if args.key?(:unprotected_generated_split_apks)
          @unprotected_generated_standalone_apks = args[:unprotected_generated_standalone_apks] if args.key?(:unprotected_generated_standalone_apks)
        end
      end
      
      # Download metadata for an asset pack slice.
      class GeneratedAssetPackSlice
        include Google::Apis::Core::Hashable
      
        # Download ID, which uniquely identifies the APK to download. Should be supplied
        # to `generatedapks.download` method.
        # Corresponds to the JSON property `downloadId`
        # @return [String]
        attr_accessor :download_id
      
        # Name of the module that this asset slice belongs to.
        # Corresponds to the JSON property `moduleName`
        # @return [String]
        attr_accessor :module_name
      
        # Asset slice ID.
        # Corresponds to the JSON property `sliceId`
        # @return [String]
        attr_accessor :slice_id
      
        # Asset module version.
        # Corresponds to the JSON property `version`
        # @return [Fixnum]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @download_id = args[:download_id] if args.key?(:download_id)
          @module_name = args[:module_name] if args.key?(:module_name)
          @slice_id = args[:slice_id] if args.key?(:slice_id)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Download metadata for an app recovery module.
      class GeneratedRecoveryApk
        include Google::Apis::Core::Hashable
      
        # Download ID, which uniquely identifies the APK to download. Should be supplied
        # to `generatedapks.download` method.
        # Corresponds to the JSON property `downloadId`
        # @return [String]
        attr_accessor :download_id
      
        # Name of the module which recovery apk belongs to.
        # Corresponds to the JSON property `moduleName`
        # @return [String]
        attr_accessor :module_name
      
        # ID of the recovery action.
        # Corresponds to the JSON property `recoveryId`
        # @return [Fixnum]
        attr_accessor :recovery_id
      
        # The status of the recovery action corresponding to the recovery apk.
        # Corresponds to the JSON property `recoveryStatus`
        # @return [String]
        attr_accessor :recovery_status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @download_id = args[:download_id] if args.key?(:download_id)
          @module_name = args[:module_name] if args.key?(:module_name)
          @recovery_id = args[:recovery_id] if args.key?(:recovery_id)
          @recovery_status = args[:recovery_status] if args.key?(:recovery_status)
        end
      end
      
      # Download metadata for a split APK.
      class GeneratedSplitApk
        include Google::Apis::Core::Hashable
      
        # Download ID, which uniquely identifies the APK to download. Should be supplied
        # to `generatedapks.download` method.
        # Corresponds to the JSON property `downloadId`
        # @return [String]
        attr_accessor :download_id
      
        # Name of the module that this APK belongs to.
        # Corresponds to the JSON property `moduleName`
        # @return [String]
        attr_accessor :module_name
      
        # Split ID. Empty for the main split of the base module.
        # Corresponds to the JSON property `splitId`
        # @return [String]
        attr_accessor :split_id
      
        # ID of the generated variant.
        # Corresponds to the JSON property `variantId`
        # @return [Fixnum]
        attr_accessor :variant_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @download_id = args[:download_id] if args.key?(:download_id)
          @module_name = args[:module_name] if args.key?(:module_name)
          @split_id = args[:split_id] if args.key?(:split_id)
          @variant_id = args[:variant_id] if args.key?(:variant_id)
        end
      end
      
      # Download metadata for a standalone APK.
      class GeneratedStandaloneApk
        include Google::Apis::Core::Hashable
      
        # Download ID, which uniquely identifies the APK to download. Should be supplied
        # to `generatedapks.download` method.
        # Corresponds to the JSON property `downloadId`
        # @return [String]
        attr_accessor :download_id
      
        # ID of the generated variant.
        # Corresponds to the JSON property `variantId`
        # @return [Fixnum]
        attr_accessor :variant_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @download_id = args[:download_id] if args.key?(:download_id)
          @variant_id = args[:variant_id] if args.key?(:variant_id)
        end
      end
      
      # Download metadata for a universal APK.
      class GeneratedUniversalApk
        include Google::Apis::Core::Hashable
      
        # Download ID, which uniquely identifies the APK to download. Should be supplied
        # to `generatedapks.download` method.
        # Corresponds to the JSON property `downloadId`
        # @return [String]
        attr_accessor :download_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @download_id = args[:download_id] if args.key?(:download_id)
        end
      end
      
      # Request message for GetOneTimeProductOffers.
      class GetOneTimeProductOfferRequest
        include Google::Apis::Core::Hashable
      
        # Required. The unique offer ID of the offer to get.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to get.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent one-time product (ID) of the offer to get.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The parent purchase option (ID) of the offer to get.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
        end
      end
      
      # Request message for GetSubscriptionOffer.
      class GetSubscriptionOfferRequest
        include Google::Apis::Core::Hashable
      
        # Required. The parent base plan (ID) of the offer to get.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Required. The unique offer ID of the offer to get.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Required. The parent app (package name) of the offer to get.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The parent subscription (ID) of the offer to get.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # An access grant resource.
      class Grant
        include Google::Apis::Core::Hashable
      
        # The permissions granted to the user for this app.
        # Corresponds to the JSON property `appLevelPermissions`
        # @return [Array<String>]
        attr_accessor :app_level_permissions
      
        # Required. Resource name for this grant, following the pattern "developers/`
        # developer`/users/`email`/grants/`package_name`". If this grant is for a draft
        # app, the app ID will be used in this resource name instead of the package name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Immutable. The package name of the app. This will be empty for draft apps.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_level_permissions = args[:app_level_permissions] if args.key?(:app_level_permissions)
          @name = args[:name] if args.key?(:name)
          @package_name = args[:package_name] if args.key?(:package_name)
        end
      end
      
      # A group of responses.
      class Group
        include Google::Apis::Core::Hashable
      
        # Required. Responses within a group.
        # Corresponds to the JSON property `responses`
        # @return [Array<Google::Apis::AndroidpublisherV3::NestedPolicyResponse>]
        attr_accessor :responses
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @responses = args[:responses] if args.key?(:responses)
        end
      end
      
      # An uploaded image. The resource for ImagesService.
      class Image
        include Google::Apis::Core::Hashable
      
        # Optional. Whether the image was generated by AI. Attested by the developer.
        # Corresponds to the JSON property `aiGeneratedState`
        # @return [String]
        attr_accessor :ai_generated_state
      
        # A unique id representing this image.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # A sha1 hash of the image.
        # Corresponds to the JSON property `sha1`
        # @return [String]
        attr_accessor :sha1
      
        # A sha256 hash of the image.
        # Corresponds to the JSON property `sha256`
        # @return [String]
        attr_accessor :sha256
      
        # A URL that will serve a preview of the image.
        # Corresponds to the JSON property `url`
        # @return [String]
        attr_accessor :url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ai_generated_state = args[:ai_generated_state] if args.key?(:ai_generated_state)
          @id = args[:id] if args.key?(:id)
          @sha1 = args[:sha1] if args.key?(:sha1)
          @sha256 = args[:sha256] if args.key?(:sha256)
          @url = args[:url] if args.key?(:url)
        end
      end
      
      # An image asset.
      class ImageAsset
        include Google::Apis::Core::Hashable
      
        # The URL of the image asset.
        # Corresponds to the JSON property `imageUrl`
        # @return [String]
        attr_accessor :image_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @image_url = args[:image_url] if args.key?(:image_url)
        end
      end
      
      # Response for deleting all images.
      class ImagesDeleteAllResponse
        include Google::Apis::Core::Hashable
      
        # The deleted images.
        # Corresponds to the JSON property `deleted`
        # @return [Array<Google::Apis::AndroidpublisherV3::Image>]
        attr_accessor :deleted
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deleted = args[:deleted] if args.key?(:deleted)
        end
      end
      
      # Response listing all images.
      class ImagesListResponse
        include Google::Apis::Core::Hashable
      
        # All listed Images.
        # Corresponds to the JSON property `images`
        # @return [Array<Google::Apis::AndroidpublisherV3::Image>]
        attr_accessor :images
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @images = args[:images] if args.key?(:images)
        end
      end
      
      # Response for uploading an image.
      class ImagesUploadResponse
        include Google::Apis::Core::Hashable
      
        # An uploaded image. The resource for ImagesService.
        # Corresponds to the JSON property `image`
        # @return [Google::Apis::AndroidpublisherV3::Image]
        attr_accessor :image
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @image = args[:image] if args.key?(:image)
        end
      end
      
      # An in-app product. The resource for InappproductsService.
      class InAppProduct
        include Google::Apis::Core::Hashable
      
        # Default language of the localized data, as defined by BCP-47. e.g. "en-US".
        # Corresponds to the JSON property `defaultLanguage`
        # @return [String]
        attr_accessor :default_language
      
        # Definition of a price, i.e. currency and units.
        # Corresponds to the JSON property `defaultPrice`
        # @return [Google::Apis::AndroidpublisherV3::Price]
        attr_accessor :default_price
      
        # Deprecated: Subscriptions are no longer supported in the InAppProducts API.
        # Use the Subscriptions API instead.
        # Corresponds to the JSON property `gracePeriod`
        # @return [String]
        attr_accessor :grace_period
      
        # List of localized title and description data. Map key is the language of the
        # localized data, as defined by BCP-47, e.g. "en-US".
        # Corresponds to the JSON property `listings`
        # @return [Hash<String,Google::Apis::AndroidpublisherV3::InAppProductListing>]
        attr_accessor :listings
      
        # Details about taxation and legal compliance for managed products.
        # Corresponds to the JSON property `managedProductTaxesAndComplianceSettings`
        # @return [Google::Apis::AndroidpublisherV3::ManagedProductTaxAndComplianceSettings]
        attr_accessor :managed_product_taxes_and_compliance_settings
      
        # Package name of the parent app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Prices per buyer region. None of these can be zero, as in-app products are
        # never free. Map key is region code, as defined by ISO 3166-1 alpha-2.
        # Corresponds to the JSON property `prices`
        # @return [Hash<String,Google::Apis::AndroidpublisherV3::Price>]
        attr_accessor :prices
      
        # The type of the product, e.g. a recurring subscription.
        # Corresponds to the JSON property `purchaseType`
        # @return [String]
        attr_accessor :purchase_type
      
        # Stock-keeping-unit (SKU) of the product, unique within an app.
        # Corresponds to the JSON property `sku`
        # @return [String]
        attr_accessor :sku
      
        # The status of the product, e.g. whether it's active.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # Deprecated: Subscriptions are no longer supported in the InAppProducts API.
        # Use the Subscriptions API instead.
        # Corresponds to the JSON property `subscriptionPeriod`
        # @return [String]
        attr_accessor :subscription_period
      
        # Details about taxation, Google Play policy, and legal compliance for
        # subscription products.
        # Corresponds to the JSON property `subscriptionTaxesAndComplianceSettings`
        # @return [Google::Apis::AndroidpublisherV3::SubscriptionTaxAndComplianceSettings]
        attr_accessor :subscription_taxes_and_compliance_settings
      
        # Deprecated: Subscriptions are no longer supported in the InAppProducts API.
        # Use the Subscriptions API instead.
        # Corresponds to the JSON property `trialPeriod`
        # @return [String]
        attr_accessor :trial_period
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @default_language = args[:default_language] if args.key?(:default_language)
          @default_price = args[:default_price] if args.key?(:default_price)
          @grace_period = args[:grace_period] if args.key?(:grace_period)
          @listings = args[:listings] if args.key?(:listings)
          @managed_product_taxes_and_compliance_settings = args[:managed_product_taxes_and_compliance_settings] if args.key?(:managed_product_taxes_and_compliance_settings)
          @package_name = args[:package_name] if args.key?(:package_name)
          @prices = args[:prices] if args.key?(:prices)
          @purchase_type = args[:purchase_type] if args.key?(:purchase_type)
          @sku = args[:sku] if args.key?(:sku)
          @status = args[:status] if args.key?(:status)
          @subscription_period = args[:subscription_period] if args.key?(:subscription_period)
          @subscription_taxes_and_compliance_settings = args[:subscription_taxes_and_compliance_settings] if args.key?(:subscription_taxes_and_compliance_settings)
          @trial_period = args[:trial_period] if args.key?(:trial_period)
        end
      end
      
      # Store listing of a single in-app product.
      class InAppProductListing
        include Google::Apis::Core::Hashable
      
        # Deprecated: Subscriptions are no longer supported in the InAppProducts API.
        # Use the Subscriptions API instead.
        # Corresponds to the JSON property `benefits`
        # @return [Array<String>]
        attr_accessor :benefits
      
        # Description for the store listing.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Title for the store listing.
        # Corresponds to the JSON property `title`
        # @return [String]
        attr_accessor :title
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @benefits = args[:benefits] if args.key?(:benefits)
          @description = args[:description] if args.key?(:description)
          @title = args[:title] if args.key?(:title)
        end
      end
      
      # Additional context around subscriptions in IN_GRACE_PERIOD state.
      class InGracePeriodStateContext
        include Google::Apis::Core::Hashable
      
        # Context related to renewal declined scenario.
        # Corresponds to the JSON property `renewalDeclined`
        # @return [Google::Apis::AndroidpublisherV3::RenewalDeclinedContext]
        attr_accessor :renewal_declined
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @renewal_declined = args[:renewal_declined] if args.key?(:renewal_declined)
        end
      end
      
      # Request to delete multiple in-app products.
      class InappproductsBatchDeleteRequest
        include Google::Apis::Core::Hashable
      
        # Individual delete requests. At least one request is required. Can contain up
        # to 100 requests. All requests must correspond to different in-app products.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::InappproductsDeleteRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response message for BatchGetSubscriptions endpoint.
      class InappproductsBatchGetResponse
        include Google::Apis::Core::Hashable
      
        # The list of requested in-app products, in the same order as the request.
        # Corresponds to the JSON property `inappproduct`
        # @return [Array<Google::Apis::AndroidpublisherV3::InAppProduct>]
        attr_accessor :inappproduct
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @inappproduct = args[:inappproduct] if args.key?(:inappproduct)
        end
      end
      
      # Request to update or insert one or more in-app products.
      class InappproductsBatchUpdateRequest
        include Google::Apis::Core::Hashable
      
        # Required. Individual update requests. At least one request is required. Can
        # contain up to 100 requests. All requests must correspond to different in-app
        # products.
        # Corresponds to the JSON property `requests`
        # @return [Array<Google::Apis::AndroidpublisherV3::InappproductsUpdateRequest>]
        attr_accessor :requests
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requests = args[:requests] if args.key?(:requests)
        end
      end
      
      # Response for a batch in-app product update.
      class InappproductsBatchUpdateResponse
        include Google::Apis::Core::Hashable
      
        # The updated or inserted in-app products.
        # Corresponds to the JSON property `inappproducts`
        # @return [Array<Google::Apis::AndroidpublisherV3::InAppProduct>]
        attr_accessor :inappproducts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @inappproducts = args[:inappproducts] if args.key?(:inappproducts)
        end
      end
      
      # Request to delete an in-app product.
      class InappproductsDeleteRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Package name of the app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Unique identifier for the in-app product.
        # Corresponds to the JSON property `sku`
        # @return [String]
        attr_accessor :sku
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @sku = args[:sku] if args.key?(:sku)
        end
      end
      
      # Response listing all in-app products.
      class InappproductsListResponse
        include Google::Apis::Core::Hashable
      
        # All in-app products.
        # Corresponds to the JSON property `inappproduct`
        # @return [Array<Google::Apis::AndroidpublisherV3::InAppProduct>]
        attr_accessor :inappproduct
      
        # The kind of this response ("androidpublisher#inappproductsListResponse").
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # Information about the current page. List operations that supports paging
        # return only one "page" of results. This protocol buffer message describes the
        # page that has been returned.
        # Corresponds to the JSON property `pageInfo`
        # @return [Google::Apis::AndroidpublisherV3::PageInfo]
        attr_accessor :page_info
      
        # Pagination information returned by a List operation when token pagination is
        # enabled. List operations that supports paging return only one "page" of
        # results. This protocol buffer message describes the page that has been
        # returned. When using token pagination, clients should use the next/previous
        # token to get another page of the result. The presence or absence of next/
        # previous token indicates whether a next/previous page is available and
        # provides a mean of accessing this page. ListRequest.page_token should be set
        # to either next_page_token or previous_page_token to access another page.
        # Corresponds to the JSON property `tokenPagination`
        # @return [Google::Apis::AndroidpublisherV3::TokenPagination]
        attr_accessor :token_pagination
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @inappproduct = args[:inappproduct] if args.key?(:inappproduct)
          @kind = args[:kind] if args.key?(:kind)
          @page_info = args[:page_info] if args.key?(:page_info)
          @token_pagination = args[:token_pagination] if args.key?(:token_pagination)
        end
      end
      
      # Request to update an in-app product.
      class InappproductsUpdateRequest
        include Google::Apis::Core::Hashable
      
        # If set to true, and the in-app product with the given package_name and sku
        # doesn't exist, the in-app product will be created.
        # Corresponds to the JSON property `allowMissing`
        # @return [Boolean]
        attr_accessor :allow_missing
        alias_method :allow_missing?, :allow_missing
      
        # If true the prices for all regions targeted by the parent app that don't have
        # a price specified for this in-app product will be auto converted to the target
        # currency based on the default price. Defaults to false.
        # Corresponds to the JSON property `autoConvertMissingPrices`
        # @return [Boolean]
        attr_accessor :auto_convert_missing_prices
        alias_method :auto_convert_missing_prices?, :auto_convert_missing_prices
      
        # An in-app product. The resource for InappproductsService.
        # Corresponds to the JSON property `inappproduct`
        # @return [Google::Apis::AndroidpublisherV3::InAppProduct]
        attr_accessor :inappproduct
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Package name of the app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Unique identifier for the in-app product.
        # Corresponds to the JSON property `sku`
        # @return [String]
        attr_accessor :sku
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_missing = args[:allow_missing] if args.key?(:allow_missing)
          @auto_convert_missing_prices = args[:auto_convert_missing_prices] if args.key?(:auto_convert_missing_prices)
          @inappproduct = args[:inappproduct] if args.key?(:inappproduct)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @sku = args[:sku] if args.key?(:sku)
        end
      end
      
      # Information to a installment plan.
      class InstallmentPlan
        include Google::Apis::Core::Hashable
      
        # Total number of payments the user is initially committed for.
        # Corresponds to the JSON property `initialCommittedPaymentsCount`
        # @return [Fixnum]
        attr_accessor :initial_committed_payments_count
      
        # This is an indicator of whether there is a pending cancellation on the virtual
        # installment plan. The cancellation will happen only after the user finished
        # all committed payments.
        # Corresponds to the JSON property `pendingCancellation`
        # @return [Google::Apis::AndroidpublisherV3::PendingCancellation]
        attr_accessor :pending_cancellation
      
        # Total number of committed payments remaining to be paid for in this renewal
        # cycle.
        # Corresponds to the JSON property `remainingCommittedPaymentsCount`
        # @return [Fixnum]
        attr_accessor :remaining_committed_payments_count
      
        # Total number of payments the user will be committed for after each commitment
        # period. Empty means the installment plan will fall back to a normal auto-renew
        # subscription after initial commitment.
        # Corresponds to the JSON property `subsequentCommittedPaymentsCount`
        # @return [Fixnum]
        attr_accessor :subsequent_committed_payments_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @initial_committed_payments_count = args[:initial_committed_payments_count] if args.key?(:initial_committed_payments_count)
          @pending_cancellation = args[:pending_cancellation] if args.key?(:pending_cancellation)
          @remaining_committed_payments_count = args[:remaining_committed_payments_count] if args.key?(:remaining_committed_payments_count)
          @subsequent_committed_payments_count = args[:subsequent_committed_payments_count] if args.key?(:subsequent_committed_payments_count)
        end
      end
      
      # Represents an installments base plan where a user commits to a specified
      # number of payments.
      class InstallmentsBasePlanType
        include Google::Apis::Core::Hashable
      
        # Optional. Custom account hold period of the subscription, specified in ISO
        # 8601 format. Acceptable values must be in days and between P0D and P60D. An
        # empty field represents a recommended account hold, calculated as 60 days minus
        # grace period. The sum of gracePeriodDuration and accountHoldDuration must be
        # between P30D and P60D days, inclusive.
        # Corresponds to the JSON property `accountHoldDuration`
        # @return [String]
        attr_accessor :account_hold_duration
      
        # Required. Immutable. Subscription period, specified in ISO 8601 format. For a
        # list of acceptable billing periods, refer to the help center. The duration is
        # immutable after the base plan is created.
        # Corresponds to the JSON property `billingPeriodDuration`
        # @return [String]
        attr_accessor :billing_period_duration
      
        # Required. Immutable. The number of payments the user is committed to. It is
        # immutable after the base plan is created.
        # Corresponds to the JSON property `committedPaymentsCount`
        # @return [Fixnum]
        attr_accessor :committed_payments_count
      
        # Grace period of the subscription, specified in ISO 8601 format. Acceptable
        # values must be in days and between P0D and the lesser of 30D and base plan
        # billing period. If not specified, a default value will be used based on the
        # billing period. The sum of gracePeriodDuration and accountHoldDuration must be
        # between P30D and P60D days, inclusive.
        # Corresponds to the JSON property `gracePeriodDuration`
        # @return [String]
        attr_accessor :grace_period_duration
      
        # The proration mode for the base plan determines what happens when a user
        # switches to this plan from another base plan. If unspecified, defaults to
        # CHARGE_ON_NEXT_BILLING_DATE.
        # Corresponds to the JSON property `prorationMode`
        # @return [String]
        attr_accessor :proration_mode
      
        # Required. Immutable. Installments base plan renewal type. Determines the
        # behavior at the end of the initial commitment. The renewal type is immutable
        # after the base plan is created.
        # Corresponds to the JSON property `renewalType`
        # @return [String]
        attr_accessor :renewal_type
      
        # Whether users should be able to resubscribe to this base plan in Google Play
        # surfaces. Defaults to RESUBSCRIBE_STATE_ACTIVE if not specified.
        # Corresponds to the JSON property `resubscribeState`
        # @return [String]
        attr_accessor :resubscribe_state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @account_hold_duration = args[:account_hold_duration] if args.key?(:account_hold_duration)
          @billing_period_duration = args[:billing_period_duration] if args.key?(:billing_period_duration)
          @committed_payments_count = args[:committed_payments_count] if args.key?(:committed_payments_count)
          @grace_period_duration = args[:grace_period_duration] if args.key?(:grace_period_duration)
          @proration_mode = args[:proration_mode] if args.key?(:proration_mode)
          @renewal_type = args[:renewal_type] if args.key?(:renewal_type)
          @resubscribe_state = args[:resubscribe_state] if args.key?(:resubscribe_state)
        end
      end
      
      # An artifact resource which gets created when uploading an APK or Android App
      # Bundle through internal app sharing.
      class InternalAppSharingArtifact
        include Google::Apis::Core::Hashable
      
        # The sha256 fingerprint of the certificate used to sign the generated artifact.
        # Corresponds to the JSON property `certificateFingerprint`
        # @return [String]
        attr_accessor :certificate_fingerprint
      
        # The download URL generated for the uploaded artifact. Users that are
        # authorized to download can follow the link to the Play Store app to install it.
        # Corresponds to the JSON property `downloadUrl`
        # @return [String]
        attr_accessor :download_url
      
        # The sha256 hash of the artifact represented as a lowercase hexadecimal number,
        # matching the output of the sha256sum command.
        # Corresponds to the JSON property `sha256`
        # @return [String]
        attr_accessor :sha256
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @certificate_fingerprint = args[:certificate_fingerprint] if args.key?(:certificate_fingerprint)
          @download_url = args[:download_url] if args.key?(:download_url)
          @sha256 = args[:sha256] if args.key?(:sha256)
        end
      end
      
      # Details of an introductory price pricing phase.
      class IntroductoryPriceDetails
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Details about introductory price offer phase.
      class IntroductoryPriceOfferPhase
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Expiry time details of a subscription item.
      class ItemExpiryTimeDetails
        include Google::Apis::Core::Hashable
      
        # The new expiry time for this subscription item.
        # Corresponds to the JSON property `expiryTime`
        # @return [String]
        attr_accessor :expiry_time
      
        # The product ID of the subscription item (for example, 'premium_plan').
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expiry_time = args[:expiry_time] if args.key?(:expiry_time)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Details about a subscription line item that is being replaced.
      class ItemReplacement
        include Google::Apis::Core::Hashable
      
        # The base plan ID of the subscription line item being replaced.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # The offer ID of the subscription line item being replaced, if applicable.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # The product ID of the subscription line item being replaced.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # The replacement mode applied during the purchase.
        # Corresponds to the JSON property `replacementMode`
        # @return [String]
        attr_accessor :replacement_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @product_id = args[:product_id] if args.key?(:product_id)
          @replacement_mode = args[:replacement_mode] if args.key?(:replacement_mode)
        end
      end
      
      # A group of responses, with a key.
      class KeyedGroup
        include Google::Apis::Core::Hashable
      
        # Required. Key for this group.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # Required. Responses in this group.
        # Corresponds to the JSON property `responses`
        # @return [Array<Google::Apis::AndroidpublisherV3::NestedPolicyResponse>]
        attr_accessor :responses
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @key = args[:key] if args.key?(:key)
          @responses = args[:responses] if args.key?(:responses)
        end
      end
      
      # Targeting based on language.
      class LanguageTargeting
        include Google::Apis::Core::Hashable
      
        # Alternative languages.
        # Corresponds to the JSON property `alternatives`
        # @return [Array<String>]
        attr_accessor :alternatives
      
        # ISO-639: 2 or 3 letter language code.
        # Corresponds to the JSON property `value`
        # @return [Array<String>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alternatives = args[:alternatives] if args.key?(:alternatives)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Details of a line item.
      class LineItem
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `listingPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :listing_price
      
        # Details of a one-time purchase.
        # Corresponds to the JSON property `oneTimePurchaseDetails`
        # @return [Google::Apis::AndroidpublisherV3::OneTimePurchaseDetails]
        attr_accessor :one_time_purchase_details
      
        # Details of a paid app purchase.
        # Corresponds to the JSON property `paidAppDetails`
        # @return [Google::Apis::AndroidpublisherV3::PaidAppDetails]
        attr_accessor :paid_app_details
      
        # The purchased product ID or in-app SKU (for example, 'monthly001' or 'com.some.
        # thing.inapp1').
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Developer-specified name of the product. Displayed in buyer's locale. Example:
        # coins, monthly subscription, etc.
        # Corresponds to the JSON property `productTitle`
        # @return [String]
        attr_accessor :product_title
      
        # Details of a subscription purchase.
        # Corresponds to the JSON property `subscriptionDetails`
        # @return [Google::Apis::AndroidpublisherV3::SubscriptionDetails]
        attr_accessor :subscription_details
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `tax`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :tax
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `total`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :total
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @listing_price = args[:listing_price] if args.key?(:listing_price)
          @one_time_purchase_details = args[:one_time_purchase_details] if args.key?(:one_time_purchase_details)
          @paid_app_details = args[:paid_app_details] if args.key?(:paid_app_details)
          @product_id = args[:product_id] if args.key?(:product_id)
          @product_title = args[:product_title] if args.key?(:product_title)
          @subscription_details = args[:subscription_details] if args.key?(:subscription_details)
          @tax = args[:tax] if args.key?(:tax)
          @total = args[:total] if args.key?(:total)
        end
      end
      
      # Response message for ListAppRecoveries. -- api-linter: core::0158::response-
      # next-page-token-field=disabled
      class ListAppRecoveriesResponse
        include Google::Apis::Core::Hashable
      
        # List of recovery actions associated with the requested package name.
        # Corresponds to the JSON property `recoveryActions`
        # @return [Array<Google::Apis::AndroidpublisherV3::AppRecoveryAction>]
        attr_accessor :recovery_actions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @recovery_actions = args[:recovery_actions] if args.key?(:recovery_actions)
        end
      end
      
      # Response listing existing device tier configs.
      class ListDeviceTierConfigsResponse
        include Google::Apis::Core::Hashable
      
        # Device tier configs created by the developer.
        # Corresponds to the JSON property `deviceTierConfigs`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceTierConfig>]
        attr_accessor :device_tier_configs
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_tier_configs = args[:device_tier_configs] if args.key?(:device_tier_configs)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response message for ListOneTimeProductOffers.
      class ListOneTimeProductOffersResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The one_time_product offers from the specified request.
        # Corresponds to the JSON property `oneTimeProductOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductOffer>]
        attr_accessor :one_time_product_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @one_time_product_offers = args[:one_time_product_offers] if args.key?(:one_time_product_offers)
        end
      end
      
      # Response message for ListOneTimeProducts.
      class ListOneTimeProductsResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The one-time products from the specified app.
        # Corresponds to the JSON property `oneTimeProducts`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProduct>]
        attr_accessor :one_time_products
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @one_time_products = args[:one_time_products] if args.key?(:one_time_products)
        end
      end
      
      # Response message for ListRecentUpdateEvents.
      class ListRecentUpdateEventsResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The list of recent update events.
        # Corresponds to the JSON property `recentUpdateEvents`
        # @return [Array<Google::Apis::AndroidpublisherV3::RecentUpdateEvent>]
        attr_accessor :recent_update_events
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @recent_update_events = args[:recent_update_events] if args.key?(:recent_update_events)
        end
      end
      
      # Response listing all releases for a given track that are either ready to be
      # sent for review, queued for review, in review, approved, not approved or
      # available.
      class ListReleaseSummariesResponse
        include Google::Apis::Core::Hashable
      
        # List of releases for this track. A maximum of 20 releases can be returned.
        # Corresponds to the JSON property `releases`
        # @return [Array<Google::Apis::AndroidpublisherV3::ReleaseSummary>]
        attr_accessor :releases
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @releases = args[:releases] if args.key?(:releases)
        end
      end
      
      # Response message for ListSubscriptionOffers.
      class ListSubscriptionOffersResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The subscription offers from the specified subscription.
        # Corresponds to the JSON property `subscriptionOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::SubscriptionOffer>]
        attr_accessor :subscription_offers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @subscription_offers = args[:subscription_offers] if args.key?(:subscription_offers)
        end
      end
      
      # Response message for ListSubscriptions.
      class ListSubscriptionsResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The subscriptions from the specified app.
        # Corresponds to the JSON property `subscriptions`
        # @return [Array<Google::Apis::AndroidpublisherV3::Subscription>]
        attr_accessor :subscriptions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @subscriptions = args[:subscriptions] if args.key?(:subscriptions)
        end
      end
      
      # A response containing one or more users with access to an account.
      class ListUsersResponse
        include Google::Apis::Core::Hashable
      
        # A token to pass to subsequent calls in order to retrieve subsequent results.
        # This will not be set if there are no more results to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The resulting users.
        # Corresponds to the JSON property `users`
        # @return [Array<Google::Apis::AndroidpublisherV3::User>]
        attr_accessor :users
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @users = args[:users] if args.key?(:users)
        end
      end
      
      # A localized store listing. The resource for ListingsService.
      class Listing
        include Google::Apis::Core::Hashable
      
        # Full description of the app.
        # Corresponds to the JSON property `fullDescription`
        # @return [String]
        attr_accessor :full_description
      
        # Language localization code (a BCP-47 language tag; for example, "de-AT" for
        # Austrian German).
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Short description of the app.
        # Corresponds to the JSON property `shortDescription`
        # @return [String]
        attr_accessor :short_description
      
        # Localized title of the app.
        # Corresponds to the JSON property `title`
        # @return [String]
        attr_accessor :title
      
        # URL of a promotional YouTube video for the app.
        # Corresponds to the JSON property `video`
        # @return [String]
        attr_accessor :video
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @full_description = args[:full_description] if args.key?(:full_description)
          @language = args[:language] if args.key?(:language)
          @short_description = args[:short_description] if args.key?(:short_description)
          @title = args[:title] if args.key?(:title)
          @video = args[:video] if args.key?(:video)
        end
      end
      
      # Response listing all localized listings.
      class ListingsListResponse
        include Google::Apis::Core::Hashable
      
        # The kind of this response ("androidpublisher#listingsListResponse").
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # All localized listings.
        # Corresponds to the JSON property `listings`
        # @return [Array<Google::Apis::AndroidpublisherV3::Listing>]
        attr_accessor :listings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @kind = args[:kind] if args.key?(:kind)
          @listings = args[:listings] if args.key?(:listings)
        end
      end
      
      # A localized store listings of the app.
      class LocalizedStoreListing
        include Google::Apis::Core::Hashable
      
        # The name of the app in this localization.
        # Corresponds to the JSON property `appName`
        # @return [String]
        attr_accessor :app_name
      
        # An image asset.
        # Corresponds to the JSON property `featureGraphic`
        # @return [Google::Apis::AndroidpublisherV3::ImageAsset]
        attr_accessor :feature_graphic
      
        # A longer description of the app in this localization.
        # Corresponds to the JSON property `fullDescription`
        # @return [String]
        attr_accessor :full_description
      
        # An image asset.
        # Corresponds to the JSON property `icon`
        # @return [Google::Apis::AndroidpublisherV3::ImageAsset]
        attr_accessor :icon
      
        # The BCP-47 language code for this localization.
        # Corresponds to the JSON property `languageCode`
        # @return [String]
        attr_accessor :language_code
      
        # A set of screenshots.
        # Corresponds to the JSON property `phoneScreenshots`
        # @return [Google::Apis::AndroidpublisherV3::ScreenshotSet]
        attr_accessor :phone_screenshots
      
        # A short description of the app in this localization.
        # Corresponds to the JSON property `shortDescription`
        # @return [String]
        attr_accessor :short_description
      
        # A set of screenshots.
        # Corresponds to the JSON property `tabletRegularScreenshots`
        # @return [Google::Apis::AndroidpublisherV3::ScreenshotSet]
        attr_accessor :tablet_regular_screenshots
      
        # A set of screenshots.
        # Corresponds to the JSON property `tabletSmallScreenshots`
        # @return [Google::Apis::AndroidpublisherV3::ScreenshotSet]
        attr_accessor :tablet_small_screenshots
      
        # A video asset.
        # Corresponds to the JSON property `video`
        # @return [Google::Apis::AndroidpublisherV3::VideoAsset]
        attr_accessor :video
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_name = args[:app_name] if args.key?(:app_name)
          @feature_graphic = args[:feature_graphic] if args.key?(:feature_graphic)
          @full_description = args[:full_description] if args.key?(:full_description)
          @icon = args[:icon] if args.key?(:icon)
          @language_code = args[:language_code] if args.key?(:language_code)
          @phone_screenshots = args[:phone_screenshots] if args.key?(:phone_screenshots)
          @short_description = args[:short_description] if args.key?(:short_description)
          @tablet_regular_screenshots = args[:tablet_regular_screenshots] if args.key?(:tablet_regular_screenshots)
          @tablet_small_screenshots = args[:tablet_small_screenshots] if args.key?(:tablet_small_screenshots)
          @video = args[:video] if args.key?(:video)
        end
      end
      
      # The localized store listings of an app.
      class LocalizedStoreListings
        include Google::Apis::Core::Hashable
      
        # The default language code of the app. If a localized store listing is not
        # available for a given language, assets from the default language are used
        # instead.
        # Corresponds to the JSON property `defaultLanguageCode`
        # @return [String]
        attr_accessor :default_language_code
      
        # 
        # Corresponds to the JSON property `localizedStoreListings`
        # @return [Array<Google::Apis::AndroidpublisherV3::LocalizedStoreListing>]
        attr_accessor :localized_store_listings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @default_language_code = args[:default_language_code] if args.key?(:default_language_code)
          @localized_store_listings = args[:localized_store_listings] if args.key?(:localized_store_listings)
        end
      end
      
      # Localized text in given language.
      class LocalizedText
        include Google::Apis::Core::Hashable
      
        # Language localization code (a BCP-47 language tag; for example, "de-AT" for
        # Austrian German).
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # The text in the given language.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # Details about taxation and legal compliance for managed products.
      class ManagedProductTaxAndComplianceSettings
        include Google::Apis::Core::Hashable
      
        # Digital content or service classification for products distributed to users in
        # the European Economic Area (EEA). The withdrawal regime under EEA consumer
        # laws depends on this classification. Refer to the [Help Center article](https:/
        # /support.google.com/googleplay/android-developer/answer/10463498) for more
        # information.
        # Corresponds to the JSON property `eeaWithdrawalRightType`
        # @return [String]
        attr_accessor :eea_withdrawal_right_type
      
        # Whether this in-app product is declared as a product representing a tokenized
        # digital asset.
        # Corresponds to the JSON property `isTokenizedDigitalAsset`
        # @return [Boolean]
        attr_accessor :is_tokenized_digital_asset
        alias_method :is_tokenized_digital_asset?, :is_tokenized_digital_asset
      
        # Product tax category code to assign to the in-app product. Product tax
        # category determines the transaction tax rates applied to the product. Refer to
        # the [Help Center article](https://support.google.com/googleplay/android-
        # developer/answer/16408159) for more information.
        # Corresponds to the JSON property `productTaxCategoryCode`
        # @return [String]
        attr_accessor :product_tax_category_code
      
        # Regional age rating information. Currently this field is only supported for
        # region code `US`.
        # Corresponds to the JSON property `regionalProductAgeRatingInfos`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalProductAgeRatingInfo>]
        attr_accessor :regional_product_age_rating_infos
      
        # A mapping from region code to tax rate details. The keys are region codes as
        # defined by Unicode's "CLDR".
        # Corresponds to the JSON property `taxRateInfoByRegionCode`
        # @return [Hash<String,Google::Apis::AndroidpublisherV3::RegionalTaxRateInfo>]
        attr_accessor :tax_rate_info_by_region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eea_withdrawal_right_type = args[:eea_withdrawal_right_type] if args.key?(:eea_withdrawal_right_type)
          @is_tokenized_digital_asset = args[:is_tokenized_digital_asset] if args.key?(:is_tokenized_digital_asset)
          @product_tax_category_code = args[:product_tax_category_code] if args.key?(:product_tax_category_code)
          @regional_product_age_rating_infos = args[:regional_product_age_rating_infos] if args.key?(:regional_product_age_rating_infos)
          @tax_rate_info_by_region_code = args[:tax_rate_info_by_region_code] if args.key?(:tax_rate_info_by_region_code)
        end
      end
      
      # Request message for MigrateBasePlanPrices.
      class MigrateBasePlanPricesRequest
        include Google::Apis::Core::Hashable
      
        # Required. The unique base plan ID of the base plan to update prices on.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # Required. Package name of the parent app. Must be equal to the package_name
        # field on the Subscription resource.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The ID of the subscription to update. Must be equal to the
        # product_id field on the Subscription resource.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The regional prices to update.
        # Corresponds to the JSON property `regionalPriceMigrations`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalPriceMigrationConfig>]
        attr_accessor :regional_price_migrations
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionsVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :regions_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @regional_price_migrations = args[:regional_price_migrations] if args.key?(:regional_price_migrations)
          @regions_version = args[:regions_version] if args.key?(:regions_version)
        end
      end
      
      # Response message for MigrateBasePlanPrices.
      class MigrateBasePlanPricesResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Metadata of a module.
      class ModuleMetadata
        include Google::Apis::Core::Hashable
      
        # Indicates the delivery type (e.g. on-demand) of the module.
        # Corresponds to the JSON property `deliveryType`
        # @return [String]
        attr_accessor :delivery_type
      
        # Names of the modules that this module directly depends on. Each module
        # implicitly depends on the base module.
        # Corresponds to the JSON property `dependencies`
        # @return [Array<String>]
        attr_accessor :dependencies
      
        # Indicates the type of this feature module.
        # Corresponds to the JSON property `moduleType`
        # @return [String]
        attr_accessor :module_type
      
        # Module name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Targeting on the module level.
        # Corresponds to the JSON property `targeting`
        # @return [Google::Apis::AndroidpublisherV3::ModuleTargeting]
        attr_accessor :targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @delivery_type = args[:delivery_type] if args.key?(:delivery_type)
          @dependencies = args[:dependencies] if args.key?(:dependencies)
          @module_type = args[:module_type] if args.key?(:module_type)
          @name = args[:name] if args.key?(:name)
          @targeting = args[:targeting] if args.key?(:targeting)
        end
      end
      
      # Targeting on the module level.
      class ModuleTargeting
        include Google::Apis::Core::Hashable
      
        # Targeting for device features.
        # Corresponds to the JSON property `deviceFeatureTargeting`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeviceFeatureTargeting>]
        attr_accessor :device_feature_targeting
      
        # Targeting based on sdk version.
        # Corresponds to the JSON property `sdkVersionTargeting`
        # @return [Google::Apis::AndroidpublisherV3::SdkVersionTargeting]
        attr_accessor :sdk_version_targeting
      
        # Describes an inclusive/exclusive list of country codes that module targets.
        # Corresponds to the JSON property `userCountriesTargeting`
        # @return [Google::Apis::AndroidpublisherV3::UserCountriesTargeting]
        attr_accessor :user_countries_targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_feature_targeting = args[:device_feature_targeting] if args.key?(:device_feature_targeting)
          @sdk_version_targeting = args[:sdk_version_targeting] if args.key?(:sdk_version_targeting)
          @user_countries_targeting = args[:user_countries_targeting] if args.key?(:user_countries_targeting)
        end
      end
      
      # Represents an amount of money with its currency type.
      class Money
        include Google::Apis::Core::Hashable
      
        # The three-letter currency code defined in ISO 4217.
        # Corresponds to the JSON property `currencyCode`
        # @return [String]
        attr_accessor :currency_code
      
        # Number of nano (10^-9) units of the amount. The value must be between -999,999,
        # 999 and +999,999,999 inclusive. If `units` is positive, `nanos` must be
        # positive or zero. If `units` is zero, `nanos` can be positive, zero, or
        # negative. If `units` is negative, `nanos` must be negative or zero. For
        # example $-1.75 is represented as `units`=-1 and `nanos`=-750,000,000.
        # Corresponds to the JSON property `nanos`
        # @return [Fixnum]
        attr_accessor :nanos
      
        # The whole units of the amount. For example if `currencyCode` is `"USD"`, then
        # 1 unit is one US dollar.
        # Corresponds to the JSON property `units`
        # @return [Fixnum]
        attr_accessor :units
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @currency_code = args[:currency_code] if args.key?(:currency_code)
          @nanos = args[:nanos] if args.key?(:nanos)
          @units = args[:units] if args.key?(:units)
        end
      end
      
      # Represents a list of ABIs.
      class MultiAbi
        include Google::Apis::Core::Hashable
      
        # A list of targeted ABIs, as represented by the Android Platform
        # Corresponds to the JSON property `abi`
        # @return [Array<Google::Apis::AndroidpublisherV3::Abi>]
        attr_accessor :abi
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @abi = args[:abi] if args.key?(:abi)
        end
      end
      
      # Targeting based on multiple abis.
      class MultiAbiTargeting
        include Google::Apis::Core::Hashable
      
        # Targeting of other sibling directories that were in the Bundle. For main
        # splits this is targeting of other main splits.
        # Corresponds to the JSON property `alternatives`
        # @return [Array<Google::Apis::AndroidpublisherV3::MultiAbi>]
        attr_accessor :alternatives
      
        # Value of a multi abi.
        # Corresponds to the JSON property `value`
        # @return [Array<Google::Apis::AndroidpublisherV3::MultiAbi>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alternatives = args[:alternatives] if args.key?(:alternatives)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # An individual nested response to a policy question about an app. Nested
      # responses are like regular responses but without groups.
      class NestedPolicyResponse
        include Google::Apis::Core::Hashable
      
        # Responses that will only ever be a boolean.
        # Corresponds to the JSON property `booleanResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyBooleanResponse]
        attr_accessor :boolean_response
      
        # An uploaded document. Must be a single logical document (e.g. a financial
        # license).
        # Corresponds to the JSON property `documentResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyDocumentResponse]
        attr_accessor :document_response
      
        # Any response where multiple options can be chosen from several possibilities.
        # Corresponds to the JSON property `multipleChoiceResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyMultipleChoiceResponse]
        attr_accessor :multiple_choice_response
      
        # Required. ID of the question being answered.
        # Corresponds to the JSON property `questionId`
        # @return [String]
        attr_accessor :question_id
      
        # Any response where a single option is chosen from several possibilities.
        # Corresponds to the JSON property `singleChoiceResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicySingleChoiceResponse]
        attr_accessor :single_choice_response
      
        # Any response best encoded as a string. Includes URLs and multiline text fields.
        # Corresponds to the JSON property `stringResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyStringResponse]
        attr_accessor :string_response
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @boolean_response = args[:boolean_response] if args.key?(:boolean_response)
          @document_response = args[:document_response] if args.key?(:document_response)
          @multiple_choice_response = args[:multiple_choice_response] if args.key?(:multiple_choice_response)
          @question_id = args[:question_id] if args.key?(:question_id)
          @single_choice_response = args[:single_choice_response] if args.key?(:single_choice_response)
          @string_response = args[:string_response] if args.key?(:string_response)
        end
      end
      
      # Offer details information related to a purchase line item.
      class OfferDetails
        include Google::Apis::Core::Hashable
      
        # The base plan ID. Present for all base plan and offers.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # The offer ID. Only present for discounted offers.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # The latest offer tags associated with the offer. It includes tags inherited
        # from the base plan.
        # Corresponds to the JSON property `offerTags`
        # @return [Array<String>]
        attr_accessor :offer_tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @offer_tags = args[:offer_tags] if args.key?(:offer_tags)
        end
      end
      
      # Offer phase details.
      class OfferPhase
        include Google::Apis::Core::Hashable
      
        # Details about base price offer phase.
        # Corresponds to the JSON property `basePrice`
        # @return [Google::Apis::AndroidpublisherV3::BasePriceOfferPhase]
        attr_accessor :base_price
      
        # Details about free trial offer phase.
        # Corresponds to the JSON property `freeTrial`
        # @return [Google::Apis::AndroidpublisherV3::FreeTrialOfferPhase]
        attr_accessor :free_trial
      
        # Details about introductory price offer phase.
        # Corresponds to the JSON property `introductoryPrice`
        # @return [Google::Apis::AndroidpublisherV3::IntroductoryPriceOfferPhase]
        attr_accessor :introductory_price
      
        # Details about proration period offer phase.
        # Corresponds to the JSON property `prorationPeriod`
        # @return [Google::Apis::AndroidpublisherV3::ProrationPeriodOfferPhase]
        attr_accessor :proration_period
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_price = args[:base_price] if args.key?(:base_price)
          @free_trial = args[:free_trial] if args.key?(:free_trial)
          @introductory_price = args[:introductory_price] if args.key?(:introductory_price)
          @proration_period = args[:proration_period] if args.key?(:proration_period)
        end
      end
      
      # Details of a pricing phase for the entitlement period funded by this order.
      class OfferPhaseDetails
        include Google::Apis::Core::Hashable
      
        # Details of a base price pricing phase.
        # Corresponds to the JSON property `baseDetails`
        # @return [Google::Apis::AndroidpublisherV3::BaseDetails]
        attr_accessor :base_details
      
        # Details of a free trial pricing phase.
        # Corresponds to the JSON property `freeTrialDetails`
        # @return [Google::Apis::AndroidpublisherV3::FreeTrialDetails]
        attr_accessor :free_trial_details
      
        # Details of an introductory price pricing phase.
        # Corresponds to the JSON property `introductoryPriceDetails`
        # @return [Google::Apis::AndroidpublisherV3::IntroductoryPriceDetails]
        attr_accessor :introductory_price_details
      
        # Details of a proration period. A proration period can be a period calculated
        # during a plan change to cover existing entitlements (For more information, see
        # [Allow users to upgrade, downgrade, or change their subscription](https://
        # developer.android.com/google/play/billing/subscriptions#allow-users-change),
        # or a prorated period to align add-on renewal dates with the base (For more
        # information, see [Rules applicable for items in the purchase](https://
        # developer.android.com/google/play/billing/subscription-with-addons#rules-base-
        # addons)).
        # Corresponds to the JSON property `prorationPeriodDetails`
        # @return [Google::Apis::AndroidpublisherV3::ProrationPeriodDetails]
        attr_accessor :proration_period_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_details = args[:base_details] if args.key?(:base_details)
          @free_trial_details = args[:free_trial_details] if args.key?(:free_trial_details)
          @introductory_price_details = args[:introductory_price_details] if args.key?(:introductory_price_details)
          @proration_period_details = args[:proration_period_details] if args.key?(:proration_period_details)
        end
      end
      
      # Represents a custom tag specified for a product offer.
      class OfferTag
        include Google::Apis::Core::Hashable
      
        # Must conform with RFC-1034. That is, this string can only contain lower-case
        # letters (a-z), numbers (0-9), and hyphens (-), and be at most 20 characters.
        # Corresponds to the JSON property `tag`
        # @return [String]
        attr_accessor :tag
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @tag = args[:tag] if args.key?(:tag)
        end
      end
      
      # Additional context around subscriptions in ON_HOLD state.
      class OnHoldStateContext
        include Google::Apis::Core::Hashable
      
        # Context related to renewal declined scenario.
        # Corresponds to the JSON property `renewalDeclined`
        # @return [Google::Apis::AndroidpublisherV3::RenewalDeclinedContext]
        attr_accessor :renewal_declined
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @renewal_declined = args[:renewal_declined] if args.key?(:renewal_declined)
        end
      end
      
      # A single use promotion code.
      class OneTimeCode
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents a one-time transaction.
      class OneTimeExternalTransaction
        include Google::Apis::Core::Hashable
      
        # Input only. Provided during the call to Create. Retrieved from the client when
        # the alternative billing flow is launched.
        # Corresponds to the JSON property `externalTransactionToken`
        # @return [String]
        attr_accessor :external_transaction_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @external_transaction_token = args[:external_transaction_token] if args.key?(:external_transaction_token)
        end
      end
      
      # A single one-time product for an app.
      class OneTimeProduct
        include Google::Apis::Core::Hashable
      
        # Required. Set of localized title and description data. Must not have duplicate
        # entries with the same language_code.
        # Corresponds to the JSON property `listings`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductListing>]
        attr_accessor :listings
      
        # Optional. List of up to 20 custom tags specified for this one-time product,
        # and returned to the app through the billing library. Purchase options and
        # offers for this product will also receive these tags in the billing library.
        # Corresponds to the JSON property `offerTags`
        # @return [Array<Google::Apis::AndroidpublisherV3::OfferTag>]
        attr_accessor :offer_tags
      
        # Required. Immutable. Package name of the parent app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. Immutable. Unique product ID of the product. Unique within the
        # parent app. Product IDs must start with a number or lowercase letter, and can
        # contain numbers (0-9), lowercase letters (a-z), underscores (_), and periods (.
        # ).
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The set of purchase options for this one-time product.
        # Corresponds to the JSON property `purchaseOptions`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductPurchaseOption>]
        attr_accessor :purchase_options
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionsVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :regions_version
      
        # Countries where the purchase of this product is restricted to payment methods
        # registered in the same country. If empty, no payment location restrictions are
        # imposed.
        # Corresponds to the JSON property `restrictedPaymentCountries`
        # @return [Google::Apis::AndroidpublisherV3::RestrictedPaymentCountries]
        attr_accessor :restricted_payment_countries
      
        # Details about taxation, Google Play policy and legal compliance for one-time
        # products.
        # Corresponds to the JSON property `taxAndComplianceSettings`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductTaxAndComplianceSettings]
        attr_accessor :tax_and_compliance_settings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @listings = args[:listings] if args.key?(:listings)
          @offer_tags = args[:offer_tags] if args.key?(:offer_tags)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_options = args[:purchase_options] if args.key?(:purchase_options)
          @regions_version = args[:regions_version] if args.key?(:regions_version)
          @restricted_payment_countries = args[:restricted_payment_countries] if args.key?(:restricted_payment_countries)
          @tax_and_compliance_settings = args[:tax_and_compliance_settings] if args.key?(:tax_and_compliance_settings)
        end
      end
      
      # A purchase option that can be bought.
      class OneTimeProductBuyPurchaseOption
        include Google::Apis::Core::Hashable
      
        # Optional. Whether this purchase option will be available in legacy PBL flows
        # that do not support one-time products model. Up to one "buy" purchase option
        # can be marked as backwards compatible.
        # Corresponds to the JSON property `legacyCompatible`
        # @return [Boolean]
        attr_accessor :legacy_compatible
        alias_method :legacy_compatible?, :legacy_compatible
      
        # Optional. Whether this purchase option allows multi-quantity. Multi-quantity
        # allows buyer to purchase more than one item in a single checkout.
        # Corresponds to the JSON property `multiQuantityEnabled`
        # @return [Boolean]
        attr_accessor :multi_quantity_enabled
        alias_method :multi_quantity_enabled?, :multi_quantity_enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @legacy_compatible = args[:legacy_compatible] if args.key?(:legacy_compatible)
          @multi_quantity_enabled = args[:multi_quantity_enabled] if args.key?(:multi_quantity_enabled)
        end
      end
      
      # Configuration specific to discounted offers.
      class OneTimeProductDiscountedOffer
        include Google::Apis::Core::Hashable
      
        # Time when the offer will stop being available.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Optional. The number of times this offer can be redeemed. If unset or set to 0,
        # allows for unlimited offer redemptions. Otherwise must be a number between 1
        # and 50 inclusive.
        # Corresponds to the JSON property `redemptionLimit`
        # @return [Fixnum]
        attr_accessor :redemption_limit
      
        # Time when the offer will start being available.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_time = args[:end_time] if args.key?(:end_time)
          @redemption_limit = args[:redemption_limit] if args.key?(:redemption_limit)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # Configuration specific to game reward offers.
      class OneTimeProductGameRewardOffer
        include Google::Apis::Core::Hashable
      
        # Optional. The number of times this offer can be redeemed. If unset or set to 0,
        # allows for unlimited offer redemptions. Otherwise must be a number between 1
        # and 50 inclusive.
        # Corresponds to the JSON property `redemptionLimit`
        # @return [Fixnum]
        attr_accessor :redemption_limit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @redemption_limit = args[:redemption_limit] if args.key?(:redemption_limit)
        end
      end
      
      # Regional store listing for a one-time product.
      class OneTimeProductListing
        include Google::Apis::Core::Hashable
      
        # Required. The description of this product in the language of this listing. The
        # maximum length is 200 characters.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Required. The language of this listing, as defined by BCP-47, e.g., "en-US".
        # Corresponds to the JSON property `languageCode`
        # @return [String]
        attr_accessor :language_code
      
        # Required. The title of this product in the language of this listing. The
        # maximum length is 55 characters.
        # Corresponds to the JSON property `title`
        # @return [String]
        attr_accessor :title
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @language_code = args[:language_code] if args.key?(:language_code)
          @title = args[:title] if args.key?(:title)
        end
      end
      
      # A single offer for a one-time product.
      class OneTimeProductOffer
        include Google::Apis::Core::Hashable
      
        # Configuration specific to discounted offers.
        # Corresponds to the JSON property `discountedOffer`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductDiscountedOffer]
        attr_accessor :discounted_offer
      
        # Configuration specific to game reward offers.
        # Corresponds to the JSON property `gameRewardOffer`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductGameRewardOffer]
        attr_accessor :game_reward_offer
      
        # Required. Immutable. The ID of this product offer. Must be unique within the
        # purchase option. It must start with a number or lower-case letter, and can
        # only contain lower-case letters (a-z), numbers (0-9), and hyphens (-). The
        # maximum length is 63 characters.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Optional. List of up to 20 custom tags specified for this offer, and returned
        # to the app through the billing library.
        # Corresponds to the JSON property `offerTags`
        # @return [Array<Google::Apis::AndroidpublisherV3::OfferTag>]
        attr_accessor :offer_tags
      
        # Required. Immutable. The package name of the app the parent product belongs to.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Configuration specific to pre-order offers.
        # Corresponds to the JSON property `preOrderOffer`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductPreOrderOffer]
        attr_accessor :pre_order_offer
      
        # Required. Immutable. The ID of the parent product this offer belongs to.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. Immutable. The ID of the purchase option to which this offer is an
        # extension.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        # Set of regional pricing and availability information for this offer. Must not
        # have duplicate entries with the same region_code.
        # Corresponds to the JSON property `regionalPricingAndAvailabilityConfigs`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductOfferRegionalPricingAndAvailabilityConfig>]
        attr_accessor :regional_pricing_and_availability_configs
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionsVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :regions_version
      
        # Output only. The current state of this offer. This field cannot be changed by
        # updating the resource. Use the dedicated endpoints instead.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @discounted_offer = args[:discounted_offer] if args.key?(:discounted_offer)
          @game_reward_offer = args[:game_reward_offer] if args.key?(:game_reward_offer)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @offer_tags = args[:offer_tags] if args.key?(:offer_tags)
          @package_name = args[:package_name] if args.key?(:package_name)
          @pre_order_offer = args[:pre_order_offer] if args.key?(:pre_order_offer)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
          @regional_pricing_and_availability_configs = args[:regional_pricing_and_availability_configs] if args.key?(:regional_pricing_and_availability_configs)
          @regions_version = args[:regions_version] if args.key?(:regions_version)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # Options for one-time product offers without a regional price override.
      class OneTimeProductOfferNoPriceOverrideOptions
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Regional pricing and availability configuration for a one-time product offer.
      class OneTimeProductOfferRegionalPricingAndAvailabilityConfig
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `absoluteDiscount`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :absolute_discount
      
        # Required. The availability for this region.
        # Corresponds to the JSON property `availability`
        # @return [String]
        attr_accessor :availability
      
        # Options for one-time product offers without a regional price override.
        # Corresponds to the JSON property `noOverride`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductOfferNoPriceOverrideOptions]
        attr_accessor :no_override
      
        # Required. Region code this configuration applies to, as defined by ISO 3166-1
        # alpha-2, e.g., "US".
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # The percentage discount subtracted from the purchase option price, specified
        # as a fraction strictly larger than `0` and strictly smaller than `1`. For
        # example, a value of `0.8` represents an 80% discount, meaning that if the
        # purchase option price is $100, the offer price will be $20. The resulting
        # price will be rounded to the nearest billable unit (e.g. cents for USD). The
        # relative discount is considered invalid if the discounted price ends up being
        # smaller than the minimum price allowed in this region.
        # Corresponds to the JSON property `relativeDiscount`
        # @return [Float]
        attr_accessor :relative_discount
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @absolute_discount = args[:absolute_discount] if args.key?(:absolute_discount)
          @availability = args[:availability] if args.key?(:availability)
          @no_override = args[:no_override] if args.key?(:no_override)
          @region_code = args[:region_code] if args.key?(:region_code)
          @relative_discount = args[:relative_discount] if args.key?(:relative_discount)
        end
      end
      
      # Configuration specific to pre-order offers.
      class OneTimeProductPreOrderOffer
        include Google::Apis::Core::Hashable
      
        # Required. Time when the pre-order will stop being available.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Required. Immutable. Specifies how price changes affect pre-existing pre-
        # orders.
        # Corresponds to the JSON property `priceChangeBehavior`
        # @return [String]
        attr_accessor :price_change_behavior
      
        # Required. Time on which the product associated with the pre-order will be
        # released and the pre-order orders fulfilled.
        # Corresponds to the JSON property `releaseTime`
        # @return [String]
        attr_accessor :release_time
      
        # Required. Time when the pre-order will start being available.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_time = args[:end_time] if args.key?(:end_time)
          @price_change_behavior = args[:price_change_behavior] if args.key?(:price_change_behavior)
          @release_time = args[:release_time] if args.key?(:release_time)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # A single purchase option for a one-time product.
      class OneTimeProductPurchaseOption
        include Google::Apis::Core::Hashable
      
        # A purchase option that can be bought.
        # Corresponds to the JSON property `buyOption`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductBuyPurchaseOption]
        attr_accessor :buy_option
      
        # Pricing information for any new regions Play may launch in the future.
        # Corresponds to the JSON property `newRegionsConfig`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductPurchaseOptionNewRegionsConfig]
        attr_accessor :new_regions_config
      
        # Optional. List of up to 20 custom tags specified for this purchase option, and
        # returned to the app through the billing library. Offers for this purchase
        # option will also receive these tags in the billing library.
        # Corresponds to the JSON property `offerTags`
        # @return [Array<Google::Apis::AndroidpublisherV3::OfferTag>]
        attr_accessor :offer_tags
      
        # Required. Immutable. The unique identifier of this purchase option. Must be
        # unique within the one-time product. It must start with a number or lower-case
        # letter, and can only contain lower-case letters (a-z), numbers (0-9), and
        # hyphens (-). The maximum length is 63 characters.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        # Regional pricing and availability information for this purchase option.
        # Corresponds to the JSON property `regionalPricingAndAvailabilityConfigs`
        # @return [Array<Google::Apis::AndroidpublisherV3::OneTimeProductPurchaseOptionRegionalPricingAndAvailabilityConfig>]
        attr_accessor :regional_pricing_and_availability_configs
      
        # A purchase option that can be rented.
        # Corresponds to the JSON property `rentOption`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductRentPurchaseOption]
        attr_accessor :rent_option
      
        # Output only. The state of the purchase option, i.e., whether it's active. This
        # field cannot be changed by updating the resource. Use the dedicated endpoints
        # instead.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Details about taxation, Google Play policy and legal compliance for one-time
        # product purchase options.
        # Corresponds to the JSON property `taxAndComplianceSettings`
        # @return [Google::Apis::AndroidpublisherV3::PurchaseOptionTaxAndComplianceSettings]
        attr_accessor :tax_and_compliance_settings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @buy_option = args[:buy_option] if args.key?(:buy_option)
          @new_regions_config = args[:new_regions_config] if args.key?(:new_regions_config)
          @offer_tags = args[:offer_tags] if args.key?(:offer_tags)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
          @regional_pricing_and_availability_configs = args[:regional_pricing_and_availability_configs] if args.key?(:regional_pricing_and_availability_configs)
          @rent_option = args[:rent_option] if args.key?(:rent_option)
          @state = args[:state] if args.key?(:state)
          @tax_and_compliance_settings = args[:tax_and_compliance_settings] if args.key?(:tax_and_compliance_settings)
        end
      end
      
      # Pricing information for any new regions Play may launch in the future.
      class OneTimeProductPurchaseOptionNewRegionsConfig
        include Google::Apis::Core::Hashable
      
        # Required. The regional availability for the new regions config. When set to
        # AVAILABLE, the pricing information will be used for any new regions Play may
        # launch in the future.
        # Corresponds to the JSON property `availability`
        # @return [String]
        attr_accessor :availability
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `eurPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :eur_price
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `usdPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :usd_price
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @availability = args[:availability] if args.key?(:availability)
          @eur_price = args[:eur_price] if args.key?(:eur_price)
          @usd_price = args[:usd_price] if args.key?(:usd_price)
        end
      end
      
      # Regional pricing and availability configuration for a purchase option.
      class OneTimeProductPurchaseOptionRegionalPricingAndAvailabilityConfig
        include Google::Apis::Core::Hashable
      
        # The availability of the purchase option.
        # Corresponds to the JSON property `availability`
        # @return [String]
        attr_accessor :availability
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :price
      
        # Required. Region code this configuration applies to, as defined by ISO 3166-1
        # alpha-2, e.g., "US".
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @availability = args[:availability] if args.key?(:availability)
          @price = args[:price] if args.key?(:price)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # A purchase option that can be rented.
      class OneTimeProductRentPurchaseOption
        include Google::Apis::Core::Hashable
      
        # Optional. The amount of time the user has after starting consuming the
        # entitlement before it is revoked. Specified in ISO 8601 format.
        # Corresponds to the JSON property `expirationPeriod`
        # @return [String]
        attr_accessor :expiration_period
      
        # Required. The amount of time a user has the entitlement for. Starts at
        # purchase flow completion. Specified in ISO 8601 format.
        # Corresponds to the JSON property `rentalPeriod`
        # @return [String]
        attr_accessor :rental_period
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expiration_period = args[:expiration_period] if args.key?(:expiration_period)
          @rental_period = args[:rental_period] if args.key?(:rental_period)
        end
      end
      
      # Details about taxation, Google Play policy and legal compliance for one-time
      # products.
      class OneTimeProductTaxAndComplianceSettings
        include Google::Apis::Core::Hashable
      
        # Whether this one-time product is declared as a product representing a
        # tokenized digital asset.
        # Corresponds to the JSON property `isTokenizedDigitalAsset`
        # @return [Boolean]
        attr_accessor :is_tokenized_digital_asset
        alias_method :is_tokenized_digital_asset?, :is_tokenized_digital_asset
      
        # Product tax category code to assign to the one-time product. Product tax
        # category determines the transaction tax rates applied to the product. Refer to
        # the [Help Center article](https://support.google.com/googleplay/android-
        # developer/answer/16408159) for more information.
        # Corresponds to the JSON property `productTaxCategoryCode`
        # @return [String]
        attr_accessor :product_tax_category_code
      
        # Regional age rating information. Currently this field is only supported for
        # region code `US`.
        # Corresponds to the JSON property `regionalProductAgeRatingInfos`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalProductAgeRatingInfo>]
        attr_accessor :regional_product_age_rating_infos
      
        # Regional tax configuration.
        # Corresponds to the JSON property `regionalTaxConfigs`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalTaxConfig>]
        attr_accessor :regional_tax_configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_tokenized_digital_asset = args[:is_tokenized_digital_asset] if args.key?(:is_tokenized_digital_asset)
          @product_tax_category_code = args[:product_tax_category_code] if args.key?(:product_tax_category_code)
          @regional_product_age_rating_infos = args[:regional_product_age_rating_infos] if args.key?(:regional_product_age_rating_infos)
          @regional_tax_configs = args[:regional_tax_configs] if args.key?(:regional_tax_configs)
        end
      end
      
      # Details of a one-time purchase.
      class OneTimePurchaseDetails
        include Google::Apis::Core::Hashable
      
        # The offer ID of the one-time purchase offer.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Details of a pre-order purchase.
        # Corresponds to the JSON property `preorderDetails`
        # @return [Google::Apis::AndroidpublisherV3::PreorderDetails]
        attr_accessor :preorder_details
      
        # ID of the purchase option. This field is set for both purchase options and
        # variant offers. For purchase options, this ID identifies the purchase option
        # itself. For variant offers, this ID refers to the associated purchase option,
        # and in conjunction with offer_id it identifies the variant offer.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        # The number of items purchased (for multi-quantity item purchases).
        # Corresponds to the JSON property `quantity`
        # @return [Fixnum]
        attr_accessor :quantity
      
        # Details of a rental purchase.
        # Corresponds to the JSON property `rentalDetails`
        # @return [Google::Apis::AndroidpublisherV3::RentalDetails]
        attr_accessor :rental_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @preorder_details = args[:preorder_details] if args.key?(:preorder_details)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
          @quantity = args[:quantity] if args.key?(:quantity)
          @rental_details = args[:rental_details] if args.key?(:rental_details)
        end
      end
      
      # The Order resource encapsulates comprehensive information about a transaction
      # made on Google Play. It includes a variety of attributes that provide details
      # about the order itself, the products purchased, and the history of events
      # related to the order. The Orders APIs provide real-time access to your order
      # data within the Google Play ecosystem. You can retrieve detailed information
      # and metadata for both one-time and recurring orders, including transaction
      # details like charges, taxes, and refunds, as well as metadata such as pricing
      # phases for subscriptions. The Orders APIs let you automate tasks related to
      # order management, reducing the need for manual checks via the Play Developer
      # Console. The following are some of the use cases for this API: + Real-time
      # order data retrieval - Get order details and metadata immediately after a
      # purchase using an order ID. + Order update synchronization - Periodically sync
      # order updates to maintain an up-to-date record of order information. Note: +
      # The Orders API calls count towards your Play Developer API quota, which
      # defaults to 200K daily, and may be insufficient to sync extensive order
      # histories. + A maximum of 1000 orders can be retrieved per call. Using larger
      # page sizes is recommended to minimize quota usage. Check your quota in the
      # Cloud Console and request more if required.
      class Order
        include Google::Apis::Core::Hashable
      
        # Address information for the customer, for use in tax computation.
        # Corresponds to the JSON property `buyerAddress`
        # @return [Google::Apis::AndroidpublisherV3::BuyerAddress]
        attr_accessor :buyer_address
      
        # The time when the order was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `developerRevenueInBuyerCurrency`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :developer_revenue_in_buyer_currency
      
        # The time of the last event that occurred on the order.
        # Corresponds to the JSON property `lastEventTime`
        # @return [String]
        attr_accessor :last_event_time
      
        # The individual line items making up this order.
        # Corresponds to the JSON property `lineItems`
        # @return [Array<Google::Apis::AndroidpublisherV3::LineItem>]
        attr_accessor :line_items
      
        # Detailed information about the order at creation time.
        # Corresponds to the JSON property `orderDetails`
        # @return [Google::Apis::AndroidpublisherV3::OrderDetails]
        attr_accessor :order_details
      
        # Details about events which modified the order.
        # Corresponds to the JSON property `orderHistory`
        # @return [Google::Apis::AndroidpublisherV3::OrderHistory]
        attr_accessor :order_history
      
        # The order ID.
        # Corresponds to the JSON property `orderId`
        # @return [String]
        attr_accessor :order_id
      
        # Details relating to any Play Points applied to an order.
        # Corresponds to the JSON property `pointsDetails`
        # @return [Google::Apis::AndroidpublisherV3::PointsDetails]
        attr_accessor :points_details
      
        # The token provided to the user's device when the subscription or item was
        # purchased.
        # Corresponds to the JSON property `purchaseToken`
        # @return [String]
        attr_accessor :purchase_token
      
        # The originating sales channel of the order.
        # Corresponds to the JSON property `salesChannel`
        # @return [String]
        attr_accessor :sales_channel
      
        # The state of the order.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `tax`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :tax
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `total`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :total
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @buyer_address = args[:buyer_address] if args.key?(:buyer_address)
          @create_time = args[:create_time] if args.key?(:create_time)
          @developer_revenue_in_buyer_currency = args[:developer_revenue_in_buyer_currency] if args.key?(:developer_revenue_in_buyer_currency)
          @last_event_time = args[:last_event_time] if args.key?(:last_event_time)
          @line_items = args[:line_items] if args.key?(:line_items)
          @order_details = args[:order_details] if args.key?(:order_details)
          @order_history = args[:order_history] if args.key?(:order_history)
          @order_id = args[:order_id] if args.key?(:order_id)
          @points_details = args[:points_details] if args.key?(:points_details)
          @purchase_token = args[:purchase_token] if args.key?(:purchase_token)
          @sales_channel = args[:sales_channel] if args.key?(:sales_channel)
          @state = args[:state] if args.key?(:state)
          @tax = args[:tax] if args.key?(:tax)
          @total = args[:total] if args.key?(:total)
        end
      end
      
      # Detailed information about the order at creation time.
      class OrderDetails
        include Google::Apis::Core::Hashable
      
        # Indicates whether the listed price was tax inclusive or not.
        # Corresponds to the JSON property `taxInclusive`
        # @return [Boolean]
        attr_accessor :tax_inclusive
        alias_method :tax_inclusive?, :tax_inclusive
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @tax_inclusive = args[:tax_inclusive] if args.key?(:tax_inclusive)
        end
      end
      
      # Details about events which modified the order.
      class OrderHistory
        include Google::Apis::Core::Hashable
      
        # Details of when the order was canceled.
        # Corresponds to the JSON property `cancellationEvent`
        # @return [Google::Apis::AndroidpublisherV3::CancellationEvent]
        attr_accessor :cancellation_event
      
        # Details of the partial refund events for this order.
        # Corresponds to the JSON property `partialRefundEvents`
        # @return [Array<Google::Apis::AndroidpublisherV3::PartialRefundEvent>]
        attr_accessor :partial_refund_events
      
        # Details of when the order was processed.
        # Corresponds to the JSON property `processedEvent`
        # @return [Google::Apis::AndroidpublisherV3::ProcessedEvent]
        attr_accessor :processed_event
      
        # Details of when the order was fully refunded.
        # Corresponds to the JSON property `refundEvent`
        # @return [Google::Apis::AndroidpublisherV3::RefundEvent]
        attr_accessor :refund_event
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cancellation_event = args[:cancellation_event] if args.key?(:cancellation_event)
          @partial_refund_events = args[:partial_refund_events] if args.key?(:partial_refund_events)
          @processed_event = args[:processed_event] if args.key?(:processed_event)
          @refund_event = args[:refund_event] if args.key?(:refund_event)
        end
      end
      
      # Request for the orders.reviewrefund API.
      class OrdersReviewRefundRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Percentage of the In-App purchase the customer consumed, in
        # milliunits. Minimum: 0 Maximum: 100,000. For paid apps, this can be omitted.
        # Example : 45200 represents 45.2%.
        # Corresponds to the JSON property `consumptionPercentageMilliunits`
        # @return [Fixnum]
        attr_accessor :consumption_percentage_milliunits
      
        # Optional. List of events, each representing an instance where the user
        # consumed or used the purchased item or service. Lists with over 1000 items
        # will be rejected.
        # Corresponds to the JSON property `consumptionUsageEvents`
        # @return [Array<Google::Apis::AndroidpublisherV3::ConsumptionUsageEvent>]
        attr_accessor :consumption_usage_events
      
        # Required. The pending refund token included in the pending refund review
        # notification.
        # Corresponds to the JSON property `pendingRefundToken`
        # @return [String]
        attr_accessor :pending_refund_token
      
        # Required. Indicates your preference, based on your operational logic, as to
        # whether the Play Store should grant the refund.
        # Corresponds to the JSON property `refundPreference`
        # @return [String]
        attr_accessor :refund_preference
      
        # Required. Indicates whether you provided a free sample, trial, or information
        # about the functionality prior to the purchase.
        # Corresponds to the JSON property `sampleContentProvided`
        # @return [Boolean]
        attr_accessor :sample_content_provided
        alias_method :sample_content_provided?, :sample_content_provided
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @consumption_percentage_milliunits = args[:consumption_percentage_milliunits] if args.key?(:consumption_percentage_milliunits)
          @consumption_usage_events = args[:consumption_usage_events] if args.key?(:consumption_usage_events)
          @pending_refund_token = args[:pending_refund_token] if args.key?(:pending_refund_token)
          @refund_preference = args[:refund_preference] if args.key?(:refund_preference)
          @sample_content_provided = args[:sample_content_provided] if args.key?(:sample_content_provided)
        end
      end
      
      # Details of a recurring external transaction product which doesn't belong to
      # any other more specific category.
      class OtherRecurringProduct
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Pricing information for any new locations Play may launch in.
      class OtherRegionsBasePlanConfig
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `eurPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :eur_price
      
        # Whether the base plan is available for new subscribers in any new locations
        # Play may launch in. If not specified, this will default to false.
        # Corresponds to the JSON property `newSubscriberAvailability`
        # @return [Boolean]
        attr_accessor :new_subscriber_availability
        alias_method :new_subscriber_availability?, :new_subscriber_availability
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `usdPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :usd_price
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eur_price = args[:eur_price] if args.key?(:eur_price)
          @new_subscriber_availability = args[:new_subscriber_availability] if args.key?(:new_subscriber_availability)
          @usd_price = args[:usd_price] if args.key?(:usd_price)
        end
      end
      
      # Configuration for any new locations Play may launch in specified on a
      # subscription offer.
      class OtherRegionsSubscriptionOfferConfig
        include Google::Apis::Core::Hashable
      
        # Whether the subscription offer in any new locations Play may launch in the
        # future. If not specified, this will default to false.
        # Corresponds to the JSON property `otherRegionsNewSubscriberAvailability`
        # @return [Boolean]
        attr_accessor :other_regions_new_subscriber_availability
        alias_method :other_regions_new_subscriber_availability?, :other_regions_new_subscriber_availability
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @other_regions_new_subscriber_availability = args[:other_regions_new_subscriber_availability] if args.key?(:other_regions_new_subscriber_availability)
        end
      end
      
      # Configuration for any new locations Play may launch in for a single offer
      # phase.
      class OtherRegionsSubscriptionOfferPhaseConfig
        include Google::Apis::Core::Hashable
      
        # Pricing information for any new locations Play may launch in.
        # Corresponds to the JSON property `absoluteDiscounts`
        # @return [Google::Apis::AndroidpublisherV3::OtherRegionsSubscriptionOfferPhasePrices]
        attr_accessor :absolute_discounts
      
        # Represents the free price override configuration for any new locations Play
        # may launch for a single offer phase.
        # Corresponds to the JSON property `free`
        # @return [Google::Apis::AndroidpublisherV3::OtherRegionsSubscriptionOfferPhaseFreePriceOverride]
        attr_accessor :free
      
        # Pricing information for any new locations Play may launch in.
        # Corresponds to the JSON property `otherRegionsPrices`
        # @return [Google::Apis::AndroidpublisherV3::OtherRegionsSubscriptionOfferPhasePrices]
        attr_accessor :other_regions_prices
      
        # The percentage discount subtracted from the base plan price prorated over the
        # phase duration, specified as a fraction strictly larger than `0` and strictly
        # smaller than `1`. For example, a value of `0.8` represents an 80% discount,
        # meaning that if the prorated base plan price is $100, the offer price will be $
        # 20. The resulting price will be rounded to the nearest billable unit (e.g.
        # cents for USD). The relative discount is considered invalid if the discounted
        # price ends up being smaller than the minimum price allowed in any new
        # locations Play may launch in.
        # Corresponds to the JSON property `relativeDiscount`
        # @return [Float]
        attr_accessor :relative_discount
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @absolute_discounts = args[:absolute_discounts] if args.key?(:absolute_discounts)
          @free = args[:free] if args.key?(:free)
          @other_regions_prices = args[:other_regions_prices] if args.key?(:other_regions_prices)
          @relative_discount = args[:relative_discount] if args.key?(:relative_discount)
        end
      end
      
      # Represents the free price override configuration for any new locations Play
      # may launch for a single offer phase.
      class OtherRegionsSubscriptionOfferPhaseFreePriceOverride
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Pricing information for any new locations Play may launch in.
      class OtherRegionsSubscriptionOfferPhasePrices
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `eurPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :eur_price
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `usdPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :usd_price
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eur_price = args[:eur_price] if args.key?(:eur_price)
          @usd_price = args[:usd_price] if args.key?(:usd_price)
        end
      end
      
      # Information specific to an out of app purchase.
      class OutOfAppPurchaseContext
        include Google::Apis::Core::Hashable
      
        # User account identifier in the third-party service.
        # Corresponds to the JSON property `expiredExternalAccountIdentifiers`
        # @return [Google::Apis::AndroidpublisherV3::ExternalAccountIdentifiers]
        attr_accessor :expired_external_account_identifiers
      
        # The purchase token of the last expired subscription. This purchase token must
        # only be used to help identify the user if the link between the purchaseToken
        # and user is stored in your database. This cannot be used to call the Google
        # Developer API if it has been more than 60 days since expiry.
        # Corresponds to the JSON property `expiredPurchaseToken`
        # @return [String]
        attr_accessor :expired_purchase_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expired_external_account_identifiers = args[:expired_external_account_identifiers] if args.key?(:expired_external_account_identifiers)
          @expired_purchase_token = args[:expired_purchase_token] if args.key?(:expired_purchase_token)
        end
      end
      
      # Information about the current page. List operations that supports paging
      # return only one "page" of results. This protocol buffer message describes the
      # page that has been returned.
      class PageInfo
        include Google::Apis::Core::Hashable
      
        # Maximum number of results returned in one page. ! The number of results
        # included in the API response.
        # Corresponds to the JSON property `resultPerPage`
        # @return [Fixnum]
        attr_accessor :result_per_page
      
        # Index of the first result returned in the current page.
        # Corresponds to the JSON property `startIndex`
        # @return [Fixnum]
        attr_accessor :start_index
      
        # Total number of results available on the backend ! The total number of results
        # in the result set.
        # Corresponds to the JSON property `totalResults`
        # @return [Fixnum]
        attr_accessor :total_results
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @result_per_page = args[:result_per_page] if args.key?(:result_per_page)
          @start_index = args[:start_index] if args.key?(:start_index)
          @total_results = args[:total_results] if args.key?(:total_results)
        end
      end
      
      # Details of a paid app purchase.
      class PaidAppDetails
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # A partial refund of a transaction.
      class PartialRefund
        include Google::Apis::Core::Hashable
      
        # Required. A unique id distinguishing this partial refund. If the refund is
        # successful, subsequent refunds with the same id will fail. Must be unique
        # across refunds for one individual transaction.
        # Corresponds to the JSON property `refundId`
        # @return [String]
        attr_accessor :refund_id
      
        # Definition of a price, i.e. currency and units.
        # Corresponds to the JSON property `refundPreTaxAmount`
        # @return [Google::Apis::AndroidpublisherV3::Price]
        attr_accessor :refund_pre_tax_amount
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @refund_id = args[:refund_id] if args.key?(:refund_id)
          @refund_pre_tax_amount = args[:refund_pre_tax_amount] if args.key?(:refund_pre_tax_amount)
        end
      end
      
      # Details of the partial refund events for this order.
      class PartialRefundEvent
        include Google::Apis::Core::Hashable
      
        # The time when the partial refund was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The time when the partial refund was processed.
        # Corresponds to the JSON property `processTime`
        # @return [String]
        attr_accessor :process_time
      
        # Details for a partial or full refund.
        # Corresponds to the JSON property `refundDetails`
        # @return [Google::Apis::AndroidpublisherV3::RefundDetails]
        attr_accessor :refund_details
      
        # The state of the partial refund.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @process_time = args[:process_time] if args.key?(:process_time)
          @refund_details = args[:refund_details] if args.key?(:refund_details)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # Information specific to a subscription in paused state.
      class PausedStateContext
        include Google::Apis::Core::Hashable
      
        # Time at which the subscription will be automatically resumed.
        # Corresponds to the JSON property `autoResumeTime`
        # @return [String]
        attr_accessor :auto_resume_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_resume_time = args[:auto_resume_time] if args.key?(:auto_resume_time)
        end
      end
      
      # This is an indicator of whether there is a pending cancellation on the virtual
      # installment plan. The cancellation will happen only after the user finished
      # all committed payments.
      class PendingCancellation
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Information related to a plan transition.
      class PlanTransitionDetails
        include Google::Apis::Core::Hashable
      
        # [Required] The base plan ID to which this plan would be transitioned.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # The offer ID. Only present for discounted offers. This is only set if the
        # target plan is not a base plan.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # [Required] The product ID to which this plan would be transitioned, (for
        # example, 'monthly001').
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Information related to a scheduled plan transition.
        # Corresponds to the JSON property `transitionInfo`
        # @return [Google::Apis::AndroidpublisherV3::TransitionInfo]
        attr_accessor :transition_info
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @product_id = args[:product_id] if args.key?(:product_id)
          @transition_info = args[:transition_info] if args.key?(:transition_info)
        end
      end
      
      # Details relating to any Play Points applied to an order.
      class PointsDetails
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `pointsCouponValue`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :points_coupon_value
      
        # The percentage rate which the Play Points promotion reduces the cost by. E.g.
        # for a 100 points for $2 coupon, this is 500,000. Since $2 has an estimate of
        # 200 points, but the actual Points required, 100, is 50% of this, and 50% in
        # micros is 500,000. Between 0 and 1,000,000.
        # Corresponds to the JSON property `pointsDiscountRateMicros`
        # @return [Fixnum]
        attr_accessor :points_discount_rate_micros
      
        # ID unique to the play points offer in use for this order.
        # Corresponds to the JSON property `pointsOfferId`
        # @return [String]
        attr_accessor :points_offer_id
      
        # The number of Play Points applied in this order. E.g. for a 100 points for $2
        # coupon, this is 100. For coupon stacked with base offer, this is the total
        # points spent across both.
        # Corresponds to the JSON property `pointsSpent`
        # @return [Fixnum]
        attr_accessor :points_spent
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @points_coupon_value = args[:points_coupon_value] if args.key?(:points_coupon_value)
          @points_discount_rate_micros = args[:points_discount_rate_micros] if args.key?(:points_discount_rate_micros)
          @points_offer_id = args[:points_offer_id] if args.key?(:points_offer_id)
          @points_spent = args[:points_spent] if args.key?(:points_spent)
        end
      end
      
      # Responses that will only ever be a boolean.
      class PolicyBooleanResponse
        include Google::Apis::Core::Hashable
      
        # Required. Provided boolean value.
        # Corresponds to the JSON property `value`
        # @return [Boolean]
        attr_accessor :value
        alias_method :value?, :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # An uploaded document. Must be a single logical document (e.g. a financial
      # license).
      class PolicyDocumentResponse
        include Google::Apis::Core::Hashable
      
        # Required. ID of the uploaded document.
        # Corresponds to the JSON property `documentId`
        # @return [String]
        attr_accessor :document_id
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `expiryDate`
        # @return [Google::Apis::AndroidpublisherV3::Date]
        attr_accessor :expiry_date
      
        # Optional. True if confirmed that the document does not have an expiry date.
        # Corresponds to the JSON property `nonExpiring`
        # @return [Boolean]
        attr_accessor :non_expiring
        alias_method :non_expiring?, :non_expiring
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @document_id = args[:document_id] if args.key?(:document_id)
          @expiry_date = args[:expiry_date] if args.key?(:expiry_date)
          @non_expiring = args[:non_expiring] if args.key?(:non_expiring)
        end
      end
      
      # A repeated group of responses.
      class PolicyGroupResponse
        include Google::Apis::Core::Hashable
      
        # Optional. Groups of responses to questions.
        # Corresponds to the JSON property `groups`
        # @return [Array<Google::Apis::AndroidpublisherV3::Group>]
        attr_accessor :groups
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @groups = args[:groups] if args.key?(:groups)
        end
      end
      
      # A group of responses each identified by a distinct key within an allowed set.
      class PolicyKeyedGroupResponse
        include Google::Apis::Core::Hashable
      
        # Optional. Groups of responses to questions. Each KeyedGroup.key must be unique
        # within this list.
        # Corresponds to the JSON property `groups`
        # @return [Array<Google::Apis::AndroidpublisherV3::KeyedGroup>]
        attr_accessor :groups
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @groups = args[:groups] if args.key?(:groups)
        end
      end
      
      # Any response where multiple options can be chosen from several possibilities.
      class PolicyMultipleChoiceResponse
        include Google::Apis::Core::Hashable
      
        # Optional. Provided values.
        # Corresponds to the JSON property `values`
        # @return [Array<String>]
        attr_accessor :values
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @values = args[:values] if args.key?(:values)
        end
      end
      
      # An individual response (answer) to a policy question about an app.
      class PolicyResponse
        include Google::Apis::Core::Hashable
      
        # Responses that will only ever be a boolean.
        # Corresponds to the JSON property `booleanResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyBooleanResponse]
        attr_accessor :boolean_response
      
        # An uploaded document. Must be a single logical document (e.g. a financial
        # license).
        # Corresponds to the JSON property `documentResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyDocumentResponse]
        attr_accessor :document_response
      
        # A repeated group of responses.
        # Corresponds to the JSON property `groupResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyGroupResponse]
        attr_accessor :group_response
      
        # A group of responses each identified by a distinct key within an allowed set.
        # Corresponds to the JSON property `keyedGroupResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyKeyedGroupResponse]
        attr_accessor :keyed_group_response
      
        # Any response where multiple options can be chosen from several possibilities.
        # Corresponds to the JSON property `multipleChoiceResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyMultipleChoiceResponse]
        attr_accessor :multiple_choice_response
      
        # Required. ID of the question being answered.
        # Corresponds to the JSON property `questionId`
        # @return [String]
        attr_accessor :question_id
      
        # Any response where a single option is chosen from several possibilities.
        # Corresponds to the JSON property `singleChoiceResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicySingleChoiceResponse]
        attr_accessor :single_choice_response
      
        # Any response best encoded as a string. Includes URLs and multiline text fields.
        # Corresponds to the JSON property `stringResponse`
        # @return [Google::Apis::AndroidpublisherV3::PolicyStringResponse]
        attr_accessor :string_response
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @boolean_response = args[:boolean_response] if args.key?(:boolean_response)
          @document_response = args[:document_response] if args.key?(:document_response)
          @group_response = args[:group_response] if args.key?(:group_response)
          @keyed_group_response = args[:keyed_group_response] if args.key?(:keyed_group_response)
          @multiple_choice_response = args[:multiple_choice_response] if args.key?(:multiple_choice_response)
          @question_id = args[:question_id] if args.key?(:question_id)
          @single_choice_response = args[:single_choice_response] if args.key?(:single_choice_response)
          @string_response = args[:string_response] if args.key?(:string_response)
        end
      end
      
      # Any response where a single option is chosen from several possibilities.
      class PolicySingleChoiceResponse
        include Google::Apis::Core::Hashable
      
        # Required. Provided value.
        # Corresponds to the JSON property `value`
        # @return [String]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Any response best encoded as a string. Includes URLs and multiline text fields.
      class PolicyStringResponse
        include Google::Apis::Core::Hashable
      
        # Required. Provided string value.
        # Corresponds to the JSON property `value`
        # @return [String]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Details of a pre-order purchase.
      class PreorderDetails
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Offer details information related to a preorder line item.
      class PreorderOfferDetails
        include Google::Apis::Core::Hashable
      
        # The time when a preordered item is released for a preorder purchase.
        # Corresponds to the JSON property `preorderReleaseTime`
        # @return [String]
        attr_accessor :preorder_release_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @preorder_release_time = args[:preorder_release_time] if args.key?(:preorder_release_time)
        end
      end
      
      # Represents a base plan that does not automatically renew at the end of the
      # base plan, and must be manually renewed by the user.
      class PrepaidBasePlanType
        include Google::Apis::Core::Hashable
      
        # Required. Immutable. Subscription period, specified in ISO 8601 format. For a
        # list of acceptable billing periods, refer to the help center. The duration is
        # immutable after the base plan is created.
        # Corresponds to the JSON property `billingPeriodDuration`
        # @return [String]
        attr_accessor :billing_period_duration
      
        # Whether users should be able to extend this prepaid base plan in Google Play
        # surfaces. Defaults to TIME_EXTENSION_ACTIVE if not specified.
        # Corresponds to the JSON property `timeExtension`
        # @return [String]
        attr_accessor :time_extension
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @billing_period_duration = args[:billing_period_duration] if args.key?(:billing_period_duration)
          @time_extension = args[:time_extension] if args.key?(:time_extension)
        end
      end
      
      # Information related to a prepaid plan.
      class PrepaidPlan
        include Google::Apis::Core::Hashable
      
        # If present, this is the time after which top up purchases are allowed for the
        # prepaid plan. Will not be present for expired prepaid plans.
        # Corresponds to the JSON property `allowExtendAfterTime`
        # @return [String]
        attr_accessor :allow_extend_after_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_extend_after_time = args[:allow_extend_after_time] if args.key?(:allow_extend_after_time)
        end
      end
      
      # Definition of a price, i.e. currency and units.
      class Price
        include Google::Apis::Core::Hashable
      
        # 3 letter Currency code, as defined by ISO 4217. See java/com/google/common/
        # money/CurrencyCode.java
        # Corresponds to the JSON property `currency`
        # @return [String]
        attr_accessor :currency
      
        # Price in 1/million of the currency base unit, represented as a string.
        # Corresponds to the JSON property `priceMicros`
        # @return [String]
        attr_accessor :price_micros
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @currency = args[:currency] if args.key?(:currency)
          @price_micros = args[:price_micros] if args.key?(:price_micros)
        end
      end
      
      # Information related to a price step-up that requires user consent.
      class PriceStepUpConsentDetails
        include Google::Apis::Core::Hashable
      
        # The deadline by which the user must provide consent. If consent is not
        # provided by this time, the subscription will be canceled.
        # Corresponds to the JSON property `consentDeadlineTime`
        # @return [String]
        attr_accessor :consent_deadline_time
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `newPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :new_price
      
        # Output only. The state of the price step-up consent.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @consent_deadline_time = args[:consent_deadline_time] if args.key?(:consent_deadline_time)
          @new_price = args[:new_price] if args.key?(:new_price)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # Details of when the order was processed.
      class ProcessedEvent
        include Google::Apis::Core::Hashable
      
        # The time when the order was processed.
        # Corresponds to the JSON property `eventTime`
        # @return [String]
        attr_accessor :event_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @event_time = args[:event_time] if args.key?(:event_time)
        end
      end
      
      # Contains item-level info for a ProductPurchaseV2.
      class ProductLineItem
        include Google::Apis::Core::Hashable
      
        # The purchased product ID (for example, 'monthly001').
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Offer details information related to a purchase line item.
        # Corresponds to the JSON property `productOfferDetails`
        # @return [Google::Apis::AndroidpublisherV3::ProductOfferDetails]
        attr_accessor :product_offer_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @product_id = args[:product_id] if args.key?(:product_id)
          @product_offer_details = args[:product_offer_details] if args.key?(:product_offer_details)
        end
      end
      
      # Offer details information related to a purchase line item.
      class ProductOfferDetails
        include Google::Apis::Core::Hashable
      
        # Output only. The consumption state of the purchase.
        # Corresponds to the JSON property `consumptionState`
        # @return [String]
        attr_accessor :consumption_state
      
        # The offer ID. Only present for offers.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # The latest offer tags associated with the offer. It includes tags inherited
        # from the purchase option.
        # Corresponds to the JSON property `offerTags`
        # @return [Array<String>]
        attr_accessor :offer_tags
      
        # The per-transaction offer token used to make this purchase line item.
        # Corresponds to the JSON property `offerToken`
        # @return [String]
        attr_accessor :offer_token
      
        # Offer details information related to a preorder line item.
        # Corresponds to the JSON property `preorderOfferDetails`
        # @return [Google::Apis::AndroidpublisherV3::PreorderOfferDetails]
        attr_accessor :preorder_offer_details
      
        # The purchase option ID.
        # Corresponds to the JSON property `purchaseOptionId`
        # @return [String]
        attr_accessor :purchase_option_id
      
        # The quantity associated with the purchase of the inapp product.
        # Corresponds to the JSON property `quantity`
        # @return [Fixnum]
        attr_accessor :quantity
      
        # The quantity eligible for refund, i.e. quantity that hasn't been refunded. The
        # value reflects quantity-based partial refunds and full refunds.
        # Corresponds to the JSON property `refundableQuantity`
        # @return [Fixnum]
        attr_accessor :refundable_quantity
      
        # Offer details information related to a rental line item.
        # Corresponds to the JSON property `rentOfferDetails`
        # @return [Google::Apis::AndroidpublisherV3::RentOfferDetails]
        attr_accessor :rent_offer_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @consumption_state = args[:consumption_state] if args.key?(:consumption_state)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @offer_tags = args[:offer_tags] if args.key?(:offer_tags)
          @offer_token = args[:offer_token] if args.key?(:offer_token)
          @preorder_offer_details = args[:preorder_offer_details] if args.key?(:preorder_offer_details)
          @purchase_option_id = args[:purchase_option_id] if args.key?(:purchase_option_id)
          @quantity = args[:quantity] if args.key?(:quantity)
          @refundable_quantity = args[:refundable_quantity] if args.key?(:refundable_quantity)
          @rent_offer_details = args[:rent_offer_details] if args.key?(:rent_offer_details)
        end
      end
      
      # A ProductPurchase resource indicates the status of a user's inapp product
      # purchase.
      class ProductPurchase
        include Google::Apis::Core::Hashable
      
        # The acknowledgement state of the inapp product. Possible values are: 0. Yet to
        # be acknowledged 1. Acknowledged
        # Corresponds to the JSON property `acknowledgementState`
        # @return [Fixnum]
        attr_accessor :acknowledgement_state
      
        # The consumption state of the inapp product. Possible values are: 0. Yet to be
        # consumed 1. Consumed
        # Corresponds to the JSON property `consumptionState`
        # @return [Fixnum]
        attr_accessor :consumption_state
      
        # A developer-specified string that contains supplemental information about an
        # order.
        # Corresponds to the JSON property `developerPayload`
        # @return [String]
        attr_accessor :developer_payload
      
        # This kind represents an inappPurchase object in the androidpublisher service.
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # An obfuscated version of the id that is uniquely associated with the user's
        # account in your app. Only present if specified using https://developer.android.
        # com/reference/com/android/billingclient/api/BillingFlowParams.Builder#
        # setobfuscatedaccountid when the purchase was made.
        # Corresponds to the JSON property `obfuscatedExternalAccountId`
        # @return [String]
        attr_accessor :obfuscated_external_account_id
      
        # An obfuscated version of the id that is uniquely associated with the user's
        # profile in your app. Only present if specified using https://developer.android.
        # com/reference/com/android/billingclient/api/BillingFlowParams.Builder#
        # setobfuscatedprofileid when the purchase was made.
        # Corresponds to the JSON property `obfuscatedExternalProfileId`
        # @return [String]
        attr_accessor :obfuscated_external_profile_id
      
        # The order id associated with the purchase of the inapp product.
        # Corresponds to the JSON property `orderId`
        # @return [String]
        attr_accessor :order_id
      
        # The inapp product SKU. May not be present.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # The purchase state of the order. Possible values are: 0. Purchased 1. Canceled
        # 2. Pending
        # Corresponds to the JSON property `purchaseState`
        # @return [Fixnum]
        attr_accessor :purchase_state
      
        # The time the product was purchased, in milliseconds since the epoch (Jan 1,
        # 1970).
        # Corresponds to the JSON property `purchaseTimeMillis`
        # @return [Fixnum]
        attr_accessor :purchase_time_millis
      
        # The purchase token generated to identify this purchase. May not be present.
        # Corresponds to the JSON property `purchaseToken`
        # @return [String]
        attr_accessor :purchase_token
      
        # The type of purchase of the inapp product. This field is only set if this
        # purchase was not made using the standard in-app billing flow. Possible values
        # are: 0. Test (i.e. purchased from a license testing account) 1. Promo (i.e.
        # purchased using a promo code). Does not include Play Points purchases. 2.
        # Rewarded (i.e. from watching a video ad instead of paying)
        # Corresponds to the JSON property `purchaseType`
        # @return [Fixnum]
        attr_accessor :purchase_type
      
        # The quantity associated with the purchase of the inapp product. If not present,
        # the quantity is 1.
        # Corresponds to the JSON property `quantity`
        # @return [Fixnum]
        attr_accessor :quantity
      
        # The quantity eligible for refund, i.e. quantity that hasn't been refunded. The
        # value reflects quantity-based partial refunds and full refunds.
        # Corresponds to the JSON property `refundableQuantity`
        # @return [Fixnum]
        attr_accessor :refundable_quantity
      
        # ISO 3166-1 alpha-2 billing region code of the user at the time the product was
        # granted.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @acknowledgement_state = args[:acknowledgement_state] if args.key?(:acknowledgement_state)
          @consumption_state = args[:consumption_state] if args.key?(:consumption_state)
          @developer_payload = args[:developer_payload] if args.key?(:developer_payload)
          @kind = args[:kind] if args.key?(:kind)
          @obfuscated_external_account_id = args[:obfuscated_external_account_id] if args.key?(:obfuscated_external_account_id)
          @obfuscated_external_profile_id = args[:obfuscated_external_profile_id] if args.key?(:obfuscated_external_profile_id)
          @order_id = args[:order_id] if args.key?(:order_id)
          @product_id = args[:product_id] if args.key?(:product_id)
          @purchase_state = args[:purchase_state] if args.key?(:purchase_state)
          @purchase_time_millis = args[:purchase_time_millis] if args.key?(:purchase_time_millis)
          @purchase_token = args[:purchase_token] if args.key?(:purchase_token)
          @purchase_type = args[:purchase_type] if args.key?(:purchase_type)
          @quantity = args[:quantity] if args.key?(:quantity)
          @refundable_quantity = args[:refundable_quantity] if args.key?(:refundable_quantity)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # A ProductPurchaseV2 resource indicates the status of a user's inapp product
      # purchase.
      class ProductPurchaseV2
        include Google::Apis::Core::Hashable
      
        # Output only. The acknowledgement state of the purchase.
        # Corresponds to the JSON property `acknowledgementState`
        # @return [String]
        attr_accessor :acknowledgement_state
      
        # This kind represents a ProductPurchaseV2 object in the androidpublisher
        # service.
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # An obfuscated version of the id that is uniquely associated with the user's
        # account in your app. Only present if specified using https://developer.android.
        # com/reference/com/android/billingclient/api/BillingFlowParams.Builder#
        # setobfuscatedaccountid when the purchase was made.
        # Corresponds to the JSON property `obfuscatedExternalAccountId`
        # @return [String]
        attr_accessor :obfuscated_external_account_id
      
        # An obfuscated version of the id that is uniquely associated with the user's
        # profile in your app. Only present if specified using https://developer.android.
        # com/reference/com/android/billingclient/api/BillingFlowParams.Builder#
        # setobfuscatedprofileid when the purchase was made.
        # Corresponds to the JSON property `obfuscatedExternalProfileId`
        # @return [String]
        attr_accessor :obfuscated_external_profile_id
      
        # The order id associated with the purchase of the inapp product. May not be set
        # if there is no order associated with the purchase.
        # Corresponds to the JSON property `orderId`
        # @return [String]
        attr_accessor :order_id
      
        # Contains item-level info for a ProductPurchaseV2.
        # Corresponds to the JSON property `productLineItem`
        # @return [Array<Google::Apis::AndroidpublisherV3::ProductLineItem>]
        attr_accessor :product_line_item
      
        # The time when the purchase was successful, i.e., when the PurchaseState has
        # changed to PURCHASED. This field will not be present until the payment is
        # complete. For example, if the user initiated a pending transaction (https://
        # developer.android.com/google/play/billing/integrate#pending), this field will
        # not be populated until the user successfully completes the steps required to
        # complete the transaction.
        # Corresponds to the JSON property `purchaseCompletionTime`
        # @return [String]
        attr_accessor :purchase_completion_time
      
        # Context about the purchase state.
        # Corresponds to the JSON property `purchaseStateContext`
        # @return [Google::Apis::AndroidpublisherV3::PurchaseStateContext]
        attr_accessor :purchase_state_context
      
        # ISO 3166-1 alpha-2 billing region code of the user at the time the product was
        # granted.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # Context about a test purchase.
        # Corresponds to the JSON property `testPurchaseContext`
        # @return [Google::Apis::AndroidpublisherV3::TestPurchaseContext]
        attr_accessor :test_purchase_context
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @acknowledgement_state = args[:acknowledgement_state] if args.key?(:acknowledgement_state)
          @kind = args[:kind] if args.key?(:kind)
          @obfuscated_external_account_id = args[:obfuscated_external_account_id] if args.key?(:obfuscated_external_account_id)
          @obfuscated_external_profile_id = args[:obfuscated_external_profile_id] if args.key?(:obfuscated_external_profile_id)
          @order_id = args[:order_id] if args.key?(:order_id)
          @product_line_item = args[:product_line_item] if args.key?(:product_line_item)
          @purchase_completion_time = args[:purchase_completion_time] if args.key?(:purchase_completion_time)
          @purchase_state_context = args[:purchase_state_context] if args.key?(:purchase_state_context)
          @region_code = args[:region_code] if args.key?(:region_code)
          @test_purchase_context = args[:test_purchase_context] if args.key?(:test_purchase_context)
        end
      end
      
      # Request for the product.purchases.acknowledge API.
      class ProductPurchasesAcknowledgeRequest
        include Google::Apis::Core::Hashable
      
        # Payload to attach to the purchase.
        # Corresponds to the JSON property `developerPayload`
        # @return [String]
        attr_accessor :developer_payload
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @developer_payload = args[:developer_payload] if args.key?(:developer_payload)
        end
      end
      
      # Details of a proration period. A proration period can be a period calculated
      # during a plan change to cover existing entitlements (For more information, see
      # [Allow users to upgrade, downgrade, or change their subscription](https://
      # developer.android.com/google/play/billing/subscriptions#allow-users-change),
      # or a prorated period to align add-on renewal dates with the base (For more
      # information, see [Rules applicable for items in the purchase](https://
      # developer.android.com/google/play/billing/subscription-with-addons#rules-base-
      # addons)).
      class ProrationPeriodDetails
        include Google::Apis::Core::Hashable
      
        # Represent the original offer phase from the purchased the line item if the
        # proration period contains any of them. For example, a proration period from
        # CHARGE_FULL_PRICE plan change may merge the 1st offer phase of the
        # subscription offer of the new product user purchased. In this case, the
        # original offer phase will be set here.
        # Corresponds to the JSON property `originalOfferPhase`
        # @return [String]
        attr_accessor :original_offer_phase
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @original_offer_phase = args[:original_offer_phase] if args.key?(:original_offer_phase)
        end
      end
      
      # Details about proration period offer phase.
      class ProrationPeriodOfferPhase
        include Google::Apis::Core::Hashable
      
        # The original offer phase type before the proration period. Only set when the
        # proration period is updated from an existing offer phase.
        # Corresponds to the JSON property `originalOfferPhaseType`
        # @return [String]
        attr_accessor :original_offer_phase_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @original_offer_phase_type = args[:original_offer_phase_type] if args.key?(:original_offer_phase_type)
        end
      end
      
      # Details about taxation, Google Play policy and legal compliance for one-time
      # product purchase options.
      class PurchaseOptionTaxAndComplianceSettings
        include Google::Apis::Core::Hashable
      
        # Optional. Digital content or service classification for products distributed
        # to users in eligible regions. If unset, it defaults to `
        # WITHDRAWAL_RIGHT_DIGITAL_CONTENT`. Refer to the [Help Center article](https://
        # support.google.com/googleplay/android-developer/answer/10463498) for more
        # information.
        # Corresponds to the JSON property `withdrawalRightType`
        # @return [String]
        attr_accessor :withdrawal_right_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @withdrawal_right_type = args[:withdrawal_right_type] if args.key?(:withdrawal_right_type)
        end
      end
      
      # Context about the purchase state.
      class PurchaseStateContext
        include Google::Apis::Core::Hashable
      
        # Output only. The purchase state of the purchase.
        # Corresponds to the JSON property `purchaseState`
        # @return [String]
        attr_accessor :purchase_state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @purchase_state = args[:purchase_state] if args.key?(:purchase_state)
        end
      end
      
      # Defines a RAM selector for a device.
      class RamSelector
        include Google::Apis::Core::Hashable
      
        # This will match any device that has less than or equal
        # ram_mb_less_than_or_equal mb of RAM.
        # Corresponds to the JSON property `ramMbLessThanOrEqual`
        # @return [Fixnum]
        attr_accessor :ram_mb_less_than_or_equal
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ram_mb_less_than_or_equal = args[:ram_mb_less_than_or_equal] if args.key?(:ram_mb_less_than_or_equal)
        end
      end
      
      # Metadata about a recently updated app.
      class RecentAppView
        include Google::Apis::Core::Hashable
      
        # LINT.IfChange A view of a Google Play app within the Catalog Export for app
        # stores.
        # Corresponds to the JSON property `appView`
        # @return [Google::Apis::AndroidpublisherV3::CatalogAppView]
        attr_accessor :app_view
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @app_view = args[:app_view] if args.key?(:app_view)
        end
      end
      
      # A recent update event.
      class RecentUpdateEvent
        include Google::Apis::Core::Hashable
      
        # The timestamp of the update.
        # Corresponds to the JSON property `eventTime`
        # @return [String]
        attr_accessor :event_time
      
        # The package name of the app.
        # Corresponds to the JSON property `playAppPackageName`
        # @return [String]
        attr_accessor :play_app_package_name
      
        # The type of the update event.
        # Corresponds to the JSON property `updateType`
        # @return [String]
        attr_accessor :update_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @event_time = args[:event_time] if args.key?(:event_time)
          @play_app_package_name = args[:play_app_package_name] if args.key?(:play_app_package_name)
          @update_type = args[:update_type] if args.key?(:update_type)
        end
      end
      
      # Represents a transaction that is part of a recurring series of payments. This
      # can be a subscription or a one-time product with multiple payments (such as
      # preorder).
      class RecurringExternalTransaction
        include Google::Apis::Core::Hashable
      
        # Details of an external subscription.
        # Corresponds to the JSON property `externalSubscription`
        # @return [Google::Apis::AndroidpublisherV3::ExternalSubscription]
        attr_accessor :external_subscription
      
        # Input only. Provided during the call to Create. Retrieved from the client when
        # the alternative billing flow is launched. Required only for the initial
        # purchase.
        # Corresponds to the JSON property `externalTransactionToken`
        # @return [String]
        attr_accessor :external_transaction_token
      
        # The external transaction id of the first transaction of this recurring series
        # of transactions. For example, for a subscription this would be the transaction
        # id of the first payment. Required when creating recurring external
        # transactions.
        # Corresponds to the JSON property `initialExternalTransactionId`
        # @return [String]
        attr_accessor :initial_external_transaction_id
      
        # Input only. Provided during the call to Create. Must only be used when
        # migrating a subscription from manual monthly reporting to automated reporting.
        # Corresponds to the JSON property `migratedTransactionProgram`
        # @return [String]
        attr_accessor :migrated_transaction_program
      
        # Details of a recurring external transaction product which doesn't belong to
        # any other more specific category.
        # Corresponds to the JSON property `otherRecurringProduct`
        # @return [Google::Apis::AndroidpublisherV3::OtherRecurringProduct]
        attr_accessor :other_recurring_product
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @external_subscription = args[:external_subscription] if args.key?(:external_subscription)
          @external_transaction_token = args[:external_transaction_token] if args.key?(:external_transaction_token)
          @initial_external_transaction_id = args[:initial_external_transaction_id] if args.key?(:initial_external_transaction_id)
          @migrated_transaction_program = args[:migrated_transaction_program] if args.key?(:migrated_transaction_program)
          @other_recurring_product = args[:other_recurring_product] if args.key?(:other_recurring_product)
        end
      end
      
      # Details for a partial or full refund.
      class RefundDetails
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `tax`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :tax
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `total`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :total
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @tax = args[:tax] if args.key?(:tax)
          @total = args[:total] if args.key?(:total)
        end
      end
      
      # Details of when the order was fully refunded.
      class RefundEvent
        include Google::Apis::Core::Hashable
      
        # The time when the order was fully refunded.
        # Corresponds to the JSON property `eventTime`
        # @return [String]
        attr_accessor :event_time
      
        # Details for a partial or full refund.
        # Corresponds to the JSON property `refundDetails`
        # @return [Google::Apis::AndroidpublisherV3::RefundDetails]
        attr_accessor :refund_details
      
        # The reason the order was refunded.
        # Corresponds to the JSON property `refundReason`
        # @return [String]
        attr_accessor :refund_reason
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @event_time = args[:event_time] if args.key?(:event_time)
          @refund_details = args[:refund_details] if args.key?(:refund_details)
          @refund_reason = args[:refund_reason] if args.key?(:refund_reason)
        end
      end
      
      # A request to refund an existing external transaction.
      class RefundExternalTransactionRequest
        include Google::Apis::Core::Hashable
      
        # A full refund of the remaining amount of a transaction.
        # Corresponds to the JSON property `fullRefund`
        # @return [Google::Apis::AndroidpublisherV3::FullRefund]
        attr_accessor :full_refund
      
        # A partial refund of a transaction.
        # Corresponds to the JSON property `partialRefund`
        # @return [Google::Apis::AndroidpublisherV3::PartialRefund]
        attr_accessor :partial_refund
      
        # Required. The time that the transaction was refunded.
        # Corresponds to the JSON property `refundTime`
        # @return [String]
        attr_accessor :refund_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @full_refund = args[:full_refund] if args.key?(:full_refund)
          @partial_refund = args[:partial_refund] if args.key?(:partial_refund)
          @refund_time = args[:refund_time] if args.key?(:refund_time)
        end
      end
      
      # Configuration for a base plan specific to a region.
      class RegionalBasePlanConfig
        include Google::Apis::Core::Hashable
      
        # Whether the base plan in the specified region is available for new subscribers.
        # Existing subscribers will not have their subscription canceled if this value
        # is set to false. If not specified, this will default to false.
        # Corresponds to the JSON property `newSubscriberAvailability`
        # @return [Boolean]
        attr_accessor :new_subscriber_availability
        alias_method :new_subscriber_availability?, :new_subscriber_availability
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :price
      
        # Required. Region code this configuration applies to, as defined by ISO 3166-1
        # alpha-2, e.g. "US".
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_subscriber_availability = args[:new_subscriber_availability] if args.key?(:new_subscriber_availability)
          @price = args[:price] if args.key?(:price)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # Configuration for migration of a legacy price cohort.
      class RegionalPriceMigrationConfig
        include Google::Apis::Core::Hashable
      
        # Required. Subscribers in all legacy price cohorts before this time will be
        # migrated to the current price. Subscribers in any newer price cohorts are
        # unaffected. Affected subscribers will receive one or more notifications from
        # Google Play about the price change. Price decreases occur at the subscriber's
        # next billing date. Price increases occur at the subscriber's next billing date
        # following a notification period that varies by region and price increase type.
        # Corresponds to the JSON property `oldestAllowedPriceVersionTime`
        # @return [String]
        attr_accessor :oldest_allowed_price_version_time
      
        # Optional. The requested type of price increase
        # Corresponds to the JSON property `priceIncreaseType`
        # @return [String]
        attr_accessor :price_increase_type
      
        # Required. Region code this configuration applies to, as defined by ISO 3166-1
        # alpha-2, e.g. "US".
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @oldest_allowed_price_version_time = args[:oldest_allowed_price_version_time] if args.key?(:oldest_allowed_price_version_time)
          @price_increase_type = args[:price_increase_type] if args.key?(:price_increase_type)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # Details about the age rating for a specific geographic region.
      class RegionalProductAgeRatingInfo
        include Google::Apis::Core::Hashable
      
        # The age rating tier of a product for the given region.
        # Corresponds to the JSON property `productAgeRatingTier`
        # @return [String]
        attr_accessor :product_age_rating_tier
      
        # Region code this configuration applies to, as defined by ISO 3166-1 alpha-2, e.
        # g. "US".
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @product_age_rating_tier = args[:product_age_rating_tier] if args.key?(:product_age_rating_tier)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # Configuration for a subscription offer in a single region.
      class RegionalSubscriptionOfferConfig
        include Google::Apis::Core::Hashable
      
        # Whether the subscription offer in the specified region is available for new
        # subscribers. Existing subscribers will not have their subscription cancelled
        # if this value is set to false. If not specified, this will default to false.
        # Corresponds to the JSON property `newSubscriberAvailability`
        # @return [Boolean]
        attr_accessor :new_subscriber_availability
        alias_method :new_subscriber_availability?, :new_subscriber_availability
      
        # Required. Immutable. Region code this configuration applies to, as defined by
        # ISO 3166-1 alpha-2, e.g. "US".
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_subscriber_availability = args[:new_subscriber_availability] if args.key?(:new_subscriber_availability)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # Configuration for a single phase of a subscription offer in a single region.
      class RegionalSubscriptionOfferPhaseConfig
        include Google::Apis::Core::Hashable
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `absoluteDiscount`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :absolute_discount
      
        # Represents the free price override configuration for a single phase of a
        # subscription offer
        # Corresponds to the JSON property `free`
        # @return [Google::Apis::AndroidpublisherV3::RegionalSubscriptionOfferPhaseFreePriceOverride]
        attr_accessor :free
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :price
      
        # Required. Immutable. The region to which this config applies.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # The percentage discount subtracted from the base plan price prorated over the
        # phase duration, specified as a fraction strictly larger than `0` and strictly
        # smaller than `1`. For example, a value of `0.8` represents an 80% discount,
        # meaning that if the prorated base plan price is $100, the offer price will be $
        # 20. The resulting price will be rounded to the nearest billable unit (e.g.
        # cents for USD). The relative discount is considered invalid if the discounted
        # price ends up being smaller than the minimum price allowed in this region.
        # Corresponds to the JSON property `relativeDiscount`
        # @return [Float]
        attr_accessor :relative_discount
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @absolute_discount = args[:absolute_discount] if args.key?(:absolute_discount)
          @free = args[:free] if args.key?(:free)
          @price = args[:price] if args.key?(:price)
          @region_code = args[:region_code] if args.key?(:region_code)
          @relative_discount = args[:relative_discount] if args.key?(:relative_discount)
        end
      end
      
      # Represents the free price override configuration for a single phase of a
      # subscription offer
      class RegionalSubscriptionOfferPhaseFreePriceOverride
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Details about taxation in a given geographical region.
      class RegionalTaxConfig
        include Google::Apis::Core::Hashable
      
        # You must tell us if your app contains streaming products to correctly charge
        # US state and local sales tax. Field only supported in the United States.
        # Corresponds to the JSON property `eligibleForStreamingServiceTaxRate`
        # @return [Boolean]
        attr_accessor :eligible_for_streaming_service_tax_rate
        alias_method :eligible_for_streaming_service_tax_rate?, :eligible_for_streaming_service_tax_rate
      
        # Required. Region code this configuration applies to, as defined by ISO 3166-1
        # alpha-2, e.g. "US".
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # To collect communications or amusement taxes in the United States, choose the
        # appropriate tax category. [Learn more](https://support.google.com/googleplay/
        # android-developer/answer/10463498#streaming_tax).
        # Corresponds to the JSON property `streamingTaxType`
        # @return [String]
        attr_accessor :streaming_tax_type
      
        # Tax tier to specify reduced tax rate. Developers who sell digital news,
        # magazines, newspapers, books, or audiobooks in various regions may be eligible
        # for reduced tax rates. [Learn more](https://support.google.com/googleplay/
        # android-developer/answer/10463498).
        # Corresponds to the JSON property `taxTier`
        # @return [String]
        attr_accessor :tax_tier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eligible_for_streaming_service_tax_rate = args[:eligible_for_streaming_service_tax_rate] if args.key?(:eligible_for_streaming_service_tax_rate)
          @region_code = args[:region_code] if args.key?(:region_code)
          @streaming_tax_type = args[:streaming_tax_type] if args.key?(:streaming_tax_type)
          @tax_tier = args[:tax_tier] if args.key?(:tax_tier)
        end
      end
      
      # Specified details about taxation in a given geographical region.
      class RegionalTaxRateInfo
        include Google::Apis::Core::Hashable
      
        # You must tell us if your app contains streaming products to correctly charge
        # US state and local sales tax. Field only supported in the United States.
        # Corresponds to the JSON property `eligibleForStreamingServiceTaxRate`
        # @return [Boolean]
        attr_accessor :eligible_for_streaming_service_tax_rate
        alias_method :eligible_for_streaming_service_tax_rate?, :eligible_for_streaming_service_tax_rate
      
        # To collect communications or amusement taxes in the United States, choose the
        # appropriate tax category. [Learn more](https://support.google.com/googleplay/
        # android-developer/answer/10463498#streaming_tax).
        # Corresponds to the JSON property `streamingTaxType`
        # @return [String]
        attr_accessor :streaming_tax_type
      
        # Tax tier to specify reduced tax rate. Developers who sell digital news,
        # magazines, newspapers, books, or audiobooks in various regions may be eligible
        # for reduced tax rates. [Learn more](https://support.google.com/googleplay/
        # android-developer/answer/10463498).
        # Corresponds to the JSON property `taxTier`
        # @return [String]
        attr_accessor :tax_tier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eligible_for_streaming_service_tax_rate = args[:eligible_for_streaming_service_tax_rate] if args.key?(:eligible_for_streaming_service_tax_rate)
          @streaming_tax_type = args[:streaming_tax_type] if args.key?(:streaming_tax_type)
          @tax_tier = args[:tax_tier] if args.key?(:tax_tier)
        end
      end
      
      # Region targeting data for app recovery action targeting.
      class Regions
        include Google::Apis::Core::Hashable
      
        # Regions targeted by the recovery action. Region codes are ISO 3166 Alpha-2
        # country codes. For example, US stands for United States of America. See https:/
        # /www.iso.org/iso-3166-country-codes.html for the complete list of country
        # codes.
        # Corresponds to the JSON property `regionCode`
        # @return [Array<String>]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # The version of the available regions being used for the specified resource.
      class RegionsVersion
        include Google::Apis::Core::Hashable
      
        # Required. A string representing the version of available regions being used
        # for the specified resource. Regional prices and latest supported version for
        # the resource have to be specified according to the information published in [
        # this article](https://support.google.com/googleplay/android-developer/answer/
        # 10532353). Each time the supported locations substantially change, the version
        # will be incremented. Using this field will ensure that creating and updating
        # the resource with an older region's version and set of regional prices and
        # currencies will succeed even though a new version is available.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Summary of a release.
      class ReleaseSummary
        include Google::Apis::Core::Hashable
      
        # List of active artifacts on this release
        # Corresponds to the JSON property `activeArtifacts`
        # @return [Array<Google::Apis::AndroidpublisherV3::ArtifactSummary>]
        attr_accessor :active_artifacts
      
        # The lifecycle state of a release.
        # Corresponds to the JSON property `releaseLifecycleState`
        # @return [String]
        attr_accessor :release_lifecycle_state
      
        # Name of the release.
        # Corresponds to the JSON property `releaseName`
        # @return [String]
        attr_accessor :release_name
      
        # Identifier for the track. [Learn more about track names.](https://developers.
        # google.com/android-publisher/tracks).
        # Corresponds to the JSON property `track`
        # @return [String]
        attr_accessor :track
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @active_artifacts = args[:active_artifacts] if args.key?(:active_artifacts)
          @release_lifecycle_state = args[:release_lifecycle_state] if args.key?(:release_lifecycle_state)
          @release_name = args[:release_name] if args.key?(:release_name)
          @track = args[:track] if args.key?(:track)
        end
      end
      
      # Object representation for Remote in-app update action type.
      class RemoteInAppUpdate
        include Google::Apis::Core::Hashable
      
        # Required. Set to true if Remote In-App Update action type is needed.
        # Corresponds to the JSON property `isRemoteInAppUpdateRequested`
        # @return [Boolean]
        attr_accessor :is_remote_in_app_update_requested
        alias_method :is_remote_in_app_update_requested?, :is_remote_in_app_update_requested
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_remote_in_app_update_requested = args[:is_remote_in_app_update_requested] if args.key?(:is_remote_in_app_update_requested)
        end
      end
      
      # Data related to Remote In-App Update action such as recovered user count,
      # affected user count etc.
      class RemoteInAppUpdateData
        include Google::Apis::Core::Hashable
      
        # Data related to the recovery action at bundle level.
        # Corresponds to the JSON property `remoteAppUpdateDataPerBundle`
        # @return [Array<Google::Apis::AndroidpublisherV3::RemoteInAppUpdateDataPerBundle>]
        attr_accessor :remote_app_update_data_per_bundle
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @remote_app_update_data_per_bundle = args[:remote_app_update_data_per_bundle] if args.key?(:remote_app_update_data_per_bundle)
        end
      end
      
      # Data related to the recovery action at bundle level.
      class RemoteInAppUpdateDataPerBundle
        include Google::Apis::Core::Hashable
      
        # Total number of devices which have been rescued.
        # Corresponds to the JSON property `recoveredDeviceCount`
        # @return [Fixnum]
        attr_accessor :recovered_device_count
      
        # Total number of devices affected by this recovery action associated with
        # bundle of the app.
        # Corresponds to the JSON property `totalDeviceCount`
        # @return [Fixnum]
        attr_accessor :total_device_count
      
        # Version Code corresponding to the target bundle.
        # Corresponds to the JSON property `versionCode`
        # @return [Fixnum]
        attr_accessor :version_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @recovered_device_count = args[:recovered_device_count] if args.key?(:recovered_device_count)
          @total_device_count = args[:total_device_count] if args.key?(:total_device_count)
          @version_code = args[:version_code] if args.key?(:version_code)
        end
      end
      
      # Context related to renewal declined scenario.
      class RenewalDeclinedContext
        include Google::Apis::Core::Hashable
      
        # Required. The ID of the pending or failed order causing the state.
        # Corresponds to the JSON property `pendingOrderId`
        # @return [String]
        attr_accessor :pending_order_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @pending_order_id = args[:pending_order_id] if args.key?(:pending_order_id)
        end
      end
      
      # Offer details information related to a rental line item.
      class RentOfferDetails
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Details of a rental purchase.
      class RentalDetails
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Information specific to cancellations caused by subscription replacement.
      class ReplacementCancellation
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Countries where the purchase of this product is restricted to payment methods
      # registered in the same country. If empty, no payment location restrictions are
      # imposed.
      class RestrictedPaymentCountries
        include Google::Apis::Core::Hashable
      
        # Required. Region codes to impose payment restrictions on, as defined by ISO
        # 3166-1 alpha-2, e.g. "US".
        # Corresponds to the JSON property `regionCodes`
        # @return [Array<String>]
        attr_accessor :region_codes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @region_codes = args[:region_codes] if args.key?(:region_codes)
        end
      end
      
      # Represents a targeting rule for retaining existing users via Developer API.
      class RetentionPerUserTargetingRule
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents a targeting rule for retaining existing users.
      class RetentionTargetingRule
        include Google::Apis::Core::Hashable
      
        # Optional. Whether this offer can be claimed multiple times by a user. If set
        # to false, a user who has ever subscribed to this offer will never be eligible
        # for it again. If set to true, a user may become eligible again after the
        # duration specified in `min_offer_cooldown_duration` has passed since the end
        # of the previous retention offer's discount period. Defaults to false if not
        # specified.
        # Corresponds to the JSON property `allowMultipleClaims`
        # @return [Boolean]
        attr_accessor :allow_multiple_claims
        alias_method :allow_multiple_claims?, :allow_multiple_claims
      
        # Optional. The minimum duration a user must have been a paid subscriber to be
        # eligible, specified in ISO 8601 format. If not specified, no minimum
        # subscription time is considered for this rule.
        # Corresponds to the JSON property `minDuration`
        # @return [String]
        attr_accessor :min_duration
      
        # Optional. The minimum duration that must pass after the previous retention
        # offer's discount period ends before the user is eligible again. Specified in
        # ISO 8601 format. Applicable only if allow_multiple_claims is true.
        # Corresponds to the JSON property `minOfferCooldownDuration`
        # @return [String]
        attr_accessor :min_offer_cooldown_duration
      
        # Defines the scope of subscriptions which a targeting rule can match to target
        # offers to users based on past or current entitlement.
        # Corresponds to the JSON property `scope`
        # @return [Google::Apis::AndroidpublisherV3::TargetingRuleScope]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_multiple_claims = args[:allow_multiple_claims] if args.key?(:allow_multiple_claims)
          @min_duration = args[:min_duration] if args.key?(:min_duration)
          @min_offer_cooldown_duration = args[:min_offer_cooldown_duration] if args.key?(:min_offer_cooldown_duration)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # An Android app review.
      class Review
        include Google::Apis::Core::Hashable
      
        # The name of the user who wrote the review.
        # Corresponds to the JSON property `authorName`
        # @return [String]
        attr_accessor :author_name
      
        # A repeated field containing comments for the review.
        # Corresponds to the JSON property `comments`
        # @return [Array<Google::Apis::AndroidpublisherV3::Comment>]
        attr_accessor :comments
      
        # Unique identifier for this review.
        # Corresponds to the JSON property `reviewId`
        # @return [String]
        attr_accessor :review_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @author_name = args[:author_name] if args.key?(:author_name)
          @comments = args[:comments] if args.key?(:comments)
          @review_id = args[:review_id] if args.key?(:review_id)
        end
      end
      
      # The result of replying/updating a reply to review.
      class ReviewReplyResult
        include Google::Apis::Core::Hashable
      
        # A Timestamp represents a point in time independent of any time zone or local
        # calendar, encoded as a count of seconds and fractions of seconds at nanosecond
        # resolution. The count is relative to an epoch at UTC midnight on January 1,
        # 1970.
        # Corresponds to the JSON property `lastEdited`
        # @return [Google::Apis::AndroidpublisherV3::Timestamp]
        attr_accessor :last_edited
      
        # The reply text that was applied.
        # Corresponds to the JSON property `replyText`
        # @return [String]
        attr_accessor :reply_text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @last_edited = args[:last_edited] if args.key?(:last_edited)
          @reply_text = args[:reply_text] if args.key?(:reply_text)
        end
      end
      
      # Response listing reviews.
      class ReviewsListResponse
        include Google::Apis::Core::Hashable
      
        # Information about the current page. List operations that supports paging
        # return only one "page" of results. This protocol buffer message describes the
        # page that has been returned.
        # Corresponds to the JSON property `pageInfo`
        # @return [Google::Apis::AndroidpublisherV3::PageInfo]
        attr_accessor :page_info
      
        # List of reviews.
        # Corresponds to the JSON property `reviews`
        # @return [Array<Google::Apis::AndroidpublisherV3::Review>]
        attr_accessor :reviews
      
        # Pagination information returned by a List operation when token pagination is
        # enabled. List operations that supports paging return only one "page" of
        # results. This protocol buffer message describes the page that has been
        # returned. When using token pagination, clients should use the next/previous
        # token to get another page of the result. The presence or absence of next/
        # previous token indicates whether a next/previous page is available and
        # provides a mean of accessing this page. ListRequest.page_token should be set
        # to either next_page_token or previous_page_token to access another page.
        # Corresponds to the JSON property `tokenPagination`
        # @return [Google::Apis::AndroidpublisherV3::TokenPagination]
        attr_accessor :token_pagination
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @page_info = args[:page_info] if args.key?(:page_info)
          @reviews = args[:reviews] if args.key?(:reviews)
          @token_pagination = args[:token_pagination] if args.key?(:token_pagination)
        end
      end
      
      # Request to reply to review or update existing reply.
      class ReviewsReplyRequest
        include Google::Apis::Core::Hashable
      
        # The text to set as the reply. Replies of more than approximately 350
        # characters will be rejected. HTML tags will be stripped.
        # Corresponds to the JSON property `replyText`
        # @return [String]
        attr_accessor :reply_text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @reply_text = args[:reply_text] if args.key?(:reply_text)
        end
      end
      
      # Response on status of replying to a review.
      class ReviewsReplyResponse
        include Google::Apis::Core::Hashable
      
        # The result of replying/updating a reply to review.
        # Corresponds to the JSON property `result`
        # @return [Google::Apis::AndroidpublisherV3::ReviewReplyResult]
        attr_accessor :result
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @result = args[:result] if args.key?(:result)
        end
      end
      
      # Revocation context of the purchases.subscriptionsv2.revoke API.
      class RevocationContext
        include Google::Apis::Core::Hashable
      
        # Optional. The ETag representing the subscription state. If provided, the
        # revocation will only proceed if it matches the current server state.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Used to determine if the refund type in the RevocationContext is a full refund.
        # Corresponds to the JSON property `fullRefund`
        # @return [Google::Apis::AndroidpublisherV3::RevocationContextFullRefund]
        attr_accessor :full_refund
      
        # Used to determine what specific item to revoke in a subscription with multiple
        # items.
        # Corresponds to the JSON property `itemBasedRefund`
        # @return [Google::Apis::AndroidpublisherV3::RevocationContextItemBasedRefund]
        attr_accessor :item_based_refund
      
        # Used to determine if the refund type in the RevocationContext is a prorated
        # refund.
        # Corresponds to the JSON property `proratedRefund`
        # @return [Google::Apis::AndroidpublisherV3::RevocationContextProratedRefund]
        attr_accessor :prorated_refund
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @etag = args[:etag] if args.key?(:etag)
          @full_refund = args[:full_refund] if args.key?(:full_refund)
          @item_based_refund = args[:item_based_refund] if args.key?(:item_based_refund)
          @prorated_refund = args[:prorated_refund] if args.key?(:prorated_refund)
        end
      end
      
      # Used to determine if the refund type in the RevocationContext is a full refund.
      class RevocationContextFullRefund
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Used to determine what specific item to revoke in a subscription with multiple
      # items.
      class RevocationContextItemBasedRefund
        include Google::Apis::Core::Hashable
      
        # Required. If the subscription is a subscription with add-ons, the product id
        # of the subscription item to revoke.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Used to determine if the refund type in the RevocationContext is a prorated
      # refund.
      class RevocationContextProratedRefund
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request for the purchases.subscriptionsv2.revoke API.
      class RevokeSubscriptionPurchaseRequest
        include Google::Apis::Core::Hashable
      
        # Revocation context of the purchases.subscriptionsv2.revoke API.
        # Corresponds to the JSON property `revocationContext`
        # @return [Google::Apis::AndroidpublisherV3::RevocationContext]
        attr_accessor :revocation_context
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @revocation_context = args[:revocation_context] if args.key?(:revocation_context)
        end
      end
      
      # Response for the purchases.subscriptionsv2.revoke API.
      class RevokeSubscriptionPurchaseResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request to rotate an app's signing key.
      class RotateAppSigningKeyRequest
        include Google::Apis::Core::Hashable
      
        # Required. Reason for rotating the app key.
        # Corresponds to the JSON property `keyRotationReason`
        # @return [String]
        attr_accessor :key_rotation_reason
      
        # Message representing rotated Cloud KMS key. Consists of the Cloud KMS key and
        # its associated proof of rotation.
        # Corresponds to the JSON property `rotatedCloudKmsKey`
        # @return [Google::Apis::AndroidpublisherV3::RotatedCloudKmsKey]
        attr_accessor :rotated_cloud_kms_key
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @key_rotation_reason = args[:key_rotation_reason] if args.key?(:key_rotation_reason)
          @rotated_cloud_kms_key = args[:rotated_cloud_kms_key] if args.key?(:rotated_cloud_kms_key)
        end
      end
      
      # Response to rotate an app's signing key.
      class RotateAppSigningKeyResponse
        include Google::Apis::Core::Hashable
      
        # Hash digests of a certificate.
        # Corresponds to the JSON property `rotatedKeyCertificate`
        # @return [Google::Apis::AndroidpublisherV3::CertificateHashes]
        attr_accessor :rotated_key_certificate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @rotated_key_certificate = args[:rotated_key_certificate] if args.key?(:rotated_key_certificate)
        end
      end
      
      # Message representing rotated Cloud KMS key. Consists of the Cloud KMS key and
      # its associated proof of rotation.
      class RotatedCloudKmsKey
        include Google::Apis::Core::Hashable
      
        # Cloud KMS key and the certificate associated with the key.
        # Corresponds to the JSON property `cloudKmsKeyAndCert`
        # @return [Google::Apis::AndroidpublisherV3::CloudKmsKeyAndCert]
        attr_accessor :cloud_kms_key_and_cert
      
        # Required. Proof-of-rotation. See [creating signing certificate lineages](https:
        # //developer.android.com/studio/command-line/apksigner#rotate_signing_keys_2).
        # Corresponds to the JSON property `signingCertificateLineage`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :signing_certificate_lineage
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_kms_key_and_cert = args[:cloud_kms_key_and_cert] if args.key?(:cloud_kms_key_and_cert)
          @signing_certificate_lineage = args[:signing_certificate_lineage] if args.key?(:signing_certificate_lineage)
        end
      end
      
      # Request to update Safety Labels of an app.
      class SafetyLabelsUpdateRequest
        include Google::Apis::Core::Hashable
      
        # Required. Contents of the CSV file containing Data Safety responses. For the
        # format of this file, see the Help Center documentation at https://support.
        # google.com/googleplay/android-developer/answer/10787469?#zippy=%2Cunderstand-
        # the-csv-format To download an up to date template, follow the steps at https://
        # support.google.com/googleplay/android-developer/answer/10787469?#zippy=%
        # 2Cexport-to-a-csv-file
        # Corresponds to the JSON property `safetyLabels`
        # @return [String]
        attr_accessor :safety_labels
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @safety_labels = args[:safety_labels] if args.key?(:safety_labels)
        end
      end
      
      # Response for SafetyLabelsUpdate rpc.
      class SafetyLabelsUpdateResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request for the purchases.subscriptionsv2.schedulePlanTransition API.
      class SchedulePlanTransitionRequest
        include Google::Apis::Core::Hashable
      
        # Used to indicate that the plan transition is definite.
        # Corresponds to the JSON property `definiteTransition`
        # @return [Google::Apis::AndroidpublisherV3::DefiniteTransition]
        attr_accessor :definite_transition
      
        # Required. The earliest time at which the plan transition may take effect. The
        # actual transition will take place at the time of renewal on or after this time.
        # Corresponds to the JSON property `earliestTransitionEffectiveTime`
        # @return [String]
        attr_accessor :earliest_transition_effective_time
      
        # If set, the API will fail if the etag does not match the latest etag for this
        # subscription. The etag is retrieved from purchases.subscriptionsv2.get: https:/
        # /developers.google.com/android-publisher/api-ref/rest/v3/purchases.
        # subscriptionsv2/get
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Required. The subscription product (for example, 'premium_plan') for which the
        # transition must be scheduled.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Used to indicate that the plan transition is tentative.
        # Corresponds to the JSON property `tentativeTransition`
        # @return [Google::Apis::AndroidpublisherV3::TentativeTransition]
        attr_accessor :tentative_transition
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @definite_transition = args[:definite_transition] if args.key?(:definite_transition)
          @earliest_transition_effective_time = args[:earliest_transition_effective_time] if args.key?(:earliest_transition_effective_time)
          @etag = args[:etag] if args.key?(:etag)
          @product_id = args[:product_id] if args.key?(:product_id)
          @tentative_transition = args[:tentative_transition] if args.key?(:tentative_transition)
        end
      end
      
      # Response for the purchases.subscriptionsv2.schedulePlanTransition API.
      class SchedulePlanTransitionResponse
        include Google::Apis::Core::Hashable
      
        # Information related to a plan transition.
        # Corresponds to the JSON property `planTransitionDetails`
        # @return [Google::Apis::AndroidpublisherV3::PlanTransitionDetails]
        attr_accessor :plan_transition_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @plan_transition_details = args[:plan_transition_details] if args.key?(:plan_transition_details)
        end
      end
      
      # Represents a screen density.
      class ScreenDensity
        include Google::Apis::Core::Hashable
      
        # Alias for a screen density.
        # Corresponds to the JSON property `densityAlias`
        # @return [String]
        attr_accessor :density_alias
      
        # Value for density dpi.
        # Corresponds to the JSON property `densityDpi`
        # @return [Fixnum]
        attr_accessor :density_dpi
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @density_alias = args[:density_alias] if args.key?(:density_alias)
          @density_dpi = args[:density_dpi] if args.key?(:density_dpi)
        end
      end
      
      # Targeting based on screen density.
      class ScreenDensityTargeting
        include Google::Apis::Core::Hashable
      
        # Targeting of other sibling directories that were in the Bundle. For main
        # splits this is targeting of other main splits.
        # Corresponds to the JSON property `alternatives`
        # @return [Array<Google::Apis::AndroidpublisherV3::ScreenDensity>]
        attr_accessor :alternatives
      
        # Value of a screen density.
        # Corresponds to the JSON property `value`
        # @return [Array<Google::Apis::AndroidpublisherV3::ScreenDensity>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alternatives = args[:alternatives] if args.key?(:alternatives)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # A set of screenshots.
      class ScreenshotSet
        include Google::Apis::Core::Hashable
      
        # The image assets of the screenshots.
        # Corresponds to the JSON property `screenshots`
        # @return [Array<Google::Apis::AndroidpublisherV3::ImageAsset>]
        attr_accessor :screenshots
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @screenshots = args[:screenshots] if args.key?(:screenshots)
        end
      end
      
      # Represents an sdk version.
      class SdkVersion
        include Google::Apis::Core::Hashable
      
        # Inclusive minimum value of an sdk version.
        # Corresponds to the JSON property `min`
        # @return [Fixnum]
        attr_accessor :min
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @min = args[:min] if args.key?(:min)
        end
      end
      
      # Targeting based on sdk version.
      class SdkVersionTargeting
        include Google::Apis::Core::Hashable
      
        # Targeting of other sibling directories that were in the Bundle. For main
        # splits this is targeting of other main splits.
        # Corresponds to the JSON property `alternatives`
        # @return [Array<Google::Apis::AndroidpublisherV3::SdkVersion>]
        attr_accessor :alternatives
      
        # Value of an sdk version.
        # Corresponds to the JSON property `value`
        # @return [Array<Google::Apis::AndroidpublisherV3::SdkVersion>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alternatives = args[:alternatives] if args.key?(:alternatives)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # The promotion applied on this item when purchased.
      class SignupPromotion
        include Google::Apis::Core::Hashable
      
        # A single use promotion code.
        # Corresponds to the JSON property `oneTimeCode`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeCode]
        attr_accessor :one_time_code
      
        # A multiple use, predefined promotion code.
        # Corresponds to the JSON property `vanityCode`
        # @return [Google::Apis::AndroidpublisherV3::VanityCode]
        attr_accessor :vanity_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @one_time_code = args[:one_time_code] if args.key?(:one_time_code)
          @vanity_code = args[:vanity_code] if args.key?(:vanity_code)
        end
      end
      
      # Defines a SOC selector for a device. This will match any device whose SoC (
      # System on Chip) matches all fields in the selector.
      class SocSelector
        include Google::Apis::Core::Hashable
      
        # The manufacturer of the SoC.
        # Corresponds to the JSON property `socMake`
        # @return [String]
        attr_accessor :soc_make
      
        # The model of the SoC.
        # Corresponds to the JSON property `socModel`
        # @return [String]
        attr_accessor :soc_model
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @soc_make = args[:soc_make] if args.key?(:soc_make)
          @soc_model = args[:soc_model] if args.key?(:soc_model)
        end
      end
      
      # Holds data specific to Split APKs.
      class SplitApkMetadata
        include Google::Apis::Core::Hashable
      
        # Indicates whether this APK is the main split of the module.
        # Corresponds to the JSON property `isMasterSplit`
        # @return [Boolean]
        attr_accessor :is_master_split
        alias_method :is_master_split?, :is_master_split
      
        # Id of the split.
        # Corresponds to the JSON property `splitId`
        # @return [String]
        attr_accessor :split_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_master_split = args[:is_master_split] if args.key?(:is_master_split)
          @split_id = args[:split_id] if args.key?(:split_id)
        end
      end
      
      # Variant is a group of APKs that covers a part of the device configuration
      # space. APKs from multiple variants are never combined on one device.
      class SplitApkVariant
        include Google::Apis::Core::Hashable
      
        # Set of APKs, one set per module.
        # Corresponds to the JSON property `apkSet`
        # @return [Array<Google::Apis::AndroidpublisherV3::ApkSet>]
        attr_accessor :apk_set
      
        # Targeting on the level of variants.
        # Corresponds to the JSON property `targeting`
        # @return [Google::Apis::AndroidpublisherV3::VariantTargeting]
        attr_accessor :targeting
      
        # Number of the variant, starting at 0 (unless overridden). A device will
        # receive APKs from the first variant that matches the device configuration,
        # with higher variant numbers having priority over lower variant numbers.
        # Corresponds to the JSON property `variantNumber`
        # @return [Fixnum]
        attr_accessor :variant_number
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apk_set = args[:apk_set] if args.key?(:apk_set)
          @targeting = args[:targeting] if args.key?(:targeting)
          @variant_number = args[:variant_number] if args.key?(:variant_number)
        end
      end
      
      # Holds data specific to Standalone APKs.
      class StandaloneApkMetadata
        include Google::Apis::Core::Hashable
      
        # Names of the modules fused in this standalone APK.
        # Corresponds to the JSON property `fusedModuleName`
        # @return [Array<String>]
        attr_accessor :fused_module_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @fused_module_name = args[:fused_module_name] if args.key?(:fused_module_name)
        end
      end
      
      # Information associated with purchases made with 'Subscribe with Google'.
      class SubscribeWithGoogleInfo
        include Google::Apis::Core::Hashable
      
        # The email address of the user when the subscription was purchased.
        # Corresponds to the JSON property `emailAddress`
        # @return [String]
        attr_accessor :email_address
      
        # The family name of the user when the subscription was purchased.
        # Corresponds to the JSON property `familyName`
        # @return [String]
        attr_accessor :family_name
      
        # The given name of the user when the subscription was purchased.
        # Corresponds to the JSON property `givenName`
        # @return [String]
        attr_accessor :given_name
      
        # The Google profile id of the user when the subscription was purchased.
        # Corresponds to the JSON property `profileId`
        # @return [String]
        attr_accessor :profile_id
      
        # The profile name of the user when the subscription was purchased.
        # Corresponds to the JSON property `profileName`
        # @return [String]
        attr_accessor :profile_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @email_address = args[:email_address] if args.key?(:email_address)
          @family_name = args[:family_name] if args.key?(:family_name)
          @given_name = args[:given_name] if args.key?(:given_name)
          @profile_id = args[:profile_id] if args.key?(:profile_id)
          @profile_name = args[:profile_name] if args.key?(:profile_name)
        end
      end
      
      # A single subscription for an app.
      class Subscription
        include Google::Apis::Core::Hashable
      
        # Output only. Deprecated: subscription archiving is not supported.
        # Corresponds to the JSON property `archived`
        # @return [Boolean]
        attr_accessor :archived
        alias_method :archived?, :archived
      
        # The set of base plans for this subscription. Represents the prices and
        # duration of the subscription if no other offers apply.
        # Corresponds to the JSON property `basePlans`
        # @return [Array<Google::Apis::AndroidpublisherV3::BasePlan>]
        attr_accessor :base_plans
      
        # Required. List of localized listings for this subscription. Must contain at
        # least an entry for the default language of the parent app.
        # Corresponds to the JSON property `listings`
        # @return [Array<Google::Apis::AndroidpublisherV3::SubscriptionListing>]
        attr_accessor :listings
      
        # Immutable. Package name of the parent app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Immutable. Unique product ID of the product. Unique within the parent app.
        # Product IDs must be composed of lower-case letters (a-z), numbers (0-9),
        # underscores (_) and dots (.). It must start with a lower-case letter or number,
        # and be between 1 and 40 (inclusive) characters in length.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Countries where the purchase of this product is restricted to payment methods
        # registered in the same country. If empty, no payment location restrictions are
        # imposed.
        # Corresponds to the JSON property `restrictedPaymentCountries`
        # @return [Google::Apis::AndroidpublisherV3::RestrictedPaymentCountries]
        attr_accessor :restricted_payment_countries
      
        # Details about taxation, Google Play policy, and legal compliance for
        # subscription products.
        # Corresponds to the JSON property `taxAndComplianceSettings`
        # @return [Google::Apis::AndroidpublisherV3::SubscriptionTaxAndComplianceSettings]
        attr_accessor :tax_and_compliance_settings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @archived = args[:archived] if args.key?(:archived)
          @base_plans = args[:base_plans] if args.key?(:base_plans)
          @listings = args[:listings] if args.key?(:listings)
          @package_name = args[:package_name] if args.key?(:package_name)
          @product_id = args[:product_id] if args.key?(:product_id)
          @restricted_payment_countries = args[:restricted_payment_countries] if args.key?(:restricted_payment_countries)
          @tax_and_compliance_settings = args[:tax_and_compliance_settings] if args.key?(:tax_and_compliance_settings)
        end
      end
      
      # A SubscriptionDeferralInfo contains the data needed to defer a subscription
      # purchase to a future expiry time.
      class SubscriptionDeferralInfo
        include Google::Apis::Core::Hashable
      
        # The desired next expiry time to assign to the subscription, in milliseconds
        # since the Epoch. The given time must be later/greater than the current expiry
        # time for the subscription.
        # Corresponds to the JSON property `desiredExpiryTimeMillis`
        # @return [Fixnum]
        attr_accessor :desired_expiry_time_millis
      
        # The expected expiry time for the subscription. If the current expiry time for
        # the subscription is not the value specified here, the deferral will not occur.
        # Corresponds to the JSON property `expectedExpiryTimeMillis`
        # @return [Fixnum]
        attr_accessor :expected_expiry_time_millis
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @desired_expiry_time_millis = args[:desired_expiry_time_millis] if args.key?(:desired_expiry_time_millis)
          @expected_expiry_time_millis = args[:expected_expiry_time_millis] if args.key?(:expected_expiry_time_millis)
        end
      end
      
      # Details of a subscription purchase.
      class SubscriptionDetails
        include Google::Apis::Core::Hashable
      
        # The base plan ID of the subscription.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # The offer ID for the current subscription offer.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # Deprecated: Use offer_phase_details instead. The pricing phase for the billing
        # period funded by this order.
        # Corresponds to the JSON property `offerPhase`
        # @return [String]
        attr_accessor :offer_phase
      
        # Details of a pricing phase for the entitlement period funded by this order.
        # Corresponds to the JSON property `offerPhaseDetails`
        # @return [Google::Apis::AndroidpublisherV3::OfferPhaseDetails]
        attr_accessor :offer_phase_details
      
        # The end of the billing period funded by this order. This is a snapshot of the
        # billing/service period end time at the moment the order was processed, and
        # should be used only for accounting. To get the current end time of the
        # subscription service period, use purchases.subscriptionsv2.get.
        # Corresponds to the JSON property `servicePeriodEndTime`
        # @return [String]
        attr_accessor :service_period_end_time
      
        # The start of the billing period funded by this order. This is a snapshot of
        # the billing/service period start time at the moment the order was processed,
        # and should be used only for accounting.
        # Corresponds to the JSON property `servicePeriodStartTime`
        # @return [String]
        attr_accessor :service_period_start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @offer_phase = args[:offer_phase] if args.key?(:offer_phase)
          @offer_phase_details = args[:offer_phase_details] if args.key?(:offer_phase_details)
          @service_period_end_time = args[:service_period_end_time] if args.key?(:service_period_end_time)
          @service_period_start_time = args[:service_period_start_time] if args.key?(:service_period_start_time)
        end
      end
      
      # Price change related information of a subscription item.
      class SubscriptionItemPriceChangeDetails
        include Google::Apis::Core::Hashable
      
        # The renewal time at which the price change will become effective for the user.
        # This is subject to change(to a future time) due to cases where the renewal
        # time shifts like pause. This field is only populated if the price change has
        # not taken effect.
        # Corresponds to the JSON property `expectedNewPriceChargeTime`
        # @return [String]
        attr_accessor :expected_new_price_charge_time
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `newPrice`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :new_price
      
        # Price change mode specifies how the subscription item price is changing.
        # Corresponds to the JSON property `priceChangeMode`
        # @return [String]
        attr_accessor :price_change_mode
      
        # State the price change is currently in.
        # Corresponds to the JSON property `priceChangeState`
        # @return [String]
        attr_accessor :price_change_state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expected_new_price_charge_time = args[:expected_new_price_charge_time] if args.key?(:expected_new_price_charge_time)
          @new_price = args[:new_price] if args.key?(:new_price)
          @price_change_mode = args[:price_change_mode] if args.key?(:price_change_mode)
          @price_change_state = args[:price_change_state] if args.key?(:price_change_state)
        end
      end
      
      # The consumer-visible metadata of a subscription.
      class SubscriptionListing
        include Google::Apis::Core::Hashable
      
        # A list of benefits shown to the user on platforms such as the Play Store and
        # in restoration flows in the language of this listing. Plain text. Ordered list
        # of at most four benefits.
        # Corresponds to the JSON property `benefits`
        # @return [Array<String>]
        attr_accessor :benefits
      
        # The description of this subscription in the language of this listing. Maximum
        # length - 200 characters. Plain text.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Required. The language of this listing, as defined by BCP-47, e.g. "en-US".
        # Corresponds to the JSON property `languageCode`
        # @return [String]
        attr_accessor :language_code
      
        # Required. The title of this subscription in the language of this listing.
        # Plain text.
        # Corresponds to the JSON property `title`
        # @return [String]
        attr_accessor :title
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @benefits = args[:benefits] if args.key?(:benefits)
          @description = args[:description] if args.key?(:description)
          @language_code = args[:language_code] if args.key?(:language_code)
          @title = args[:title] if args.key?(:title)
        end
      end
      
      # A single, temporary offer
      class SubscriptionOffer
        include Google::Apis::Core::Hashable
      
        # Required. Immutable. The ID of the base plan to which this offer is an
        # extension.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Optional. The timestamp when this subscription offer ceases to be available
        # regardless of the state of the offer. If unset, the offer has no end date.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Required. Immutable. Unique ID of this subscription offer. Must be unique
        # within the base plan.
        # Corresponds to the JSON property `offerId`
        # @return [String]
        attr_accessor :offer_id
      
        # List of up to 20 custom tags specified for this offer, and returned to the app
        # through the billing library.
        # Corresponds to the JSON property `offerTags`
        # @return [Array<Google::Apis::AndroidpublisherV3::OfferTag>]
        attr_accessor :offer_tags
      
        # Configuration for any new locations Play may launch in specified on a
        # subscription offer.
        # Corresponds to the JSON property `otherRegionsConfig`
        # @return [Google::Apis::AndroidpublisherV3::OtherRegionsSubscriptionOfferConfig]
        attr_accessor :other_regions_config
      
        # Required. Immutable. The package name of the app the parent subscription
        # belongs to.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. The phases of this subscription offer. Must contain at least one and
        # at most two entries. Users will always receive all these phases in the
        # specified order.
        # Corresponds to the JSON property `phases`
        # @return [Array<Google::Apis::AndroidpublisherV3::SubscriptionOfferPhase>]
        attr_accessor :phases
      
        # Required. Immutable. The ID of the parent subscription this offer belongs to.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # Required. The region-specific configuration of this offer. Must contain at
        # least one entry.
        # Corresponds to the JSON property `regionalConfigs`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalSubscriptionOfferConfig>]
        attr_accessor :regional_configs
      
        # Optional. The timestamp when this subscription offer becomes available to
        # eligible users. Optional. If unset, it becomes active depending on the state
        # of the offer.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        # Output only. The current state of this offer. Can be changed using Activate
        # and Deactivate actions. NB: the base plan state supersedes this state, so an
        # active offer may not be available if the base plan is not active.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Defines the rule a user needs to satisfy to receive this offer.
        # Corresponds to the JSON property `targeting`
        # @return [Google::Apis::AndroidpublisherV3::SubscriptionOfferTargeting]
        attr_accessor :targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @end_time = args[:end_time] if args.key?(:end_time)
          @offer_id = args[:offer_id] if args.key?(:offer_id)
          @offer_tags = args[:offer_tags] if args.key?(:offer_tags)
          @other_regions_config = args[:other_regions_config] if args.key?(:other_regions_config)
          @package_name = args[:package_name] if args.key?(:package_name)
          @phases = args[:phases] if args.key?(:phases)
          @product_id = args[:product_id] if args.key?(:product_id)
          @regional_configs = args[:regional_configs] if args.key?(:regional_configs)
          @start_time = args[:start_time] if args.key?(:start_time)
          @state = args[:state] if args.key?(:state)
          @targeting = args[:targeting] if args.key?(:targeting)
        end
      end
      
      # A single phase of a subscription offer.
      class SubscriptionOfferPhase
        include Google::Apis::Core::Hashable
      
        # Required. The duration of a single recurrence of this phase. Specified in ISO
        # 8601 format.
        # Corresponds to the JSON property `duration`
        # @return [String]
        attr_accessor :duration
      
        # Configuration for any new locations Play may launch in for a single offer
        # phase.
        # Corresponds to the JSON property `otherRegionsConfig`
        # @return [Google::Apis::AndroidpublisherV3::OtherRegionsSubscriptionOfferPhaseConfig]
        attr_accessor :other_regions_config
      
        # Required. The number of times this phase repeats. If this offer phase is not
        # free, each recurrence charges the user the price of this offer phase.
        # Corresponds to the JSON property `recurrenceCount`
        # @return [Fixnum]
        attr_accessor :recurrence_count
      
        # Required. The region-specific configuration of this offer phase. This list
        # must contain exactly one entry for each region for which the subscription
        # offer has a regional config.
        # Corresponds to the JSON property `regionalConfigs`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalSubscriptionOfferPhaseConfig>]
        attr_accessor :regional_configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration = args[:duration] if args.key?(:duration)
          @other_regions_config = args[:other_regions_config] if args.key?(:other_regions_config)
          @recurrence_count = args[:recurrence_count] if args.key?(:recurrence_count)
          @regional_configs = args[:regional_configs] if args.key?(:regional_configs)
        end
      end
      
      # Defines the rule a user needs to satisfy to receive this offer.
      class SubscriptionOfferTargeting
        include Google::Apis::Core::Hashable
      
        # Represents a targeting rule of the form: User never had `scope` before.
        # Corresponds to the JSON property `acquisitionRule`
        # @return [Google::Apis::AndroidpublisherV3::AcquisitionTargetingRule]
        attr_accessor :acquisition_rule
      
        # Represents a targeting rule for retaining existing users via Developer API.
        # Corresponds to the JSON property `retentionPerUserRule`
        # @return [Google::Apis::AndroidpublisherV3::RetentionPerUserTargetingRule]
        attr_accessor :retention_per_user_rule
      
        # Represents a targeting rule for retaining existing users.
        # Corresponds to the JSON property `retentionRule`
        # @return [Google::Apis::AndroidpublisherV3::RetentionTargetingRule]
        attr_accessor :retention_rule
      
        # Represents a targeting rule of the form: User currently has `scope` [with
        # billing period `billing_period`].
        # Corresponds to the JSON property `upgradeRule`
        # @return [Google::Apis::AndroidpublisherV3::UpgradeTargetingRule]
        attr_accessor :upgrade_rule
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @acquisition_rule = args[:acquisition_rule] if args.key?(:acquisition_rule)
          @retention_per_user_rule = args[:retention_per_user_rule] if args.key?(:retention_per_user_rule)
          @retention_rule = args[:retention_rule] if args.key?(:retention_rule)
          @upgrade_rule = args[:upgrade_rule] if args.key?(:upgrade_rule)
        end
      end
      
      # Item-level info for a subscription purchase.
      class SubscriptionPurchaseLineItem
        include Google::Apis::Core::Hashable
      
        # Information related to an auto renewing plan.
        # Corresponds to the JSON property `autoRenewingPlan`
        # @return [Google::Apis::AndroidpublisherV3::AutoRenewingPlan]
        attr_accessor :auto_renewing_plan
      
        # Information related to deferred item replacement.
        # Corresponds to the JSON property `deferredItemRemoval`
        # @return [Google::Apis::AndroidpublisherV3::DeferredItemRemoval]
        attr_accessor :deferred_item_removal
      
        # Information related to deferred item replacement.
        # Corresponds to the JSON property `deferredItemReplacement`
        # @return [Google::Apis::AndroidpublisherV3::DeferredItemReplacement]
        attr_accessor :deferred_item_replacement
      
        # Optional. Details of developer-targeted offers registered for this line item.
        # Corresponds to the JSON property `developerTargetedOffers`
        # @return [Array<Google::Apis::AndroidpublisherV3::DeveloperTargetedOffer>]
        attr_accessor :developer_targeted_offers
      
        # Time at which the subscription expired or will expire unless the access is
        # extended (ex. renews).
        # Corresponds to the JSON property `expiryTime`
        # @return [String]
        attr_accessor :expiry_time
      
        # Details about a subscription line item that is being replaced.
        # Corresponds to the JSON property `itemReplacement`
        # @return [Google::Apis::AndroidpublisherV3::ItemReplacement]
        attr_accessor :item_replacement
      
        # The order id of the latest successful order associated with this item. Not
        # present if the item is not owned by the user yet (e.g. the item being deferred
        # replaced to).
        # Corresponds to the JSON property `latestSuccessfulOrderId`
        # @return [String]
        attr_accessor :latest_successful_order_id
      
        # Offer details information related to a purchase line item.
        # Corresponds to the JSON property `offerDetails`
        # @return [Google::Apis::AndroidpublisherV3::OfferDetails]
        attr_accessor :offer_details
      
        # Offer phase details.
        # Corresponds to the JSON property `offerPhase`
        # @return [Google::Apis::AndroidpublisherV3::OfferPhase]
        attr_accessor :offer_phase
      
        # Information related to a prepaid plan.
        # Corresponds to the JSON property `prepaidPlan`
        # @return [Google::Apis::AndroidpublisherV3::PrepaidPlan]
        attr_accessor :prepaid_plan
      
        # The purchased product ID (for example, 'monthly001').
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        # The promotion applied on this item when purchased.
        # Corresponds to the JSON property `signupPromotion`
        # @return [Google::Apis::AndroidpublisherV3::SignupPromotion]
        attr_accessor :signup_promotion
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_renewing_plan = args[:auto_renewing_plan] if args.key?(:auto_renewing_plan)
          @deferred_item_removal = args[:deferred_item_removal] if args.key?(:deferred_item_removal)
          @deferred_item_replacement = args[:deferred_item_replacement] if args.key?(:deferred_item_replacement)
          @developer_targeted_offers = args[:developer_targeted_offers] if args.key?(:developer_targeted_offers)
          @expiry_time = args[:expiry_time] if args.key?(:expiry_time)
          @item_replacement = args[:item_replacement] if args.key?(:item_replacement)
          @latest_successful_order_id = args[:latest_successful_order_id] if args.key?(:latest_successful_order_id)
          @offer_details = args[:offer_details] if args.key?(:offer_details)
          @offer_phase = args[:offer_phase] if args.key?(:offer_phase)
          @prepaid_plan = args[:prepaid_plan] if args.key?(:prepaid_plan)
          @product_id = args[:product_id] if args.key?(:product_id)
          @signup_promotion = args[:signup_promotion] if args.key?(:signup_promotion)
        end
      end
      
      # Indicates the status of a user's subscription purchase.
      class SubscriptionPurchaseV2
        include Google::Apis::Core::Hashable
      
        # The acknowledgement state of the subscription.
        # Corresponds to the JSON property `acknowledgementState`
        # @return [String]
        attr_accessor :acknowledgement_state
      
        # Information specific to a subscription in the SUBSCRIPTION_STATE_CANCELED or
        # SUBSCRIPTION_STATE_EXPIRED state.
        # Corresponds to the JSON property `canceledStateContext`
        # @return [Google::Apis::AndroidpublisherV3::CanceledStateContext]
        attr_accessor :canceled_state_context
      
        # Entity tag representing the current state of the subscription. The developer
        # will provide this etag for subscription actions. This etag is always present
        # for auto-renewing and prepaid subscriptions.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # User account identifier in the third-party service.
        # Corresponds to the JSON property `externalAccountIdentifiers`
        # @return [Google::Apis::AndroidpublisherV3::ExternalAccountIdentifiers]
        attr_accessor :external_account_identifiers
      
        # Additional context around subscriptions in IN_GRACE_PERIOD state.
        # Corresponds to the JSON property `inGracePeriodStateContext`
        # @return [Google::Apis::AndroidpublisherV3::InGracePeriodStateContext]
        attr_accessor :in_grace_period_state_context
      
        # This kind represents a SubscriptionPurchaseV2 object in the androidpublisher
        # service.
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # Item-level info for a subscription purchase. The items in the same purchase
        # should be either all with AutoRenewingPlan or all with PrepaidPlan.
        # Corresponds to the JSON property `lineItems`
        # @return [Array<Google::Apis::AndroidpublisherV3::SubscriptionPurchaseLineItem>]
        attr_accessor :line_items
      
        # The purchase token of the old subscription if this subscription is one of the
        # following: * Re-signup of a canceled but non-lapsed subscription * Upgrade/
        # downgrade from a previous subscription. * Convert from prepaid to auto
        # renewing subscription. * Convert from an auto renewing subscription to prepaid.
        # * Topup a prepaid subscription.
        # Corresponds to the JSON property `linkedPurchaseToken`
        # @return [String]
        attr_accessor :linked_purchase_token
      
        # Additional context around subscriptions in ON_HOLD state.
        # Corresponds to the JSON property `onHoldStateContext`
        # @return [Google::Apis::AndroidpublisherV3::OnHoldStateContext]
        attr_accessor :on_hold_state_context
      
        # Information specific to an out of app purchase.
        # Corresponds to the JSON property `outOfAppPurchaseContext`
        # @return [Google::Apis::AndroidpublisherV3::OutOfAppPurchaseContext]
        attr_accessor :out_of_app_purchase_context
      
        # Information specific to a subscription in paused state.
        # Corresponds to the JSON property `pausedStateContext`
        # @return [Google::Apis::AndroidpublisherV3::PausedStateContext]
        attr_accessor :paused_state_context
      
        # ISO 3166-1 alpha-2 billing country/region code of the user at the time the
        # subscription was granted.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # Time at which the subscription was granted. Not set for pending subscriptions (
        # subscription was created but awaiting payment during signup).
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        # Information associated with purchases made with 'Subscribe with Google'.
        # Corresponds to the JSON property `subscribeWithGoogleInfo`
        # @return [Google::Apis::AndroidpublisherV3::SubscribeWithGoogleInfo]
        attr_accessor :subscribe_with_google_info
      
        # The current state of the subscription.
        # Corresponds to the JSON property `subscriptionState`
        # @return [String]
        attr_accessor :subscription_state
      
        # Whether this subscription purchase is a test purchase.
        # Corresponds to the JSON property `testPurchase`
        # @return [Google::Apis::AndroidpublisherV3::TestPurchase]
        attr_accessor :test_purchase
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @acknowledgement_state = args[:acknowledgement_state] if args.key?(:acknowledgement_state)
          @canceled_state_context = args[:canceled_state_context] if args.key?(:canceled_state_context)
          @etag = args[:etag] if args.key?(:etag)
          @external_account_identifiers = args[:external_account_identifiers] if args.key?(:external_account_identifiers)
          @in_grace_period_state_context = args[:in_grace_period_state_context] if args.key?(:in_grace_period_state_context)
          @kind = args[:kind] if args.key?(:kind)
          @line_items = args[:line_items] if args.key?(:line_items)
          @linked_purchase_token = args[:linked_purchase_token] if args.key?(:linked_purchase_token)
          @on_hold_state_context = args[:on_hold_state_context] if args.key?(:on_hold_state_context)
          @out_of_app_purchase_context = args[:out_of_app_purchase_context] if args.key?(:out_of_app_purchase_context)
          @paused_state_context = args[:paused_state_context] if args.key?(:paused_state_context)
          @region_code = args[:region_code] if args.key?(:region_code)
          @start_time = args[:start_time] if args.key?(:start_time)
          @subscribe_with_google_info = args[:subscribe_with_google_info] if args.key?(:subscribe_with_google_info)
          @subscription_state = args[:subscription_state] if args.key?(:subscription_state)
          @test_purchase = args[:test_purchase] if args.key?(:test_purchase)
        end
      end
      
      # Request for the purchases.subscriptions.acknowledge API.
      class SubscriptionPurchasesAcknowledgeRequest
        include Google::Apis::Core::Hashable
      
        # Payload to attach to the purchase.
        # Corresponds to the JSON property `developerPayload`
        # @return [String]
        attr_accessor :developer_payload
      
        # User account identifier in your app.
        # Corresponds to the JSON property `externalAccountIds`
        # @return [Google::Apis::AndroidpublisherV3::ExternalAccountIds]
        attr_accessor :external_account_ids
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @developer_payload = args[:developer_payload] if args.key?(:developer_payload)
          @external_account_ids = args[:external_account_ids] if args.key?(:external_account_ids)
        end
      end
      
      # Request for the purchases.subscriptions.defer API.
      class SubscriptionPurchasesDeferRequest
        include Google::Apis::Core::Hashable
      
        # A SubscriptionDeferralInfo contains the data needed to defer a subscription
        # purchase to a future expiry time.
        # Corresponds to the JSON property `deferralInfo`
        # @return [Google::Apis::AndroidpublisherV3::SubscriptionDeferralInfo]
        attr_accessor :deferral_info
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deferral_info = args[:deferral_info] if args.key?(:deferral_info)
        end
      end
      
      # Response for the purchases.subscriptions.defer API.
      class SubscriptionPurchasesDeferResponse
        include Google::Apis::Core::Hashable
      
        # The new expiry time for the subscription in milliseconds since the Epoch.
        # Corresponds to the JSON property `newExpiryTimeMillis`
        # @return [Fixnum]
        attr_accessor :new_expiry_time_millis
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_expiry_time_millis = args[:new_expiry_time_millis] if args.key?(:new_expiry_time_millis)
        end
      end
      
      # Details about taxation, Google Play policy, and legal compliance for
      # subscription products.
      class SubscriptionTaxAndComplianceSettings
        include Google::Apis::Core::Hashable
      
        # Digital content or service classification for products distributed to users in
        # the European Economic Area (EEA). The withdrawal regime under EEA consumer
        # laws depends on this classification. Refer to the [Help Center article](https:/
        # /support.google.com/googleplay/android-developer/answer/10463498) for more
        # information.
        # Corresponds to the JSON property `eeaWithdrawalRightType`
        # @return [String]
        attr_accessor :eea_withdrawal_right_type
      
        # Whether this subscription is declared as a product representing a tokenized
        # digital asset.
        # Corresponds to the JSON property `isTokenizedDigitalAsset`
        # @return [Boolean]
        attr_accessor :is_tokenized_digital_asset
        alias_method :is_tokenized_digital_asset?, :is_tokenized_digital_asset
      
        # Product tax category code to assign to the subscription. Product tax category
        # determines the transaction tax rates applied to the subscription. Refer to the
        # [Help Center article](https://support.google.com/googleplay/android-developer/
        # answer/16408159) for more information.
        # Corresponds to the JSON property `productTaxCategoryCode`
        # @return [String]
        attr_accessor :product_tax_category_code
      
        # Regional age rating information. Currently this field is only supported for
        # region code `US`.
        # Corresponds to the JSON property `regionalProductAgeRatingInfos`
        # @return [Array<Google::Apis::AndroidpublisherV3::RegionalProductAgeRatingInfo>]
        attr_accessor :regional_product_age_rating_infos
      
        # A mapping from region code to tax rate details. The keys are region codes as
        # defined by Unicode's "CLDR".
        # Corresponds to the JSON property `taxRateInfoByRegionCode`
        # @return [Hash<String,Google::Apis::AndroidpublisherV3::RegionalTaxRateInfo>]
        attr_accessor :tax_rate_info_by_region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eea_withdrawal_right_type = args[:eea_withdrawal_right_type] if args.key?(:eea_withdrawal_right_type)
          @is_tokenized_digital_asset = args[:is_tokenized_digital_asset] if args.key?(:is_tokenized_digital_asset)
          @product_tax_category_code = args[:product_tax_category_code] if args.key?(:product_tax_category_code)
          @regional_product_age_rating_infos = args[:regional_product_age_rating_infos] if args.key?(:regional_product_age_rating_infos)
          @tax_rate_info_by_region_code = args[:tax_rate_info_by_region_code] if args.key?(:tax_rate_info_by_region_code)
        end
      end
      
      # Options for system APKs.
      class SystemApkOptions
        include Google::Apis::Core::Hashable
      
        # Whether to use the rotated key for signing the system APK.
        # Corresponds to the JSON property `rotated`
        # @return [Boolean]
        attr_accessor :rotated
        alias_method :rotated?, :rotated
      
        # Whether system APK was generated with uncompressed dex files.
        # Corresponds to the JSON property `uncompressedDexFiles`
        # @return [Boolean]
        attr_accessor :uncompressed_dex_files
        alias_method :uncompressed_dex_files?, :uncompressed_dex_files
      
        # Whether system APK was generated with uncompressed native libraries.
        # Corresponds to the JSON property `uncompressedNativeLibraries`
        # @return [Boolean]
        attr_accessor :uncompressed_native_libraries
        alias_method :uncompressed_native_libraries?, :uncompressed_native_libraries
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @rotated = args[:rotated] if args.key?(:rotated)
          @uncompressed_dex_files = args[:uncompressed_dex_files] if args.key?(:uncompressed_dex_files)
          @uncompressed_native_libraries = args[:uncompressed_native_libraries] if args.key?(:uncompressed_native_libraries)
        end
      end
      
      # Response to list previously created system APK variants.
      class SystemApksListResponse
        include Google::Apis::Core::Hashable
      
        # All system APK variants created.
        # Corresponds to the JSON property `variants`
        # @return [Array<Google::Apis::AndroidpublisherV3::Variant>]
        attr_accessor :variants
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @variants = args[:variants] if args.key?(:variants)
        end
      end
      
      # Representation of a system feature.
      class SystemFeature
        include Google::Apis::Core::Hashable
      
        # The name of the feature.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Information specific to cancellations initiated by Google system.
      class SystemInitiatedCancellation
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Representation of a System-on-Chip (SoC) of an Android device. Can be used to
      # target S+ devices.
      class SystemOnChip
        include Google::Apis::Core::Hashable
      
        # Required. The designer of the SoC, eg. "Google" Value of build property "ro.
        # soc.manufacturer" https://developer.android.com/reference/android/os/Build#
        # SOC_MANUFACTURER Required.
        # Corresponds to the JSON property `manufacturer`
        # @return [String]
        attr_accessor :manufacturer
      
        # Required. The model of the SoC, eg. "Tensor" Value of build property "ro.soc.
        # model" https://developer.android.com/reference/android/os/Build#SOC_MODEL
        # Required.
        # Corresponds to the JSON property `model`
        # @return [String]
        attr_accessor :model
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @manufacturer = args[:manufacturer] if args.key?(:manufacturer)
          @model = args[:model] if args.key?(:model)
        end
      end
      
      # Targeting details for a recovery action such as regions, android sdk levels,
      # app versions etc.
      class Targeting
        include Google::Apis::Core::Hashable
      
        # Object representation to describe all set of users.
        # Corresponds to the JSON property `allUsers`
        # @return [Google::Apis::AndroidpublisherV3::AllUsers]
        attr_accessor :all_users
      
        # Android api level targeting data for app recovery action targeting.
        # Corresponds to the JSON property `androidSdks`
        # @return [Google::Apis::AndroidpublisherV3::AndroidSdks]
        attr_accessor :android_sdks
      
        # Region targeting data for app recovery action targeting.
        # Corresponds to the JSON property `regions`
        # @return [Google::Apis::AndroidpublisherV3::Regions]
        attr_accessor :regions
      
        # Data format for a list of app versions.
        # Corresponds to the JSON property `versionList`
        # @return [Google::Apis::AndroidpublisherV3::AppVersionList]
        attr_accessor :version_list
      
        # Data format for a continuous range of app versions.
        # Corresponds to the JSON property `versionRange`
        # @return [Google::Apis::AndroidpublisherV3::AppVersionRange]
        attr_accessor :version_range
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @all_users = args[:all_users] if args.key?(:all_users)
          @android_sdks = args[:android_sdks] if args.key?(:android_sdks)
          @regions = args[:regions] if args.key?(:regions)
          @version_list = args[:version_list] if args.key?(:version_list)
          @version_range = args[:version_range] if args.key?(:version_range)
        end
      end
      
      # Targeting information about the generated apks.
      class TargetingInfo
        include Google::Apis::Core::Hashable
      
        # List of created asset slices.
        # Corresponds to the JSON property `assetSliceSet`
        # @return [Array<Google::Apis::AndroidpublisherV3::AssetSliceSet>]
        attr_accessor :asset_slice_set
      
        # The package name of this app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # List of the created variants.
        # Corresponds to the JSON property `variant`
        # @return [Array<Google::Apis::AndroidpublisherV3::SplitApkVariant>]
        attr_accessor :variant
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @asset_slice_set = args[:asset_slice_set] if args.key?(:asset_slice_set)
          @package_name = args[:package_name] if args.key?(:package_name)
          @variant = args[:variant] if args.key?(:variant)
        end
      end
      
      # Defines the scope of subscriptions which a targeting rule can match to target
      # offers to users based on past or current entitlement.
      class TargetingRuleScope
        include Google::Apis::Core::Hashable
      
        # Represents the targeting rule scope corresponding to any subscription in the
        # parent app.
        # Corresponds to the JSON property `anySubscriptionInApp`
        # @return [Google::Apis::AndroidpublisherV3::TargetingRuleScopeAnySubscriptionInApp]
        attr_accessor :any_subscription_in_app
      
        # The scope of the current targeting rule is the subscription with the specified
        # subscription ID. Must be a subscription within the same parent app.
        # Corresponds to the JSON property `specificSubscriptionInApp`
        # @return [String]
        attr_accessor :specific_subscription_in_app
      
        # Represents the targeting rule scope corresponding to the subscriptions in
        # which this offer is defined.
        # Corresponds to the JSON property `thisSubscription`
        # @return [Google::Apis::AndroidpublisherV3::TargetingRuleScopeThisSubscription]
        attr_accessor :this_subscription
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @any_subscription_in_app = args[:any_subscription_in_app] if args.key?(:any_subscription_in_app)
          @specific_subscription_in_app = args[:specific_subscription_in_app] if args.key?(:specific_subscription_in_app)
          @this_subscription = args[:this_subscription] if args.key?(:this_subscription)
        end
      end
      
      # Represents the targeting rule scope corresponding to any subscription in the
      # parent app.
      class TargetingRuleScopeAnySubscriptionInApp
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents the targeting rule scope corresponding to the subscriptions in
      # which this offer is defined.
      class TargetingRuleScopeThisSubscription
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Update type for targeting. Note it is always a subset Targeting.
      class TargetingUpdate
        include Google::Apis::Core::Hashable
      
        # Object representation to describe all set of users.
        # Corresponds to the JSON property `allUsers`
        # @return [Google::Apis::AndroidpublisherV3::AllUsers]
        attr_accessor :all_users
      
        # Android api level targeting data for app recovery action targeting.
        # Corresponds to the JSON property `androidSdks`
        # @return [Google::Apis::AndroidpublisherV3::AndroidSdks]
        attr_accessor :android_sdks
      
        # Region targeting data for app recovery action targeting.
        # Corresponds to the JSON property `regions`
        # @return [Google::Apis::AndroidpublisherV3::Regions]
        attr_accessor :regions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @all_users = args[:all_users] if args.key?(:all_users)
          @android_sdks = args[:android_sdks] if args.key?(:android_sdks)
          @regions = args[:regions] if args.key?(:regions)
        end
      end
      
      # Used to indicate that the plan transition is tentative.
      class TentativeTransition
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Whether this subscription purchase is a test purchase.
      class TestPurchase
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Context about a test purchase.
      class TestPurchaseContext
        include Google::Apis::Core::Hashable
      
        # The fop type of the test purchase.
        # Corresponds to the JSON property `fopType`
        # @return [String]
        attr_accessor :fop_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @fop_type = args[:fop_type] if args.key?(:fop_type)
        end
      end
      
      # The testers of an app. The resource for TestersService. Note: while it is
      # possible in the Play Console UI to add testers via email lists, email lists
      # are not supported by this resource.
      class Testers
        include Google::Apis::Core::Hashable
      
        # All testing Google Groups, as email addresses.
        # Corresponds to the JSON property `googleGroups`
        # @return [Array<String>]
        attr_accessor :google_groups
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @google_groups = args[:google_groups] if args.key?(:google_groups)
        end
      end
      
      # Represents texture compression format.
      class TextureCompressionFormat
        include Google::Apis::Core::Hashable
      
        # Alias for texture compression format.
        # Corresponds to the JSON property `alias`
        # @return [String]
        attr_accessor :alias
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alias = args[:alias] if args.key?(:alias)
        end
      end
      
      # Targeting by a texture compression format.
      class TextureCompressionFormatTargeting
        include Google::Apis::Core::Hashable
      
        # List of alternative TCFs (TCFs targeted by the sibling splits).
        # Corresponds to the JSON property `alternatives`
        # @return [Array<Google::Apis::AndroidpublisherV3::TextureCompressionFormat>]
        attr_accessor :alternatives
      
        # The list of targeted TCFs. Should not be empty.
        # Corresponds to the JSON property `value`
        # @return [Array<Google::Apis::AndroidpublisherV3::TextureCompressionFormat>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alternatives = args[:alternatives] if args.key?(:alternatives)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # A Timestamp represents a point in time independent of any time zone or local
      # calendar, encoded as a count of seconds and fractions of seconds at nanosecond
      # resolution. The count is relative to an epoch at UTC midnight on January 1,
      # 1970.
      class Timestamp
        include Google::Apis::Core::Hashable
      
        # Non-negative fractions of a second at nanosecond resolution. Must be from 0 to
        # 999,999,999 inclusive.
        # Corresponds to the JSON property `nanos`
        # @return [Fixnum]
        attr_accessor :nanos
      
        # Represents seconds of UTC time since Unix epoch.
        # Corresponds to the JSON property `seconds`
        # @return [Fixnum]
        attr_accessor :seconds
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @nanos = args[:nanos] if args.key?(:nanos)
          @seconds = args[:seconds] if args.key?(:seconds)
        end
      end
      
      # Pagination information returned by a List operation when token pagination is
      # enabled. List operations that supports paging return only one "page" of
      # results. This protocol buffer message describes the page that has been
      # returned. When using token pagination, clients should use the next/previous
      # token to get another page of the result. The presence or absence of next/
      # previous token indicates whether a next/previous page is available and
      # provides a mean of accessing this page. ListRequest.page_token should be set
      # to either next_page_token or previous_page_token to access another page.
      class TokenPagination
        include Google::Apis::Core::Hashable
      
        # Tokens to pass to the standard list field 'page_token'. Whenever available,
        # tokens are preferred over manipulating start_index.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # 
        # Corresponds to the JSON property `previousPageToken`
        # @return [String]
        attr_accessor :previous_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @previous_page_token = args[:previous_page_token] if args.key?(:previous_page_token)
        end
      end
      
      # A track configuration. The resource for TracksService.
      class Track
        include Google::Apis::Core::Hashable
      
        # In a read request, represents all active releases in the track. In an update
        # request, represents desired changes.
        # Corresponds to the JSON property `releases`
        # @return [Array<Google::Apis::AndroidpublisherV3::TrackRelease>]
        attr_accessor :releases
      
        # Identifier of the track. Form factor tracks have a special prefix as an
        # identifier, for example `wear:production`, `automotive:production`. [More on
        # track name](https://developers.google.com/android-publisher/tracks#ff-track-
        # name)
        # Corresponds to the JSON property `track`
        # @return [String]
        attr_accessor :track
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @releases = args[:releases] if args.key?(:releases)
          @track = args[:track] if args.key?(:track)
        end
      end
      
      # Configurations of the new track.
      class TrackConfig
        include Google::Apis::Core::Hashable
      
        # Required. Form factor of the new track. Defaults to the default track.
        # Corresponds to the JSON property `formFactor`
        # @return [String]
        attr_accessor :form_factor
      
        # Required. Identifier of the new track. For default tracks, this field consists
        # of the track alias only. Form factor tracks have a special prefix as an
        # identifier, for example `wear:production`, `automotive:production`. This
        # prefix must match the value of the `form_factor` field, if it is not a default
        # track. [More on track name](https://developers.google.com/android-publisher/
        # tracks#ff-track-name)
        # Corresponds to the JSON property `track`
        # @return [String]
        attr_accessor :track
      
        # Required. Type of the new track. Currently, the only supported value is
        # closedTesting.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @form_factor = args[:form_factor] if args.key?(:form_factor)
          @track = args[:track] if args.key?(:track)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Resource for per-track country availability information.
      class TrackCountryAvailability
        include Google::Apis::Core::Hashable
      
        # A list of one or more countries where artifacts in this track are available.
        # This list includes all countries that are targeted by the track, even if only
        # specific carriers are targeted in that country.
        # Corresponds to the JSON property `countries`
        # @return [Array<Google::Apis::AndroidpublisherV3::TrackTargetedCountry>]
        attr_accessor :countries
      
        # Whether artifacts in this track are available to "rest of the world" countries.
        # Corresponds to the JSON property `restOfWorld`
        # @return [Boolean]
        attr_accessor :rest_of_world
        alias_method :rest_of_world?, :rest_of_world
      
        # Whether this track's availability is synced with the default production track.
        # See https://support.google.com/googleplay/android-developer/answer/7550024 for
        # more information on syncing country availability with production. Note that if
        # this is true, the returned "countries" and "rest_of_world" fields will reflect
        # the values for the default production track.
        # Corresponds to the JSON property `syncWithProduction`
        # @return [Boolean]
        attr_accessor :sync_with_production
        alias_method :sync_with_production?, :sync_with_production
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @countries = args[:countries] if args.key?(:countries)
          @rest_of_world = args[:rest_of_world] if args.key?(:rest_of_world)
          @sync_with_production = args[:sync_with_production] if args.key?(:sync_with_production)
        end
      end
      
      # A release within a track.
      class TrackRelease
        include Google::Apis::Core::Hashable
      
        # Country targeting specification.
        # Corresponds to the JSON property `countryTargeting`
        # @return [Google::Apis::AndroidpublisherV3::CountryTargeting]
        attr_accessor :country_targeting
      
        # In-app update priority of the release. All newly added APKs in the release
        # will be considered at this priority. Can take values in the range [0, 5], with
        # 5 the highest priority. Defaults to 0. in_app_update_priority can not be
        # updated once the release is rolled out. See https://developer.android.com/
        # guide/playcore/in-app-updates.
        # Corresponds to the JSON property `inAppUpdatePriority`
        # @return [Fixnum]
        attr_accessor :in_app_update_priority
      
        # The release name. Not required to be unique. If not set, the name is generated
        # from the APK's version_name. If the release contains multiple APKs, the name
        # is generated from the date.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # A description of what is new in this release.
        # Corresponds to the JSON property `releaseNotes`
        # @return [Array<Google::Apis::AndroidpublisherV3::LocalizedText>]
        attr_accessor :release_notes
      
        # The status of the release.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # Fraction of users who are eligible for a staged release. 0 < fraction < 1. Can
        # only be set when status is "inProgress" or "halted".
        # Corresponds to the JSON property `userFraction`
        # @return [Float]
        attr_accessor :user_fraction
      
        # Version codes of all APKs in the release. Must include version codes to retain
        # from previous releases.
        # Corresponds to the JSON property `versionCodes`
        # @return [Array<Fixnum>]
        attr_accessor :version_codes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_targeting = args[:country_targeting] if args.key?(:country_targeting)
          @in_app_update_priority = args[:in_app_update_priority] if args.key?(:in_app_update_priority)
          @name = args[:name] if args.key?(:name)
          @release_notes = args[:release_notes] if args.key?(:release_notes)
          @status = args[:status] if args.key?(:status)
          @user_fraction = args[:user_fraction] if args.key?(:user_fraction)
          @version_codes = args[:version_codes] if args.key?(:version_codes)
        end
      end
      
      # Representation of a single country where the contents of a track can be made
      # available.
      class TrackTargetedCountry
        include Google::Apis::Core::Hashable
      
        # The country that can be targeted, as a two-letter CLDR code.
        # Corresponds to the JSON property `countryCode`
        # @return [String]
        attr_accessor :country_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_code = args[:country_code] if args.key?(:country_code)
        end
      end
      
      # Response listing all tracks.
      class TracksListResponse
        include Google::Apis::Core::Hashable
      
        # The kind of this response ("androidpublisher#tracksListResponse").
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # All tracks (including tracks with no releases).
        # Corresponds to the JSON property `tracks`
        # @return [Array<Google::Apis::AndroidpublisherV3::Track>]
        attr_accessor :tracks
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @kind = args[:kind] if args.key?(:kind)
          @tracks = args[:tracks] if args.key?(:tracks)
        end
      end
      
      # Information related to a scheduled plan transition.
      class TransitionInfo
        include Google::Apis::Core::Hashable
      
        # The current expected time at which the plan may be transitioned. This is
        # subject to change (to a future time) due to cases where the renewal time
        # shifts like pause and account hold.
        # Corresponds to the JSON property `expectedTransitionTime`
        # @return [String]
        attr_accessor :expected_transition_time
      
        # Represents an amount of money with its currency type.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::AndroidpublisherV3::Money]
        attr_accessor :price
      
        # Output only. [Required] The current state of the transition.
        # Corresponds to the JSON property `transitionState`
        # @return [String]
        attr_accessor :transition_state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expected_transition_time = args[:expected_transition_time] if args.key?(:expected_transition_time)
          @price = args[:price] if args.key?(:price)
          @transition_state = args[:transition_state] if args.key?(:transition_state)
        end
      end
      
      # Configuration for a transition target base plan.
      class TransitionTargetConfig
        include Google::Apis::Core::Hashable
      
        # Required. The ID of the transition target base plan.
        # Corresponds to the JSON property `basePlanId`
        # @return [String]
        attr_accessor :base_plan_id
      
        # Required. The ID of the parent subscription this transition target base plan
        # belongs to.
        # Corresponds to the JSON property `productId`
        # @return [String]
        attr_accessor :product_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_plan_id = args[:base_plan_id] if args.key?(:base_plan_id)
          @product_id = args[:product_id] if args.key?(:product_id)
        end
      end
      
      # Request to update the publish status of an app store hosted app. The default
      # state for any app with an update is PUBLISHED. It is not necessary to call
      # this RPC explicitly to set an app to PUBLISHED.
      class UpdateAppStoreHostedAppPublishStatusRequest
        include Google::Apis::Core::Hashable
      
        # Required. The new publish state for the hosted app.
        # Corresponds to the JSON property `publishState`
        # @return [String]
        attr_accessor :publish_state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @publish_state = args[:publish_state] if args.key?(:publish_state)
        end
      end
      
      # Response for updating the publish status of an app store hosted app.
      class UpdateAppStoreHostedAppPublishStatusResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request to update an app record for an app store hosted app.
      class UpdateAppStoreHostedAppRequest
        include Google::Apis::Core::Hashable
      
        # Information about active APKs of an app store hosted app.
        # Corresponds to the JSON property `activeApks`
        # @return [Google::Apis::AndroidpublisherV3::AppStoreAppActiveApks]
        attr_accessor :active_apks
      
        # Required. Localized store listings details of the update.
        # Corresponds to the JSON property `activeLocalizedStoreListings`
        # @return [Array<Google::Apis::AndroidpublisherV3::AppStoreAppStoreListing>]
        attr_accessor :active_localized_store_listings
      
        # Details about the app.
        # Corresponds to the JSON property `appDetails`
        # @return [Google::Apis::AndroidpublisherV3::AppStoreAppDetails]
        attr_accessor :app_details
      
        # Required. Package name of the app.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Required. Policy declarations provided for the app.
        # Corresponds to the JSON property `policyDeclarations`
        # @return [Array<Google::Apis::AndroidpublisherV3::AppStoreAppPolicyDeclaration>]
        attr_accessor :policy_declarations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @active_apks = args[:active_apks] if args.key?(:active_apks)
          @active_localized_store_listings = args[:active_localized_store_listings] if args.key?(:active_localized_store_listings)
          @app_details = args[:app_details] if args.key?(:app_details)
          @package_name = args[:package_name] if args.key?(:package_name)
          @policy_declarations = args[:policy_declarations] if args.key?(:policy_declarations)
        end
      end
      
      # Response for updating an app record for an app store hosted app.
      class UpdateAppStoreHostedAppResponse
        include Google::Apis::Core::Hashable
      
        # Unique identifier for the specific version of the hosted app submitted in this
        # update. This identifier can be used to correlate publishing signals (such as
        # those returned by ListHostedAppsPublishingSignals) with this specific app
        # update.
        # Corresponds to the JSON property `updateId`
        # @return [String]
        attr_accessor :update_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @update_id = args[:update_id] if args.key?(:update_id)
        end
      end
      
      # Request message to update the state of a subscription base plan.
      class UpdateBasePlanStateRequest
        include Google::Apis::Core::Hashable
      
        # Request message for ActivateBasePlan.
        # Corresponds to the JSON property `activateBasePlanRequest`
        # @return [Google::Apis::AndroidpublisherV3::ActivateBasePlanRequest]
        attr_accessor :activate_base_plan_request
      
        # Request message for DeactivateBasePlan.
        # Corresponds to the JSON property `deactivateBasePlanRequest`
        # @return [Google::Apis::AndroidpublisherV3::DeactivateBasePlanRequest]
        attr_accessor :deactivate_base_plan_request
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activate_base_plan_request = args[:activate_base_plan_request] if args.key?(:activate_base_plan_request)
          @deactivate_base_plan_request = args[:deactivate_base_plan_request] if args.key?(:deactivate_base_plan_request)
        end
      end
      
      # Request message for UpdateOneTimeProductOffer.
      class UpdateOneTimeProductOfferRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If set to true, and the offer with the given package_name,
        # product_id, purchase_option_id and offer_id doesn't exist, an offer will be
        # created. If a new offer is created, the update_mask is ignored.
        # Corresponds to the JSON property `allowMissing`
        # @return [Boolean]
        attr_accessor :allow_missing
        alias_method :allow_missing?, :allow_missing
      
        # Optional. The latency tolerance for the propagation of this offer update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # A single offer for a one-time product.
        # Corresponds to the JSON property `oneTimeProductOffer`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProductOffer]
        attr_accessor :one_time_product_offer
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionsVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :regions_version
      
        # Required. The list of fields to be updated.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_missing = args[:allow_missing] if args.key?(:allow_missing)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @one_time_product_offer = args[:one_time_product_offer] if args.key?(:one_time_product_offer)
          @regions_version = args[:regions_version] if args.key?(:regions_version)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Request message to update the state of a one-time product offer.
      class UpdateOneTimeProductOfferStateRequest
        include Google::Apis::Core::Hashable
      
        # Request message for ActivateOneTimeProductOffer.
        # Corresponds to the JSON property `activateOneTimeProductOfferRequest`
        # @return [Google::Apis::AndroidpublisherV3::ActivateOneTimeProductOfferRequest]
        attr_accessor :activate_one_time_product_offer_request
      
        # Request message for CancelOneTimeProductOffer.
        # Corresponds to the JSON property `cancelOneTimeProductOfferRequest`
        # @return [Google::Apis::AndroidpublisherV3::CancelOneTimeProductOfferRequest]
        attr_accessor :cancel_one_time_product_offer_request
      
        # Request message for DeactivateOneTimeProductOffer.
        # Corresponds to the JSON property `deactivateOneTimeProductOfferRequest`
        # @return [Google::Apis::AndroidpublisherV3::DeactivateOneTimeProductOfferRequest]
        attr_accessor :deactivate_one_time_product_offer_request
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activate_one_time_product_offer_request = args[:activate_one_time_product_offer_request] if args.key?(:activate_one_time_product_offer_request)
          @cancel_one_time_product_offer_request = args[:cancel_one_time_product_offer_request] if args.key?(:cancel_one_time_product_offer_request)
          @deactivate_one_time_product_offer_request = args[:deactivate_one_time_product_offer_request] if args.key?(:deactivate_one_time_product_offer_request)
        end
      end
      
      # Request message for UpdateOneTimeProduct.
      class UpdateOneTimeProductRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If set to true, and the one-time product with the given package_name
        # and product_id doesn't exist, the one-time product will be created. If a new
        # one-time product is created, update_mask is ignored.
        # Corresponds to the JSON property `allowMissing`
        # @return [Boolean]
        attr_accessor :allow_missing
        alias_method :allow_missing?, :allow_missing
      
        # Optional. The latency tolerance for the propagation of this product upsert.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # A single one-time product for an app.
        # Corresponds to the JSON property `oneTimeProduct`
        # @return [Google::Apis::AndroidpublisherV3::OneTimeProduct]
        attr_accessor :one_time_product
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionsVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :regions_version
      
        # Required. The list of fields to be updated.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_missing = args[:allow_missing] if args.key?(:allow_missing)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @one_time_product = args[:one_time_product] if args.key?(:one_time_product)
          @regions_version = args[:regions_version] if args.key?(:regions_version)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Request message to update the state of a one-time product purchase option.
      class UpdatePurchaseOptionStateRequest
        include Google::Apis::Core::Hashable
      
        # Request message for UpdatePurchaseOptionState.
        # Corresponds to the JSON property `activatePurchaseOptionRequest`
        # @return [Google::Apis::AndroidpublisherV3::ActivatePurchaseOptionRequest]
        attr_accessor :activate_purchase_option_request
      
        # Request message for UpdatePurchaseOptionState.
        # Corresponds to the JSON property `deactivatePurchaseOptionRequest`
        # @return [Google::Apis::AndroidpublisherV3::DeactivatePurchaseOptionRequest]
        attr_accessor :deactivate_purchase_option_request
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activate_purchase_option_request = args[:activate_purchase_option_request] if args.key?(:activate_purchase_option_request)
          @deactivate_purchase_option_request = args[:deactivate_purchase_option_request] if args.key?(:deactivate_purchase_option_request)
        end
      end
      
      # Request message for UpdateSubscriptionOffer.
      class UpdateSubscriptionOfferRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If set to true, and the subscription offer with the given
        # package_name, product_id, base_plan_id and offer_id doesn't exist, an offer
        # will be created. If a new offer is created, update_mask is ignored.
        # Corresponds to the JSON property `allowMissing`
        # @return [Boolean]
        attr_accessor :allow_missing
        alias_method :allow_missing?, :allow_missing
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionsVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :regions_version
      
        # A single, temporary offer
        # Corresponds to the JSON property `subscriptionOffer`
        # @return [Google::Apis::AndroidpublisherV3::SubscriptionOffer]
        attr_accessor :subscription_offer
      
        # Required. The list of fields to be updated.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_missing = args[:allow_missing] if args.key?(:allow_missing)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @regions_version = args[:regions_version] if args.key?(:regions_version)
          @subscription_offer = args[:subscription_offer] if args.key?(:subscription_offer)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Request message to update the state of a subscription offer.
      class UpdateSubscriptionOfferStateRequest
        include Google::Apis::Core::Hashable
      
        # Request message for ActivateSubscriptionOffer.
        # Corresponds to the JSON property `activateSubscriptionOfferRequest`
        # @return [Google::Apis::AndroidpublisherV3::ActivateSubscriptionOfferRequest]
        attr_accessor :activate_subscription_offer_request
      
        # Request message for DeactivateSubscriptionOffer.
        # Corresponds to the JSON property `deactivateSubscriptionOfferRequest`
        # @return [Google::Apis::AndroidpublisherV3::DeactivateSubscriptionOfferRequest]
        attr_accessor :deactivate_subscription_offer_request
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activate_subscription_offer_request = args[:activate_subscription_offer_request] if args.key?(:activate_subscription_offer_request)
          @deactivate_subscription_offer_request = args[:deactivate_subscription_offer_request] if args.key?(:deactivate_subscription_offer_request)
        end
      end
      
      # Request message for UpdateSubscription.
      class UpdateSubscriptionRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If set to true, and the subscription with the given package_name and
        # product_id doesn't exist, the subscription will be created. If a new
        # subscription is created, update_mask is ignored.
        # Corresponds to the JSON property `allowMissing`
        # @return [Boolean]
        attr_accessor :allow_missing
        alias_method :allow_missing?, :allow_missing
      
        # Optional. The latency tolerance for the propagation of this product update.
        # Defaults to latency-sensitive.
        # Corresponds to the JSON property `latencyTolerance`
        # @return [String]
        attr_accessor :latency_tolerance
      
        # The version of the available regions being used for the specified resource.
        # Corresponds to the JSON property `regionsVersion`
        # @return [Google::Apis::AndroidpublisherV3::RegionsVersion]
        attr_accessor :regions_version
      
        # A single subscription for an app.
        # Corresponds to the JSON property `subscription`
        # @return [Google::Apis::AndroidpublisherV3::Subscription]
        attr_accessor :subscription
      
        # Required. The list of fields to be updated.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_missing = args[:allow_missing] if args.key?(:allow_missing)
          @latency_tolerance = args[:latency_tolerance] if args.key?(:latency_tolerance)
          @regions_version = args[:regions_version] if args.key?(:regions_version)
          @subscription = args[:subscription] if args.key?(:subscription)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Represents a targeting rule of the form: User currently has `scope` [with
      # billing period `billing_period`].
      class UpgradeTargetingRule
        include Google::Apis::Core::Hashable
      
        # The specific billing period duration, specified in ISO 8601 format, that a
        # user must be currently subscribed to to be eligible for this rule. If not
        # specified, users subscribed to any billing period are matched.
        # Corresponds to the JSON property `billingPeriodDuration`
        # @return [String]
        attr_accessor :billing_period_duration
      
        # Limit this offer to only once per user. If set to true, a user can never be
        # eligible for this offer again if they ever subscribed to this offer.
        # Corresponds to the JSON property `oncePerUser`
        # @return [Boolean]
        attr_accessor :once_per_user
        alias_method :once_per_user?, :once_per_user
      
        # Defines the scope of subscriptions which a targeting rule can match to target
        # offers to users based on past or current entitlement.
        # Corresponds to the JSON property `scope`
        # @return [Google::Apis::AndroidpublisherV3::TargetingRuleScope]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @billing_period_duration = args[:billing_period_duration] if args.key?(:billing_period_duration)
          @once_per_user = args[:once_per_user] if args.key?(:once_per_user)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # Request to upload an APK.
      class UploadApkRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response for uploading an APK.
      class UploadApkResponse
        include Google::Apis::Core::Hashable
      
        # The unique ID of the uploaded APK.
        # Corresponds to the JSON property `apkId`
        # @return [String]
        attr_accessor :apk_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apk_id = args[:apk_id] if args.key?(:apk_id)
        end
      end
      
      # Request to upload a policy declaration file.
      class UploadAppStoreAppPolicyDeclarationFileRequest
        include Google::Apis::Core::Hashable
      
        # Required. Type of the policy declaration file.
        # Corresponds to the JSON property `fileType`
        # @return [String]
        attr_accessor :file_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_type = args[:file_type] if args.key?(:file_type)
        end
      end
      
      # Response for uploading a policy declaration file.
      class UploadAppStoreAppPolicyDeclarationFileResponse
        include Google::Apis::Core::Hashable
      
        # The unique ID of the uploaded file.
        # Corresponds to the JSON property `fileId`
        # @return [String]
        attr_accessor :file_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_id = args[:file_id] if args.key?(:file_id)
        end
      end
      
      # Request to upload an image.
      class UploadImageRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response for uploading an image.
      class UploadImageResponse
        include Google::Apis::Core::Hashable
      
        # The unique ID of the uploaded image.
        # Corresponds to the JSON property `imageId`
        # @return [String]
        attr_accessor :image_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @image_id = args[:image_id] if args.key?(:image_id)
        end
      end
      
      # A user resource.
      class User
        include Google::Apis::Core::Hashable
      
        # Output only. The state of the user's access to the Play Console.
        # Corresponds to the JSON property `accessState`
        # @return [String]
        attr_accessor :access_state
      
        # Permissions for the user which apply across the developer account.
        # Corresponds to the JSON property `developerAccountPermissions`
        # @return [Array<String>]
        attr_accessor :developer_account_permissions
      
        # Immutable. The user's email address.
        # Corresponds to the JSON property `email`
        # @return [String]
        attr_accessor :email
      
        # The time at which the user's access expires, if set. When setting this value,
        # it must always be in the future.
        # Corresponds to the JSON property `expirationTime`
        # @return [String]
        attr_accessor :expiration_time
      
        # Output only. Per-app permissions for the user.
        # Corresponds to the JSON property `grants`
        # @return [Array<Google::Apis::AndroidpublisherV3::Grant>]
        attr_accessor :grants
      
        # Required. Resource name for this user, following the pattern "developers/`
        # developer`/users/`email`".
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. Whether there are more permissions for the user that are not
        # represented here. This can happen if the caller does not have permission to
        # manage all apps in the account. This is also `true` if this user is the
        # account owner. If this field is `true`, it should be taken as a signal that
        # this user cannot be fully managed via the API. That is, the API caller is not
        # be able to manage all of the permissions this user holds, either because it
        # doesn't know about them or because the user is the account owner.
        # Corresponds to the JSON property `partial`
        # @return [Boolean]
        attr_accessor :partial
        alias_method :partial?, :partial
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @access_state = args[:access_state] if args.key?(:access_state)
          @developer_account_permissions = args[:developer_account_permissions] if args.key?(:developer_account_permissions)
          @email = args[:email] if args.key?(:email)
          @expiration_time = args[:expiration_time] if args.key?(:expiration_time)
          @grants = args[:grants] if args.key?(:grants)
          @name = args[:name] if args.key?(:name)
          @partial = args[:partial] if args.key?(:partial)
        end
      end
      
      # User entry from conversation between user and developer.
      class UserComment
        include Google::Apis::Core::Hashable
      
        # Integer Android SDK version of the user's device at the time the review was
        # written, e.g. 23 is Marshmallow. May be absent.
        # Corresponds to the JSON property `androidOsVersion`
        # @return [Fixnum]
        attr_accessor :android_os_version
      
        # Integer version code of the app as installed at the time the review was
        # written. May be absent.
        # Corresponds to the JSON property `appVersionCode`
        # @return [Fixnum]
        attr_accessor :app_version_code
      
        # String version name of the app as installed at the time the review was written.
        # May be absent.
        # Corresponds to the JSON property `appVersionName`
        # @return [String]
        attr_accessor :app_version_name
      
        # Codename for the reviewer's device, e.g. klte, flounder. May be absent.
        # Corresponds to the JSON property `device`
        # @return [String]
        attr_accessor :device
      
        # Characteristics of the user's device.
        # Corresponds to the JSON property `deviceMetadata`
        # @return [Google::Apis::AndroidpublisherV3::DeviceMetadata]
        attr_accessor :device_metadata
      
        # A Timestamp represents a point in time independent of any time zone or local
        # calendar, encoded as a count of seconds and fractions of seconds at nanosecond
        # resolution. The count is relative to an epoch at UTC midnight on January 1,
        # 1970.
        # Corresponds to the JSON property `lastModified`
        # @return [Google::Apis::AndroidpublisherV3::Timestamp]
        attr_accessor :last_modified
      
        # Untranslated text of the review, where the review was translated. If the
        # review was not translated this is left blank.
        # Corresponds to the JSON property `originalText`
        # @return [String]
        attr_accessor :original_text
      
        # Language code for the reviewer. This is taken from the device settings so is
        # not guaranteed to match the language the review is written in. May be absent.
        # Corresponds to the JSON property `reviewerLanguage`
        # @return [String]
        attr_accessor :reviewer_language
      
        # The star rating associated with the review, from 1 to 5.
        # Corresponds to the JSON property `starRating`
        # @return [Fixnum]
        attr_accessor :star_rating
      
        # The content of the comment, i.e. review body. In some cases users have been
        # able to write a review with separate title and body; in those cases the title
        # and body are concatenated and separated by a tab character.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        # Number of users who have given this review a thumbs down.
        # Corresponds to the JSON property `thumbsDownCount`
        # @return [Fixnum]
        attr_accessor :thumbs_down_count
      
        # Number of users who have given this review a thumbs up.
        # Corresponds to the JSON property `thumbsUpCount`
        # @return [Fixnum]
        attr_accessor :thumbs_up_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @android_os_version = args[:android_os_version] if args.key?(:android_os_version)
          @app_version_code = args[:app_version_code] if args.key?(:app_version_code)
          @app_version_name = args[:app_version_name] if args.key?(:app_version_name)
          @device = args[:device] if args.key?(:device)
          @device_metadata = args[:device_metadata] if args.key?(:device_metadata)
          @last_modified = args[:last_modified] if args.key?(:last_modified)
          @original_text = args[:original_text] if args.key?(:original_text)
          @reviewer_language = args[:reviewer_language] if args.key?(:reviewer_language)
          @star_rating = args[:star_rating] if args.key?(:star_rating)
          @text = args[:text] if args.key?(:text)
          @thumbs_down_count = args[:thumbs_down_count] if args.key?(:thumbs_down_count)
          @thumbs_up_count = args[:thumbs_up_count] if args.key?(:thumbs_up_count)
        end
      end
      
      # Describes an inclusive/exclusive list of country codes that module targets.
      class UserCountriesTargeting
        include Google::Apis::Core::Hashable
      
        # List of country codes in the two-letter CLDR territory format.
        # Corresponds to the JSON property `countryCodes`
        # @return [Array<String>]
        attr_accessor :country_codes
      
        # Indicates if the list above is exclusive.
        # Corresponds to the JSON property `exclude`
        # @return [Boolean]
        attr_accessor :exclude
        alias_method :exclude?, :exclude
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_codes = args[:country_codes] if args.key?(:country_codes)
          @exclude = args[:exclude] if args.key?(:exclude)
        end
      end
      
      # A set of user countries. A country set determines what variation of app
      # content gets served to a specific location.
      class UserCountrySet
        include Google::Apis::Core::Hashable
      
        # List of country codes representing countries. A Country code is represented in
        # ISO 3166 alpha-2 format. For Example:- "IT" for Italy, "GE" for Georgia.
        # Corresponds to the JSON property `countryCodes`
        # @return [Array<String>]
        attr_accessor :country_codes
      
        # Country set name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_codes = args[:country_codes] if args.key?(:country_codes)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Information specific to cancellations initiated by users.
      class UserInitiatedCancellation
        include Google::Apis::Core::Hashable
      
        # Result of the cancel survey when the subscription was canceled by the user.
        # Corresponds to the JSON property `cancelSurveyResult`
        # @return [Google::Apis::AndroidpublisherV3::CancelSurveyResult]
        attr_accessor :cancel_survey_result
      
        # The time at which the subscription was canceled by the user. The user might
        # still have access to the subscription after this time. Use line_items.
        # expiry_time to determine if a user still has access.
        # Corresponds to the JSON property `cancelTime`
        # @return [String]
        attr_accessor :cancel_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cancel_survey_result = args[:cancel_survey_result] if args.key?(:cancel_survey_result)
          @cancel_time = args[:cancel_time] if args.key?(:cancel_time)
        end
      end
      
      # Represents all configurations marked as required by use of the uses-
      # configuration manifest tag.
      class UsesConfiguration
        include Google::Apis::Core::Hashable
      
        # The type of keyboard required.
        # Corresponds to the JSON property `requiredKeyboardType`
        # @return [String]
        attr_accessor :required_keyboard_type
      
        # The navigation device required.
        # Corresponds to the JSON property `requiredNavigationType`
        # @return [String]
        attr_accessor :required_navigation_type
      
        # The type of touchscreen required.
        # Corresponds to the JSON property `requiredTouchscreenType`
        # @return [String]
        attr_accessor :required_touchscreen_type
      
        # Whether or not the application requires a five-way navigation control.
        # Corresponds to the JSON property `requiresFiveWayNavigation`
        # @return [Boolean]
        attr_accessor :requires_five_way_navigation
        alias_method :requires_five_way_navigation?, :requires_five_way_navigation
      
        # Whether or not the application requires a hardware keyboard.
        # Corresponds to the JSON property `requiresHardwareKeyboard`
        # @return [Boolean]
        attr_accessor :requires_hardware_keyboard
        alias_method :requires_hardware_keyboard?, :requires_hardware_keyboard
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @required_keyboard_type = args[:required_keyboard_type] if args.key?(:required_keyboard_type)
          @required_navigation_type = args[:required_navigation_type] if args.key?(:required_navigation_type)
          @required_touchscreen_type = args[:required_touchscreen_type] if args.key?(:required_touchscreen_type)
          @requires_five_way_navigation = args[:requires_five_way_navigation] if args.key?(:requires_five_way_navigation)
          @requires_hardware_keyboard = args[:requires_hardware_keyboard] if args.key?(:requires_hardware_keyboard)
        end
      end
      
      # A permission used by this APK.
      class UsesPermission
        include Google::Apis::Core::Hashable
      
        # Optionally, the maximum SDK version for which the permission is required.
        # Corresponds to the JSON property `maxSdkVersion`
        # @return [Fixnum]
        attr_accessor :max_sdk_version
      
        # The name of the permission requested.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_sdk_version = args[:max_sdk_version] if args.key?(:max_sdk_version)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # A multiple use, predefined promotion code.
      class VanityCode
        include Google::Apis::Core::Hashable
      
        # The promotion code.
        # Corresponds to the JSON property `promotionCode`
        # @return [String]
        attr_accessor :promotion_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @promotion_code = args[:promotion_code] if args.key?(:promotion_code)
        end
      end
      
      # APK that is suitable for inclusion in a system image. The resource of
      # SystemApksService.
      class Variant
        include Google::Apis::Core::Hashable
      
        # The device spec used to generate a system APK.
        # Corresponds to the JSON property `deviceSpec`
        # @return [Google::Apis::AndroidpublisherV3::DeviceSpec]
        attr_accessor :device_spec
      
        # Options for system APKs.
        # Corresponds to the JSON property `options`
        # @return [Google::Apis::AndroidpublisherV3::SystemApkOptions]
        attr_accessor :options
      
        # Output only. The ID of a previously created system APK variant.
        # Corresponds to the JSON property `variantId`
        # @return [Fixnum]
        attr_accessor :variant_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @device_spec = args[:device_spec] if args.key?(:device_spec)
          @options = args[:options] if args.key?(:options)
          @variant_id = args[:variant_id] if args.key?(:variant_id)
        end
      end
      
      # Targeting on the level of variants.
      class VariantTargeting
        include Google::Apis::Core::Hashable
      
        # Targeting based on Abi.
        # Corresponds to the JSON property `abiTargeting`
        # @return [Google::Apis::AndroidpublisherV3::AbiTargeting]
        attr_accessor :abi_targeting
      
        # Targeting based on multiple abis.
        # Corresponds to the JSON property `multiAbiTargeting`
        # @return [Google::Apis::AndroidpublisherV3::MultiAbiTargeting]
        attr_accessor :multi_abi_targeting
      
        # Targeting based on screen density.
        # Corresponds to the JSON property `screenDensityTargeting`
        # @return [Google::Apis::AndroidpublisherV3::ScreenDensityTargeting]
        attr_accessor :screen_density_targeting
      
        # Targeting based on sdk version.
        # Corresponds to the JSON property `sdkVersionTargeting`
        # @return [Google::Apis::AndroidpublisherV3::SdkVersionTargeting]
        attr_accessor :sdk_version_targeting
      
        # Targeting by a texture compression format.
        # Corresponds to the JSON property `textureCompressionFormatTargeting`
        # @return [Google::Apis::AndroidpublisherV3::TextureCompressionFormatTargeting]
        attr_accessor :texture_compression_format_targeting
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @abi_targeting = args[:abi_targeting] if args.key?(:abi_targeting)
          @multi_abi_targeting = args[:multi_abi_targeting] if args.key?(:multi_abi_targeting)
          @screen_density_targeting = args[:screen_density_targeting] if args.key?(:screen_density_targeting)
          @sdk_version_targeting = args[:sdk_version_targeting] if args.key?(:sdk_version_targeting)
          @texture_compression_format_targeting = args[:texture_compression_format_targeting] if args.key?(:texture_compression_format_targeting)
        end
      end
      
      # A video asset.
      class VideoAsset
        include Google::Apis::Core::Hashable
      
        # The URL of the video asset.
        # Corresponds to the JSON property `videoUrl`
        # @return [String]
        attr_accessor :video_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @video_url = args[:video_url] if args.key?(:video_url)
        end
      end
      
      # A VoidedPurchase resource indicates a purchase that was either canceled/
      # refunded/charged-back.
      class VoidedPurchase
        include Google::Apis::Core::Hashable
      
        # This kind represents a voided purchase object in the androidpublisher service.
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # The order id which uniquely identifies a one-time purchase, subscription
        # purchase, or subscription renewal.
        # Corresponds to the JSON property `orderId`
        # @return [String]
        attr_accessor :order_id
      
        # The time at which the purchase was made, in milliseconds since the epoch (Jan
        # 1, 1970).
        # Corresponds to the JSON property `purchaseTimeMillis`
        # @return [Fixnum]
        attr_accessor :purchase_time_millis
      
        # The token which uniquely identifies a one-time purchase or subscription. To
        # uniquely identify subscription renewals use order_id (available starting from
        # version 3 of the API).
        # Corresponds to the JSON property `purchaseToken`
        # @return [String]
        attr_accessor :purchase_token
      
        # The voided quantity as the result of a quantity-based partial refund. Voided
        # purchases of quantity-based partial refunds may only be returned when
        # includeQuantityBasedPartialRefund is set to true.
        # Corresponds to the JSON property `voidedQuantity`
        # @return [Fixnum]
        attr_accessor :voided_quantity
      
        # The reason why the purchase was voided, possible values are: 0. Other 1.
        # Remorse 2. Not_received 3. Defective 4. Accidental_purchase 5. Fraud 6.
        # Friendly_fraud 7. Chargeback 8. Unacknowledged_purchase
        # Corresponds to the JSON property `voidedReason`
        # @return [Fixnum]
        attr_accessor :voided_reason
      
        # The initiator of voided purchase, possible values are: 0. User 1. Developer 2.
        # Google
        # Corresponds to the JSON property `voidedSource`
        # @return [Fixnum]
        attr_accessor :voided_source
      
        # The time at which the purchase was canceled/refunded/charged-back, in
        # milliseconds since the epoch (Jan 1, 1970).
        # Corresponds to the JSON property `voidedTimeMillis`
        # @return [Fixnum]
        attr_accessor :voided_time_millis
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @kind = args[:kind] if args.key?(:kind)
          @order_id = args[:order_id] if args.key?(:order_id)
          @purchase_time_millis = args[:purchase_time_millis] if args.key?(:purchase_time_millis)
          @purchase_token = args[:purchase_token] if args.key?(:purchase_token)
          @voided_quantity = args[:voided_quantity] if args.key?(:voided_quantity)
          @voided_reason = args[:voided_reason] if args.key?(:voided_reason)
          @voided_source = args[:voided_source] if args.key?(:voided_source)
          @voided_time_millis = args[:voided_time_millis] if args.key?(:voided_time_millis)
        end
      end
      
      # Response for the voidedpurchases.list API.
      class VoidedPurchasesListResponse
        include Google::Apis::Core::Hashable
      
        # Information about the current page. List operations that supports paging
        # return only one "page" of results. This protocol buffer message describes the
        # page that has been returned.
        # Corresponds to the JSON property `pageInfo`
        # @return [Google::Apis::AndroidpublisherV3::PageInfo]
        attr_accessor :page_info
      
        # Pagination information returned by a List operation when token pagination is
        # enabled. List operations that supports paging return only one "page" of
        # results. This protocol buffer message describes the page that has been
        # returned. When using token pagination, clients should use the next/previous
        # token to get another page of the result. The presence or absence of next/
        # previous token indicates whether a next/previous page is available and
        # provides a mean of accessing this page. ListRequest.page_token should be set
        # to either next_page_token or previous_page_token to access another page.
        # Corresponds to the JSON property `tokenPagination`
        # @return [Google::Apis::AndroidpublisherV3::TokenPagination]
        attr_accessor :token_pagination
      
        # 
        # Corresponds to the JSON property `voidedPurchases`
        # @return [Array<Google::Apis::AndroidpublisherV3::VoidedPurchase>]
        attr_accessor :voided_purchases
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @page_info = args[:page_info] if args.key?(:page_info)
          @token_pagination = args[:token_pagination] if args.key?(:token_pagination)
          @voided_purchases = args[:voided_purchases] if args.key?(:voided_purchases)
        end
      end
    end
  end
end
