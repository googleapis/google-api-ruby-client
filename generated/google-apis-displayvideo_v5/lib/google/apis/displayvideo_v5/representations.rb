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
    module DisplayvideoV5
      
      class ActiveViewVideoViewabilityMetricConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdAsset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdGroupAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdGroupAssignedTargetingOption
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdGroupInventoryControl
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyCriterionRestriction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicAppealInfo
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicConstraint
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicConstraintAdPolicyCountryConstraintList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicConstraintAdPolicyGlobalCertificateDomainMismatchConstraint
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicConstraintAdPolicyGlobalCertificateMissingConstraint
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicConstraintAdPolicyResellerConstraint
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidence
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceCounterfeit
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceDestinationMismatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceDestinationNotWorking
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceDestinationTextList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceLegalRemoval
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceLegalRemovalDmca
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceLegalRemovalLocalLegal
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceRegionalRequirements
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceRegionalRequirementsRegionalRequirementsEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceTextList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceTrademark
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdPolicyTopicEvidenceWebsiteList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdUrl
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdditionalApplicationInfo
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvancedProductTargeting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Advertiser
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvertiserAdServerConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvertiserBillingConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvertiserCreativeConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvertiserDataAccessConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvertiserGeneralConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvertiserSdfConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AdvertiserTargetingConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgeRangeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgeRangeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRules
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesComparisonValue
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesFloodlightActivityConversionSignal
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesRule
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesRuleCondition
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesRuleset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesSignal
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesSignalComparison
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AlgorithmRulesSignalValue
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AppAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AppCategoryAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AppCategoryTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Asset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AssetAssociation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AssignedInventorySource
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AssignedLocation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AssignedTargetingOption
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AssignedUserRole
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuctionPackageAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuctionPackageTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AudienceGroupAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AudioAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AudioContentTypeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AudioContentTypeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AudioVideoOffset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuditAdvertiserResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuthorizedSellerStatusAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuthorizedSellerStatusTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BiddingStrategy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BrowserAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BrowserTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BudgetSummary
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkCreateAdAssetsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkCreateAdAssetsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAdGroupAssignedTargetingOptionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAdGroupAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAdvertiserAssignedTargetingOptionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAdvertiserAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedInventorySourcesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedInventorySourcesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedLocationsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedLocationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedTargetingOptionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedUserRolesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditAssignedUserRolesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditNegativeKeywordsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditNegativeKeywordsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditPartnerAssignedTargetingOptionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditPartnerAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditSitesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkEditSitesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkListAdGroupAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkListAdvertiserAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkListAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkUpdateLineItemsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BulkUpdateLineItemsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BumperAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BusinessChainAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BusinessChainSearchTerms
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BusinessChainTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Campaign
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CampaignBudget
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CampaignDuration
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CampaignFlight
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CampaignGoal
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CarouselCard
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CarrierAndIspAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CarrierAndIspTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CategoryAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CategoryTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Channel
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ChannelAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CmHybridConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CmTrackingAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CombinedAudience
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CombinedAudienceAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CombinedAudienceGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CombinedAudienceTargetingSetting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommonInStreamAttribute
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentDurationAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentDurationTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentGenreAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentGenreTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentInstreamPositionAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentInstreamPositionTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentOutstreamPositionAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentOutstreamPositionTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentStreamTypeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentStreamTypeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentThemeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ContentThemeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ConversionCountingConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CounterEvent
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CreateAdAssetRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CreateAssetRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CreateAssetResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CreateAssignedTargetingOptionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CreateSdfDownloadTaskRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Creative
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CreativeAssignment
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CreativeConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomBiddingAlgorithm
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomBiddingAlgorithmRules
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomBiddingAlgorithmRulesError
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomBiddingAlgorithmRulesRef
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomBiddingModelDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomBiddingScript
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomBiddingScriptRef
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomLabel
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomListAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomListGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CustomListTargetingSetting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Date
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DateRange
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DayAndTime
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DayAndTimeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DcmTrackingInfo
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeleteAssignedTargetingOptionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DemandGenBiddingStrategy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DemandGenCarouselAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DemandGenImageAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DemandGenProductAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DemandGenSettings
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DemandGenVideoAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeviceMakeModelAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeviceMakeModelTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeviceTypeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeviceTypeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DigitalContentLabelAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DigitalContentLabelTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Dimensions
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DisplayVideoSourceAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DoubleVerify
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DoubleVerifyAppStarRating
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DoubleVerifyBrandSafetyCategories
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DoubleVerifyDisplayViewability
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DoubleVerifyFraudInvalidTraffic
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DoubleVerifyVideoViewability
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DuplicateLineItemRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DuplicateLineItemResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EditGuaranteedOrderReadAccessorsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EditGuaranteedOrderReadAccessorsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Empty
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EnvironmentAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EnvironmentTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExchangeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExchangeConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExchangeConfigEnabledExchange
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExchangeReviewStatus
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExchangeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExitEvent
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FirstPartyAndPartnerAudience
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FirstPartyAndPartnerAudienceAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FirstPartyAndPartnerAudienceGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FirstPartyAndPartnerAudienceTargetingSetting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FixedBidStrategy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FloodlightActivity
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FloodlightGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FrequencyCap
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GenderAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GenderTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GenerateReachForecastRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GenerateReachForecastResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeoRegionAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeoRegionSearchTerms
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeoRegionTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GoogleAudience
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GoogleAudienceAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GoogleAudienceGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GoogleAudienceTargetingSetting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GoogleBytestreamMedia
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GuaranteedOrder
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GuaranteedOrderStatus
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HouseholdIncomeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HouseholdIncomeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class IdFilter
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ImageAsset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InStreamAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InsertionOrder
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InsertionOrderBudget
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InsertionOrderBudgetSegment
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class IntegralAdScience
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class IntegrationDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySource
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceAccessors
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceAccessorsAdvertiserAccessors
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceAccessorsPartnerAccessor
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceDisplayCreativeConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceFilter
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceGroupAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceStatus
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InventorySourceVideoCreativeConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Invoice
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KeywordAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Kpi
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LanguageAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LanguageTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LineItem
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LineItemAssignedTargetingOption
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LineItemBudget
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LineItemFlight
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAdAssetsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAdGroupAdsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAdGroupAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAdGroupsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAdvertiserAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAdvertisersResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAssignedInventorySourcesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAssignedLocationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCampaignsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListChannelsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCombinedAudiencesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCreativesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCustomBiddingAlgorithmRulesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCustomBiddingAlgorithmsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCustomBiddingScriptsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCustomListsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListFirstPartyAndPartnerAudiencesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListFloodlightActivitiesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListGoogleAudiencesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListGuaranteedOrdersResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListInsertionOrdersResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListInventorySourceDealsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListInventorySourceGroupsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListInvoicesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLineItemAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLineItemsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLocationListsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLookalikeAudiencesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListNegativeKeywordListsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListNegativeKeywordsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListPartnerAssignedTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListPartnersResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListSitesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListUsersResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListYoutubeAssetAssociationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LocationList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookalikeAudience
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookalikeAudienceAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookalikeAudienceGroup
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookalikeAudienceTargetingSetting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookbackWindow
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LookupInvoiceCurrencyResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MastheadAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MaximizeSpendBidStrategy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MeasurementConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MobileApp
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Money
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NativeContentPositionAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NativeContentPositionTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NegativeKeyword
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NegativeKeywordList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NegativeKeywordListAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NonSkippableAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ObaIcon
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OmidAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OmidTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OnScreenPositionAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OnScreenPositionTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OnTargetAudienceMetrics
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OperatingSystemAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OperatingSystemTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Operation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Pacing
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ParentEntityFilter
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ParentalStatusAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ParentalStatusTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Partner
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PartnerAdServerConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PartnerBillingConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PartnerCost
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PartnerDataAccessConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PartnerGeneralConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PartnerRevenueModel
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Peer39
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PerformanceGoal
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PerformanceGoalBidStrategy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannableLocation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannableProductCoreAttributes
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannableTargeting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannableUserInterest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannableUserList
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannedProduct
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannedProductForecast
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PlannedProductReachForecast
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PoiAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PoiSearchTerms
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PoiTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PrismaConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PrismaCpeCode
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ProductFeedData
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ProductMatchDimension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ProductMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ProximityLocationListAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RateDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReachCurve
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReachForecast
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RegionalLocationListAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RelatedVideo
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RemarketingConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReplaceNegativeKeywordsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReplaceNegativeKeywordsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReplaceSitesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReplaceSitesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RetrievePlannableLocationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RetrievePlannableProductsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RetrievePlannableUserInterestsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RetrievePlannableUserListsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReviewStatusInfo
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ScriptError
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SdfConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SdfDownloadTask
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SdfDownloadTaskMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SearchTargetingOptionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SearchTargetingOptionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SelectedInventories
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SensitiveCategoryAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SensitiveCategoryTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SessionPositionAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Site
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Status
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SubExchangeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SubExchangeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SurfaceTargetingCombination
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SurfaceTargetingCombinations
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SurfaceTargetingSettings
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TargetFrequency
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Targeting
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TargetingExpansionConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TargetingOption
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ThirdPartyMeasurementConfigs
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ThirdPartyOnlyConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ThirdPartyUrl
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ThirdPartyVendorConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ThirdPartyVerifierAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TimeRange
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TimerEvent
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TrackingFloodlightActivityConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Transcode
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UniversalAdId
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UploadAdAssetRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UploadAdAssetResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UrlAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class User
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UserInterest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UserRewardedContentAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UserRewardedContentTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class VideoAdInventoryControl
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class VideoAdSequenceSettings
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class VideoAdSequenceStep
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class VideoDiscoveryAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class VideoPerformanceAd
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class VideoPlayerSizeAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class VideoPlayerSizeTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ViewabilityAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ViewabilityTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YouTubeSelectLineUp
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YouTubeSelectSettings
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAndPartnersBiddingStrategy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAndPartnersInventorySourceConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAndPartnersSettings
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociationAffiliateLocationAssetFilter
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationChain
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationMatchingFunction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociationLinkedYouTubeAsset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociationLocationAssetFilter
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociationLocationAssetFilterLocationMatchingFunction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeAssetAssociationSitelinkAsset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeChannelAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeChannelPackAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeVideoAsset
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeVideoAssignedTargetingOptionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class YoutubeVideoDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ActiveViewVideoViewabilityMetricConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :minimum_duration, as: 'minimumDuration'
          property :minimum_quartile, as: 'minimumQuartile'
          property :minimum_viewability, as: 'minimumViewability'
          property :minimum_volume, as: 'minimumVolume'
        end
      end
      
      class AdAsset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_asset_id, :numeric_string => true, as: 'adAssetId'
          property :ad_asset_type, as: 'adAssetType'
          property :entity_status, as: 'entityStatus'
          property :name, as: 'name'
          property :synthetic_content_attestation_status, as: 'syntheticContentAttestationStatus'
          property :youtube_video_asset, as: 'youtubeVideoAsset', class: Google::Apis::DisplayvideoV5::YoutubeVideoAsset, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoAsset::Representation
      
        end
      end
      
      class AdGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_group_format, as: 'adGroupFormat'
          property :ad_group_id, :numeric_string => true, as: 'adGroupId'
          property :ad_group_inventory_control, as: 'adGroupInventoryControl', class: Google::Apis::DisplayvideoV5::AdGroupInventoryControl, decorator: Google::Apis::DisplayvideoV5::AdGroupInventoryControl::Representation
      
          property :ad_source, as: 'adSource'
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :bid_strategy, as: 'bidStrategy', class: Google::Apis::DisplayvideoV5::BiddingStrategy, decorator: Google::Apis::DisplayvideoV5::BiddingStrategy::Representation
      
          collection :creative_assignments, as: 'creativeAssignments', class: Google::Apis::DisplayvideoV5::CreativeAssignment, decorator: Google::Apis::DisplayvideoV5::CreativeAssignment::Representation
      
          property :display_name, as: 'displayName'
          property :entity_status, as: 'entityStatus'
          property :line_item_id, :numeric_string => true, as: 'lineItemId'
          property :name, as: 'name'
          property :product_feed_data, as: 'productFeedData', class: Google::Apis::DisplayvideoV5::ProductFeedData, decorator: Google::Apis::DisplayvideoV5::ProductFeedData::Representation
      
          property :targeting_expansion, as: 'targetingExpansion', class: Google::Apis::DisplayvideoV5::TargetingExpansionConfig, decorator: Google::Apis::DisplayvideoV5::TargetingExpansionConfig::Representation
      
        end
      end
      
      class AdGroupAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_group_ad_id, :numeric_string => true, as: 'adGroupAdId'
          property :ad_group_id, :numeric_string => true, as: 'adGroupId'
          property :ad_policy, as: 'adPolicy', class: Google::Apis::DisplayvideoV5::AdPolicy, decorator: Google::Apis::DisplayvideoV5::AdPolicy::Representation
      
          collection :ad_urls, as: 'adUrls', class: Google::Apis::DisplayvideoV5::AdUrl, decorator: Google::Apis::DisplayvideoV5::AdUrl::Representation
      
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :audio_ad, as: 'audioAd', class: Google::Apis::DisplayvideoV5::AudioAd, decorator: Google::Apis::DisplayvideoV5::AudioAd::Representation
      
          property :bumper_ad, as: 'bumperAd', class: Google::Apis::DisplayvideoV5::BumperAd, decorator: Google::Apis::DisplayvideoV5::BumperAd::Representation
      
          property :contains_synthetic_media, as: 'containsSyntheticMedia'
          property :dcm_tracking_info, as: 'dcmTrackingInfo', class: Google::Apis::DisplayvideoV5::DcmTrackingInfo, decorator: Google::Apis::DisplayvideoV5::DcmTrackingInfo::Representation
      
          property :demand_gen_carousel_ad, as: 'demandGenCarouselAd', class: Google::Apis::DisplayvideoV5::DemandGenCarouselAd, decorator: Google::Apis::DisplayvideoV5::DemandGenCarouselAd::Representation
      
          property :demand_gen_image_ad, as: 'demandGenImageAd', class: Google::Apis::DisplayvideoV5::DemandGenImageAd, decorator: Google::Apis::DisplayvideoV5::DemandGenImageAd::Representation
      
          property :demand_gen_product_ad, as: 'demandGenProductAd', class: Google::Apis::DisplayvideoV5::DemandGenProductAd, decorator: Google::Apis::DisplayvideoV5::DemandGenProductAd::Representation
      
          property :demand_gen_video_ad, as: 'demandGenVideoAd', class: Google::Apis::DisplayvideoV5::DemandGenVideoAd, decorator: Google::Apis::DisplayvideoV5::DemandGenVideoAd::Representation
      
          property :display_name, as: 'displayName'
          property :display_video_source_ad, as: 'displayVideoSourceAd', class: Google::Apis::DisplayvideoV5::DisplayVideoSourceAd, decorator: Google::Apis::DisplayvideoV5::DisplayVideoSourceAd::Representation
      
          property :entity_status, as: 'entityStatus'
          property :in_stream_ad, as: 'inStreamAd', class: Google::Apis::DisplayvideoV5::InStreamAd, decorator: Google::Apis::DisplayvideoV5::InStreamAd::Representation
      
          property :masthead_ad, as: 'mastheadAd', class: Google::Apis::DisplayvideoV5::MastheadAd, decorator: Google::Apis::DisplayvideoV5::MastheadAd::Representation
      
          property :name, as: 'name'
          property :non_skippable_ad, as: 'nonSkippableAd', class: Google::Apis::DisplayvideoV5::NonSkippableAd, decorator: Google::Apis::DisplayvideoV5::NonSkippableAd::Representation
      
          property :parent_creative_id, :numeric_string => true, as: 'parentCreativeId'
          property :video_discover_ad, as: 'videoDiscoverAd', class: Google::Apis::DisplayvideoV5::VideoDiscoveryAd, decorator: Google::Apis::DisplayvideoV5::VideoDiscoveryAd::Representation
      
          property :video_performance_ad, as: 'videoPerformanceAd', class: Google::Apis::DisplayvideoV5::VideoPerformanceAd, decorator: Google::Apis::DisplayvideoV5::VideoPerformanceAd::Representation
      
        end
      end
      
      class AdGroupAssignedTargetingOption
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_group_id, :numeric_string => true, as: 'adGroupId'
          property :assigned_targeting_option, as: 'assignedTargetingOption', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
        end
      end
      
      class AdGroupInventoryControl
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_group_inventory_strategy, as: 'adGroupInventoryStrategy'
          property :selected_inventories, as: 'selectedInventories', class: Google::Apis::DisplayvideoV5::SelectedInventories, decorator: Google::Apis::DisplayvideoV5::SelectedInventories::Representation
      
        end
      end
      
      class AdPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_policy_approval_status, as: 'adPolicyApprovalStatus'
          property :ad_policy_review_status, as: 'adPolicyReviewStatus'
          collection :ad_policy_topic_entry, as: 'adPolicyTopicEntry', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEntry, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEntry::Representation
      
        end
      end
      
      class AdPolicyCriterionRestriction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :country_criterion_id, :numeric_string => true, as: 'countryCriterionId'
          property :country_label, as: 'countryLabel'
        end
      end
      
      class AdPolicyTopicAppealInfo
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :appeal_form_link, as: 'appealFormLink'
          property :appeal_type, as: 'appealType'
        end
      end
      
      class AdPolicyTopicConstraint
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :certificate_domain_mismatch_country_list, as: 'certificateDomainMismatchCountryList', class: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyCountryConstraintList, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyCountryConstraintList::Representation
      
          property :certificate_missing_country_list, as: 'certificateMissingCountryList', class: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyCountryConstraintList, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyCountryConstraintList::Representation
      
          property :country_constraint, as: 'countryConstraint', class: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyCountryConstraintList, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyCountryConstraintList::Representation
      
          property :global_certificate_domain_mismatch, as: 'globalCertificateDomainMismatch', class: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyGlobalCertificateDomainMismatchConstraint, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyGlobalCertificateDomainMismatchConstraint::Representation
      
          property :global_certificate_missing, as: 'globalCertificateMissing', class: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyGlobalCertificateMissingConstraint, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyGlobalCertificateMissingConstraint::Representation
      
          property :request_certificate_form_link, as: 'requestCertificateFormLink'
          property :reseller_constraint, as: 'resellerConstraint', class: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyResellerConstraint, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraintAdPolicyResellerConstraint::Representation
      
        end
      end
      
      class AdPolicyTopicConstraintAdPolicyCountryConstraintList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :countries, as: 'countries', class: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction, decorator: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction::Representation
      
        end
      end
      
      class AdPolicyTopicConstraintAdPolicyGlobalCertificateDomainMismatchConstraint
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class AdPolicyTopicConstraintAdPolicyGlobalCertificateMissingConstraint
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class AdPolicyTopicConstraintAdPolicyResellerConstraint
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class AdPolicyTopicEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :appeal_info, as: 'appealInfo', class: Google::Apis::DisplayvideoV5::AdPolicyTopicAppealInfo, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicAppealInfo::Representation
      
          property :help_center_link, as: 'helpCenterLink'
          property :policy_decision_type, as: 'policyDecisionType'
          property :policy_enforcement_means, as: 'policyEnforcementMeans'
          property :policy_label, as: 'policyLabel'
          property :policy_topic, as: 'policyTopic'
          collection :policy_topic_constraints, as: 'policyTopicConstraints', class: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraint, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicConstraint::Representation
      
          property :policy_topic_description, as: 'policyTopicDescription'
          collection :policy_topic_evidences, as: 'policyTopicEvidences', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidence, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidence::Representation
      
          property :policy_topic_type, as: 'policyTopicType'
        end
      end
      
      class AdPolicyTopicEvidence
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :counterfeit, as: 'counterfeit', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceCounterfeit, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceCounterfeit::Representation
      
          property :destination_mismatch, as: 'destinationMismatch', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceDestinationMismatch, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceDestinationMismatch::Representation
      
          property :destination_not_working, as: 'destinationNotWorking', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceDestinationNotWorking, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceDestinationNotWorking::Representation
      
          property :destination_text_list, as: 'destinationTextList', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceDestinationTextList, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceDestinationTextList::Representation
      
          property :http_code, as: 'httpCode'
          property :language_code, as: 'languageCode'
          property :legal_removal, as: 'legalRemoval', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceLegalRemoval, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceLegalRemoval::Representation
      
          property :regional_requirements, as: 'regionalRequirements', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceRegionalRequirements, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceRegionalRequirements::Representation
      
          property :text_list, as: 'textList', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceTextList, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceTextList::Representation
      
          property :trademark, as: 'trademark', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceTrademark, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceTrademark::Representation
      
          property :website_list, as: 'websiteList', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceWebsiteList, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceWebsiteList::Representation
      
        end
      end
      
      class AdPolicyTopicEvidenceCounterfeit
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :owners, as: 'owners'
        end
      end
      
      class AdPolicyTopicEvidenceDestinationMismatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :uri_types, as: 'uriTypes'
        end
      end
      
      class AdPolicyTopicEvidenceDestinationNotWorking
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :device, as: 'device'
          property :dns_error_type, as: 'dnsErrorType'
          property :expanded_uri, as: 'expandedUri'
          property :http_error_code, :numeric_string => true, as: 'httpErrorCode'
          property :last_checked_time, as: 'lastCheckedTime'
        end
      end
      
      class AdPolicyTopicEvidenceDestinationTextList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :destination_texts, as: 'destinationTexts'
        end
      end
      
      class AdPolicyTopicEvidenceLegalRemoval
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :complaint_type, as: 'complaintType'
          collection :country_restrictions, as: 'countryRestrictions', class: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction, decorator: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction::Representation
      
          property :dmca, as: 'dmca', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceLegalRemovalDmca, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceLegalRemovalDmca::Representation
      
          property :local_legal, as: 'localLegal', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceLegalRemovalLocalLegal, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceLegalRemovalLocalLegal::Representation
      
          collection :restricted_uris, as: 'restrictedUris'
        end
      end
      
      class AdPolicyTopicEvidenceLegalRemovalDmca
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :complainant, as: 'complainant'
        end
      end
      
      class AdPolicyTopicEvidenceLegalRemovalLocalLegal
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :law_type, as: 'lawType'
        end
      end
      
      class AdPolicyTopicEvidenceRegionalRequirements
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :regional_requirements_entries, as: 'regionalRequirementsEntries', class: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceRegionalRequirementsRegionalRequirementsEntry, decorator: Google::Apis::DisplayvideoV5::AdPolicyTopicEvidenceRegionalRequirementsRegionalRequirementsEntry::Representation
      
        end
      end
      
      class AdPolicyTopicEvidenceRegionalRequirementsRegionalRequirementsEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :country_restrictions, as: 'countryRestrictions', class: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction, decorator: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction::Representation
      
          property :legal_policy, as: 'legalPolicy'
        end
      end
      
      class AdPolicyTopicEvidenceTextList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :texts, as: 'texts'
        end
      end
      
      class AdPolicyTopicEvidenceTrademark
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :country_restrictions, as: 'countryRestrictions', class: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction, decorator: Google::Apis::DisplayvideoV5::AdPolicyCriterionRestriction::Representation
      
          property :owner, as: 'owner'
          property :term, as: 'term'
        end
      end
      
      class AdPolicyTopicEvidenceWebsiteList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :websites, as: 'websites'
        end
      end
      
      class AdUrl
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :type, as: 'type'
          property :url, as: 'url'
        end
      end
      
      class AdditionalApplicationInfo
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :application_id, as: 'applicationId'
          property :application_instance, as: 'applicationInstance'
        end
      end
      
      class AdvancedProductTargeting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :age_range, as: 'ageRange'
          property :date_range, as: 'dateRange', class: Google::Apis::DisplayvideoV5::DateRange, decorator: Google::Apis::DisplayvideoV5::DateRange::Representation
      
          collection :devices, as: 'devices'
          property :frequency_cap, as: 'frequencyCap', class: Google::Apis::DisplayvideoV5::FrequencyCap, decorator: Google::Apis::DisplayvideoV5::FrequencyCap::Representation
      
          collection :genders, as: 'genders'
          property :network, as: 'network'
          collection :plannable_location_ids, as: 'plannableLocationIds'
          property :surface_targeting_settings, as: 'surfaceTargetingSettings', class: Google::Apis::DisplayvideoV5::SurfaceTargetingSettings, decorator: Google::Apis::DisplayvideoV5::SurfaceTargetingSettings::Representation
      
          property :target_frequency, as: 'targetFrequency', class: Google::Apis::DisplayvideoV5::TargetFrequency, decorator: Google::Apis::DisplayvideoV5::TargetFrequency::Representation
      
          collection :user_interest_ids, as: 'userInterestIds'
          collection :user_list_ids, as: 'userListIds'
          property :youtube_select_settings, as: 'youtubeSelectSettings', class: Google::Apis::DisplayvideoV5::YouTubeSelectSettings, decorator: Google::Apis::DisplayvideoV5::YouTubeSelectSettings::Representation
      
        end
      end
      
      class Advertiser
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_server_config, as: 'adServerConfig', class: Google::Apis::DisplayvideoV5::AdvertiserAdServerConfig, decorator: Google::Apis::DisplayvideoV5::AdvertiserAdServerConfig::Representation
      
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :billing_config, as: 'billingConfig', class: Google::Apis::DisplayvideoV5::AdvertiserBillingConfig, decorator: Google::Apis::DisplayvideoV5::AdvertiserBillingConfig::Representation
      
          property :contains_eu_political_ads, as: 'containsEuPoliticalAds'
          property :creative_config, as: 'creativeConfig', class: Google::Apis::DisplayvideoV5::AdvertiserCreativeConfig, decorator: Google::Apis::DisplayvideoV5::AdvertiserCreativeConfig::Representation
      
          property :data_access_config, as: 'dataAccessConfig', class: Google::Apis::DisplayvideoV5::AdvertiserDataAccessConfig, decorator: Google::Apis::DisplayvideoV5::AdvertiserDataAccessConfig::Representation
      
          property :default_business_name, as: 'defaultBusinessName'
          property :default_logo_asset_id, :numeric_string => true, as: 'defaultLogoAssetId'
          property :display_name, as: 'displayName'
          property :entity_status, as: 'entityStatus'
          property :general_config, as: 'generalConfig', class: Google::Apis::DisplayvideoV5::AdvertiserGeneralConfig, decorator: Google::Apis::DisplayvideoV5::AdvertiserGeneralConfig::Representation
      
          property :integration_details, as: 'integrationDetails', class: Google::Apis::DisplayvideoV5::IntegrationDetails, decorator: Google::Apis::DisplayvideoV5::IntegrationDetails::Representation
      
          property :name, as: 'name'
          property :partner_id, :numeric_string => true, as: 'partnerId'
          property :prisma_enabled, as: 'prismaEnabled'
          property :serving_config, as: 'servingConfig', class: Google::Apis::DisplayvideoV5::AdvertiserTargetingConfig, decorator: Google::Apis::DisplayvideoV5::AdvertiserTargetingConfig::Representation
      
          property :update_time, as: 'updateTime'
        end
      end
      
      class AdvertiserAdServerConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cm_hybrid_config, as: 'cmHybridConfig', class: Google::Apis::DisplayvideoV5::CmHybridConfig, decorator: Google::Apis::DisplayvideoV5::CmHybridConfig::Representation
      
          property :third_party_only_config, as: 'thirdPartyOnlyConfig', class: Google::Apis::DisplayvideoV5::ThirdPartyOnlyConfig, decorator: Google::Apis::DisplayvideoV5::ThirdPartyOnlyConfig::Representation
      
        end
      end
      
      class AdvertiserBillingConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :billing_profile_id, :numeric_string => true, as: 'billingProfileId'
        end
      end
      
      class AdvertiserCreativeConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dynamic_creative_enabled, as: 'dynamicCreativeEnabled'
          property :ias_client_id, :numeric_string => true, as: 'iasClientId'
          property :oba_compliance_disabled, as: 'obaComplianceDisabled'
          property :video_creative_data_sharing_authorized, as: 'videoCreativeDataSharingAuthorized'
        end
      end
      
      class AdvertiserDataAccessConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :sdf_config, as: 'sdfConfig', class: Google::Apis::DisplayvideoV5::AdvertiserSdfConfig, decorator: Google::Apis::DisplayvideoV5::AdvertiserSdfConfig::Representation
      
        end
      end
      
      class AdvertiserGeneralConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :currency_code, as: 'currencyCode'
          property :domain_url, as: 'domainUrl'
          property :time_zone, as: 'timeZone'
        end
      end
      
      class AdvertiserSdfConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :override_partner_sdf_config, as: 'overridePartnerSdfConfig'
          property :sdf_config, as: 'sdfConfig', class: Google::Apis::DisplayvideoV5::SdfConfig, decorator: Google::Apis::DisplayvideoV5::SdfConfig::Representation
      
        end
      end
      
      class AdvertiserTargetingConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :exempt_tv_from_viewability_targeting, as: 'exemptTvFromViewabilityTargeting'
        end
      end
      
      class AgeRangeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :age_range, as: 'ageRange'
        end
      end
      
      class AgeRangeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :age_range, as: 'ageRange'
        end
      end
      
      class AlgorithmRules
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :attribution_model_id, :numeric_string => true, as: 'attributionModelId'
          property :impression_signal_ruleset, as: 'impressionSignalRuleset', class: Google::Apis::DisplayvideoV5::AlgorithmRulesRuleset, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesRuleset::Representation
      
          property :post_impression_signal_ruleset, as: 'postImpressionSignalRuleset', class: Google::Apis::DisplayvideoV5::AlgorithmRulesRuleset, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesRuleset::Representation
      
        end
      end
      
      class AlgorithmRulesComparisonValue
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bool_value, as: 'boolValue'
          property :content_duration_value, as: 'contentDurationValue'
          property :content_genre_id_value, :numeric_string => true, as: 'contentGenreIdValue'
          property :content_stream_type_value, as: 'contentStreamTypeValue'
          property :creative_dimension_value, as: 'creativeDimensionValue', class: Google::Apis::DisplayvideoV5::Dimensions, decorator: Google::Apis::DisplayvideoV5::Dimensions::Representation
      
          property :day_and_time_value, as: 'dayAndTimeValue', class: Google::Apis::DisplayvideoV5::DayAndTime, decorator: Google::Apis::DisplayvideoV5::DayAndTime::Representation
      
          property :device_type_value, as: 'deviceTypeValue'
          property :double_value, as: 'doubleValue'
          property :environment_value, as: 'environmentValue'
          property :exchange_value, as: 'exchangeValue'
          property :int64_value, :numeric_string => true, as: 'int64Value'
          property :on_screen_position_value, as: 'onScreenPositionValue'
          property :string_value, as: 'stringValue'
          property :video_player_size_value, as: 'videoPlayerSizeValue'
        end
      end
      
      class AlgorithmRulesFloodlightActivityConversionSignal
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :conversion_counting, as: 'conversionCounting'
          property :counting_method, as: 'countingMethod'
          property :floodlight_activity_id, :numeric_string => true, as: 'floodlightActivityId'
        end
      end
      
      class AlgorithmRulesRule
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :conditions, as: 'conditions', class: Google::Apis::DisplayvideoV5::AlgorithmRulesRuleCondition, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesRuleCondition::Representation
      
          property :default_return_value, as: 'defaultReturnValue', class: Google::Apis::DisplayvideoV5::AlgorithmRulesSignalValue, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesSignalValue::Representation
      
        end
      end
      
      class AlgorithmRulesRuleCondition
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :return_value, as: 'returnValue', class: Google::Apis::DisplayvideoV5::AlgorithmRulesSignalValue, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesSignalValue::Representation
      
          collection :signal_comparisons, as: 'signalComparisons', class: Google::Apis::DisplayvideoV5::AlgorithmRulesSignalComparison, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesSignalComparison::Representation
      
        end
      end
      
      class AlgorithmRulesRuleset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :aggregation_type, as: 'aggregationType'
          property :max_value, as: 'maxValue'
          collection :rules, as: 'rules', class: Google::Apis::DisplayvideoV5::AlgorithmRulesRule, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesRule::Representation
      
        end
      end
      
      class AlgorithmRulesSignal
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :active_view_signal, as: 'activeViewSignal'
          property :click_signal, as: 'clickSignal'
          property :impression_signal, as: 'impressionSignal'
        end
      end
      
      class AlgorithmRulesSignalComparison
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :comparison_operator, as: 'comparisonOperator'
          property :comparison_value, as: 'comparisonValue', class: Google::Apis::DisplayvideoV5::AlgorithmRulesComparisonValue, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesComparisonValue::Representation
      
          property :signal, as: 'signal', class: Google::Apis::DisplayvideoV5::AlgorithmRulesSignal, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesSignal::Representation
      
        end
      end
      
      class AlgorithmRulesSignalValue
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :active_view_signal, as: 'activeViewSignal'
          property :floodlight_activity_conversion_signal, as: 'floodlightActivityConversionSignal', class: Google::Apis::DisplayvideoV5::AlgorithmRulesFloodlightActivityConversionSignal, decorator: Google::Apis::DisplayvideoV5::AlgorithmRulesFloodlightActivityConversionSignal::Representation
      
          property :number, as: 'number'
        end
      end
      
      class AppAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :app_id, as: 'appId'
          property :app_platform, as: 'appPlatform'
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
        end
      end
      
      class AppCategoryAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class AppCategoryTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class Asset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content, as: 'content'
          property :media_id, :numeric_string => true, as: 'mediaId'
        end
      end
      
      class AssetAssociation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :asset, as: 'asset', class: Google::Apis::DisplayvideoV5::Asset, decorator: Google::Apis::DisplayvideoV5::Asset::Representation
      
          property :role, as: 'role'
        end
      end
      
      class AssignedInventorySource
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :assigned_inventory_source_id, :numeric_string => true, as: 'assignedInventorySourceId'
          property :inventory_source_id, as: 'inventorySourceId'
          property :name, as: 'name'
        end
      end
      
      class AssignedLocation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :assigned_location_id, :numeric_string => true, as: 'assignedLocationId'
          property :name, as: 'name'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class AssignedTargetingOption
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :age_range_details, as: 'ageRangeDetails', class: Google::Apis::DisplayvideoV5::AgeRangeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AgeRangeAssignedTargetingOptionDetails::Representation
      
          property :app_category_details, as: 'appCategoryDetails', class: Google::Apis::DisplayvideoV5::AppCategoryAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AppCategoryAssignedTargetingOptionDetails::Representation
      
          property :app_details, as: 'appDetails', class: Google::Apis::DisplayvideoV5::AppAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AppAssignedTargetingOptionDetails::Representation
      
          property :assigned_targeting_option_id, as: 'assignedTargetingOptionId'
          property :assigned_targeting_option_id_alias, as: 'assignedTargetingOptionIdAlias'
          property :auction_package_details, as: 'auctionPackageDetails', class: Google::Apis::DisplayvideoV5::AuctionPackageAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AuctionPackageAssignedTargetingOptionDetails::Representation
      
          property :audience_group_details, as: 'audienceGroupDetails', class: Google::Apis::DisplayvideoV5::AudienceGroupAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AudienceGroupAssignedTargetingOptionDetails::Representation
      
          property :audio_content_type_details, as: 'audioContentTypeDetails', class: Google::Apis::DisplayvideoV5::AudioContentTypeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AudioContentTypeAssignedTargetingOptionDetails::Representation
      
          property :authorized_seller_status_details, as: 'authorizedSellerStatusDetails', class: Google::Apis::DisplayvideoV5::AuthorizedSellerStatusAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AuthorizedSellerStatusAssignedTargetingOptionDetails::Representation
      
          property :browser_details, as: 'browserDetails', class: Google::Apis::DisplayvideoV5::BrowserAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::BrowserAssignedTargetingOptionDetails::Representation
      
          property :business_chain_details, as: 'businessChainDetails', class: Google::Apis::DisplayvideoV5::BusinessChainAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::BusinessChainAssignedTargetingOptionDetails::Representation
      
          property :carrier_and_isp_details, as: 'carrierAndIspDetails', class: Google::Apis::DisplayvideoV5::CarrierAndIspAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::CarrierAndIspAssignedTargetingOptionDetails::Representation
      
          property :category_details, as: 'categoryDetails', class: Google::Apis::DisplayvideoV5::CategoryAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::CategoryAssignedTargetingOptionDetails::Representation
      
          property :channel_details, as: 'channelDetails', class: Google::Apis::DisplayvideoV5::ChannelAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ChannelAssignedTargetingOptionDetails::Representation
      
          property :combined_audience_details, as: 'combinedAudienceDetails', class: Google::Apis::DisplayvideoV5::CombinedAudienceAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::CombinedAudienceAssignedTargetingOptionDetails::Representation
      
          property :content_duration_details, as: 'contentDurationDetails', class: Google::Apis::DisplayvideoV5::ContentDurationAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentDurationAssignedTargetingOptionDetails::Representation
      
          property :content_genre_details, as: 'contentGenreDetails', class: Google::Apis::DisplayvideoV5::ContentGenreAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentGenreAssignedTargetingOptionDetails::Representation
      
          property :content_instream_position_details, as: 'contentInstreamPositionDetails', class: Google::Apis::DisplayvideoV5::ContentInstreamPositionAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentInstreamPositionAssignedTargetingOptionDetails::Representation
      
          property :content_outstream_position_details, as: 'contentOutstreamPositionDetails', class: Google::Apis::DisplayvideoV5::ContentOutstreamPositionAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentOutstreamPositionAssignedTargetingOptionDetails::Representation
      
          property :content_stream_type_details, as: 'contentStreamTypeDetails', class: Google::Apis::DisplayvideoV5::ContentStreamTypeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentStreamTypeAssignedTargetingOptionDetails::Representation
      
          property :content_theme_exclusion_details, as: 'contentThemeExclusionDetails', class: Google::Apis::DisplayvideoV5::ContentThemeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentThemeAssignedTargetingOptionDetails::Representation
      
          property :custom_list_details, as: 'customListDetails', class: Google::Apis::DisplayvideoV5::CustomListAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::CustomListAssignedTargetingOptionDetails::Representation
      
          property :day_and_time_details, as: 'dayAndTimeDetails', class: Google::Apis::DisplayvideoV5::DayAndTimeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::DayAndTimeAssignedTargetingOptionDetails::Representation
      
          property :device_make_model_details, as: 'deviceMakeModelDetails', class: Google::Apis::DisplayvideoV5::DeviceMakeModelAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::DeviceMakeModelAssignedTargetingOptionDetails::Representation
      
          property :device_type_details, as: 'deviceTypeDetails', class: Google::Apis::DisplayvideoV5::DeviceTypeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::DeviceTypeAssignedTargetingOptionDetails::Representation
      
          property :digital_content_label_exclusion_details, as: 'digitalContentLabelExclusionDetails', class: Google::Apis::DisplayvideoV5::DigitalContentLabelAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::DigitalContentLabelAssignedTargetingOptionDetails::Representation
      
          property :environment_details, as: 'environmentDetails', class: Google::Apis::DisplayvideoV5::EnvironmentAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::EnvironmentAssignedTargetingOptionDetails::Representation
      
          property :exchange_details, as: 'exchangeDetails', class: Google::Apis::DisplayvideoV5::ExchangeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ExchangeAssignedTargetingOptionDetails::Representation
      
          property :first_party_and_partner_audience_details, as: 'firstPartyAndPartnerAudienceDetails', class: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceAssignedTargetingOptionDetails::Representation
      
          property :gender_details, as: 'genderDetails', class: Google::Apis::DisplayvideoV5::GenderAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::GenderAssignedTargetingOptionDetails::Representation
      
          property :geo_region_details, as: 'geoRegionDetails', class: Google::Apis::DisplayvideoV5::GeoRegionAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::GeoRegionAssignedTargetingOptionDetails::Representation
      
          property :google_audience_details, as: 'googleAudienceDetails', class: Google::Apis::DisplayvideoV5::GoogleAudienceAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::GoogleAudienceAssignedTargetingOptionDetails::Representation
      
          property :household_income_details, as: 'householdIncomeDetails', class: Google::Apis::DisplayvideoV5::HouseholdIncomeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::HouseholdIncomeAssignedTargetingOptionDetails::Representation
      
          property :inheritance, as: 'inheritance'
          property :inventory_source_details, as: 'inventorySourceDetails', class: Google::Apis::DisplayvideoV5::InventorySourceAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::InventorySourceAssignedTargetingOptionDetails::Representation
      
          property :inventory_source_group_details, as: 'inventorySourceGroupDetails', class: Google::Apis::DisplayvideoV5::InventorySourceGroupAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::InventorySourceGroupAssignedTargetingOptionDetails::Representation
      
          property :keyword_details, as: 'keywordDetails', class: Google::Apis::DisplayvideoV5::KeywordAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::KeywordAssignedTargetingOptionDetails::Representation
      
          property :language_details, as: 'languageDetails', class: Google::Apis::DisplayvideoV5::LanguageAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::LanguageAssignedTargetingOptionDetails::Representation
      
          property :lookalike_audience_details, as: 'lookalikeAudienceDetails', class: Google::Apis::DisplayvideoV5::LookalikeAudienceAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::LookalikeAudienceAssignedTargetingOptionDetails::Representation
      
          property :name, as: 'name'
          property :native_content_position_details, as: 'nativeContentPositionDetails', class: Google::Apis::DisplayvideoV5::NativeContentPositionAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::NativeContentPositionAssignedTargetingOptionDetails::Representation
      
          property :negative_keyword_list_details, as: 'negativeKeywordListDetails', class: Google::Apis::DisplayvideoV5::NegativeKeywordListAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::NegativeKeywordListAssignedTargetingOptionDetails::Representation
      
          property :omid_details, as: 'omidDetails', class: Google::Apis::DisplayvideoV5::OmidAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::OmidAssignedTargetingOptionDetails::Representation
      
          property :on_screen_position_details, as: 'onScreenPositionDetails', class: Google::Apis::DisplayvideoV5::OnScreenPositionAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::OnScreenPositionAssignedTargetingOptionDetails::Representation
      
          property :operating_system_details, as: 'operatingSystemDetails', class: Google::Apis::DisplayvideoV5::OperatingSystemAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::OperatingSystemAssignedTargetingOptionDetails::Representation
      
          property :parental_status_details, as: 'parentalStatusDetails', class: Google::Apis::DisplayvideoV5::ParentalStatusAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ParentalStatusAssignedTargetingOptionDetails::Representation
      
          property :poi_details, as: 'poiDetails', class: Google::Apis::DisplayvideoV5::PoiAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::PoiAssignedTargetingOptionDetails::Representation
      
          property :proximity_location_list_details, as: 'proximityLocationListDetails', class: Google::Apis::DisplayvideoV5::ProximityLocationListAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ProximityLocationListAssignedTargetingOptionDetails::Representation
      
          property :regional_location_list_details, as: 'regionalLocationListDetails', class: Google::Apis::DisplayvideoV5::RegionalLocationListAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::RegionalLocationListAssignedTargetingOptionDetails::Representation
      
          property :sensitive_category_exclusion_details, as: 'sensitiveCategoryExclusionDetails', class: Google::Apis::DisplayvideoV5::SensitiveCategoryAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::SensitiveCategoryAssignedTargetingOptionDetails::Representation
      
          property :session_position_details, as: 'sessionPositionDetails', class: Google::Apis::DisplayvideoV5::SessionPositionAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::SessionPositionAssignedTargetingOptionDetails::Representation
      
          property :sub_exchange_details, as: 'subExchangeDetails', class: Google::Apis::DisplayvideoV5::SubExchangeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::SubExchangeAssignedTargetingOptionDetails::Representation
      
          property :targeting_type, as: 'targetingType'
          property :third_party_verifier_details, as: 'thirdPartyVerifierDetails', class: Google::Apis::DisplayvideoV5::ThirdPartyVerifierAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ThirdPartyVerifierAssignedTargetingOptionDetails::Representation
      
          property :url_details, as: 'urlDetails', class: Google::Apis::DisplayvideoV5::UrlAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::UrlAssignedTargetingOptionDetails::Representation
      
          property :user_rewarded_content_details, as: 'userRewardedContentDetails', class: Google::Apis::DisplayvideoV5::UserRewardedContentAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::UserRewardedContentAssignedTargetingOptionDetails::Representation
      
          property :video_player_size_details, as: 'videoPlayerSizeDetails', class: Google::Apis::DisplayvideoV5::VideoPlayerSizeAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::VideoPlayerSizeAssignedTargetingOptionDetails::Representation
      
          property :viewability_details, as: 'viewabilityDetails', class: Google::Apis::DisplayvideoV5::ViewabilityAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ViewabilityAssignedTargetingOptionDetails::Representation
      
          property :youtube_channel_details, as: 'youtubeChannelDetails', class: Google::Apis::DisplayvideoV5::YoutubeChannelAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeChannelAssignedTargetingOptionDetails::Representation
      
          property :youtube_channel_pack_details, as: 'youtubeChannelPackDetails', class: Google::Apis::DisplayvideoV5::YoutubeChannelPackAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeChannelPackAssignedTargetingOptionDetails::Representation
      
          property :youtube_video_details, as: 'youtubeVideoDetails', class: Google::Apis::DisplayvideoV5::YoutubeVideoAssignedTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoAssignedTargetingOptionDetails::Representation
      
        end
      end
      
      class AssignedUserRole
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :assigned_user_role_id, as: 'assignedUserRoleId'
          property :partner_id, :numeric_string => true, as: 'partnerId'
          property :user_role, as: 'userRole'
        end
      end
      
      class AuctionPackageAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class AuctionPackageTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class AudienceGroupAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :excluded_first_party_and_partner_audience_group, as: 'excludedFirstPartyAndPartnerAudienceGroup', class: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceGroup, decorator: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceGroup::Representation
      
          property :excluded_google_audience_group, as: 'excludedGoogleAudienceGroup', class: Google::Apis::DisplayvideoV5::GoogleAudienceGroup, decorator: Google::Apis::DisplayvideoV5::GoogleAudienceGroup::Representation
      
          property :included_combined_audience_group, as: 'includedCombinedAudienceGroup', class: Google::Apis::DisplayvideoV5::CombinedAudienceGroup, decorator: Google::Apis::DisplayvideoV5::CombinedAudienceGroup::Representation
      
          property :included_custom_list_group, as: 'includedCustomListGroup', class: Google::Apis::DisplayvideoV5::CustomListGroup, decorator: Google::Apis::DisplayvideoV5::CustomListGroup::Representation
      
          collection :included_first_party_and_partner_audience_groups, as: 'includedFirstPartyAndPartnerAudienceGroups', class: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceGroup, decorator: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceGroup::Representation
      
          property :included_google_audience_group, as: 'includedGoogleAudienceGroup', class: Google::Apis::DisplayvideoV5::GoogleAudienceGroup, decorator: Google::Apis::DisplayvideoV5::GoogleAudienceGroup::Representation
      
          property :included_lookalike_audience_group, as: 'includedLookalikeAudienceGroup', class: Google::Apis::DisplayvideoV5::LookalikeAudienceGroup, decorator: Google::Apis::DisplayvideoV5::LookalikeAudienceGroup::Representation
      
        end
      end
      
      class AudioAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_url, as: 'displayUrl'
          property :final_url, as: 'finalUrl'
          property :tracking_url, as: 'trackingUrl'
          property :user_specified_tracking_url, as: 'userSpecifiedTrackingUrl'
          property :video, as: 'video', class: Google::Apis::DisplayvideoV5::YoutubeVideoDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoDetails::Representation
      
        end
      end
      
      class AudioContentTypeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :audio_content_type, as: 'audioContentType'
        end
      end
      
      class AudioContentTypeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :audio_content_type, as: 'audioContentType'
        end
      end
      
      class AudioVideoOffset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :percentage, :numeric_string => true, as: 'percentage'
          property :seconds, :numeric_string => true, as: 'seconds'
        end
      end
      
      class AuditAdvertiserResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_group_criteria_count, :numeric_string => true, as: 'adGroupCriteriaCount'
          property :campaign_criteria_count, :numeric_string => true, as: 'campaignCriteriaCount'
          property :channels_count, :numeric_string => true, as: 'channelsCount'
          property :negative_keyword_lists_count, :numeric_string => true, as: 'negativeKeywordListsCount'
          property :negatively_targeted_channels_count, :numeric_string => true, as: 'negativelyTargetedChannelsCount'
          property :used_campaigns_count, :numeric_string => true, as: 'usedCampaignsCount'
          property :used_insertion_orders_count, :numeric_string => true, as: 'usedInsertionOrdersCount'
          property :used_line_items_count, :numeric_string => true, as: 'usedLineItemsCount'
        end
      end
      
      class AuthorizedSellerStatusAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authorized_seller_status, as: 'authorizedSellerStatus'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class AuthorizedSellerStatusTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authorized_seller_status, as: 'authorizedSellerStatus'
        end
      end
      
      class BiddingStrategy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :demand_gen_bid, as: 'demandGenBid', class: Google::Apis::DisplayvideoV5::DemandGenBiddingStrategy, decorator: Google::Apis::DisplayvideoV5::DemandGenBiddingStrategy::Representation
      
          property :fixed_bid, as: 'fixedBid', class: Google::Apis::DisplayvideoV5::FixedBidStrategy, decorator: Google::Apis::DisplayvideoV5::FixedBidStrategy::Representation
      
          property :maximize_spend_auto_bid, as: 'maximizeSpendAutoBid', class: Google::Apis::DisplayvideoV5::MaximizeSpendBidStrategy, decorator: Google::Apis::DisplayvideoV5::MaximizeSpendBidStrategy::Representation
      
          property :performance_goal_auto_bid, as: 'performanceGoalAutoBid', class: Google::Apis::DisplayvideoV5::PerformanceGoalBidStrategy, decorator: Google::Apis::DisplayvideoV5::PerformanceGoalBidStrategy::Representation
      
          property :youtube_and_partners_bid, as: 'youtubeAndPartnersBid', class: Google::Apis::DisplayvideoV5::YoutubeAndPartnersBiddingStrategy, decorator: Google::Apis::DisplayvideoV5::YoutubeAndPartnersBiddingStrategy::Representation
      
        end
      end
      
      class BrowserAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class BrowserTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class BudgetSummary
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :external_budget_id, as: 'externalBudgetId'
          property :pre_tax_amount_micros, :numeric_string => true, as: 'preTaxAmountMicros'
          property :prisma_cpe_code, as: 'prismaCpeCode', class: Google::Apis::DisplayvideoV5::PrismaCpeCode, decorator: Google::Apis::DisplayvideoV5::PrismaCpeCode::Representation
      
          property :tax_amount_micros, :numeric_string => true, as: 'taxAmountMicros'
          property :total_amount_micros, :numeric_string => true, as: 'totalAmountMicros'
        end
      end
      
      class BulkCreateAdAssetsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_assets, as: 'adAssets', class: Google::Apis::DisplayvideoV5::AdAsset, decorator: Google::Apis::DisplayvideoV5::AdAsset::Representation
      
        end
      end
      
      class BulkCreateAdAssetsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_assets, as: 'adAssets', class: Google::Apis::DisplayvideoV5::AdAsset, decorator: Google::Apis::DisplayvideoV5::AdAsset::Representation
      
        end
      end
      
      class BulkEditAdGroupAssignedTargetingOptionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_group_ids, as: 'adGroupIds'
          collection :create_requests, as: 'createRequests', class: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest::Representation
      
          collection :delete_requests, as: 'deleteRequests', class: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest::Representation
      
        end
      end
      
      class BulkEditAdGroupAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :errors, as: 'errors', class: Google::Apis::DisplayvideoV5::Status, decorator: Google::Apis::DisplayvideoV5::Status::Representation
      
          collection :failed_ad_group_ids, as: 'failedAdGroupIds'
          collection :updated_ad_group_ids, as: 'updatedAdGroupIds'
        end
      end
      
      class BulkEditAdvertiserAssignedTargetingOptionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :create_requests, as: 'createRequests', class: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest::Representation
      
          collection :delete_requests, as: 'deleteRequests', class: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest::Representation
      
        end
      end
      
      class BulkEditAdvertiserAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :created_assigned_targeting_options, as: 'createdAssignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
        end
      end
      
      class BulkEditAssignedInventorySourcesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          collection :created_assigned_inventory_sources, as: 'createdAssignedInventorySources', class: Google::Apis::DisplayvideoV5::AssignedInventorySource, decorator: Google::Apis::DisplayvideoV5::AssignedInventorySource::Representation
      
          collection :deleted_assigned_inventory_sources, as: 'deletedAssignedInventorySources'
          property :partner_id, :numeric_string => true, as: 'partnerId'
        end
      end
      
      class BulkEditAssignedInventorySourcesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_inventory_sources, as: 'assignedInventorySources', class: Google::Apis::DisplayvideoV5::AssignedInventorySource, decorator: Google::Apis::DisplayvideoV5::AssignedInventorySource::Representation
      
        end
      end
      
      class BulkEditAssignedLocationsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :created_assigned_locations, as: 'createdAssignedLocations', class: Google::Apis::DisplayvideoV5::AssignedLocation, decorator: Google::Apis::DisplayvideoV5::AssignedLocation::Representation
      
          collection :deleted_assigned_locations, as: 'deletedAssignedLocations'
        end
      end
      
      class BulkEditAssignedLocationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_locations, as: 'assignedLocations', class: Google::Apis::DisplayvideoV5::AssignedLocation, decorator: Google::Apis::DisplayvideoV5::AssignedLocation::Representation
      
        end
      end
      
      class BulkEditAssignedTargetingOptionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :create_requests, as: 'createRequests', class: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest::Representation
      
          collection :delete_requests, as: 'deleteRequests', class: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest::Representation
      
          collection :line_item_ids, as: 'lineItemIds'
        end
      end
      
      class BulkEditAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :errors, as: 'errors', class: Google::Apis::DisplayvideoV5::Status, decorator: Google::Apis::DisplayvideoV5::Status::Representation
      
          collection :failed_line_item_ids, as: 'failedLineItemIds'
          collection :updated_line_item_ids, as: 'updatedLineItemIds'
        end
      end
      
      class BulkEditAssignedUserRolesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :created_assigned_user_roles, as: 'createdAssignedUserRoles', class: Google::Apis::DisplayvideoV5::AssignedUserRole, decorator: Google::Apis::DisplayvideoV5::AssignedUserRole::Representation
      
          collection :deleted_assigned_user_roles, as: 'deletedAssignedUserRoles'
        end
      end
      
      class BulkEditAssignedUserRolesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :created_assigned_user_roles, as: 'createdAssignedUserRoles', class: Google::Apis::DisplayvideoV5::AssignedUserRole, decorator: Google::Apis::DisplayvideoV5::AssignedUserRole::Representation
      
        end
      end
      
      class BulkEditNegativeKeywordsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :created_negative_keywords, as: 'createdNegativeKeywords', class: Google::Apis::DisplayvideoV5::NegativeKeyword, decorator: Google::Apis::DisplayvideoV5::NegativeKeyword::Representation
      
          collection :deleted_negative_keywords, as: 'deletedNegativeKeywords'
        end
      end
      
      class BulkEditNegativeKeywordsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :negative_keywords, as: 'negativeKeywords', class: Google::Apis::DisplayvideoV5::NegativeKeyword, decorator: Google::Apis::DisplayvideoV5::NegativeKeyword::Representation
      
        end
      end
      
      class BulkEditPartnerAssignedTargetingOptionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :create_requests, as: 'createRequests', class: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::CreateAssignedTargetingOptionsRequest::Representation
      
          collection :delete_requests, as: 'deleteRequests', class: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest, decorator: Google::Apis::DisplayvideoV5::DeleteAssignedTargetingOptionsRequest::Representation
      
        end
      end
      
      class BulkEditPartnerAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :created_assigned_targeting_options, as: 'createdAssignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
        end
      end
      
      class BulkEditSitesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          collection :created_sites, as: 'createdSites', class: Google::Apis::DisplayvideoV5::Site, decorator: Google::Apis::DisplayvideoV5::Site::Representation
      
          collection :deleted_sites, as: 'deletedSites'
          property :partner_id, :numeric_string => true, as: 'partnerId'
        end
      end
      
      class BulkEditSitesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :sites, as: 'sites', class: Google::Apis::DisplayvideoV5::Site, decorator: Google::Apis::DisplayvideoV5::Site::Representation
      
        end
      end
      
      class BulkListAdGroupAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_group_assigned_targeting_options, as: 'adGroupAssignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AdGroupAssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AdGroupAssignedTargetingOption::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class BulkListAdvertiserAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_targeting_options, as: 'assignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class BulkListAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :line_item_assigned_targeting_options, as: 'lineItemAssignedTargetingOptions', class: Google::Apis::DisplayvideoV5::LineItemAssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::LineItemAssignedTargetingOption::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class BulkUpdateLineItemsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :line_item_ids, as: 'lineItemIds'
          property :target_line_item, as: 'targetLineItem', class: Google::Apis::DisplayvideoV5::LineItem, decorator: Google::Apis::DisplayvideoV5::LineItem::Representation
      
          property :update_mask, as: 'updateMask'
        end
      end
      
      class BulkUpdateLineItemsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :errors, as: 'errors', class: Google::Apis::DisplayvideoV5::Status, decorator: Google::Apis::DisplayvideoV5::Status::Representation
      
          collection :failed_line_item_ids, as: 'failedLineItemIds'
          collection :skipped_line_item_ids, as: 'skippedLineItemIds'
          collection :updated_line_item_ids, as: 'updatedLineItemIds'
        end
      end
      
      class BumperAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :common_in_stream_attribute, as: 'commonInStreamAttribute', class: Google::Apis::DisplayvideoV5::CommonInStreamAttribute, decorator: Google::Apis::DisplayvideoV5::CommonInStreamAttribute::Representation
      
        end
      end
      
      class BusinessChainAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :proximity_radius_amount, as: 'proximityRadiusAmount'
          property :proximity_radius_unit, as: 'proximityRadiusUnit'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class BusinessChainSearchTerms
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :business_chain_query, as: 'businessChainQuery'
          property :region_query, as: 'regionQuery'
        end
      end
      
      class BusinessChainTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :business_chain, as: 'businessChain'
          property :geo_region, as: 'geoRegion'
          property :geo_region_type, as: 'geoRegionType'
        end
      end
      
      class Campaign
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          collection :campaign_budgets, as: 'campaignBudgets', class: Google::Apis::DisplayvideoV5::CampaignBudget, decorator: Google::Apis::DisplayvideoV5::CampaignBudget::Representation
      
          property :campaign_flight, as: 'campaignFlight', class: Google::Apis::DisplayvideoV5::CampaignFlight, decorator: Google::Apis::DisplayvideoV5::CampaignFlight::Representation
      
          property :campaign_goal, as: 'campaignGoal', class: Google::Apis::DisplayvideoV5::CampaignGoal, decorator: Google::Apis::DisplayvideoV5::CampaignGoal::Representation
      
          property :campaign_id, :numeric_string => true, as: 'campaignId'
          property :display_name, as: 'displayName'
          property :entity_status, as: 'entityStatus'
          property :frequency_cap, as: 'frequencyCap', class: Google::Apis::DisplayvideoV5::FrequencyCap, decorator: Google::Apis::DisplayvideoV5::FrequencyCap::Representation
      
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
        end
      end
      
      class CampaignBudget
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :budget_amount_micros, :numeric_string => true, as: 'budgetAmountMicros'
          property :budget_id, :numeric_string => true, as: 'budgetId'
          property :budget_unit, as: 'budgetUnit'
          property :date_range, as: 'dateRange', class: Google::Apis::DisplayvideoV5::DateRange, decorator: Google::Apis::DisplayvideoV5::DateRange::Representation
      
          property :display_name, as: 'displayName'
          property :external_budget_id, as: 'externalBudgetId'
          property :external_budget_source, as: 'externalBudgetSource'
          property :invoice_grouping_id, as: 'invoiceGroupingId'
          property :prisma_config, as: 'prismaConfig', class: Google::Apis::DisplayvideoV5::PrismaConfig, decorator: Google::Apis::DisplayvideoV5::PrismaConfig::Representation
      
        end
      end
      
      class CampaignDuration
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :date_range, as: 'dateRange', class: Google::Apis::DisplayvideoV5::DateRange, decorator: Google::Apis::DisplayvideoV5::DateRange::Representation
      
          property :duration_days, as: 'durationDays'
        end
      end
      
      class CampaignFlight
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :planned_dates, as: 'plannedDates', class: Google::Apis::DisplayvideoV5::DateRange, decorator: Google::Apis::DisplayvideoV5::DateRange::Representation
      
          property :planned_spend_amount_micros, :numeric_string => true, as: 'plannedSpendAmountMicros'
        end
      end
      
      class CampaignGoal
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :campaign_goal_type, as: 'campaignGoalType'
          property :performance_goal, as: 'performanceGoal', class: Google::Apis::DisplayvideoV5::PerformanceGoal, decorator: Google::Apis::DisplayvideoV5::PerformanceGoal::Representation
      
        end
      end
      
      class CarouselCard
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :call_to_action, as: 'callToAction'
          property :final_mobile_url, as: 'finalMobileUrl'
          property :final_url, as: 'finalUrl'
          property :headline, as: 'headline'
          property :marketing_image, as: 'marketingImage', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          property :portrait_marketing_image, as: 'portraitMarketingImage', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          property :square_marketing_image, as: 'squareMarketingImage', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
        end
      end
      
      class CarrierAndIspAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class CarrierAndIspTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :type, as: 'type'
        end
      end
      
      class CategoryAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :exclusion_status, as: 'exclusionStatus'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class CategoryTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :exclusion_status, as: 'exclusionStatus'
        end
      end
      
      class Channel
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :channel_id, :numeric_string => true, as: 'channelId'
          property :display_name, as: 'displayName'
          property :name, as: 'name'
          property :negatively_targeted_line_item_count, :numeric_string => true, as: 'negativelyTargetedLineItemCount'
          property :partner_id, :numeric_string => true, as: 'partnerId'
          property :positively_targeted_line_item_count, :numeric_string => true, as: 'positivelyTargetedLineItemCount'
        end
      end
      
      class ChannelAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :channel_id, :numeric_string => true, as: 'channelId'
          property :negative, as: 'negative'
        end
      end
      
      class CmHybridConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cm_account_id, :numeric_string => true, as: 'cmAccountId'
          collection :cm_advertiser_ids, as: 'cmAdvertiserIds'
          property :cm_floodlight_config_id, :numeric_string => true, as: 'cmFloodlightConfigId'
          property :cm_floodlight_linking_authorized, as: 'cmFloodlightLinkingAuthorized'
          collection :cm_syncable_site_ids, as: 'cmSyncableSiteIds'
          property :dv360_to_cm_cost_reporting_enabled, as: 'dv360ToCmCostReportingEnabled'
          property :dv360_to_cm_data_sharing_enabled, as: 'dv360ToCmDataSharingEnabled'
        end
      end
      
      class CmTrackingAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cm_ad_id, :numeric_string => true, as: 'cmAdId'
          property :cm_creative_id, :numeric_string => true, as: 'cmCreativeId'
          property :cm_placement_id, :numeric_string => true, as: 'cmPlacementId'
        end
      end
      
      class CombinedAudience
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :combined_audience_id, :numeric_string => true, as: 'combinedAudienceId'
          property :display_name, as: 'displayName'
          property :name, as: 'name'
        end
      end
      
      class CombinedAudienceAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :combined_audience_id, :numeric_string => true, as: 'combinedAudienceId'
        end
      end
      
      class CombinedAudienceGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :settings, as: 'settings', class: Google::Apis::DisplayvideoV5::CombinedAudienceTargetingSetting, decorator: Google::Apis::DisplayvideoV5::CombinedAudienceTargetingSetting::Representation
      
        end
      end
      
      class CombinedAudienceTargetingSetting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :combined_audience_id, :numeric_string => true, as: 'combinedAudienceId'
        end
      end
      
      class CommonInStreamAttribute
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :action_button_label, as: 'actionButtonLabel'
          property :action_headline, as: 'actionHeadline'
          property :companion_banner, as: 'companionBanner', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          property :display_url, as: 'displayUrl'
          property :final_url, as: 'finalUrl'
          property :tracking_url, as: 'trackingUrl'
          property :user_specified_tracking_url, as: 'userSpecifiedTrackingUrl'
          property :video, as: 'video', class: Google::Apis::DisplayvideoV5::YoutubeVideoDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoDetails::Representation
      
        end
      end
      
      class ContentDurationAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_duration, as: 'contentDuration'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class ContentDurationTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_duration, as: 'contentDuration'
        end
      end
      
      class ContentGenreAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class ContentGenreTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class ContentInstreamPositionAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_type, as: 'adType'
          property :content_instream_position, as: 'contentInstreamPosition'
        end
      end
      
      class ContentInstreamPositionTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_instream_position, as: 'contentInstreamPosition'
        end
      end
      
      class ContentOutstreamPositionAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_type, as: 'adType'
          property :content_outstream_position, as: 'contentOutstreamPosition'
        end
      end
      
      class ContentOutstreamPositionTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_outstream_position, as: 'contentOutstreamPosition'
        end
      end
      
      class ContentStreamTypeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_stream_type, as: 'contentStreamType'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class ContentStreamTypeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_stream_type, as: 'contentStreamType'
        end
      end
      
      class ContentThemeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_theme, as: 'contentTheme'
          property :excluded_content_theme, as: 'excludedContentTheme'
          property :excluded_targeting_option_id, as: 'excludedTargetingOptionId'
        end
      end
      
      class ContentThemeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_theme, as: 'contentTheme'
        end
      end
      
      class ConversionCountingConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :floodlight_activity_configs, as: 'floodlightActivityConfigs', class: Google::Apis::DisplayvideoV5::TrackingFloodlightActivityConfig, decorator: Google::Apis::DisplayvideoV5::TrackingFloodlightActivityConfig::Representation
      
          property :post_view_count_percentage_millis, :numeric_string => true, as: 'postViewCountPercentageMillis'
          property :primary_attribution_model_id, :numeric_string => true, as: 'primaryAttributionModelId'
        end
      end
      
      class CounterEvent
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
          property :reporting_name, as: 'reportingName'
        end
      end
      
      class CreateAdAssetRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_asset, as: 'adAsset', class: Google::Apis::DisplayvideoV5::AdAsset, decorator: Google::Apis::DisplayvideoV5::AdAsset::Representation
      
        end
      end
      
      class CreateAssetRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :filename, as: 'filename'
        end
      end
      
      class CreateAssetResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :asset, as: 'asset', class: Google::Apis::DisplayvideoV5::Asset, decorator: Google::Apis::DisplayvideoV5::Asset::Representation
      
        end
      end
      
      class CreateAssignedTargetingOptionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_targeting_options, as: 'assignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
          property :targeting_type, as: 'targetingType'
        end
      end
      
      class CreateSdfDownloadTaskRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :id_filter, as: 'idFilter', class: Google::Apis::DisplayvideoV5::IdFilter, decorator: Google::Apis::DisplayvideoV5::IdFilter::Representation
      
          property :inventory_source_filter, as: 'inventorySourceFilter', class: Google::Apis::DisplayvideoV5::InventorySourceFilter, decorator: Google::Apis::DisplayvideoV5::InventorySourceFilter::Representation
      
          property :parent_entity_filter, as: 'parentEntityFilter', class: Google::Apis::DisplayvideoV5::ParentEntityFilter, decorator: Google::Apis::DisplayvideoV5::ParentEntityFilter::Representation
      
          property :partner_id, :numeric_string => true, as: 'partnerId'
          property :version, as: 'version'
        end
      end
      
      class Creative
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :additional_dimensions, as: 'additionalDimensions', class: Google::Apis::DisplayvideoV5::Dimensions, decorator: Google::Apis::DisplayvideoV5::Dimensions::Representation
      
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :appended_tag, as: 'appendedTag'
          collection :assets, as: 'assets', class: Google::Apis::DisplayvideoV5::AssetAssociation, decorator: Google::Apis::DisplayvideoV5::AssetAssociation::Representation
      
          property :cm_placement_id, :numeric_string => true, as: 'cmPlacementId'
          property :cm_tracking_ad, as: 'cmTrackingAd', class: Google::Apis::DisplayvideoV5::CmTrackingAd, decorator: Google::Apis::DisplayvideoV5::CmTrackingAd::Representation
      
          collection :companion_creative_ids, as: 'companionCreativeIds'
          collection :counter_events, as: 'counterEvents', class: Google::Apis::DisplayvideoV5::CounterEvent, decorator: Google::Apis::DisplayvideoV5::CounterEvent::Representation
      
          property :create_time, as: 'createTime'
          collection :creative_attributes, as: 'creativeAttributes'
          property :creative_id, :numeric_string => true, as: 'creativeId'
          property :creative_type, as: 'creativeType'
          property :dimensions, as: 'dimensions', class: Google::Apis::DisplayvideoV5::Dimensions, decorator: Google::Apis::DisplayvideoV5::Dimensions::Representation
      
          property :display_name, as: 'displayName'
          property :dynamic, as: 'dynamic'
          property :entity_status, as: 'entityStatus'
          collection :exit_events, as: 'exitEvents', class: Google::Apis::DisplayvideoV5::ExitEvent, decorator: Google::Apis::DisplayvideoV5::ExitEvent::Representation
      
          property :expand_on_hover, as: 'expandOnHover'
          property :expanding_direction, as: 'expandingDirection'
          property :hosting_source, as: 'hostingSource'
          property :html5_video, as: 'html5Video'
          property :ias_campaign_monitoring, as: 'iasCampaignMonitoring'
          property :integration_code, as: 'integrationCode'
          property :js_tracker_url, as: 'jsTrackerUrl'
          collection :line_item_ids, as: 'lineItemIds'
          property :media_duration, as: 'mediaDuration'
          property :mp3_audio, as: 'mp3Audio'
          property :name, as: 'name'
          property :notes, as: 'notes'
          property :oba_icon, as: 'obaIcon', class: Google::Apis::DisplayvideoV5::ObaIcon, decorator: Google::Apis::DisplayvideoV5::ObaIcon::Representation
      
          property :ogg_audio, as: 'oggAudio'
          property :progress_offset, as: 'progressOffset', class: Google::Apis::DisplayvideoV5::AudioVideoOffset, decorator: Google::Apis::DisplayvideoV5::AudioVideoOffset::Representation
      
          property :require_html5, as: 'requireHtml5'
          property :require_mraid, as: 'requireMraid'
          property :require_ping_for_attribution, as: 'requirePingForAttribution'
          property :review_status, as: 'reviewStatus', class: Google::Apis::DisplayvideoV5::ReviewStatusInfo, decorator: Google::Apis::DisplayvideoV5::ReviewStatusInfo::Representation
      
          property :skip_offset, as: 'skipOffset', class: Google::Apis::DisplayvideoV5::AudioVideoOffset, decorator: Google::Apis::DisplayvideoV5::AudioVideoOffset::Representation
      
          property :skippable, as: 'skippable'
          property :synthetic_content_attestation_status, as: 'syntheticContentAttestationStatus'
          property :third_party_tag, as: 'thirdPartyTag'
          collection :third_party_urls, as: 'thirdPartyUrls', class: Google::Apis::DisplayvideoV5::ThirdPartyUrl, decorator: Google::Apis::DisplayvideoV5::ThirdPartyUrl::Representation
      
          collection :timer_events, as: 'timerEvents', class: Google::Apis::DisplayvideoV5::TimerEvent, decorator: Google::Apis::DisplayvideoV5::TimerEvent::Representation
      
          collection :tracker_urls, as: 'trackerUrls'
          collection :transcodes, as: 'transcodes', class: Google::Apis::DisplayvideoV5::Transcode, decorator: Google::Apis::DisplayvideoV5::Transcode::Representation
      
          property :universal_ad_id, as: 'universalAdId', class: Google::Apis::DisplayvideoV5::UniversalAdId, decorator: Google::Apis::DisplayvideoV5::UniversalAdId::Representation
      
          property :update_time, as: 'updateTime'
          property :vast_tag_url, as: 'vastTagUrl'
          property :vpaid, as: 'vpaid'
        end
      end
      
      class CreativeAssignment
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :creative_id, :numeric_string => true, as: 'creativeId'
        end
      end
      
      class CreativeConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :creative_type, as: 'creativeType'
          property :display_creative_config, as: 'displayCreativeConfig', class: Google::Apis::DisplayvideoV5::InventorySourceDisplayCreativeConfig, decorator: Google::Apis::DisplayvideoV5::InventorySourceDisplayCreativeConfig::Representation
      
          property :video_creative_config, as: 'videoCreativeConfig', class: Google::Apis::DisplayvideoV5::InventorySourceVideoCreativeConfig, decorator: Google::Apis::DisplayvideoV5::InventorySourceVideoCreativeConfig::Representation
      
        end
      end
      
      class CustomBiddingAlgorithm
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :custom_bidding_algorithm_id, :numeric_string => true, as: 'customBiddingAlgorithmId'
          property :custom_bidding_algorithm_type, as: 'customBiddingAlgorithmType'
          property :display_name, as: 'displayName'
          property :entity_status, as: 'entityStatus'
          collection :model_details, as: 'modelDetails', class: Google::Apis::DisplayvideoV5::CustomBiddingModelDetails, decorator: Google::Apis::DisplayvideoV5::CustomBiddingModelDetails::Representation
      
          property :name, as: 'name'
          property :partner_id, :numeric_string => true, as: 'partnerId'
          collection :shared_advertiser_ids, as: 'sharedAdvertiserIds'
          property :third_party_optimization_partner, as: 'thirdPartyOptimizationPartner'
        end
      end
      
      class CustomBiddingAlgorithmRules
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :active, as: 'active'
          property :create_time, as: 'createTime'
          property :custom_bidding_algorithm_id, :numeric_string => true, as: 'customBiddingAlgorithmId'
          property :custom_bidding_algorithm_rules_id, :numeric_string => true, as: 'customBiddingAlgorithmRulesId'
          property :error, as: 'error', class: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithmRulesError, decorator: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithmRulesError::Representation
      
          property :name, as: 'name'
          property :rules, as: 'rules', class: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithmRulesRef, decorator: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithmRulesRef::Representation
      
          property :state, as: 'state'
        end
      end
      
      class CustomBiddingAlgorithmRulesError
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :error_code, as: 'errorCode'
        end
      end
      
      class CustomBiddingAlgorithmRulesRef
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :resource_name, as: 'resourceName'
        end
      end
      
      class CustomBiddingModelDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :readiness_state, as: 'readinessState'
          property :suspension_state, as: 'suspensionState'
        end
      end
      
      class CustomBiddingScript
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :active, as: 'active'
          property :create_time, as: 'createTime'
          property :custom_bidding_algorithm_id, :numeric_string => true, as: 'customBiddingAlgorithmId'
          property :custom_bidding_script_id, :numeric_string => true, as: 'customBiddingScriptId'
          collection :errors, as: 'errors', class: Google::Apis::DisplayvideoV5::ScriptError, decorator: Google::Apis::DisplayvideoV5::ScriptError::Representation
      
          property :name, as: 'name'
          property :script, as: 'script', class: Google::Apis::DisplayvideoV5::CustomBiddingScriptRef, decorator: Google::Apis::DisplayvideoV5::CustomBiddingScriptRef::Representation
      
          property :state, as: 'state'
        end
      end
      
      class CustomBiddingScriptRef
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :resource_name, as: 'resourceName'
        end
      end
      
      class CustomLabel
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :key, as: 'key'
          property :value, as: 'value'
        end
      end
      
      class CustomList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :custom_list_id, :numeric_string => true, as: 'customListId'
          property :display_name, as: 'displayName'
          property :name, as: 'name'
        end
      end
      
      class CustomListAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :custom_list_id, :numeric_string => true, as: 'customListId'
          property :custom_list_type, as: 'customListType'
        end
      end
      
      class CustomListGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :settings, as: 'settings', class: Google::Apis::DisplayvideoV5::CustomListTargetingSetting, decorator: Google::Apis::DisplayvideoV5::CustomListTargetingSetting::Representation
      
        end
      end
      
      class CustomListTargetingSetting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :custom_list_id, :numeric_string => true, as: 'customListId'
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
      
      class DateRange
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_date, as: 'endDate', class: Google::Apis::DisplayvideoV5::Date, decorator: Google::Apis::DisplayvideoV5::Date::Representation
      
          property :start_date, as: 'startDate', class: Google::Apis::DisplayvideoV5::Date, decorator: Google::Apis::DisplayvideoV5::Date::Representation
      
        end
      end
      
      class DayAndTime
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :day_of_week, as: 'dayOfWeek'
          property :hour_of_day, as: 'hourOfDay'
          property :time_zone_resolution, as: 'timeZoneResolution'
        end
      end
      
      class DayAndTimeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :day_of_week, as: 'dayOfWeek'
          property :end_hour, as: 'endHour'
          property :start_hour, as: 'startHour'
          property :time_zone_resolution, as: 'timeZoneResolution'
        end
      end
      
      class DcmTrackingInfo
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :creative_id, :numeric_string => true, as: 'creativeId'
          property :placement_id, :numeric_string => true, as: 'placementId'
          property :tracking_ad_id, :numeric_string => true, as: 'trackingAdId'
        end
      end
      
      class DeleteAssignedTargetingOptionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_targeting_option_ids, as: 'assignedTargetingOptionIds'
          property :targeting_type, as: 'targetingType'
        end
      end
      
      class DemandGenBiddingStrategy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :effective_bidding_value, :numeric_string => true, as: 'effectiveBiddingValue'
          property :effective_bidding_value_source, as: 'effectiveBiddingValueSource'
          property :type, as: 'type'
          property :value, :numeric_string => true, as: 'value'
        end
      end
      
      class DemandGenCarouselAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :business_name, as: 'businessName'
          collection :cards, as: 'cards', class: Google::Apis::DisplayvideoV5::CarouselCard, decorator: Google::Apis::DisplayvideoV5::CarouselCard::Representation
      
          hash :custom_parameters, as: 'customParameters'
          property :description, as: 'description'
          property :final_url, as: 'finalUrl'
          property :final_url_suffix, as: 'finalUrlSuffix'
          property :headline, as: 'headline'
          property :logo, as: 'logo', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          property :tracking_url, as: 'trackingUrl'
          property :user_specified_tracking_url, as: 'userSpecifiedTrackingUrl'
        end
      end
      
      class DemandGenImageAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :business_name, as: 'businessName'
          property :call_to_action, as: 'callToAction'
          hash :custom_parameters, as: 'customParameters'
          collection :descriptions, as: 'descriptions'
          property :final_mobile_url, as: 'finalMobileUrl'
          property :final_url, as: 'finalUrl'
          property :final_url_suffix, as: 'finalUrlSuffix'
          collection :headlines, as: 'headlines'
          collection :logo_images, as: 'logoImages', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          collection :marketing_images, as: 'marketingImages', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          collection :portrait_marketing_images, as: 'portraitMarketingImages', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          collection :square_marketing_images, as: 'squareMarketingImages', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          property :tracking_url, as: 'trackingUrl'
          property :user_specified_tracking_url, as: 'userSpecifiedTrackingUrl'
        end
      end
      
      class DemandGenProductAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :business_name, as: 'businessName'
          property :call_to_action, as: 'callToAction'
          hash :custom_parameters, as: 'customParameters'
          property :description, as: 'description'
          property :display_url_breadcrumb1, as: 'displayUrlBreadcrumb1'
          property :display_url_breadcrumb2, as: 'displayUrlBreadcrumb2'
          property :final_url, as: 'finalUrl'
          property :final_url_suffix, as: 'finalUrlSuffix'
          property :headline, as: 'headline'
          property :logo, as: 'logo', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          property :tracking_url, as: 'trackingUrl'
          property :user_specified_tracking_url, as: 'userSpecifiedTrackingUrl'
        end
      end
      
      class DemandGenSettings
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :geo_language_targeting_enabled, as: 'geoLanguageTargetingEnabled'
          property :linked_merchant_id, :numeric_string => true, as: 'linkedMerchantId'
          property :third_party_measurement_configs, as: 'thirdPartyMeasurementConfigs', class: Google::Apis::DisplayvideoV5::ThirdPartyMeasurementConfigs, decorator: Google::Apis::DisplayvideoV5::ThirdPartyMeasurementConfigs::Representation
      
        end
      end
      
      class DemandGenVideoAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :business_name, as: 'businessName'
          property :call_to_action, as: 'callToAction'
          property :companion_banner, as: 'companionBanner', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          hash :custom_parameters, as: 'customParameters'
          collection :descriptions, as: 'descriptions'
          property :display_url_breadcrumb1, as: 'displayUrlBreadcrumb1'
          property :display_url_breadcrumb2, as: 'displayUrlBreadcrumb2'
          property :final_mobile_url, as: 'finalMobileUrl'
          property :final_url, as: 'finalUrl'
          property :final_url_suffix, as: 'finalUrlSuffix'
          collection :headlines, as: 'headlines'
          property :logo, as: 'logo', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          collection :long_headlines, as: 'longHeadlines'
          property :tracking_url, as: 'trackingUrl'
          property :user_specified_tracking_url, as: 'userSpecifiedTrackingUrl'
          collection :videos, as: 'videos', class: Google::Apis::DisplayvideoV5::YoutubeVideoDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoDetails::Representation
      
        end
      end
      
      class DeviceMakeModelAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class DeviceMakeModelTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class DeviceTypeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :device_type, as: 'deviceType'
          property :youtube_and_partners_bid_multiplier, as: 'youtubeAndPartnersBidMultiplier'
        end
      end
      
      class DeviceTypeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :device_type, as: 'deviceType'
        end
      end
      
      class DigitalContentLabelAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :excluded_content_rating_tier, as: 'excludedContentRatingTier'
        end
      end
      
      class DigitalContentLabelTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_rating_tier, as: 'contentRatingTier'
        end
      end
      
      class Dimensions
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :height_pixels, as: 'heightPixels'
          property :width_pixels, as: 'widthPixels'
        end
      end
      
      class DisplayVideoSourceAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :creative_id, :numeric_string => true, as: 'creativeId'
        end
      end
      
      class DoubleVerify
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :app_star_rating, as: 'appStarRating', class: Google::Apis::DisplayvideoV5::DoubleVerifyAppStarRating, decorator: Google::Apis::DisplayvideoV5::DoubleVerifyAppStarRating::Representation
      
          collection :avoided_age_ratings, as: 'avoidedAgeRatings'
          property :brand_safety_categories, as: 'brandSafetyCategories', class: Google::Apis::DisplayvideoV5::DoubleVerifyBrandSafetyCategories, decorator: Google::Apis::DisplayvideoV5::DoubleVerifyBrandSafetyCategories::Representation
      
          property :custom_segment_id, :numeric_string => true, as: 'customSegmentId'
          property :display_viewability, as: 'displayViewability', class: Google::Apis::DisplayvideoV5::DoubleVerifyDisplayViewability, decorator: Google::Apis::DisplayvideoV5::DoubleVerifyDisplayViewability::Representation
      
          property :fraud_invalid_traffic, as: 'fraudInvalidTraffic', class: Google::Apis::DisplayvideoV5::DoubleVerifyFraudInvalidTraffic, decorator: Google::Apis::DisplayvideoV5::DoubleVerifyFraudInvalidTraffic::Representation
      
          property :video_viewability, as: 'videoViewability', class: Google::Apis::DisplayvideoV5::DoubleVerifyVideoViewability, decorator: Google::Apis::DisplayvideoV5::DoubleVerifyVideoViewability::Representation
      
        end
      end
      
      class DoubleVerifyAppStarRating
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :avoid_insufficient_star_rating, as: 'avoidInsufficientStarRating'
          property :avoided_star_rating, as: 'avoidedStarRating'
        end
      end
      
      class DoubleVerifyBrandSafetyCategories
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :avoid_unknown_brand_safety_category, as: 'avoidUnknownBrandSafetyCategory'
          collection :avoided_high_severity_categories, as: 'avoidedHighSeverityCategories'
          collection :avoided_medium_severity_categories, as: 'avoidedMediumSeverityCategories'
        end
      end
      
      class DoubleVerifyDisplayViewability
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :iab, as: 'iab'
          property :viewable_during, as: 'viewableDuring'
        end
      end
      
      class DoubleVerifyFraudInvalidTraffic
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :avoid_insufficient_option, as: 'avoidInsufficientOption'
          property :avoided_fraud_option, as: 'avoidedFraudOption'
        end
      end
      
      class DoubleVerifyVideoViewability
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :player_impression_rate, as: 'playerImpressionRate'
          property :video_iab, as: 'videoIab'
          property :video_viewable_rate, as: 'videoViewableRate'
        end
      end
      
      class DuplicateLineItemRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contains_eu_political_ads, as: 'containsEuPoliticalAds'
          property :target_display_name, as: 'targetDisplayName'
        end
      end
      
      class DuplicateLineItemResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :duplicate_line_item_id, :numeric_string => true, as: 'duplicateLineItemId'
        end
      end
      
      class EditGuaranteedOrderReadAccessorsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :added_advertisers, as: 'addedAdvertisers'
          property :partner_id, :numeric_string => true, as: 'partnerId'
          property :read_access_inherited, as: 'readAccessInherited'
          collection :removed_advertisers, as: 'removedAdvertisers'
        end
      end
      
      class EditGuaranteedOrderReadAccessorsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :read_access_inherited, as: 'readAccessInherited'
          collection :read_advertiser_ids, as: 'readAdvertiserIds'
        end
      end
      
      class Empty
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class EnvironmentAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :environment, as: 'environment'
        end
      end
      
      class EnvironmentTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :environment, as: 'environment'
        end
      end
      
      class ExchangeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :exchange, as: 'exchange'
        end
      end
      
      class ExchangeConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :enabled_exchanges, as: 'enabledExchanges', class: Google::Apis::DisplayvideoV5::ExchangeConfigEnabledExchange, decorator: Google::Apis::DisplayvideoV5::ExchangeConfigEnabledExchange::Representation
      
        end
      end
      
      class ExchangeConfigEnabledExchange
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :exchange, as: 'exchange'
          property :google_ad_manager_agency_id, as: 'googleAdManagerAgencyId'
          property :google_ad_manager_buyer_network_id, as: 'googleAdManagerBuyerNetworkId'
          property :seat_id, as: 'seatId'
        end
      end
      
      class ExchangeReviewStatus
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :exchange, as: 'exchange'
          property :status, as: 'status'
        end
      end
      
      class ExchangeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :exchange, as: 'exchange'
        end
      end
      
      class ExitEvent
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
          property :reporting_name, as: 'reportingName'
          property :type, as: 'type'
          property :url, as: 'url'
        end
      end
      
      class FirstPartyAndPartnerAudience
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :active_display_audience_size, :numeric_string => true, as: 'activeDisplayAudienceSize'
          property :app_id, as: 'appId'
          property :audience_source, as: 'audienceSource'
          property :audience_type, as: 'audienceType'
          property :description, as: 'description'
          property :display_audience_size, :numeric_string => true, as: 'displayAudienceSize'
          property :display_desktop_audience_size, :numeric_string => true, as: 'displayDesktopAudienceSize'
          property :display_mobile_app_audience_size, :numeric_string => true, as: 'displayMobileAppAudienceSize'
          property :display_mobile_web_audience_size, :numeric_string => true, as: 'displayMobileWebAudienceSize'
          property :display_name, as: 'displayName'
          property :first_party_and_partner_audience_id, :numeric_string => true, as: 'firstPartyAndPartnerAudienceId'
          property :first_party_and_partner_audience_type, as: 'firstPartyAndPartnerAudienceType'
          property :gmail_audience_size, :numeric_string => true, as: 'gmailAudienceSize'
          property :membership_duration_days, :numeric_string => true, as: 'membershipDurationDays'
          property :name, as: 'name'
          property :youtube_audience_size, :numeric_string => true, as: 'youtubeAudienceSize'
        end
      end
      
      class FirstPartyAndPartnerAudienceAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :first_party_and_partner_audience_id, :numeric_string => true, as: 'firstPartyAndPartnerAudienceId'
          property :negative, as: 'negative'
        end
      end
      
      class FirstPartyAndPartnerAudienceGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :settings, as: 'settings', class: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceTargetingSetting, decorator: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudienceTargetingSetting::Representation
      
        end
      end
      
      class FirstPartyAndPartnerAudienceTargetingSetting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :first_party_and_partner_audience_id, :numeric_string => true, as: 'firstPartyAndPartnerAudienceId'
          property :recency, as: 'recency'
        end
      end
      
      class FixedBidStrategy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bid_amount_micros, :numeric_string => true, as: 'bidAmountMicros'
        end
      end
      
      class FloodlightActivity
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :advertiser_ids, as: 'advertiserIds'
          property :display_name, as: 'displayName'
          property :floodlight_activity_id, :numeric_string => true, as: 'floodlightActivityId'
          property :floodlight_group_id, :numeric_string => true, as: 'floodlightGroupId'
          property :name, as: 'name'
          collection :remarketing_configs, as: 'remarketingConfigs', class: Google::Apis::DisplayvideoV5::RemarketingConfig, decorator: Google::Apis::DisplayvideoV5::RemarketingConfig::Representation
      
          property :serving_status, as: 'servingStatus'
          property :ssl_required, as: 'sslRequired'
        end
      end
      
      class FloodlightGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :active_view_config, as: 'activeViewConfig', class: Google::Apis::DisplayvideoV5::ActiveViewVideoViewabilityMetricConfig, decorator: Google::Apis::DisplayvideoV5::ActiveViewVideoViewabilityMetricConfig::Representation
      
          hash :custom_variables, as: 'customVariables'
          property :display_name, as: 'displayName'
          property :floodlight_group_id, :numeric_string => true, as: 'floodlightGroupId'
          property :lookback_window, as: 'lookbackWindow', class: Google::Apis::DisplayvideoV5::LookbackWindow, decorator: Google::Apis::DisplayvideoV5::LookbackWindow::Representation
      
          property :name, as: 'name'
          property :web_tag_type, as: 'webTagType'
        end
      end
      
      class FrequencyCap
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :max_impressions, as: 'maxImpressions'
          property :max_views, as: 'maxViews'
          property :time_unit, as: 'timeUnit'
          property :time_unit_count, as: 'timeUnitCount'
          property :unlimited, as: 'unlimited'
        end
      end
      
      class GenderAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :gender, as: 'gender'
        end
      end
      
      class GenderTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :gender, as: 'gender'
        end
      end
      
      class GenerateReachForecastRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :additional_application_info, as: 'additionalApplicationInfo', class: Google::Apis::DisplayvideoV5::AdditionalApplicationInfo, decorator: Google::Apis::DisplayvideoV5::AdditionalApplicationInfo::Representation
      
          property :campaign_duration, as: 'campaignDuration', class: Google::Apis::DisplayvideoV5::CampaignDuration, decorator: Google::Apis::DisplayvideoV5::CampaignDuration::Representation
      
          property :currency_code, as: 'currencyCode'
          property :min_effective_frequency, as: 'minEffectiveFrequency'
          collection :planned_products, as: 'plannedProducts', class: Google::Apis::DisplayvideoV5::PlannedProduct, decorator: Google::Apis::DisplayvideoV5::PlannedProduct::Representation
      
          property :targeting, as: 'targeting', class: Google::Apis::DisplayvideoV5::Targeting, decorator: Google::Apis::DisplayvideoV5::Targeting::Representation
      
        end
      end
      
      class GenerateReachForecastResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :on_target_audience_metrics, as: 'onTargetAudienceMetrics', class: Google::Apis::DisplayvideoV5::OnTargetAudienceMetrics, decorator: Google::Apis::DisplayvideoV5::OnTargetAudienceMetrics::Representation
      
          property :reach_curve, as: 'reachCurve', class: Google::Apis::DisplayvideoV5::ReachCurve, decorator: Google::Apis::DisplayvideoV5::ReachCurve::Representation
      
        end
      end
      
      class GeoRegionAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :geo_region_type, as: 'geoRegionType'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class GeoRegionSearchTerms
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :geo_region_query, as: 'geoRegionQuery'
        end
      end
      
      class GeoRegionTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :geo_region_type, as: 'geoRegionType'
        end
      end
      
      class GoogleAudience
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :google_audience_id, :numeric_string => true, as: 'googleAudienceId'
          property :google_audience_type, as: 'googleAudienceType'
          property :name, as: 'name'
        end
      end
      
      class GoogleAudienceAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :google_audience_id, :numeric_string => true, as: 'googleAudienceId'
          property :google_audience_type, as: 'googleAudienceType'
          property :negative, as: 'negative'
        end
      end
      
      class GoogleAudienceGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :settings, as: 'settings', class: Google::Apis::DisplayvideoV5::GoogleAudienceTargetingSetting, decorator: Google::Apis::DisplayvideoV5::GoogleAudienceTargetingSetting::Representation
      
        end
      end
      
      class GoogleAudienceTargetingSetting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :google_audience_id, :numeric_string => true, as: 'googleAudienceId'
        end
      end
      
      class GoogleBytestreamMedia
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :resource_name, as: 'resourceName'
        end
      end
      
      class GuaranteedOrder
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :default_advertiser_id, :numeric_string => true, as: 'defaultAdvertiserId'
          property :default_campaign_id, :numeric_string => true, as: 'defaultCampaignId'
          property :display_name, as: 'displayName'
          property :exchange, as: 'exchange'
          property :guaranteed_order_id, as: 'guaranteedOrderId'
          property :legacy_guaranteed_order_id, as: 'legacyGuaranteedOrderId'
          property :name, as: 'name'
          property :publisher_name, as: 'publisherName'
          property :read_access_inherited, as: 'readAccessInherited'
          collection :read_advertiser_ids, as: 'readAdvertiserIds'
          property :read_write_advertiser_id, :numeric_string => true, as: 'readWriteAdvertiserId'
          property :read_write_partner_id, :numeric_string => true, as: 'readWritePartnerId'
          property :status, as: 'status', class: Google::Apis::DisplayvideoV5::GuaranteedOrderStatus, decorator: Google::Apis::DisplayvideoV5::GuaranteedOrderStatus::Representation
      
          property :update_time, as: 'updateTime'
        end
      end
      
      class GuaranteedOrderStatus
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :config_status, as: 'configStatus'
          property :entity_pause_reason, as: 'entityPauseReason'
          property :entity_status, as: 'entityStatus'
        end
      end
      
      class HouseholdIncomeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :household_income, as: 'householdIncome'
        end
      end
      
      class HouseholdIncomeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :household_income, as: 'householdIncome'
        end
      end
      
      class IdFilter
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_group_ad_ids, as: 'adGroupAdIds'
          collection :ad_group_ids, as: 'adGroupIds'
          collection :ad_group_qa_ids, as: 'adGroupQaIds'
          collection :campaign_ids, as: 'campaignIds'
          collection :insertion_order_ids, as: 'insertionOrderIds'
          collection :line_item_ids, as: 'lineItemIds'
          collection :line_item_qa_ids, as: 'lineItemQaIds'
          collection :media_product_ids, as: 'mediaProductIds'
        end
      end
      
      class ImageAsset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :asset_id, :numeric_string => true, as: 'assetId'
          property :file_size, :numeric_string => true, as: 'fileSize'
          property :full_size, as: 'fullSize', class: Google::Apis::DisplayvideoV5::Dimensions, decorator: Google::Apis::DisplayvideoV5::Dimensions::Representation
      
          property :mime_type, as: 'mimeType'
        end
      end
      
      class InStreamAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :common_in_stream_attribute, as: 'commonInStreamAttribute', class: Google::Apis::DisplayvideoV5::CommonInStreamAttribute, decorator: Google::Apis::DisplayvideoV5::CommonInStreamAttribute::Representation
      
          hash :custom_parameters, as: 'customParameters'
        end
      end
      
      class InsertionOrder
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :bid_strategy, as: 'bidStrategy', class: Google::Apis::DisplayvideoV5::BiddingStrategy, decorator: Google::Apis::DisplayvideoV5::BiddingStrategy::Representation
      
          property :budget, as: 'budget', class: Google::Apis::DisplayvideoV5::InsertionOrderBudget, decorator: Google::Apis::DisplayvideoV5::InsertionOrderBudget::Representation
      
          property :campaign_id, :numeric_string => true, as: 'campaignId'
          property :display_name, as: 'displayName'
          property :entity_status, as: 'entityStatus'
          property :frequency_cap, as: 'frequencyCap', class: Google::Apis::DisplayvideoV5::FrequencyCap, decorator: Google::Apis::DisplayvideoV5::FrequencyCap::Representation
      
          property :insertion_order_id, :numeric_string => true, as: 'insertionOrderId'
          property :insertion_order_type, as: 'insertionOrderType'
          property :integration_details, as: 'integrationDetails', class: Google::Apis::DisplayvideoV5::IntegrationDetails, decorator: Google::Apis::DisplayvideoV5::IntegrationDetails::Representation
      
          property :kpi, as: 'kpi', class: Google::Apis::DisplayvideoV5::Kpi, decorator: Google::Apis::DisplayvideoV5::Kpi::Representation
      
          property :name, as: 'name'
          property :optimization_objective, as: 'optimizationObjective'
          property :pacing, as: 'pacing', class: Google::Apis::DisplayvideoV5::Pacing, decorator: Google::Apis::DisplayvideoV5::Pacing::Representation
      
          collection :partner_costs, as: 'partnerCosts', class: Google::Apis::DisplayvideoV5::PartnerCost, decorator: Google::Apis::DisplayvideoV5::PartnerCost::Representation
      
          property :reservation_type, as: 'reservationType'
          property :update_time, as: 'updateTime'
        end
      end
      
      class InsertionOrderBudget
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :automation_type, as: 'automationType'
          collection :budget_segments, as: 'budgetSegments', class: Google::Apis::DisplayvideoV5::InsertionOrderBudgetSegment, decorator: Google::Apis::DisplayvideoV5::InsertionOrderBudgetSegment::Representation
      
          property :budget_unit, as: 'budgetUnit'
        end
      end
      
      class InsertionOrderBudgetSegment
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :budget_amount_micros, :numeric_string => true, as: 'budgetAmountMicros'
          property :campaign_budget_id, :numeric_string => true, as: 'campaignBudgetId'
          property :date_range, as: 'dateRange', class: Google::Apis::DisplayvideoV5::DateRange, decorator: Google::Apis::DisplayvideoV5::DateRange::Representation
      
          property :description, as: 'description'
        end
      end
      
      class IntegralAdScience
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :custom_segment_id, as: 'customSegmentId'
          property :display_viewability, as: 'displayViewability'
          property :exclude_unrateable, as: 'excludeUnrateable'
          property :excluded_ad_fraud_risk, as: 'excludedAdFraudRisk'
          property :excluded_adult_risk, as: 'excludedAdultRisk'
          property :excluded_alcohol_risk, as: 'excludedAlcoholRisk'
          property :excluded_drugs_risk, as: 'excludedDrugsRisk'
          property :excluded_gambling_risk, as: 'excludedGamblingRisk'
          property :excluded_hate_speech_risk, as: 'excludedHateSpeechRisk'
          property :excluded_illegal_downloads_risk, as: 'excludedIllegalDownloadsRisk'
          property :excluded_offensive_language_risk, as: 'excludedOffensiveLanguageRisk'
          property :excluded_violence_risk, as: 'excludedViolenceRisk'
          collection :quality_sync_custom_segment_id, as: 'qualitySyncCustomSegmentId'
          property :traq_score_option, as: 'traqScoreOption'
          property :video_viewability, as: 'videoViewability'
        end
      end
      
      class IntegrationDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :details, as: 'details'
          property :integration_code, as: 'integrationCode'
        end
      end
      
      class InventorySource
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :commitment, as: 'commitment'
          collection :creative_configs, as: 'creativeConfigs', class: Google::Apis::DisplayvideoV5::CreativeConfig, decorator: Google::Apis::DisplayvideoV5::CreativeConfig::Representation
      
          property :deal_id, as: 'dealId'
          property :delivery_method, as: 'deliveryMethod'
          property :display_name, as: 'displayName'
          property :exchange, as: 'exchange'
          property :guaranteed_order_id, as: 'guaranteedOrderId'
          property :inventory_source_id, :numeric_string => true, as: 'inventorySourceId'
          property :inventory_source_product_type, as: 'inventorySourceProductType'
          property :inventory_source_type, as: 'inventorySourceType'
          property :name, as: 'name'
          property :publisher_name, as: 'publisherName'
          property :rate_details, as: 'rateDetails', class: Google::Apis::DisplayvideoV5::RateDetails, decorator: Google::Apis::DisplayvideoV5::RateDetails::Representation
      
          collection :read_advertiser_ids, as: 'readAdvertiserIds'
          collection :read_partner_ids, as: 'readPartnerIds'
          property :read_write_accessors, as: 'readWriteAccessors', class: Google::Apis::DisplayvideoV5::InventorySourceAccessors, decorator: Google::Apis::DisplayvideoV5::InventorySourceAccessors::Representation
      
          property :status, as: 'status', class: Google::Apis::DisplayvideoV5::InventorySourceStatus, decorator: Google::Apis::DisplayvideoV5::InventorySourceStatus::Representation
      
          property :time_range, as: 'timeRange', class: Google::Apis::DisplayvideoV5::TimeRange, decorator: Google::Apis::DisplayvideoV5::TimeRange::Representation
      
          property :update_time, as: 'updateTime'
        end
      end
      
      class InventorySourceAccessors
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertisers, as: 'advertisers', class: Google::Apis::DisplayvideoV5::InventorySourceAccessorsAdvertiserAccessors, decorator: Google::Apis::DisplayvideoV5::InventorySourceAccessorsAdvertiserAccessors::Representation
      
          property :partner, as: 'partner', class: Google::Apis::DisplayvideoV5::InventorySourceAccessorsPartnerAccessor, decorator: Google::Apis::DisplayvideoV5::InventorySourceAccessorsPartnerAccessor::Representation
      
        end
      end
      
      class InventorySourceAccessorsAdvertiserAccessors
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :advertiser_ids, as: 'advertiserIds'
        end
      end
      
      class InventorySourceAccessorsPartnerAccessor
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :partner_id, :numeric_string => true, as: 'partnerId'
        end
      end
      
      class InventorySourceAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :inventory_source_id, :numeric_string => true, as: 'inventorySourceId'
        end
      end
      
      class InventorySourceDisplayCreativeConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :creative_size, as: 'creativeSize', class: Google::Apis::DisplayvideoV5::Dimensions, decorator: Google::Apis::DisplayvideoV5::Dimensions::Representation
      
        end
      end
      
      class InventorySourceFilter
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :inventory_source_ids, as: 'inventorySourceIds'
        end
      end
      
      class InventorySourceGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :inventory_source_group_id, :numeric_string => true, as: 'inventorySourceGroupId'
          property :name, as: 'name'
        end
      end
      
      class InventorySourceGroupAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :inventory_source_group_id, :numeric_string => true, as: 'inventorySourceGroupId'
        end
      end
      
      class InventorySourceStatus
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :config_status, as: 'configStatus'
          property :entity_pause_reason, as: 'entityPauseReason'
          property :entity_status, as: 'entityStatus'
          property :seller_pause_reason, as: 'sellerPauseReason'
          property :seller_status, as: 'sellerStatus'
        end
      end
      
      class InventorySourceVideoCreativeConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :duration, as: 'duration'
        end
      end
      
      class Invoice
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :budget_invoice_grouping_id, as: 'budgetInvoiceGroupingId'
          collection :budget_summaries, as: 'budgetSummaries', class: Google::Apis::DisplayvideoV5::BudgetSummary, decorator: Google::Apis::DisplayvideoV5::BudgetSummary::Representation
      
          property :corrected_invoice_id, as: 'correctedInvoiceId'
          property :currency_code, as: 'currencyCode'
          property :display_name, as: 'displayName'
          property :due_date, as: 'dueDate', class: Google::Apis::DisplayvideoV5::Date, decorator: Google::Apis::DisplayvideoV5::Date::Representation
      
          property :invoice_id, as: 'invoiceId'
          property :invoice_type, as: 'invoiceType'
          property :issue_date, as: 'issueDate', class: Google::Apis::DisplayvideoV5::Date, decorator: Google::Apis::DisplayvideoV5::Date::Representation
      
          property :name, as: 'name'
          property :non_budget_micros, :numeric_string => true, as: 'nonBudgetMicros'
          property :payments_account_id, as: 'paymentsAccountId'
          property :payments_profile_id, as: 'paymentsProfileId'
          property :pdf_url, as: 'pdfUrl'
          property :purchase_order_number, as: 'purchaseOrderNumber'
          collection :replaced_invoice_ids, as: 'replacedInvoiceIds'
          property :service_date_range, as: 'serviceDateRange', class: Google::Apis::DisplayvideoV5::DateRange, decorator: Google::Apis::DisplayvideoV5::DateRange::Representation
      
          property :subtotal_amount_micros, :numeric_string => true, as: 'subtotalAmountMicros'
          property :total_amount_micros, :numeric_string => true, as: 'totalAmountMicros'
          property :total_tax_amount_micros, :numeric_string => true, as: 'totalTaxAmountMicros'
        end
      end
      
      class KeywordAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :exempted_policy_names, as: 'exemptedPolicyNames'
          property :keyword, as: 'keyword'
          property :negative, as: 'negative'
        end
      end
      
      class Kpi
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :kpi_algorithm_id, :numeric_string => true, as: 'kpiAlgorithmId'
          property :kpi_amount_micros, :numeric_string => true, as: 'kpiAmountMicros'
          property :kpi_percentage_micros, :numeric_string => true, as: 'kpiPercentageMicros'
          property :kpi_string, as: 'kpiString'
          property :kpi_type, as: 'kpiType'
        end
      end
      
      class LanguageAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class LanguageTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class LineItem
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :bid_strategy, as: 'bidStrategy', class: Google::Apis::DisplayvideoV5::BiddingStrategy, decorator: Google::Apis::DisplayvideoV5::BiddingStrategy::Representation
      
          property :budget, as: 'budget', class: Google::Apis::DisplayvideoV5::LineItemBudget, decorator: Google::Apis::DisplayvideoV5::LineItemBudget::Representation
      
          property :campaign_id, :numeric_string => true, as: 'campaignId'
          property :contains_eu_political_ads, as: 'containsEuPoliticalAds'
          property :conversion_counting, as: 'conversionCounting', class: Google::Apis::DisplayvideoV5::ConversionCountingConfig, decorator: Google::Apis::DisplayvideoV5::ConversionCountingConfig::Representation
      
          collection :creative_ids, as: 'creativeIds'
          property :demand_gen_settings, as: 'demandGenSettings', class: Google::Apis::DisplayvideoV5::DemandGenSettings, decorator: Google::Apis::DisplayvideoV5::DemandGenSettings::Representation
      
          property :display_name, as: 'displayName'
          property :entity_status, as: 'entityStatus'
          property :exclude_new_exchanges, as: 'excludeNewExchanges'
          property :flight, as: 'flight', class: Google::Apis::DisplayvideoV5::LineItemFlight, decorator: Google::Apis::DisplayvideoV5::LineItemFlight::Representation
      
          property :frequency_cap, as: 'frequencyCap', class: Google::Apis::DisplayvideoV5::FrequencyCap, decorator: Google::Apis::DisplayvideoV5::FrequencyCap::Representation
      
          property :insertion_order_id, :numeric_string => true, as: 'insertionOrderId'
          property :integration_details, as: 'integrationDetails', class: Google::Apis::DisplayvideoV5::IntegrationDetails, decorator: Google::Apis::DisplayvideoV5::IntegrationDetails::Representation
      
          property :line_item_id, :numeric_string => true, as: 'lineItemId'
          property :line_item_type, as: 'lineItemType'
          property :mobile_app, as: 'mobileApp', class: Google::Apis::DisplayvideoV5::MobileApp, decorator: Google::Apis::DisplayvideoV5::MobileApp::Representation
      
          property :name, as: 'name'
          property :optimize_fixed_bidding, as: 'optimizeFixedBidding'
          property :pacing, as: 'pacing', class: Google::Apis::DisplayvideoV5::Pacing, decorator: Google::Apis::DisplayvideoV5::Pacing::Representation
      
          collection :partner_costs, as: 'partnerCosts', class: Google::Apis::DisplayvideoV5::PartnerCost, decorator: Google::Apis::DisplayvideoV5::PartnerCost::Representation
      
          property :partner_revenue_model, as: 'partnerRevenueModel', class: Google::Apis::DisplayvideoV5::PartnerRevenueModel, decorator: Google::Apis::DisplayvideoV5::PartnerRevenueModel::Representation
      
          property :reservation_type, as: 'reservationType'
          property :targeting_expansion, as: 'targetingExpansion', class: Google::Apis::DisplayvideoV5::TargetingExpansionConfig, decorator: Google::Apis::DisplayvideoV5::TargetingExpansionConfig::Representation
      
          property :update_time, as: 'updateTime'
          collection :warning_messages, as: 'warningMessages'
          property :youtube_and_partners_settings, as: 'youtubeAndPartnersSettings', class: Google::Apis::DisplayvideoV5::YoutubeAndPartnersSettings, decorator: Google::Apis::DisplayvideoV5::YoutubeAndPartnersSettings::Representation
      
        end
      end
      
      class LineItemAssignedTargetingOption
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :assigned_targeting_option, as: 'assignedTargetingOption', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
          property :line_item_id, :numeric_string => true, as: 'lineItemId'
        end
      end
      
      class LineItemBudget
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :budget_allocation_type, as: 'budgetAllocationType'
          property :budget_unit, as: 'budgetUnit'
          property :max_amount, :numeric_string => true, as: 'maxAmount'
        end
      end
      
      class LineItemFlight
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :date_range, as: 'dateRange', class: Google::Apis::DisplayvideoV5::DateRange, decorator: Google::Apis::DisplayvideoV5::DateRange::Representation
      
          property :flight_date_type, as: 'flightDateType'
        end
      end
      
      class ListAdAssetsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_assets, as: 'adAssets', class: Google::Apis::DisplayvideoV5::AdAsset, decorator: Google::Apis::DisplayvideoV5::AdAsset::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListAdGroupAdsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_group_ads, as: 'adGroupAds', class: Google::Apis::DisplayvideoV5::AdGroupAd, decorator: Google::Apis::DisplayvideoV5::AdGroupAd::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListAdGroupAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_targeting_options, as: 'assignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListAdGroupsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ad_groups, as: 'adGroups', class: Google::Apis::DisplayvideoV5::AdGroup, decorator: Google::Apis::DisplayvideoV5::AdGroup::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListAdvertiserAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_targeting_options, as: 'assignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListAdvertisersResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :advertisers, as: 'advertisers', class: Google::Apis::DisplayvideoV5::Advertiser, decorator: Google::Apis::DisplayvideoV5::Advertiser::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListAssignedInventorySourcesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_inventory_sources, as: 'assignedInventorySources', class: Google::Apis::DisplayvideoV5::AssignedInventorySource, decorator: Google::Apis::DisplayvideoV5::AssignedInventorySource::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListAssignedLocationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_locations, as: 'assignedLocations', class: Google::Apis::DisplayvideoV5::AssignedLocation, decorator: Google::Apis::DisplayvideoV5::AssignedLocation::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListCampaignsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :campaigns, as: 'campaigns', class: Google::Apis::DisplayvideoV5::Campaign, decorator: Google::Apis::DisplayvideoV5::Campaign::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListChannelsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :channels, as: 'channels', class: Google::Apis::DisplayvideoV5::Channel, decorator: Google::Apis::DisplayvideoV5::Channel::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListCombinedAudiencesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :combined_audiences, as: 'combinedAudiences', class: Google::Apis::DisplayvideoV5::CombinedAudience, decorator: Google::Apis::DisplayvideoV5::CombinedAudience::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListCreativesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :creatives, as: 'creatives', class: Google::Apis::DisplayvideoV5::Creative, decorator: Google::Apis::DisplayvideoV5::Creative::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListCustomBiddingAlgorithmRulesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :custom_bidding_rules, as: 'customBiddingRules', class: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithmRules, decorator: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithmRules::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListCustomBiddingAlgorithmsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :custom_bidding_algorithms, as: 'customBiddingAlgorithms', class: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithm, decorator: Google::Apis::DisplayvideoV5::CustomBiddingAlgorithm::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListCustomBiddingScriptsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :custom_bidding_scripts, as: 'customBiddingScripts', class: Google::Apis::DisplayvideoV5::CustomBiddingScript, decorator: Google::Apis::DisplayvideoV5::CustomBiddingScript::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListCustomListsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :custom_lists, as: 'customLists', class: Google::Apis::DisplayvideoV5::CustomList, decorator: Google::Apis::DisplayvideoV5::CustomList::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListFirstPartyAndPartnerAudiencesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :first_party_and_partner_audiences, as: 'firstPartyAndPartnerAudiences', class: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudience, decorator: Google::Apis::DisplayvideoV5::FirstPartyAndPartnerAudience::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListFloodlightActivitiesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :floodlight_activities, as: 'floodlightActivities', class: Google::Apis::DisplayvideoV5::FloodlightActivity, decorator: Google::Apis::DisplayvideoV5::FloodlightActivity::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListGoogleAudiencesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :google_audiences, as: 'googleAudiences', class: Google::Apis::DisplayvideoV5::GoogleAudience, decorator: Google::Apis::DisplayvideoV5::GoogleAudience::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListGuaranteedOrdersResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :guaranteed_orders, as: 'guaranteedOrders', class: Google::Apis::DisplayvideoV5::GuaranteedOrder, decorator: Google::Apis::DisplayvideoV5::GuaranteedOrder::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListInsertionOrdersResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :insertion_orders, as: 'insertionOrders', class: Google::Apis::DisplayvideoV5::InsertionOrder, decorator: Google::Apis::DisplayvideoV5::InsertionOrder::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListInventorySourceDealsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :inventory_source_deals, as: 'inventorySourceDeals', class: Google::Apis::DisplayvideoV5::InventorySource, decorator: Google::Apis::DisplayvideoV5::InventorySource::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListInventorySourceGroupsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :inventory_source_groups, as: 'inventorySourceGroups', class: Google::Apis::DisplayvideoV5::InventorySourceGroup, decorator: Google::Apis::DisplayvideoV5::InventorySourceGroup::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListInvoicesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :invoices, as: 'invoices', class: Google::Apis::DisplayvideoV5::Invoice, decorator: Google::Apis::DisplayvideoV5::Invoice::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListLineItemAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_targeting_options, as: 'assignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListLineItemsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :line_items, as: 'lineItems', class: Google::Apis::DisplayvideoV5::LineItem, decorator: Google::Apis::DisplayvideoV5::LineItem::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListLocationListsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :location_lists, as: 'locationLists', class: Google::Apis::DisplayvideoV5::LocationList, decorator: Google::Apis::DisplayvideoV5::LocationList::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListLookalikeAudiencesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :lookalike_audiences, as: 'lookalikeAudiences', class: Google::Apis::DisplayvideoV5::LookalikeAudience, decorator: Google::Apis::DisplayvideoV5::LookalikeAudience::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListNegativeKeywordListsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :negative_keyword_lists, as: 'negativeKeywordLists', class: Google::Apis::DisplayvideoV5::NegativeKeywordList, decorator: Google::Apis::DisplayvideoV5::NegativeKeywordList::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListNegativeKeywordsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :negative_keywords, as: 'negativeKeywords', class: Google::Apis::DisplayvideoV5::NegativeKeyword, decorator: Google::Apis::DisplayvideoV5::NegativeKeyword::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListPartnerAssignedTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_targeting_options, as: 'assignedTargetingOptions', class: Google::Apis::DisplayvideoV5::AssignedTargetingOption, decorator: Google::Apis::DisplayvideoV5::AssignedTargetingOption::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListPartnersResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :partners, as: 'partners', class: Google::Apis::DisplayvideoV5::Partner, decorator: Google::Apis::DisplayvideoV5::Partner::Representation
      
        end
      end
      
      class ListSitesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :sites, as: 'sites', class: Google::Apis::DisplayvideoV5::Site, decorator: Google::Apis::DisplayvideoV5::Site::Representation
      
        end
      end
      
      class ListTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :targeting_options, as: 'targetingOptions', class: Google::Apis::DisplayvideoV5::TargetingOption, decorator: Google::Apis::DisplayvideoV5::TargetingOption::Representation
      
        end
      end
      
      class ListUsersResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :users, as: 'users', class: Google::Apis::DisplayvideoV5::User, decorator: Google::Apis::DisplayvideoV5::User::Representation
      
        end
      end
      
      class ListYoutubeAssetAssociationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :youtube_asset_associations, as: 'youtubeAssetAssociations', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociation, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociation::Representation
      
        end
      end
      
      class LocationList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :display_name, as: 'displayName'
          property :location_list_id, :numeric_string => true, as: 'locationListId'
          property :location_type, as: 'locationType'
          property :name, as: 'name'
        end
      end
      
      class LookalikeAudience
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          collection :geography_codes, as: 'geographyCodes'
          property :lookalike_audience_id, :numeric_string => true, as: 'lookalikeAudienceId'
          property :name, as: 'name'
          property :reach_level, as: 'reachLevel'
          collection :seed_audience_list_ids, as: 'seedAudienceListIds'
        end
      end
      
      class LookalikeAudienceAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lookalike_audience_id, :numeric_string => true, as: 'lookalikeAudienceId'
          property :negative, as: 'negative'
        end
      end
      
      class LookalikeAudienceGroup
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :settings, as: 'settings', class: Google::Apis::DisplayvideoV5::LookalikeAudienceTargetingSetting, decorator: Google::Apis::DisplayvideoV5::LookalikeAudienceTargetingSetting::Representation
      
        end
      end
      
      class LookalikeAudienceTargetingSetting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lookalike_audience_id, :numeric_string => true, as: 'lookalikeAudienceId'
        end
      end
      
      class LookbackWindow
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :click_days, as: 'clickDays'
          property :impression_days, as: 'impressionDays'
        end
      end
      
      class LookupInvoiceCurrencyResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :currency_code, as: 'currencyCode'
        end
      end
      
      class MastheadAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :autoplay_video_duration, as: 'autoplayVideoDuration'
          property :autoplay_video_start_millisecond, :numeric_string => true, as: 'autoplayVideoStartMillisecond'
          property :call_to_action_button_label, as: 'callToActionButtonLabel'
          property :call_to_action_final_url, as: 'callToActionFinalUrl'
          property :call_to_action_tracking_url, as: 'callToActionTrackingUrl'
          collection :companion_youtube_videos, as: 'companionYoutubeVideos', class: Google::Apis::DisplayvideoV5::YoutubeVideoDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoDetails::Representation
      
          property :description, as: 'description'
          property :headline, as: 'headline'
          property :show_channel_art, as: 'showChannelArt'
          property :video, as: 'video', class: Google::Apis::DisplayvideoV5::YoutubeVideoDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoDetails::Representation
      
          property :video_aspect_ratio, as: 'videoAspectRatio'
        end
      end
      
      class MaximizeSpendBidStrategy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :custom_bidding_algorithm_id, :numeric_string => true, as: 'customBiddingAlgorithmId'
          property :max_average_cpm_bid_amount_micros, :numeric_string => true, as: 'maxAverageCpmBidAmountMicros'
          property :performance_goal_type, as: 'performanceGoalType'
          property :raise_bid_for_deals, as: 'raiseBidForDeals'
        end
      end
      
      class MeasurementConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dv360_to_cm_cost_reporting_enabled, as: 'dv360ToCmCostReportingEnabled'
          property :dv360_to_cm_data_sharing_enabled, as: 'dv360ToCmDataSharingEnabled'
        end
      end
      
      class MobileApp
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :app_id, as: 'appId'
          property :display_name, as: 'displayName'
          property :platform, as: 'platform'
          property :publisher, as: 'publisher'
        end
      end
      
      class Money
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :currency_code, as: 'currencyCode'
          property :nanos, as: 'nanos'
          property :units, :numeric_string => true, as: 'units'
        end
      end
      
      class NativeContentPositionAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_position, as: 'contentPosition'
        end
      end
      
      class NativeContentPositionTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_position, as: 'contentPosition'
        end
      end
      
      class NegativeKeyword
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :keyword_value, as: 'keywordValue'
          property :name, as: 'name'
        end
      end
      
      class NegativeKeywordList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :display_name, as: 'displayName'
          property :name, as: 'name'
          property :negative_keyword_list_id, :numeric_string => true, as: 'negativeKeywordListId'
          property :targeted_line_item_count, :numeric_string => true, as: 'targetedLineItemCount'
        end
      end
      
      class NegativeKeywordListAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :negative_keyword_list_id, :numeric_string => true, as: 'negativeKeywordListId'
        end
      end
      
      class NonSkippableAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :common_in_stream_attribute, as: 'commonInStreamAttribute', class: Google::Apis::DisplayvideoV5::CommonInStreamAttribute, decorator: Google::Apis::DisplayvideoV5::CommonInStreamAttribute::Representation
      
          hash :custom_parameters, as: 'customParameters'
        end
      end
      
      class ObaIcon
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :click_tracking_url, as: 'clickTrackingUrl'
          property :dimensions, as: 'dimensions', class: Google::Apis::DisplayvideoV5::Dimensions, decorator: Google::Apis::DisplayvideoV5::Dimensions::Representation
      
          property :landing_page_url, as: 'landingPageUrl'
          property :position, as: 'position'
          property :program, as: 'program'
          property :resource_mime_type, as: 'resourceMimeType'
          property :resource_url, as: 'resourceUrl'
          property :view_tracking_url, as: 'viewTrackingUrl'
        end
      end
      
      class OmidAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :omid, as: 'omid'
        end
      end
      
      class OmidTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :omid, as: 'omid'
        end
      end
      
      class OnScreenPositionAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_type, as: 'adType'
          property :on_screen_position, as: 'onScreenPosition'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class OnScreenPositionTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :on_screen_position, as: 'onScreenPosition'
        end
      end
      
      class OnTargetAudienceMetrics
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :census_audience_size, :numeric_string => true, as: 'censusAudienceSize'
          property :youtube_audience_size, :numeric_string => true, as: 'youtubeAudienceSize'
        end
      end
      
      class OperatingSystemAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :negative, as: 'negative'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class OperatingSystemTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class Operation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :done, as: 'done'
          property :error, as: 'error', class: Google::Apis::DisplayvideoV5::Status, decorator: Google::Apis::DisplayvideoV5::Status::Representation
      
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
          hash :response, as: 'response'
        end
      end
      
      class Pacing
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :daily_max_impressions, :numeric_string => true, as: 'dailyMaxImpressions'
          property :daily_max_micros, :numeric_string => true, as: 'dailyMaxMicros'
          property :pacing_period, as: 'pacingPeriod'
          property :pacing_type, as: 'pacingType'
        end
      end
      
      class ParentEntityFilter
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :file_type, as: 'fileType'
          collection :filter_ids, as: 'filterIds'
          property :filter_type, as: 'filterType'
        end
      end
      
      class ParentalStatusAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :parental_status, as: 'parentalStatus'
        end
      end
      
      class ParentalStatusTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :parental_status, as: 'parentalStatus'
        end
      end
      
      class Partner
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_server_config, as: 'adServerConfig', class: Google::Apis::DisplayvideoV5::PartnerAdServerConfig, decorator: Google::Apis::DisplayvideoV5::PartnerAdServerConfig::Representation
      
          property :billing_config, as: 'billingConfig', class: Google::Apis::DisplayvideoV5::PartnerBillingConfig, decorator: Google::Apis::DisplayvideoV5::PartnerBillingConfig::Representation
      
          property :data_access_config, as: 'dataAccessConfig', class: Google::Apis::DisplayvideoV5::PartnerDataAccessConfig, decorator: Google::Apis::DisplayvideoV5::PartnerDataAccessConfig::Representation
      
          property :display_name, as: 'displayName'
          property :entity_status, as: 'entityStatus'
          property :exchange_config, as: 'exchangeConfig', class: Google::Apis::DisplayvideoV5::ExchangeConfig, decorator: Google::Apis::DisplayvideoV5::ExchangeConfig::Representation
      
          property :general_config, as: 'generalConfig', class: Google::Apis::DisplayvideoV5::PartnerGeneralConfig, decorator: Google::Apis::DisplayvideoV5::PartnerGeneralConfig::Representation
      
          property :name, as: 'name'
          property :partner_id, :numeric_string => true, as: 'partnerId'
          property :update_time, as: 'updateTime'
        end
      end
      
      class PartnerAdServerConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :measurement_config, as: 'measurementConfig', class: Google::Apis::DisplayvideoV5::MeasurementConfig, decorator: Google::Apis::DisplayvideoV5::MeasurementConfig::Representation
      
        end
      end
      
      class PartnerBillingConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :billing_profile_id, :numeric_string => true, as: 'billingProfileId'
        end
      end
      
      class PartnerCost
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cost_type, as: 'costType'
          property :fee_amount, :numeric_string => true, as: 'feeAmount'
          property :fee_percentage_millis, :numeric_string => true, as: 'feePercentageMillis'
          property :fee_type, as: 'feeType'
          property :invoice_type, as: 'invoiceType'
        end
      end
      
      class PartnerDataAccessConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :sdf_config, as: 'sdfConfig', class: Google::Apis::DisplayvideoV5::SdfConfig, decorator: Google::Apis::DisplayvideoV5::SdfConfig::Representation
      
        end
      end
      
      class PartnerGeneralConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :currency_code, as: 'currencyCode'
          property :time_zone, as: 'timeZone'
        end
      end
      
      class PartnerRevenueModel
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :markup_amount, :numeric_string => true, as: 'markupAmount'
          property :markup_type, as: 'markupType'
        end
      end
      
      class Peer39
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :adult_explicit_sexual_content, as: 'adultExplicitSexualContent'
          property :arms_ammunition_content, as: 'armsAmmunitionContent'
          property :crime_harmful_acts_individuals_society_human_rights_violations_content, as: 'crimeHarmfulActsIndividualsSocietyHumanRightsViolationsContent'
          property :death_injury_military_conflict_content, as: 'deathInjuryMilitaryConflictContent'
          property :debated_sensitive_social_issue_content, as: 'debatedSensitiveSocialIssueContent'
          property :display_iab_viewability, as: 'displayIabViewability'
          collection :excluded_fraud_ivt_mfa_categories, as: 'excludedFraudIvtMfaCategories'
          property :hate_speech_acts_aggression_content, as: 'hateSpeechActsAggressionContent'
          property :illegal_drugs_tobacco_ecigarettes_vaping_alcohol_content, as: 'illegalDrugsTobaccoEcigarettesVapingAlcoholContent'
          property :misinformation_content, as: 'misinformationContent'
          property :obscenity_profanity_content, as: 'obscenityProfanityContent'
          property :online_piracy_content, as: 'onlinePiracyContent'
          property :spam_harmful_content, as: 'spamHarmfulContent'
          property :terrorism_content, as: 'terrorismContent'
          property :video_iab_viewability, as: 'videoIabViewability'
        end
      end
      
      class PerformanceGoal
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :performance_goal_amount_micros, :numeric_string => true, as: 'performanceGoalAmountMicros'
          property :performance_goal_percentage_micros, :numeric_string => true, as: 'performanceGoalPercentageMicros'
          property :performance_goal_string, as: 'performanceGoalString'
          property :performance_goal_type, as: 'performanceGoalType'
        end
      end
      
      class PerformanceGoalBidStrategy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :custom_bidding_algorithm_id, :numeric_string => true, as: 'customBiddingAlgorithmId'
          property :max_average_cpm_bid_amount_micros, :numeric_string => true, as: 'maxAverageCpmBidAmountMicros'
          property :performance_goal_amount_micros, :numeric_string => true, as: 'performanceGoalAmountMicros'
          property :performance_goal_type, as: 'performanceGoalType'
        end
      end
      
      class PlannableLocation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :geo_region_type, as: 'geoRegionType'
          property :name, as: 'name'
          property :parent_plannable_location_id, :numeric_string => true, as: 'parentPlannableLocationId'
          property :plannable_location_id, :numeric_string => true, as: 'plannableLocationId'
          property :region_code, as: 'regionCode'
        end
      end
      
      class PlannableProductCoreAttributes
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :buying_method, as: 'buyingMethod'
          property :cost_model, as: 'costModel'
          property :product_category, as: 'productCategory'
        end
      end
      
      class PlannableTargeting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :age_ranges, as: 'ageRanges'
          property :default_youtube_select_lineup, as: 'defaultYoutubeSelectLineup', class: Google::Apis::DisplayvideoV5::YouTubeSelectLineUp, decorator: Google::Apis::DisplayvideoV5::YouTubeSelectLineUp::Representation
      
          collection :devices, as: 'devices'
          collection :genders, as: 'genders'
          collection :networks, as: 'networks'
          property :surface_targeting_combinations, as: 'surfaceTargetingCombinations', class: Google::Apis::DisplayvideoV5::SurfaceTargetingCombinations, decorator: Google::Apis::DisplayvideoV5::SurfaceTargetingCombinations::Representation
      
          collection :youtube_select_lineups, as: 'youtubeSelectLineups', class: Google::Apis::DisplayvideoV5::YouTubeSelectLineUp, decorator: Google::Apis::DisplayvideoV5::YouTubeSelectLineUp::Representation
      
        end
      end
      
      class PlannableUserInterest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :user_interest, as: 'userInterest', class: Google::Apis::DisplayvideoV5::UserInterest, decorator: Google::Apis::DisplayvideoV5::UserInterest::Representation
      
          property :user_interest_display_name, as: 'userInterestDisplayName'
          property :user_interest_path, as: 'userInterestPath'
          property :user_interest_type, as: 'userInterestType'
        end
      end
      
      class PlannableUserList
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :name, as: 'name'
          property :plannable_status, as: 'plannableStatus'
          property :user_list_type, as: 'userListType'
        end
      end
      
      class PlannedProduct
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advanced_product_targeting, as: 'advancedProductTargeting', class: Google::Apis::DisplayvideoV5::AdvancedProductTargeting, decorator: Google::Apis::DisplayvideoV5::AdvancedProductTargeting::Representation
      
          property :budget_micros, :numeric_string => true, as: 'budgetMicros'
          property :plannable_product_code, as: 'plannableProductCode'
        end
      end
      
      class PlannedProductForecast
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :on_target_coview_impressions, :numeric_string => true, as: 'onTargetCoviewImpressions'
          property :on_target_coview_reach, :numeric_string => true, as: 'onTargetCoviewReach'
          property :on_target_impressions, :numeric_string => true, as: 'onTargetImpressions'
          property :on_target_reach, :numeric_string => true, as: 'onTargetReach'
          property :total_coview_impressions, :numeric_string => true, as: 'totalCoviewImpressions'
          property :total_coview_reach, :numeric_string => true, as: 'totalCoviewReach'
          property :total_impressions, :numeric_string => true, as: 'totalImpressions'
          property :total_reach, :numeric_string => true, as: 'totalReach'
          property :trueview_views, :numeric_string => true, as: 'trueviewViews'
          property :viewable_impressions, :numeric_string => true, as: 'viewableImpressions'
        end
      end
      
      class PlannedProductReachForecast
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cost_micros, :numeric_string => true, as: 'costMicros'
          property :plannable_product_code, as: 'plannableProductCode'
          property :planned_product_forecast, as: 'plannedProductForecast', class: Google::Apis::DisplayvideoV5::PlannedProductForecast, decorator: Google::Apis::DisplayvideoV5::PlannedProductForecast::Representation
      
        end
      end
      
      class PoiAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :latitude, as: 'latitude'
          property :longitude, as: 'longitude'
          property :proximity_radius_amount, as: 'proximityRadiusAmount'
          property :proximity_radius_unit, as: 'proximityRadiusUnit'
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class PoiSearchTerms
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :poi_query, as: 'poiQuery'
        end
      end
      
      class PoiTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :latitude, as: 'latitude'
          property :longitude, as: 'longitude'
        end
      end
      
      class PrismaConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :prisma_cpe_code, as: 'prismaCpeCode', class: Google::Apis::DisplayvideoV5::PrismaCpeCode, decorator: Google::Apis::DisplayvideoV5::PrismaCpeCode::Representation
      
          property :prisma_type, as: 'prismaType'
          property :supplier, as: 'supplier'
        end
      end
      
      class PrismaCpeCode
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :prisma_client_code, as: 'prismaClientCode'
          property :prisma_estimate_code, as: 'prismaEstimateCode'
          property :prisma_product_code, as: 'prismaProductCode'
        end
      end
      
      class ProductFeedData
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_feed_disabled, as: 'isFeedDisabled'
          collection :product_match_dimensions, as: 'productMatchDimensions', class: Google::Apis::DisplayvideoV5::ProductMatchDimension, decorator: Google::Apis::DisplayvideoV5::ProductMatchDimension::Representation
      
          property :product_match_type, as: 'productMatchType'
        end
      end
      
      class ProductMatchDimension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :custom_label, as: 'customLabel', class: Google::Apis::DisplayvideoV5::CustomLabel, decorator: Google::Apis::DisplayvideoV5::CustomLabel::Representation
      
          property :product_offer_id, as: 'productOfferId'
        end
      end
      
      class ProductMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :plannable_product_code, as: 'plannableProductCode'
          property :plannable_product_core_attributes, as: 'plannableProductCoreAttributes', class: Google::Apis::DisplayvideoV5::PlannableProductCoreAttributes, decorator: Google::Apis::DisplayvideoV5::PlannableProductCoreAttributes::Representation
      
          property :plannable_product_description, as: 'plannableProductDescription'
          property :plannable_targeting, as: 'plannableTargeting', class: Google::Apis::DisplayvideoV5::PlannableTargeting, decorator: Google::Apis::DisplayvideoV5::PlannableTargeting::Representation
      
        end
      end
      
      class ProximityLocationListAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :proximity_location_list_id, :numeric_string => true, as: 'proximityLocationListId'
          property :proximity_radius, as: 'proximityRadius'
          property :proximity_radius_unit, as: 'proximityRadiusUnit'
        end
      end
      
      class RateDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :inventory_source_rate_type, as: 'inventorySourceRateType'
          property :minimum_spend, as: 'minimumSpend', class: Google::Apis::DisplayvideoV5::Money, decorator: Google::Apis::DisplayvideoV5::Money::Representation
      
          property :rate, as: 'rate', class: Google::Apis::DisplayvideoV5::Money, decorator: Google::Apis::DisplayvideoV5::Money::Representation
      
          property :units_purchased, :numeric_string => true, as: 'unitsPurchased'
        end
      end
      
      class ReachCurve
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :reach_forecasts, as: 'reachForecasts', class: Google::Apis::DisplayvideoV5::ReachForecast, decorator: Google::Apis::DisplayvideoV5::ReachForecast::Representation
      
        end
      end
      
      class ReachForecast
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cost_micros, :numeric_string => true, as: 'costMicros'
          property :forecast, as: 'forecast', class: Google::Apis::DisplayvideoV5::PlannedProductForecast, decorator: Google::Apis::DisplayvideoV5::PlannedProductForecast::Representation
      
          collection :planned_product_reach_forecasts, as: 'plannedProductReachForecasts', class: Google::Apis::DisplayvideoV5::PlannedProductReachForecast, decorator: Google::Apis::DisplayvideoV5::PlannedProductReachForecast::Representation
      
        end
      end
      
      class RegionalLocationListAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :negative, as: 'negative'
          property :regional_location_list_id, :numeric_string => true, as: 'regionalLocationListId'
        end
      end
      
      class RelatedVideo
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :video_asset_id, :numeric_string => true, as: 'videoAssetId'
          property :video_id, as: 'videoId'
        end
      end
      
      class RemarketingConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :remarketing_enabled, as: 'remarketingEnabled'
        end
      end
      
      class ReplaceNegativeKeywordsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :new_negative_keywords, as: 'newNegativeKeywords', class: Google::Apis::DisplayvideoV5::NegativeKeyword, decorator: Google::Apis::DisplayvideoV5::NegativeKeyword::Representation
      
        end
      end
      
      class ReplaceNegativeKeywordsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :negative_keywords, as: 'negativeKeywords', class: Google::Apis::DisplayvideoV5::NegativeKeyword, decorator: Google::Apis::DisplayvideoV5::NegativeKeyword::Representation
      
        end
      end
      
      class ReplaceSitesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          collection :new_sites, as: 'newSites', class: Google::Apis::DisplayvideoV5::Site, decorator: Google::Apis::DisplayvideoV5::Site::Representation
      
          property :partner_id, :numeric_string => true, as: 'partnerId'
        end
      end
      
      class ReplaceSitesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :sites, as: 'sites', class: Google::Apis::DisplayvideoV5::Site, decorator: Google::Apis::DisplayvideoV5::Site::Representation
      
        end
      end
      
      class RetrievePlannableLocationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :plannable_locations, as: 'plannableLocations', class: Google::Apis::DisplayvideoV5::PlannableLocation, decorator: Google::Apis::DisplayvideoV5::PlannableLocation::Representation
      
        end
      end
      
      class RetrievePlannableProductsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :product_metadata, as: 'productMetadata', class: Google::Apis::DisplayvideoV5::ProductMetadata, decorator: Google::Apis::DisplayvideoV5::ProductMetadata::Representation
      
        end
      end
      
      class RetrievePlannableUserInterestsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :plannable_user_interests, as: 'plannableUserInterests', class: Google::Apis::DisplayvideoV5::PlannableUserInterest, decorator: Google::Apis::DisplayvideoV5::PlannableUserInterest::Representation
      
        end
      end
      
      class RetrievePlannableUserListsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :plannable_user_lists, as: 'plannableUserLists', class: Google::Apis::DisplayvideoV5::PlannableUserList, decorator: Google::Apis::DisplayvideoV5::PlannableUserList::Representation
      
        end
      end
      
      class ReviewStatusInfo
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :approval_status, as: 'approvalStatus'
          property :content_and_policy_review_status, as: 'contentAndPolicyReviewStatus'
          property :creative_and_landing_page_review_status, as: 'creativeAndLandingPageReviewStatus'
          collection :exchange_review_statuses, as: 'exchangeReviewStatuses', class: Google::Apis::DisplayvideoV5::ExchangeReviewStatus, decorator: Google::Apis::DisplayvideoV5::ExchangeReviewStatus::Representation
      
        end
      end
      
      class ScriptError
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :column, :numeric_string => true, as: 'column'
          property :error_code, as: 'errorCode'
          property :error_message, as: 'errorMessage'
          property :line, :numeric_string => true, as: 'line'
        end
      end
      
      class SdfConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :admin_email, as: 'adminEmail'
          property :version, as: 'version'
        end
      end
      
      class SdfDownloadTask
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :resource_name, as: 'resourceName'
        end
      end
      
      class SdfDownloadTaskMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :end_time, as: 'endTime'
          property :version, as: 'version'
        end
      end
      
      class SearchTargetingOptionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :advertiser_id, :numeric_string => true, as: 'advertiserId'
          property :business_chain_search_terms, as: 'businessChainSearchTerms', class: Google::Apis::DisplayvideoV5::BusinessChainSearchTerms, decorator: Google::Apis::DisplayvideoV5::BusinessChainSearchTerms::Representation
      
          property :geo_region_search_terms, as: 'geoRegionSearchTerms', class: Google::Apis::DisplayvideoV5::GeoRegionSearchTerms, decorator: Google::Apis::DisplayvideoV5::GeoRegionSearchTerms::Representation
      
          property :page_size, as: 'pageSize'
          property :page_token, as: 'pageToken'
          property :poi_search_terms, as: 'poiSearchTerms', class: Google::Apis::DisplayvideoV5::PoiSearchTerms, decorator: Google::Apis::DisplayvideoV5::PoiSearchTerms::Representation
      
        end
      end
      
      class SearchTargetingOptionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :targeting_options, as: 'targetingOptions', class: Google::Apis::DisplayvideoV5::TargetingOption, decorator: Google::Apis::DisplayvideoV5::TargetingOption::Representation
      
        end
      end
      
      class SelectedInventories
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :allow_discover, as: 'allowDiscover'
          property :allow_gmail, as: 'allowGmail'
          property :allow_google_display_network, as: 'allowGoogleDisplayNetwork'
          property :allow_youtube_feed, as: 'allowYoutubeFeed'
          property :allow_youtube_shorts, as: 'allowYoutubeShorts'
          property :allow_youtube_stream, as: 'allowYoutubeStream'
        end
      end
      
      class SensitiveCategoryAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :excluded_sensitive_category, as: 'excludedSensitiveCategory'
        end
      end
      
      class SensitiveCategoryTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :sensitive_category, as: 'sensitiveCategory'
        end
      end
      
      class SessionPositionAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :session_position, as: 'sessionPosition'
        end
      end
      
      class Site
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
          property :url_or_app_id, as: 'urlOrAppId'
        end
      end
      
      class Status
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :code, as: 'code'
          collection :details, as: 'details'
          property :message, as: 'message'
        end
      end
      
      class SubExchangeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :targeting_option_id, as: 'targetingOptionId'
        end
      end
      
      class SubExchangeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
        end
      end
      
      class SurfaceTargetingCombination
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :choices, as: 'choices'
        end
      end
      
      class SurfaceTargetingCombinations
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :available_surface_types, as: 'availableSurfaceTypes'
          collection :default_surface_types, as: 'defaultSurfaceTypes'
          collection :valid_surface_combinations, as: 'validSurfaceCombinations', class: Google::Apis::DisplayvideoV5::SurfaceTargetingCombination, decorator: Google::Apis::DisplayvideoV5::SurfaceTargetingCombination::Representation
      
        end
      end
      
      class SurfaceTargetingSettings
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :surfaces, as: 'surfaces'
        end
      end
      
      class TargetFrequency
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :target_count, :numeric_string => true, as: 'targetCount'
          property :time_unit, as: 'timeUnit'
          property :time_unit_count, as: 'timeUnitCount'
        end
      end
      
      class Targeting
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :age_range, as: 'ageRange'
          collection :devices, as: 'devices'
          collection :genders, as: 'genders'
          collection :plannable_location_ids, as: 'plannableLocationIds'
        end
      end
      
      class TargetingExpansionConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :enable_optimized_targeting, as: 'enableOptimizedTargeting'
          property :exclude_demographic_expansion, as: 'excludeDemographicExpansion'
        end
      end
      
      class TargetingOption
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :age_range_details, as: 'ageRangeDetails', class: Google::Apis::DisplayvideoV5::AgeRangeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AgeRangeTargetingOptionDetails::Representation
      
          property :app_category_details, as: 'appCategoryDetails', class: Google::Apis::DisplayvideoV5::AppCategoryTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AppCategoryTargetingOptionDetails::Representation
      
          property :auction_package_details, as: 'auctionPackageDetails', class: Google::Apis::DisplayvideoV5::AuctionPackageTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AuctionPackageTargetingOptionDetails::Representation
      
          property :audio_content_type_details, as: 'audioContentTypeDetails', class: Google::Apis::DisplayvideoV5::AudioContentTypeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AudioContentTypeTargetingOptionDetails::Representation
      
          property :authorized_seller_status_details, as: 'authorizedSellerStatusDetails', class: Google::Apis::DisplayvideoV5::AuthorizedSellerStatusTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::AuthorizedSellerStatusTargetingOptionDetails::Representation
      
          property :browser_details, as: 'browserDetails', class: Google::Apis::DisplayvideoV5::BrowserTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::BrowserTargetingOptionDetails::Representation
      
          property :business_chain_details, as: 'businessChainDetails', class: Google::Apis::DisplayvideoV5::BusinessChainTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::BusinessChainTargetingOptionDetails::Representation
      
          property :carrier_and_isp_details, as: 'carrierAndIspDetails', class: Google::Apis::DisplayvideoV5::CarrierAndIspTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::CarrierAndIspTargetingOptionDetails::Representation
      
          property :category_details, as: 'categoryDetails', class: Google::Apis::DisplayvideoV5::CategoryTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::CategoryTargetingOptionDetails::Representation
      
          property :content_duration_details, as: 'contentDurationDetails', class: Google::Apis::DisplayvideoV5::ContentDurationTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentDurationTargetingOptionDetails::Representation
      
          property :content_genre_details, as: 'contentGenreDetails', class: Google::Apis::DisplayvideoV5::ContentGenreTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentGenreTargetingOptionDetails::Representation
      
          property :content_instream_position_details, as: 'contentInstreamPositionDetails', class: Google::Apis::DisplayvideoV5::ContentInstreamPositionTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentInstreamPositionTargetingOptionDetails::Representation
      
          property :content_outstream_position_details, as: 'contentOutstreamPositionDetails', class: Google::Apis::DisplayvideoV5::ContentOutstreamPositionTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentOutstreamPositionTargetingOptionDetails::Representation
      
          property :content_stream_type_details, as: 'contentStreamTypeDetails', class: Google::Apis::DisplayvideoV5::ContentStreamTypeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentStreamTypeTargetingOptionDetails::Representation
      
          property :content_theme_details, as: 'contentThemeDetails', class: Google::Apis::DisplayvideoV5::ContentThemeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ContentThemeTargetingOptionDetails::Representation
      
          property :device_make_model_details, as: 'deviceMakeModelDetails', class: Google::Apis::DisplayvideoV5::DeviceMakeModelTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::DeviceMakeModelTargetingOptionDetails::Representation
      
          property :device_type_details, as: 'deviceTypeDetails', class: Google::Apis::DisplayvideoV5::DeviceTypeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::DeviceTypeTargetingOptionDetails::Representation
      
          property :digital_content_label_details, as: 'digitalContentLabelDetails', class: Google::Apis::DisplayvideoV5::DigitalContentLabelTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::DigitalContentLabelTargetingOptionDetails::Representation
      
          property :environment_details, as: 'environmentDetails', class: Google::Apis::DisplayvideoV5::EnvironmentTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::EnvironmentTargetingOptionDetails::Representation
      
          property :exchange_details, as: 'exchangeDetails', class: Google::Apis::DisplayvideoV5::ExchangeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ExchangeTargetingOptionDetails::Representation
      
          property :gender_details, as: 'genderDetails', class: Google::Apis::DisplayvideoV5::GenderTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::GenderTargetingOptionDetails::Representation
      
          property :geo_region_details, as: 'geoRegionDetails', class: Google::Apis::DisplayvideoV5::GeoRegionTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::GeoRegionTargetingOptionDetails::Representation
      
          property :household_income_details, as: 'householdIncomeDetails', class: Google::Apis::DisplayvideoV5::HouseholdIncomeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::HouseholdIncomeTargetingOptionDetails::Representation
      
          property :language_details, as: 'languageDetails', class: Google::Apis::DisplayvideoV5::LanguageTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::LanguageTargetingOptionDetails::Representation
      
          property :name, as: 'name'
          property :native_content_position_details, as: 'nativeContentPositionDetails', class: Google::Apis::DisplayvideoV5::NativeContentPositionTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::NativeContentPositionTargetingOptionDetails::Representation
      
          property :omid_details, as: 'omidDetails', class: Google::Apis::DisplayvideoV5::OmidTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::OmidTargetingOptionDetails::Representation
      
          property :on_screen_position_details, as: 'onScreenPositionDetails', class: Google::Apis::DisplayvideoV5::OnScreenPositionTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::OnScreenPositionTargetingOptionDetails::Representation
      
          property :operating_system_details, as: 'operatingSystemDetails', class: Google::Apis::DisplayvideoV5::OperatingSystemTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::OperatingSystemTargetingOptionDetails::Representation
      
          property :parental_status_details, as: 'parentalStatusDetails', class: Google::Apis::DisplayvideoV5::ParentalStatusTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ParentalStatusTargetingOptionDetails::Representation
      
          property :poi_details, as: 'poiDetails', class: Google::Apis::DisplayvideoV5::PoiTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::PoiTargetingOptionDetails::Representation
      
          property :sensitive_category_details, as: 'sensitiveCategoryDetails', class: Google::Apis::DisplayvideoV5::SensitiveCategoryTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::SensitiveCategoryTargetingOptionDetails::Representation
      
          property :sub_exchange_details, as: 'subExchangeDetails', class: Google::Apis::DisplayvideoV5::SubExchangeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::SubExchangeTargetingOptionDetails::Representation
      
          property :targeting_option_id, as: 'targetingOptionId'
          property :targeting_type, as: 'targetingType'
          property :user_rewarded_content_details, as: 'userRewardedContentDetails', class: Google::Apis::DisplayvideoV5::UserRewardedContentTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::UserRewardedContentTargetingOptionDetails::Representation
      
          property :video_player_size_details, as: 'videoPlayerSizeDetails', class: Google::Apis::DisplayvideoV5::VideoPlayerSizeTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::VideoPlayerSizeTargetingOptionDetails::Representation
      
          property :viewability_details, as: 'viewabilityDetails', class: Google::Apis::DisplayvideoV5::ViewabilityTargetingOptionDetails, decorator: Google::Apis::DisplayvideoV5::ViewabilityTargetingOptionDetails::Representation
      
        end
      end
      
      class ThirdPartyMeasurementConfigs
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :brand_lift_vendor_configs, as: 'brandLiftVendorConfigs', class: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig, decorator: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig::Representation
      
          collection :brand_safety_vendor_configs, as: 'brandSafetyVendorConfigs', class: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig, decorator: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig::Representation
      
          collection :reach_vendor_configs, as: 'reachVendorConfigs', class: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig, decorator: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig::Representation
      
          collection :viewability_vendor_configs, as: 'viewabilityVendorConfigs', class: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig, decorator: Google::Apis::DisplayvideoV5::ThirdPartyVendorConfig::Representation
      
        end
      end
      
      class ThirdPartyOnlyConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :pixel_order_id_reporting_enabled, as: 'pixelOrderIdReportingEnabled'
        end
      end
      
      class ThirdPartyUrl
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :type, as: 'type'
          property :url, as: 'url'
        end
      end
      
      class ThirdPartyVendorConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :placement_id, as: 'placementId'
          property :vendor, as: 'vendor'
        end
      end
      
      class ThirdPartyVerifierAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :double_verify, as: 'doubleVerify', class: Google::Apis::DisplayvideoV5::DoubleVerify, decorator: Google::Apis::DisplayvideoV5::DoubleVerify::Representation
      
          property :integral_ad_science, as: 'integralAdScience', class: Google::Apis::DisplayvideoV5::IntegralAdScience, decorator: Google::Apis::DisplayvideoV5::IntegralAdScience::Representation
      
          property :peer39, as: 'peer39', class: Google::Apis::DisplayvideoV5::Peer39, decorator: Google::Apis::DisplayvideoV5::Peer39::Representation
      
        end
      end
      
      class TimeRange
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_time, as: 'endTime'
          property :start_time, as: 'startTime'
        end
      end
      
      class TimerEvent
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
          property :reporting_name, as: 'reportingName'
        end
      end
      
      class TrackingFloodlightActivityConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :floodlight_activity_id, :numeric_string => true, as: 'floodlightActivityId'
          property :post_click_lookback_window_days, as: 'postClickLookbackWindowDays'
          property :post_view_lookback_window_days, as: 'postViewLookbackWindowDays'
        end
      end
      
      class Transcode
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :audio_bit_rate_kbps, :numeric_string => true, as: 'audioBitRateKbps'
          property :audio_sample_rate_hz, :numeric_string => true, as: 'audioSampleRateHz'
          property :bit_rate_kbps, :numeric_string => true, as: 'bitRateKbps'
          property :dimensions, as: 'dimensions', class: Google::Apis::DisplayvideoV5::Dimensions, decorator: Google::Apis::DisplayvideoV5::Dimensions::Representation
      
          property :file_size_bytes, :numeric_string => true, as: 'fileSizeBytes'
          property :frame_rate, as: 'frameRate'
          property :mime_type, as: 'mimeType'
          property :name, as: 'name'
          property :transcoded, as: 'transcoded'
        end
      end
      
      class UniversalAdId
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :registry, as: 'registry'
        end
      end
      
      class UploadAdAssetRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_asset_type, as: 'adAssetType'
          property :filename, as: 'filename'
          property :synthetic_content_attestation_status, as: 'syntheticContentAttestationStatus'
        end
      end
      
      class UploadAdAssetResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_asset, as: 'adAsset', class: Google::Apis::DisplayvideoV5::AdAsset, decorator: Google::Apis::DisplayvideoV5::AdAsset::Representation
      
        end
      end
      
      class UrlAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :negative, as: 'negative'
          property :url, as: 'url'
        end
      end
      
      class User
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :assigned_user_roles, as: 'assignedUserRoles', class: Google::Apis::DisplayvideoV5::AssignedUserRole, decorator: Google::Apis::DisplayvideoV5::AssignedUserRole::Representation
      
          property :display_name, as: 'displayName'
          property :email, as: 'email'
          property :last_login_time, as: 'lastLoginTime'
          property :name, as: 'name'
          property :user_id, :numeric_string => true, as: 'userId'
        end
      end
      
      class UserInterest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :user_interest_category, as: 'userInterestCategory'
          property :user_interest_user_list, as: 'userInterestUserList'
        end
      end
      
      class UserRewardedContentAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :targeting_option_id, as: 'targetingOptionId'
          property :user_rewarded_content, as: 'userRewardedContent'
        end
      end
      
      class UserRewardedContentTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :user_rewarded_content, as: 'userRewardedContent'
        end
      end
      
      class VideoAdInventoryControl
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :allow_in_feed, as: 'allowInFeed'
          property :allow_in_stream, as: 'allowInStream'
          property :allow_non_skippable_in_stream, as: 'allowNonSkippableInStream'
          property :allow_shorts, as: 'allowShorts'
        end
      end
      
      class VideoAdSequenceSettings
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :minimum_duration, as: 'minimumDuration'
          collection :steps, as: 'steps', class: Google::Apis::DisplayvideoV5::VideoAdSequenceStep, decorator: Google::Apis::DisplayvideoV5::VideoAdSequenceStep::Representation
      
        end
      end
      
      class VideoAdSequenceStep
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_group_id, :numeric_string => true, as: 'adGroupId'
          property :interaction_type, as: 'interactionType'
          property :previous_step_id, :numeric_string => true, as: 'previousStepId'
          property :step_id, :numeric_string => true, as: 'stepId'
        end
      end
      
      class VideoDiscoveryAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :description1, as: 'description1'
          property :description2, as: 'description2'
          property :headline, as: 'headline'
          property :thumbnail, as: 'thumbnail'
          property :video, as: 'video', class: Google::Apis::DisplayvideoV5::YoutubeVideoDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoDetails::Representation
      
        end
      end
      
      class VideoPerformanceAd
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :action_button_labels, as: 'actionButtonLabels'
          property :business_name, as: 'businessName'
          collection :companion_banners, as: 'companionBanners', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          hash :custom_parameters, as: 'customParameters'
          collection :descriptions, as: 'descriptions'
          property :display_url_breadcrumb1, as: 'displayUrlBreadcrumb1'
          property :display_url_breadcrumb2, as: 'displayUrlBreadcrumb2'
          property :domain, as: 'domain'
          property :final_url, as: 'finalUrl'
          collection :headlines, as: 'headlines'
          property :logo, as: 'logo', class: Google::Apis::DisplayvideoV5::ImageAsset, decorator: Google::Apis::DisplayvideoV5::ImageAsset::Representation
      
          collection :long_headlines, as: 'longHeadlines'
          property :tracking_url, as: 'trackingUrl'
          property :user_specified_tracking_url, as: 'userSpecifiedTrackingUrl'
          collection :videos, as: 'videos', class: Google::Apis::DisplayvideoV5::YoutubeVideoDetails, decorator: Google::Apis::DisplayvideoV5::YoutubeVideoDetails::Representation
      
        end
      end
      
      class VideoPlayerSizeAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :video_player_size, as: 'videoPlayerSize'
        end
      end
      
      class VideoPlayerSizeTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :video_player_size, as: 'videoPlayerSize'
        end
      end
      
      class ViewabilityAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :viewability, as: 'viewability'
        end
      end
      
      class ViewabilityTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :viewability, as: 'viewability'
        end
      end
      
      class YouTubeSelectLineUp
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          property :lineup_id, :numeric_string => true, as: 'lineupId'
        end
      end
      
      class YouTubeSelectSettings
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lineup_id, :numeric_string => true, as: 'lineupId'
        end
      end
      
      class YoutubeAndPartnersBiddingStrategy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ad_group_effective_target_cpa_source, as: 'adGroupEffectiveTargetCpaSource'
          property :ad_group_effective_target_cpa_value, :numeric_string => true, as: 'adGroupEffectiveTargetCpaValue'
          property :type, as: 'type'
          property :value, :numeric_string => true, as: 'value'
        end
      end
      
      class YoutubeAndPartnersInventorySourceConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :include_google_tv, as: 'includeGoogleTv'
          property :include_youtube, as: 'includeYoutube'
          property :include_youtube_video_partners, as: 'includeYoutubeVideoPartners'
        end
      end
      
      class YoutubeAndPartnersSettings
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :content_category, as: 'contentCategory'
          property :effective_content_category, as: 'effectiveContentCategory'
          property :inventory_source_settings, as: 'inventorySourceSettings', class: Google::Apis::DisplayvideoV5::YoutubeAndPartnersInventorySourceConfig, decorator: Google::Apis::DisplayvideoV5::YoutubeAndPartnersInventorySourceConfig::Representation
      
          property :lead_form_id, :numeric_string => true, as: 'leadFormId'
          property :linked_merchant_id, :numeric_string => true, as: 'linkedMerchantId'
          collection :related_videos, as: 'relatedVideos', class: Google::Apis::DisplayvideoV5::RelatedVideo, decorator: Google::Apis::DisplayvideoV5::RelatedVideo::Representation
      
          property :target_frequency, as: 'targetFrequency', class: Google::Apis::DisplayvideoV5::TargetFrequency, decorator: Google::Apis::DisplayvideoV5::TargetFrequency::Representation
      
          property :third_party_measurement_configs, as: 'thirdPartyMeasurementConfigs', class: Google::Apis::DisplayvideoV5::ThirdPartyMeasurementConfigs, decorator: Google::Apis::DisplayvideoV5::ThirdPartyMeasurementConfigs::Representation
      
          property :video_ad_inventory_control, as: 'videoAdInventoryControl', class: Google::Apis::DisplayvideoV5::VideoAdInventoryControl, decorator: Google::Apis::DisplayvideoV5::VideoAdInventoryControl::Representation
      
          property :video_ad_sequence_settings, as: 'videoAdSequenceSettings', class: Google::Apis::DisplayvideoV5::VideoAdSequenceSettings, decorator: Google::Apis::DisplayvideoV5::VideoAdSequenceSettings::Representation
      
          property :view_frequency_cap, as: 'viewFrequencyCap', class: Google::Apis::DisplayvideoV5::FrequencyCap, decorator: Google::Apis::DisplayvideoV5::FrequencyCap::Representation
      
        end
      end
      
      class YoutubeAssetAssociation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :linked_youtube_asset, as: 'linkedYoutubeAsset', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationLinkedYouTubeAsset, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationLinkedYouTubeAsset::Representation
      
          property :name, as: 'name'
          property :youtube_asset_type, as: 'youtubeAssetType'
        end
      end
      
      class YoutubeAssetAssociationAffiliateLocationAssetFilter
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :affiliate_location_matching_function, as: 'affiliateLocationMatchingFunction', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationMatchingFunction, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationMatchingFunction::Representation
      
          property :affiliate_location_matching_type, as: 'affiliateLocationMatchingType'
          property :asset_set_id, :numeric_string => true, as: 'assetSetId'
        end
      end
      
      class YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationChain
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :chain_id, :numeric_string => true, as: 'chainId'
        end
      end
      
      class YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationMatchingFunction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :chains, as: 'chains', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationChain, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationAffiliateLocationAssetFilterAffiliateLocationChain::Representation
      
        end
      end
      
      class YoutubeAssetAssociationLinkedYouTubeAsset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :affiliate_location_asset_filter, as: 'affiliateLocationAssetFilter', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationAffiliateLocationAssetFilter, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationAffiliateLocationAssetFilter::Representation
      
          property :location_asset_filter, as: 'locationAssetFilter', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationLocationAssetFilter, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationLocationAssetFilter::Representation
      
          property :sitelink_asset, as: 'sitelinkAsset', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationSitelinkAsset, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationSitelinkAsset::Representation
      
        end
      end
      
      class YoutubeAssetAssociationLocationAssetFilter
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :asset_set_id, :numeric_string => true, as: 'assetSetId'
          property :location_matching_function, as: 'locationMatchingFunction', class: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationLocationAssetFilterLocationMatchingFunction, decorator: Google::Apis::DisplayvideoV5::YoutubeAssetAssociationLocationAssetFilterLocationMatchingFunction::Representation
      
          property :location_matching_type, as: 'locationMatchingType'
        end
      end
      
      class YoutubeAssetAssociationLocationAssetFilterLocationMatchingFunction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :business, as: 'business'
          collection :labels, as: 'labels'
          collection :location_asset_ids, as: 'locationAssetIds'
        end
      end
      
      class YoutubeAssetAssociationSitelinkAsset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :asset_id, :numeric_string => true, as: 'assetId'
        end
      end
      
      class YoutubeChannelAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :channel_id, as: 'channelId'
          property :negative, as: 'negative'
        end
      end
      
      class YoutubeChannelPackAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :channel_pack_id, :numeric_string => true, as: 'channelPackId'
          property :negative, as: 'negative'
        end
      end
      
      class YoutubeVideoAsset
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :youtube_video_id, as: 'youtubeVideoId'
        end
      end
      
      class YoutubeVideoAssignedTargetingOptionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :negative, as: 'negative'
          property :video_id, as: 'videoId'
        end
      end
      
      class YoutubeVideoDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :unavailable_reason, as: 'unavailableReason'
          property :video_asset_id, :numeric_string => true, as: 'videoAssetId'
        end
      end
    end
  end
end
