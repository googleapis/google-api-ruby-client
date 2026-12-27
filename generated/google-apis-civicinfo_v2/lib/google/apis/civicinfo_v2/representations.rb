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
    module CivicinfoV2
      
      class BusinessHours
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoApiprotosV2DivisionByAddressResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoApiprotosV2DivisionSearchResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoApiprotosV2DivisionSearchResult
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoApiprotosV2ElectionsQueryResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoApiprotosV2VoterInfoResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoCommonGeocodedAddressAttributes
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoCommonGeocodedFeatureAttributes
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoCommonGeocodingSummary
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaAdministrationRegion
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaAdministrativeBody
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaBallot
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaBlocklistEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaCandidate
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaChannel
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaContest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaDeadline
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaElection
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaElectionOfficial
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaElectoralDistrict
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaEntityAllowlist
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaGeographicDivision
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaLocalizedString
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaOffice
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaOfficial
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaPollingHours
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaPollingLocation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaPrecinct
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaReferendumTopic
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaResponseAllowlist
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaSimpleAddressType
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaSource
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaSurfaceScope
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaTimeInterval
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaVersion
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CivicinfoSchemaVoterProximityStats
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseCitation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseId
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseLatLong
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseMeasurement
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseNestedStruct
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebasePropertyValue
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseTopic
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseUnit
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FreebaseValue
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAccessPointProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAccidentProneSpotProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAddressComponentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAddressLinesProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAddressProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAddressRangeProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAnchoredGeometryProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAppearance
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAppliedSpeedLimitProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAttachmentsAttachmentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAttributeIdProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAttributeProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreAttributeValueDisplayProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBarrierLogicalMaterialProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBestLocaleProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBezierParams
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBizBuilderReferenceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBorderProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBoundingMarkerProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBuildingProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBusinessChainProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreBusinessHoursProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCallToActionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCaloriesFact
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCanonicalGConceptProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCauseProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCellCoveringProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCircleParams
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCityJsonProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCityObject
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCityObjectAttributes
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreClaimProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreComposableItemProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreConnectorProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreControlPoint
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCountComparisonProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCrossingStripePatternProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCurvatureProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreCurveConnectionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDataAgentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDataSourceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDateTimeProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDimensionComparisonProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDimensionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDisplayDataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDisputedAreaProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDoodleProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreDurationBasedRateProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreEMobilityLocationIdProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreElevationModelProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreElevationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreEntranceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreEntranceReferenceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreEntryRuleProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreEstablishmentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreEvChargerProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreEvStationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreExceptionalHoursProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreExistenceConfirmationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreExistenceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreExternalStationIdProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureFieldMetadataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureHistoryMetadataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureIdForwardingsProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureIdListProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureIdProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureListProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureMetadataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeaturePropertyIdProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFeatureReplacementInfoProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFieldMetadataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFieldProvenance
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFieldWithRightsProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFlowLineProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFoodMenuItemOptionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreFoodMenuItemProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGConceptInstanceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGelfsLocationIdProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGeometry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGeometryComposition
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGeometryStoreReferenceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGeopoliticalGeometryProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGeopoliticalProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreGradeLevelProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreHtmlTextProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreIndexedComponentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreIndexedTollCluster
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreInferredGeometryProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreIngredient
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreInternalFeatureProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreInternalFieldMetadataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreInternalSegmentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreInternalSourceSummaryProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreIntersectionGroupProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreIntersectionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreIntersectionTraversalProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreJobMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreJobRelatedCategory
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreKnowledgeGraphReferenceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLandUseProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLandmarkReferenceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLaneConnection
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLaneMarkerProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLaneProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLanguageTaggedTextProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLevelProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLinearStripePatternProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLocaleLanguageProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLocaleProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreLogicalBorderProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreMaterial
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreMaterialSpec
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreMediaItemProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreMediaSize
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreMedianProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreMultiPoint
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreMultiSurface
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreNameProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreNutritionFact
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreOntologyRawGConceptInstanceContainerProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreOntologyRawGConceptInstanceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreOpeningHoursProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreOperationsProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreOperatorUidProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreOverrideBorderStatusProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePaintedElementLogicalColorProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreParkingAllowanceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreParkingAssociationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreParkingProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreParkingRestrictionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePavementLegendProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePeakProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePedestrianCrossingProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePhysicalLineProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePointCurvatureProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePointProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePointWithHeightProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePoliticalProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePolyLineProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePolygonProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePortionSize
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePoseProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePositionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePriceInfoFoodNutritionFacts
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePriceInfoProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePriceInfoStatus
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePriceListNameInfoProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePriceListProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePriceListSectionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePriceRangeProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostorePropertyValueStatusProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreProtectedFieldContainerProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreProtectedFieldHandleProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreProtectedFieldValueProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreProvenanceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRampProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRankDetailsProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRankSignalProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRawDataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRawMetadataProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRectProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRegionSpecificNameProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRegionalPolygonAdjustmentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRegionalPolygonComposingClaimsProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRegulatedAreaProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRelationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRestrictionGroupProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRestrictionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRgbColor
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRightsStatusProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRoadBarrierProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRoadConditionalProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRoadDisruptionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRoadEnclosureProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRoadMonitorProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRoadSignComponentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRoadSignProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRouteAssociationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreRouteProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSafetyAlertDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreScale
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSchoolDistrictProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSegmentLoopProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSegmentPathProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSegmentPortionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSegmentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSemantic
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreServiceAreaProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreServicedStopProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSignProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSignpostProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSkiBoundaryProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSkiLiftProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSkiTrailProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSlopeProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSlowDown
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSocialReferenceProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSolid
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSourceInfoProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSpeedLimitProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSpeedProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreStableFieldPathProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreStableFieldSelector
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreStop
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSurface
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreSweepProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTelephoneProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTemporaryClosureProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTextAffixProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreThreeDimensionalModelProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTimeBasedRateProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTimeComponentProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTimeEndpointProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTimeIntervalProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTimeScheduleProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTimestampedStateProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTimezoneProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTollClusterProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTollClusterSequence
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTollPathProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTollPayment
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTrackProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTrafficControlProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTrafficFlowAdjustment
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTransform
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTransitAgencyAssociationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTransitLineProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTransitLineVariantProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTransitStationProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTranslate
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTravelPatternProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTravelPatternRestrictionProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTrsAffineTransform
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTrsRotate
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTrsScale
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreTrsTranslate
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreUnlimitedSpeedProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreUrlListProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreUrlProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreUserProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreVariableSpeedProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreVehicleAttributeFilterProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreVehicleOccupancyRangeProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreVerticalOrderingProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreWeightComparisonProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GeostoreWeightProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GoogleTypeDateTime
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GoogleTypeTimeZone
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class I18nPhonenumbersPhoneNumber
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Interval
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KeGovernanceTypedRegions
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphDateTimeProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphNestedStruct
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphPredicateObjs
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphProto
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphProvenance
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphQualifier
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphQualifierSet
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphSourceContentReference
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphTriple
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphTripleObj
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class KnowledgeGraphTripleSet
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Proto2BridgeMessageSet
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgAuthorityFeedbackMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgLegalRequestMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgLivegraphProvenanceMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgLlmPolicyMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgLmsPolicyMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgPolicyMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgProvenance
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgPublicInformationMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgRwjPolicyMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgSpiiCertification
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgTriple
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgTripleSet
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class StorageGraphBfgUmpPolicyMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TelephoneNumber
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BusinessHours
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dayopen, as: 'dayopen'
          collection :interval, as: 'interval', class: Google::Apis::CivicinfoV2::Interval, decorator: Google::Apis::CivicinfoV2::Interval::Representation
      
        end
      end
      
      class CivicinfoApiprotosV2DivisionByAddressResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          hash :divisions, as: 'divisions', class: Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision::Representation
      
          property :normalized_input, as: 'normalizedInput', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType::Representation
      
        end
      end
      
      class CivicinfoApiprotosV2DivisionSearchResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :kind, as: 'kind'
          collection :results, as: 'results', class: Google::Apis::CivicinfoV2::CivicinfoApiprotosV2DivisionSearchResult, decorator: Google::Apis::CivicinfoV2::CivicinfoApiprotosV2DivisionSearchResult::Representation
      
        end
      end
      
      class CivicinfoApiprotosV2DivisionSearchResult
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :aliases, as: 'aliases'
          property :name, as: 'name'
          property :ocd_id, as: 'ocdId'
        end
      end
      
      class CivicinfoApiprotosV2ElectionsQueryResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :elections, as: 'elections', class: Google::Apis::CivicinfoV2::CivicinfoSchemaElection, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaElection::Representation
      
          property :kind, as: 'kind'
        end
      end
      
      class CivicinfoApiprotosV2VoterInfoResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :contests, as: 'contests', class: Google::Apis::CivicinfoV2::CivicinfoSchemaContest, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaContest::Representation
      
          collection :drop_off_locations, as: 'dropOffLocations', class: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation::Representation
      
          collection :early_vote_sites, as: 'earlyVoteSites', class: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation::Representation
      
          property :election, as: 'election', class: Google::Apis::CivicinfoV2::CivicinfoSchemaElection, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaElection::Representation
      
          property :kind, as: 'kind'
          property :mail_only, as: 'mailOnly'
          property :normalized_input, as: 'normalizedInput', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType::Representation
      
          collection :other_elections, as: 'otherElections', class: Google::Apis::CivicinfoV2::CivicinfoSchemaElection, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaElection::Representation
      
          collection :polling_locations, as: 'pollingLocations', class: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation::Representation
      
          property :precinct_id, as: 'precinctId'
          collection :precincts, as: 'precincts', class: Google::Apis::CivicinfoV2::CivicinfoSchemaPrecinct, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaPrecinct::Representation
      
          collection :state, as: 'state', class: Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrationRegion, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrationRegion::Representation
      
        end
      end
      
      class CivicinfoCommonGeocodedAddressAttributes
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :address_understood, as: 'addressUnderstood'
          property :address_valid_for_mapfacts, as: 'addressValidForMapfacts'
        end
      end
      
      class CivicinfoCommonGeocodedFeatureAttributes
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_position_precision_meters, as: 'featurePositionPrecisionMeters'
          property :query_string, as: 'queryString'
        end
      end
      
      class CivicinfoCommonGeocodingSummary
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :address_understood, as: 'addressUnderstood'
          property :feature_id, as: 'featureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :feature_type, as: 'featureType'
          property :position_precision_meters, as: 'positionPrecisionMeters'
          property :query_string, as: 'queryString'
        end
      end
      
      class CivicinfoSchemaAdministrationRegion
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :blocklisted, as: 'blocklisted', class: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry::Representation
      
          property :code, as: 'code'
          property :dataset_id, :numeric_string => true, as: 'datasetId'
          collection :early_vote_site_id, as: 'earlyVoteSiteId'
          property :election_administration_body, as: 'electionAdministrationBody', class: Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrativeBody, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrativeBody::Representation
      
          property :election_id, :numeric_string => true, as: 'electionId'
          property :encompassing_region_code, as: 'encompassingRegionCode'
          property :encompassing_region_id, as: 'encompassingRegionId'
          property :internal_id, as: 'internal_id'
          property :local_jurisdiction, as: 'local_jurisdiction', class: Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrationRegion, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrationRegion::Representation
      
          property :manually_updated, as: 'manuallyUpdated'
          property :name, as: 'name'
          collection :polling_location_id, as: 'pollingLocationId'
          collection :sources, as: 'sources', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSource, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSource::Representation
      
          property :version, as: 'version', class: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion::Representation
      
        end
      end
      
      class CivicinfoSchemaAdministrativeBody
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :absentee_voting_info_url, as: 'absenteeVotingInfoUrl'
          collection :address_line, as: 'addressLine'
          property :ballot_info_url, as: 'ballotInfoUrl'
          property :ballot_provisional_tracking_url, as: 'ballotProvisionalTrackingUrl'
          property :ballot_tracking_url, as: 'ballotTrackingUrl'
          property :correspondence_address, as: 'correspondenceAddress', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType::Representation
      
          property :election_info_url, as: 'electionInfoUrl'
          property :election_notice_text, as: 'electionNoticeText'
          property :election_notice_url, as: 'electionNoticeUrl'
          collection :election_officials, as: 'electionOfficials', class: Google::Apis::CivicinfoV2::CivicinfoSchemaElectionOfficial, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaElectionOfficial::Representation
      
          property :election_registration_confirmation_url, as: 'electionRegistrationConfirmationUrl'
          property :election_registration_url, as: 'electionRegistrationUrl'
          property :election_rules_url, as: 'electionRulesUrl'
          property :hours_of_operation, as: 'hoursOfOperation'
          property :id, as: 'id'
          property :name, as: 'name'
          property :physical_address, as: 'physicalAddress', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType::Representation
      
          collection :voter_services, as: 'voter_services'
          property :voting_location_finder_url, as: 'votingLocationFinderUrl'
        end
      end
      
      class CivicinfoSchemaBallot
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ballot_candidates, as: 'ballotCandidates', class: Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate::Representation
      
        end
      end
      
      class CivicinfoSchemaBlocklistEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :reason, as: 'reason'
          property :reported_by, as: 'reportedBy'
        end
      end
      
      class CivicinfoSchemaCandidate
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :biography, as: 'biography'
          property :candidate_name, as: 'candidateName'
          property :candidate_url, as: 'candidateUrl'
          collection :channels, as: 'channels', class: Google::Apis::CivicinfoV2::CivicinfoSchemaChannel, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaChannel::Representation
      
          property :email, as: 'email'
          property :filed_mailing_address, as: 'filedMailingAddress', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType::Representation
      
          property :id, :numeric_string => true, as: 'id'
          property :is_incumbent, as: 'isIncumbent'
          property :kg_foreign_key, as: 'kgForeignKey'
          property :mid, as: 'mid'
          property :name, as: 'name'
          property :order_on_ballot, :numeric_string => true, as: 'orderOnBallot'
          property :party, as: 'party'
          property :person_id, as: 'personId'
          property :phone, as: 'phone'
          property :photo_url, as: 'photoUrl'
          property :profession, as: 'profession'
          property :running_mate, as: 'runningMate', class: Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate::Representation
      
          property :search_image_url, as: 'searchImageUrl'
          property :sort_order, as: 'sortOrder'
          property :source_id, as: 'sourceId'
          collection :unofficially_sourced_field, as: 'unofficiallySourcedField'
        end
      end
      
      class CivicinfoSchemaChannel
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :type, as: 'type'
        end
      end
      
      class CivicinfoSchemaContest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ballot, as: 'ballot', class: Google::Apis::CivicinfoV2::CivicinfoSchemaBallot, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaBallot::Representation
      
          property :ballot_placement, :numeric_string => true, as: 'ballotPlacement'
          property :ballot_title, as: 'ballotTitle'
          property :blocklisted, as: 'blocklisted', class: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry::Representation
      
          collection :candidates, as: 'candidates', class: Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate::Representation
      
          property :contest_ext, as: 'contestExt', class: Google::Apis::CivicinfoV2::CivicinfoSchemaContest, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaContest::Representation
      
          property :contest_mid, as: 'contestMid'
          property :dataset_id, :numeric_string => true, as: 'datasetId'
          property :district, as: 'district', class: Google::Apis::CivicinfoV2::CivicinfoSchemaElectoralDistrict, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaElectoralDistrict::Representation
      
          property :election_id, :numeric_string => true, as: 'electionId'
          property :electorate_specifications, as: 'electorateSpecifications'
          property :general_election_contest_id, as: 'generalElectionContestId'
          property :internal_id, as: 'internal_id'
          property :is_retention, as: 'isRetention'
          property :jurisdiction, as: 'jurisdiction', class: Google::Apis::CivicinfoV2::CivicinfoSchemaElectoralDistrict, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaElectoralDistrict::Representation
      
          collection :level, as: 'level'
          property :level_v1, as: 'level_v1'
          collection :localized_office_description, as: 'localizedOfficeDescription', class: Google::Apis::CivicinfoV2::CivicinfoSchemaLocalizedString, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaLocalizedString::Representation
      
          property :manually_updated, as: 'manuallyUpdated'
          property :number_elected, :numeric_string => true, as: 'numberElected'
          property :number_voting_for, :numeric_string => true, as: 'numberVotingFor'
          property :office, as: 'office'
          property :office_body, as: 'officeBody'
          property :office_category, as: 'officeCategory'
          property :office_description, as: 'officeDescription'
          property :partisan, as: 'partisan'
          collection :primary_parties, as: 'primaryParties'
          collection :referendum_ballot_responses, as: 'referendumBallotResponses'
          property :referendum_brief, as: 'referendumBrief'
          property :referendum_con_statement, as: 'referendumConStatement'
          property :referendum_effect_of_abstain, as: 'referendumEffectOfAbstain'
          property :referendum_passage_threshold, as: 'referendumPassageThreshold'
          property :referendum_pro_statement, as: 'referendumProStatement'
          property :referendum_subtitle, as: 'referendumSubtitle'
          property :referendum_text, as: 'referendumText'
          property :referendum_title, as: 'referendumTitle'
          collection :referendum_topic, as: 'referendumTopic', class: Google::Apis::CivicinfoV2::CivicinfoSchemaReferendumTopic, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaReferendumTopic::Representation
      
          property :referendum_url, as: 'referendumUrl'
          collection :roles, as: 'roles'
          property :seat, as: 'seat'
          collection :sources, as: 'sources', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSource, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSource::Representation
      
          property :special, as: 'special'
          property :start_date, as: 'startDate'
          property :type, as: 'type'
          property :version, as: 'version', class: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion::Representation
      
        end
      end
      
      class CivicinfoSchemaDeadline
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :date, as: 'date'
          property :time, as: 'time'
          property :type, as: 'type'
        end
      end
      
      class CivicinfoSchemaElection
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :absentee_ballot_deadline, as: 'absenteeBallotDeadline', class: Google::Apis::CivicinfoV2::CivicinfoSchemaDeadline, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaDeadline::Representation
      
          collection :allowed_referer, as: 'allowedReferer'
          property :api_proxy_qps_limit, as: 'apiProxyQpsLimit'
          property :api_proxy_url_base, as: 'apiProxyUrlBase'
          property :data_source_type, as: 'dataSourceType'
          property :default_language, as: 'defaultLanguage'
          property :early_vote_end_date, as: 'earlyVoteEndDate'
          property :early_vote_start_date, as: 'earlyVoteStartDate'
          property :election_day, as: 'electionDay'
          property :id, :numeric_string => true, as: 'id'
          property :last_updated, :numeric_string => true, as: 'lastUpdated'
          property :name, as: 'name'
          property :ocd_division_id, as: 'ocdDivisionId'
          collection :redundant_ev_dates_states, as: 'redundantEvDatesStates'
          property :shape_lookup_behavior, as: 'shapeLookupBehavior'
          property :type, as: 'type'
          property :voter_info_allowlist, as: 'voterInfoAllowlist', class: Google::Apis::CivicinfoV2::CivicinfoSchemaResponseAllowlist, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaResponseAllowlist::Representation
      
          property :voter_info_allowlist_after_datafeed_application, as: 'voterInfoAllowlistAfterDatafeedApplication', class: Google::Apis::CivicinfoV2::CivicinfoSchemaResponseAllowlist, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaResponseAllowlist::Representation
      
          property :voter_info_status, as: 'voterInfoStatus'
          collection :voter_registration_deadline, as: 'voterRegistrationDeadline', class: Google::Apis::CivicinfoV2::CivicinfoSchemaDeadline, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaDeadline::Representation
      
        end
      end
      
      class CivicinfoSchemaElectionOfficial
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :email_address, as: 'emailAddress'
          property :fax_number, as: 'faxNumber'
          property :id, as: 'id'
          property :name, as: 'name'
          property :office_phone_number, as: 'officePhoneNumber'
          property :title, as: 'title'
        end
      end
      
      class CivicinfoSchemaElectoralDistrict
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feed_id, as: 'feedId'
          property :id, as: 'id'
          property :kg_foreign_key, as: 'kgForeignKey'
          property :name, as: 'name'
          property :ocd_id, as: 'ocdId'
          property :scope, as: 'scope'
          property :state, as: 'state'
          property :unverified_ocd_id, as: 'unverifiedOcdId'
        end
      end
      
      class CivicinfoSchemaEntityAllowlist
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :contest_scope, as: 'contestScope'
          property :contests, as: 'contests'
          property :drop_off, as: 'dropOff'
          property :early_vote, as: 'earlyVote'
          collection :entity_dataset_id, as: 'entityDatasetId'
          collection :expect_low_coverage, as: 'expectLowCoverage'
          property :polling_locations, as: 'pollingLocations'
          property :regions, as: 'regions'
          collection :state, as: 'state'
          property :surface_scope, as: 'surfaceScope', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSurfaceScope, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSurfaceScope::Representation
      
        end
      end
      
      class CivicinfoSchemaGeographicDivision
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :also_known_as, as: 'alsoKnownAs'
          property :before_manual_update, as: 'beforeManualUpdate', class: Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision::Representation
      
          property :blocklisted, as: 'blocklisted', class: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry::Representation
      
          property :confidence, as: 'confidence'
          property :dataset_id, :numeric_string => true, as: 'datasetId'
          property :freebase_id, as: 'freebaseId'
          property :geographic_division_ext, as: 'geographicDivisionExt', class: Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision::Representation
      
          property :name, as: 'name'
          property :ocd_id, as: 'ocdId'
          collection :office, as: 'office', class: Google::Apis::CivicinfoV2::CivicinfoSchemaOffice, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaOffice::Representation
      
          collection :office_id, as: 'officeId'
          collection :office_indices, as: 'officeIndices'
          property :provenance, as: 'provenance', class: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance::Representation
      
          property :scope, as: 'scope'
        end
      end
      
      class CivicinfoSchemaLocalizedString
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language_code, as: 'languageCode'
          property :text, as: 'text'
        end
      end
      
      class CivicinfoSchemaOffice
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :before_manual_update, as: 'beforeManualUpdate', class: Google::Apis::CivicinfoV2::CivicinfoSchemaOffice, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaOffice::Representation
      
          property :blocklisted, as: 'blocklisted', class: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry::Representation
      
          property :division_id, as: 'divisionId'
          property :freebase_id, as: 'freebaseId'
          property :id, as: 'id'
          property :level, as: 'level'
          collection :levels, as: 'levels'
          property :map_id, as: 'mapId'
          property :name, as: 'name'
          property :ocd_id, as: 'ocdId'
          collection :official, as: 'official', class: Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial::Representation
      
          collection :official_id, as: 'officialId'
          collection :official_indices, as: 'officialIndices'
          collection :roles, as: 'roles'
          collection :sources, as: 'sources', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSource, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSource::Representation
      
        end
      end
      
      class CivicinfoSchemaOfficial
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :address, as: 'address', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType::Representation
      
          property :before_manual_update, as: 'beforeManualUpdate', class: Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial::Representation
      
          property :blocklisted, as: 'blocklisted', class: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry::Representation
      
          collection :channels, as: 'channels', class: Google::Apis::CivicinfoV2::CivicinfoSchemaChannel, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaChannel::Representation
      
          collection :emails, as: 'emails'
          property :freebase_id, as: 'freebaseId'
          collection :geocoding_summaries, as: 'geocodingSummaries', class: Google::Apis::CivicinfoV2::CivicinfoCommonGeocodingSummary, decorator: Google::Apis::CivicinfoV2::CivicinfoCommonGeocodingSummary::Representation
      
          property :id, as: 'id'
          property :map_id, as: 'mapId'
          property :name, as: 'name'
          property :ocd_id, as: 'ocdId'
          property :official_ext, as: 'officialExt', class: Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial::Representation
      
          property :party, as: 'party'
          collection :phones, as: 'phones'
          property :photo_url, as: 'photoUrl'
          collection :raw_addresses, as: 'rawAddresses'
          property :raw_photo_url, as: 'rawPhotoUrl'
          collection :raw_urls, as: 'rawUrls'
          property :start_date, as: 'startDate'
          collection :urls, as: 'urls'
        end
      end
      
      class CivicinfoSchemaPollingHours
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_date, as: 'endDate'
          property :oba, as: 'oba'
          property :start_date, as: 'startDate'
          collection :time, as: 'time', class: Google::Apis::CivicinfoV2::CivicinfoSchemaTimeInterval, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaTimeInterval::Representation
      
        end
      end
      
      class CivicinfoSchemaPollingLocation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :address, as: 'address', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType::Representation
      
          collection :address_line, as: 'addressLine'
          property :blocklisted, as: 'blocklisted', class: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry::Representation
      
          property :dataset_id, :numeric_string => true, as: 'datasetId'
          property :election_id, :numeric_string => true, as: 'electionId'
          property :end_date, as: 'endDate'
          collection :geocoded_ocd_id, as: 'geocodedOcdId'
          property :geocoded_point, as: 'geocodedPoint', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          property :geocoding_summary, as: 'geocodingSummary', class: Google::Apis::CivicinfoV2::CivicinfoCommonGeocodingSummary, decorator: Google::Apis::CivicinfoV2::CivicinfoCommonGeocodingSummary::Representation
      
          property :geocoding_validation_status, as: 'geocodingValidationStatus'
          property :internal_id, as: 'internal_id'
          property :is_drop_off_location, as: 'isDropOffLocation'
          property :is_early_vote_site, as: 'isEarlyVoteSite'
          property :latitude, as: 'latitude'
          property :longitude, as: 'longitude'
          property :manually_updated, as: 'manuallyUpdated'
          property :name, as: 'name'
          property :notes, as: 'notes'
          collection :ocd_id, as: 'ocdId'
          property :polling_hours, as: 'pollingHours'
          property :provided_location_name, as: 'providedLocationName'
          collection :sources, as: 'sources', class: Google::Apis::CivicinfoV2::CivicinfoSchemaSource, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaSource::Representation
      
          property :start_date, as: 'startDate'
          property :start_end_dates_are_redundant, as: 'startEndDatesAreRedundant'
          collection :structured_polling_hours, as: 'structuredPollingHours', class: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingHours, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaPollingHours::Representation
      
          property :third_party_point, as: 'thirdPartyPoint', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          property :version, as: 'version', class: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion::Representation
      
          property :voter_proximity_stats, as: 'voterProximityStats', class: Google::Apis::CivicinfoV2::CivicinfoSchemaVoterProximityStats, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaVoterProximityStats::Representation
      
          property :voter_services, as: 'voterServices'
        end
      end
      
      class CivicinfoSchemaPrecinct
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :administration_region_id, as: 'administrationRegionId'
          collection :contest_id, as: 'contestId'
          property :dataset_id, :numeric_string => true, as: 'datasetId'
          collection :early_vote_site_id, as: 'earlyVoteSiteId'
          collection :electoral_district_id, as: 'electoralDistrictId'
          property :id, as: 'id'
          property :mail_only, as: 'mailOnly'
          property :name, as: 'name'
          property :number, as: 'number'
          collection :ocd_id, as: 'ocdId'
          collection :polling_location_id, as: 'pollingLocationId'
          collection :spatial_boundary_id, as: 'spatialBoundaryId'
          property :split_name, as: 'splitName'
          property :version, as: 'version', class: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaVersion::Representation
      
          property :ward, as: 'ward'
        end
      end
      
      class CivicinfoSchemaReferendumTopic
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
        end
      end
      
      class CivicinfoSchemaResponseAllowlist
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :allowlist_entry, as: 'allowlistEntry', class: Google::Apis::CivicinfoV2::CivicinfoSchemaEntityAllowlist, decorator: Google::Apis::CivicinfoV2::CivicinfoSchemaEntityAllowlist::Representation
      
        end
      end
      
      class CivicinfoSchemaSimpleAddressType
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :address_line, as: 'addressLine'
          property :city, as: 'city'
          property :country, as: 'country'
          property :county, as: 'county'
          property :line1, as: 'line1'
          property :line2, as: 'line2'
          property :line3, as: 'line3'
          property :location_name, as: 'locationName'
          property :state, as: 'state'
          property :world_region, as: 'worldRegion'
          property :zip, as: 'zip'
        end
      end
      
      class CivicinfoSchemaSource
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :hash_prop, as: 'hash'
          property :name, as: 'name'
          property :official, as: 'official'
          property :url, as: 'url'
        end
      end
      
      class CivicinfoSchemaSurfaceScope
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_date, as: 'endDate', class: Google::Apis::CivicinfoV2::GoogleTypeDateTime, decorator: Google::Apis::CivicinfoV2::GoogleTypeDateTime::Representation
      
          property :start_date, as: 'startDate', class: Google::Apis::CivicinfoV2::GoogleTypeDateTime, decorator: Google::Apis::CivicinfoV2::GoogleTypeDateTime::Representation
      
          collection :surface, as: 'surface'
        end
      end
      
      class CivicinfoSchemaTimeInterval
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end, as: 'end'
          property :start, as: 'start'
        end
      end
      
      class CivicinfoSchemaVersion
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :created_at_millis, :numeric_string => true, as: 'createdAtMillis'
          property :last_modified_at_millis, :numeric_string => true, as: 'lastModifiedAtMillis'
          property :last_processed_at_millis, :numeric_string => true, as: 'lastProcessedAtMillis'
        end
      end
      
      class CivicinfoSchemaVoterProximityStats
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :max_distance_miles, as: 'maxDistanceMiles'
          property :mean_distance_miles, as: 'meanDistanceMiles'
          property :min_distance_miles, as: 'minDistanceMiles'
          property :normalized_distance_by_population_density, as: 'normalizedDistanceByPopulationDensity'
          property :street_segment_count, :numeric_string => true, as: 'streetSegmentCount'
        end
      end
      
      class FreebaseCitation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dataset, as: 'dataset'
          property :is_attribution_required, as: 'isAttributionRequired'
          property :project, as: 'project'
          property :provider, as: 'provider'
          property :statement, as: 'statement'
          property :uri, as: 'uri'
        end
      end
      
      class FreebaseId
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :mid, as: 'mid'
        end
      end
      
      class FreebaseLatLong
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lat_deg, as: 'latDeg'
          property :long_deg, as: 'longDeg'
        end
      end
      
      class FreebaseMeasurement
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :magnitude, as: 'magnitude'
          collection :unit, as: 'unit', class: Google::Apis::CivicinfoV2::FreebaseUnit, decorator: Google::Apis::CivicinfoV2::FreebaseUnit::Representation
      
        end
      end
      
      class FreebaseNestedStruct
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :property_value, as: 'propertyValue', class: Google::Apis::CivicinfoV2::FreebasePropertyValue, decorator: Google::Apis::CivicinfoV2::FreebasePropertyValue::Representation
      
        end
      end
      
      class FreebasePropertyValue
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :property, as: 'property', class: Google::Apis::CivicinfoV2::FreebaseId, decorator: Google::Apis::CivicinfoV2::FreebaseId::Representation
      
          property :total_value_count, :numeric_string => true, as: 'totalValueCount'
          collection :value, as: 'value', class: Google::Apis::CivicinfoV2::FreebaseValue, decorator: Google::Apis::CivicinfoV2::FreebaseValue::Representation
      
          property :value_status, as: 'valueStatus'
        end
      end
      
      class FreebaseTopic
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id', class: Google::Apis::CivicinfoV2::FreebaseId, decorator: Google::Apis::CivicinfoV2::FreebaseId::Representation
      
          collection :property_value, as: 'propertyValue', class: Google::Apis::CivicinfoV2::FreebasePropertyValue, decorator: Google::Apis::CivicinfoV2::FreebasePropertyValue::Representation
      
        end
      end
      
      class FreebaseUnit
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :power, as: 'power'
          property :unit, as: 'unit', class: Google::Apis::CivicinfoV2::FreebaseId, decorator: Google::Apis::CivicinfoV2::FreebaseId::Representation
      
          property :unit_mid, as: 'unitMid'
        end
      end
      
      class FreebaseValue
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bool_value, as: 'boolValue'
          property :citation, as: 'citation', class: Google::Apis::CivicinfoV2::FreebaseCitation, decorator: Google::Apis::CivicinfoV2::FreebaseCitation::Representation
      
          property :compound_value, as: 'compoundValue', class: Google::Apis::CivicinfoV2::FreebaseTopic, decorator: Google::Apis::CivicinfoV2::FreebaseTopic::Representation
      
          collection :deletion_provenance, as: 'deletionProvenance', class: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance::Representation
      
          property :display_lang, as: 'displayLang'
          property :display_value, as: 'displayValue'
          property :expected_proto, as: 'expectedProto'
          property :float_value, as: 'floatValue'
          property :id_value, as: 'idValue', class: Google::Apis::CivicinfoV2::FreebaseId, decorator: Google::Apis::CivicinfoV2::FreebaseId::Representation
      
          property :index, :numeric_string => true, as: 'index'
          property :int_value, :numeric_string => true, as: 'intValue'
          property :lang, as: 'lang'
          property :lat_long_value, as: 'latLongValue', class: Google::Apis::CivicinfoV2::FreebaseLatLong, decorator: Google::Apis::CivicinfoV2::FreebaseLatLong::Representation
      
          property :measurement_value, as: 'measurementValue', class: Google::Apis::CivicinfoV2::FreebaseMeasurement, decorator: Google::Apis::CivicinfoV2::FreebaseMeasurement::Representation
      
          property :nested_struct, as: 'nestedStruct', class: Google::Apis::CivicinfoV2::FreebaseNestedStruct, decorator: Google::Apis::CivicinfoV2::FreebaseNestedStruct::Representation
      
          collection :provenance, as: 'provenance', class: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance::Representation
      
          property :raw_value, :base64 => true, as: 'rawValue'
          property :string_value, as: 'stringValue'
          collection :subgraph_id, as: 'subgraphId'
          property :timestamp, as: 'timestamp'
          property :timestamp_usec, :numeric_string => true, as: 'timestampUsec'
          property :type, as: 'type'
        end
      end
      
      class GeostoreAccessPointProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :can_enter, as: 'canEnter'
          property :can_exit, as: 'canExit'
          property :feature_id, as: 'featureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :feature_type, as: 'featureType'
          property :level_feature_id, as: 'levelFeatureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :point, as: 'point', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          property :point_off_segment, as: 'pointOffSegment', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          property :point_on_segment, as: 'pointOnSegment', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          property :priority, as: 'priority'
          property :segment_position, as: 'segmentPosition'
          collection :unsuitable_travel_mode, as: 'unsuitableTravelMode'
        end
      end
      
      class GeostoreAccidentProneSpotProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :accident_begin_fraction, as: 'accidentBeginFraction'
          property :accident_end_fraction, as: 'accidentEndFraction'
          property :accident_prone_spot_id, :numeric_string => true, as: 'accidentProneSpotId'
          property :source_authority, as: 'sourceAuthority'
        end
      end
      
      class GeostoreAddressComponentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_id, as: 'featureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :feature_type, as: 'featureType'
          property :index, as: 'index'
          collection :parsed_name, as: 'parsedName', class: Google::Apis::CivicinfoV2::GeostoreNameProto, decorator: Google::Apis::CivicinfoV2::GeostoreNameProto::Representation
      
          property :range, as: 'range', class: Google::Apis::CivicinfoV2::GeostoreAddressRangeProto, decorator: Google::Apis::CivicinfoV2::GeostoreAddressRangeProto::Representation
      
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          collection :text_affix, as: 'textAffix', class: Google::Apis::CivicinfoV2::GeostoreTextAffixProto, decorator: Google::Apis::CivicinfoV2::GeostoreTextAffixProto::Representation
      
          property :type, as: 'type'
        end
      end
      
      class GeostoreAddressLinesProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language, as: 'language'
          collection :line, as: 'line'
        end
      end
      
      class GeostoreAddressProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :address_lines, as: 'addressLines', class: Google::Apis::CivicinfoV2::GeostoreAddressLinesProto, decorator: Google::Apis::CivicinfoV2::GeostoreAddressLinesProto::Representation
      
          collection :component, as: 'component', class: Google::Apis::CivicinfoV2::GeostoreAddressComponentProto, decorator: Google::Apis::CivicinfoV2::GeostoreAddressComponentProto::Representation
      
          collection :cross_street, as: 'crossStreet', class: Google::Apis::CivicinfoV2::GeostoreAddressComponentProto, decorator: Google::Apis::CivicinfoV2::GeostoreAddressComponentProto::Representation
      
          property :is_primary_address, as: 'isPrimaryAddress'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :partial_denormalization, as: 'partialDenormalization', class: Google::Apis::CivicinfoV2::GeostoreAddressProto, decorator: Google::Apis::CivicinfoV2::GeostoreAddressProto::Representation
      
          property :template_id, as: 'templateId'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
        end
      end
      
      class GeostoreAddressRangeProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :number, as: 'number'
          collection :parameter, as: 'parameter'
          property :prefix, as: 'prefix'
          property :same_parity, as: 'sameParity'
          property :suffix, as: 'suffix'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
        end
      end
      
      class GeostoreAnchoredGeometryProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :geometry_id, as: 'geometryId'
        end
      end
      
      class GeostoreAppearance
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :materials, as: 'materials', class: Google::Apis::CivicinfoV2::GeostoreMaterial, decorator: Google::Apis::CivicinfoV2::GeostoreMaterial::Representation
      
        end
      end
      
      class GeostoreAppliedSpeedLimitProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :speed_limit, as: 'speedLimit', class: Google::Apis::CivicinfoV2::GeostoreSpeedLimitProto, decorator: Google::Apis::CivicinfoV2::GeostoreSpeedLimitProto::Representation
      
          property :trust_level, as: 'trustLevel'
        end
      end
      
      class GeostoreAttachmentsAttachmentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :attachment_id, :numeric_string => true, as: 'attachmentId'
          property :client_name_space, as: 'clientNameSpace'
          property :comment, as: 'comment'
          property :messages, as: 'messages', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :type_id, :numeric_string => true, as: 'typeId'
        end
      end
      
      class GeostoreAttributeIdProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :provider_id, as: 'providerId'
          property :type, as: 'type'
        end
      end
      
      class GeostoreAttributeProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :application_data, as: 'applicationData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          collection :attribute_display, as: 'attributeDisplay', class: Google::Apis::CivicinfoV2::GeostoreAttributeValueDisplayProto, decorator: Google::Apis::CivicinfoV2::GeostoreAttributeValueDisplayProto::Representation
      
          property :boolean_value, as: 'booleanValue'
          property :canonical_attribute_id, as: 'canonicalAttributeId', class: Google::Apis::CivicinfoV2::GeostoreAttributeIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreAttributeIdProto::Representation
      
          property :double_value, as: 'doubleValue'
          property :enum_id_value, as: 'enumIdValue'
          property :float_value, as: 'floatValue'
          property :int64_value, :numeric_string => true, as: 'int64Value'
          property :integer_value, as: 'integerValue'
          property :item_class_id, as: 'itemClassId', class: Google::Apis::CivicinfoV2::GeostoreAttributeIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreAttributeIdProto::Representation
      
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :proto_value, as: 'protoValue', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :string_value, as: 'stringValue'
          property :uint32_value, as: 'uint32Value'
          collection :value_display, as: 'valueDisplay', class: Google::Apis::CivicinfoV2::GeostoreAttributeValueDisplayProto, decorator: Google::Apis::CivicinfoV2::GeostoreAttributeValueDisplayProto::Representation
      
          property :value_space_id, as: 'valueSpaceId', class: Google::Apis::CivicinfoV2::GeostoreAttributeIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreAttributeIdProto::Representation
      
          property :value_type, as: 'valueType'
        end
      end
      
      class GeostoreAttributeValueDisplayProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language, as: 'language'
          property :synonym, as: 'synonym'
        end
      end
      
      class GeostoreBarrierLogicalMaterialProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :material, as: 'material'
        end
      end
      
      class GeostoreBestLocaleProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :locale, as: 'locale', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :localization_policy_id, as: 'localizationPolicyId'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
        end
      end
      
      class GeostoreBezierParams
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :control_point, as: 'controlPoint', class: Google::Apis::CivicinfoV2::GeostoreControlPoint, decorator: Google::Apis::CivicinfoV2::GeostoreControlPoint::Representation
      
        end
      end
      
      class GeostoreBizBuilderReferenceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, :numeric_string => true, as: 'id'
        end
      end
      
      class GeostoreBorderProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_id_left, as: 'featureIdLeft', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :feature_id_right, as: 'featureIdRight', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :logical_border, as: 'logicalBorder', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :override_status, as: 'overrideStatus', class: Google::Apis::CivicinfoV2::GeostoreOverrideBorderStatusProto, decorator: Google::Apis::CivicinfoV2::GeostoreOverrideBorderStatusProto::Representation
      
          property :status, as: 'status'
          property :type, as: 'type'
        end
      end
      
      class GeostoreBoundingMarkerProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bounding_marker, as: 'boundingMarker', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :bounding_marker_id, :numeric_string => true, as: 'boundingMarkerId'
          property :bounding_marker_pattern, as: 'boundingMarkerPattern', class: Google::Apis::CivicinfoV2::GeostoreLaneMarkerProto, decorator: Google::Apis::CivicinfoV2::GeostoreLaneMarkerProto::Representation
      
          property :bounding_marker_status, as: 'boundingMarkerStatus'
          property :bounding_marker_token, as: 'boundingMarkerToken'
          property :flowline_adjacency_begin_fraction, as: 'flowlineAdjacencyBeginFraction'
          property :flowline_adjacency_end_fraction, as: 'flowlineAdjacencyEndFraction'
          property :marker_adjacency_begin_fraction, as: 'markerAdjacencyBeginFraction'
          property :marker_adjacency_end_fraction, as: 'markerAdjacencyEndFraction'
          property :side, as: 'side'
        end
      end
      
      class GeostoreBuildingProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :base_height_meters_agl, as: 'baseHeightMetersAgl'
          property :default_display_level, as: 'defaultDisplayLevel', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :floors, as: 'floors'
          property :floors_metadata, as: 'floorsMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :height_meters, as: 'heightMeters'
          property :height_meters_metadata, as: 'heightMetersMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          collection :level, as: 'level', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :structure, as: 'structure'
        end
      end
      
      class GeostoreBusinessChainProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :canonical_gconcepts, as: 'canonicalGconcepts', class: Google::Apis::CivicinfoV2::GeostoreCanonicalGConceptProto, decorator: Google::Apis::CivicinfoV2::GeostoreCanonicalGConceptProto::Representation
      
        end
      end
      
      class GeostoreBusinessHoursProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :data, as: 'data', class: Google::Apis::CivicinfoV2::BusinessHours, decorator: Google::Apis::CivicinfoV2::BusinessHours::Representation
      
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
        end
      end
      
      class GeostoreCallToActionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cta_type, as: 'ctaType'
          property :url, as: 'url', class: Google::Apis::CivicinfoV2::GeostoreUrlProto, decorator: Google::Apis::CivicinfoV2::GeostoreUrlProto::Representation
      
        end
      end
      
      class GeostoreCaloriesFact
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lower_amount, as: 'lowerAmount'
          property :unit, as: 'unit'
          property :upper_amount, as: 'upperAmount'
        end
      end
      
      class GeostoreCanonicalGConceptProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :gconcept, as: 'gconcept', class: Google::Apis::CivicinfoV2::GeostoreGConceptInstanceProto, decorator: Google::Apis::CivicinfoV2::GeostoreGConceptInstanceProto::Representation
      
          property :is_required, as: 'isRequired'
        end
      end
      
      class GeostoreCauseProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cause_category, as: 'causeCategory'
          property :event_mid, as: 'eventMid'
          property :road_disruption_id, as: 'roadDisruptionId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreCellCoveringProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :cell_id, as: 'cellId'
        end
      end
      
      class GeostoreCircleParams
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :radius, as: 'radius'
        end
      end
      
      class GeostoreCityJsonProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :appearance, as: 'appearance', class: Google::Apis::CivicinfoV2::GeostoreAppearance, decorator: Google::Apis::CivicinfoV2::GeostoreAppearance::Representation
      
          collection :city_objects, as: 'cityObjects', class: Google::Apis::CivicinfoV2::GeostoreCityObject, decorator: Google::Apis::CivicinfoV2::GeostoreCityObject::Representation
      
          collection :flattened_vertices, as: 'flattenedVertices'
          property :transform, as: 'transform', class: Google::Apis::CivicinfoV2::GeostoreTransform, decorator: Google::Apis::CivicinfoV2::GeostoreTransform::Representation
      
        end
      end
      
      class GeostoreCityObject
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :attributes, as: 'attributes', class: Google::Apis::CivicinfoV2::GeostoreCityObjectAttributes, decorator: Google::Apis::CivicinfoV2::GeostoreCityObjectAttributes::Representation
      
          collection :geometries, as: 'geometries', class: Google::Apis::CivicinfoV2::GeostoreGeometry, decorator: Google::Apis::CivicinfoV2::GeostoreGeometry::Representation
      
          property :id, as: 'id'
          property :type, as: 'type'
        end
      end
      
      class GeostoreCityObjectAttributes
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :trs_affine_transform, as: 'trsAffineTransform', class: Google::Apis::CivicinfoV2::GeostoreTrsAffineTransform, decorator: Google::Apis::CivicinfoV2::GeostoreTrsAffineTransform::Representation
      
        end
      end
      
      class GeostoreClaimProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :claim_text, as: 'claimText'
          property :claim_type, as: 'claimType'
          property :language, as: 'language'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :revision, as: 'revision'
          property :topic, as: 'topic'
        end
      end
      
      class GeostoreComposableItemProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :call_to_action, as: 'callToAction', class: Google::Apis::CivicinfoV2::GeostoreCallToActionProto, decorator: Google::Apis::CivicinfoV2::GeostoreCallToActionProto::Representation
      
          property :job_metadata, as: 'jobMetadata', class: Google::Apis::CivicinfoV2::GeostoreJobMetadata, decorator: Google::Apis::CivicinfoV2::GeostoreJobMetadata::Representation
      
          collection :media, as: 'media', class: Google::Apis::CivicinfoV2::GeostoreMediaItemProto, decorator: Google::Apis::CivicinfoV2::GeostoreMediaItemProto::Representation
      
          collection :name_info, as: 'nameInfo', class: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto::Representation
      
          property :offered, as: 'offered'
          property :price, as: 'price', class: Google::Apis::CivicinfoV2::GeostorePriceRangeProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceRangeProto::Representation
      
          property :price_format, as: 'priceFormat'
          property :ranking_hint, as: 'rankingHint'
        end
      end
      
      class GeostoreConnectorProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :max_current_amps, as: 'maxCurrentAmps'
          property :max_power_kw, as: 'maxPowerKw'
          property :max_voltage_volts, as: 'maxVoltageVolts'
          property :type, as: 'type'
        end
      end
      
      class GeostoreControlPoint
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :angle_degrees, as: 'angleDegrees'
          property :distance_multiplier, as: 'distanceMultiplier'
        end
      end
      
      class GeostoreCountComparisonProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :comparison_operator, as: 'comparisonOperator'
          property :count, as: 'count'
        end
      end
      
      class GeostoreCrossingStripePatternProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :border_line, as: 'borderLine', class: Google::Apis::CivicinfoV2::GeostorePhysicalLineProto, decorator: Google::Apis::CivicinfoV2::GeostorePhysicalLineProto::Representation
      
          property :border_pattern, as: 'borderPattern'
          collection :color, as: 'color', class: Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto, decorator: Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto::Representation
      
          property :stripe_pattern, as: 'stripePattern'
        end
      end
      
      class GeostoreCurvatureProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :point_curvature, as: 'pointCurvature', class: Google::Apis::CivicinfoV2::GeostorePointCurvatureProto, decorator: Google::Apis::CivicinfoV2::GeostorePointCurvatureProto::Representation
      
        end
      end
      
      class GeostoreCurveConnectionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bezier_params, as: 'bezierParams', class: Google::Apis::CivicinfoV2::GeostoreBezierParams, decorator: Google::Apis::CivicinfoV2::GeostoreBezierParams::Representation
      
          property :circle_params, as: 'circleParams', class: Google::Apis::CivicinfoV2::GeostoreCircleParams, decorator: Google::Apis::CivicinfoV2::GeostoreCircleParams::Representation
      
          property :type, as: 'type'
        end
      end
      
      class GeostoreDataAgentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :mid, as: 'mid'
        end
      end
      
      class GeostoreDataSourceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :attribution_url, as: 'attributionUrl', class: Google::Apis::CivicinfoV2::GeostoreUrlProto, decorator: Google::Apis::CivicinfoV2::GeostoreUrlProto::Representation
      
          property :copyright_owner, as: 'copyrightOwner'
          property :copyright_year, as: 'copyrightYear'
          property :description, as: 'description'
          property :importer_build_info, as: 'importerBuildInfo'
          property :importer_build_target, as: 'importerBuildTarget'
          property :importer_client_info, as: 'importerClientInfo'
          property :importer_mpm_version, as: 'importerMpmVersion'
          property :importer_timestamp, as: 'importerTimestamp'
          property :provider, as: 'provider'
          collection :raw_metadata, as: 'rawMetadata', class: Google::Apis::CivicinfoV2::GeostoreRawMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreRawMetadataProto::Representation
      
          property :release, as: 'release'
          property :release_date, as: 'releaseDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :source_dataset, as: 'sourceDataset'
        end
      end
      
      class GeostoreDateTimeProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :precision, as: 'precision'
          property :seconds, as: 'seconds'
        end
      end
      
      class GeostoreDimensionComparisonProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :comparison_operator, as: 'comparisonOperator'
          property :dimension_with_unit, as: 'dimensionWithUnit', class: Google::Apis::CivicinfoV2::GeostoreDimensionProto, decorator: Google::Apis::CivicinfoV2::GeostoreDimensionProto::Representation
      
        end
      end
      
      class GeostoreDimensionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dimension, as: 'dimension'
          property :unit, as: 'unit'
        end
      end
      
      class GeostoreDisplayDataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_location, as: 'displayLocation', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
        end
      end
      
      class GeostoreDisputedAreaProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :administered_by, as: 'administeredBy'
          collection :claimant, as: 'claimant', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreDoodleProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :type, as: 'type'
        end
      end
      
      class GeostoreDurationBasedRateProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_free, as: 'isFree'
          property :periodicity_seconds, as: 'periodicitySeconds'
          collection :price, as: 'price', class: Google::Apis::CivicinfoV2::FreebaseTopic, decorator: Google::Apis::CivicinfoV2::FreebaseTopic::Representation
      
          property :range_end_seconds, as: 'rangeEndSeconds'
          property :range_start_seconds, as: 'rangeStartSeconds'
        end
      end
      
      class GeostoreEMobilityLocationIdProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :country_code, as: 'countryCode'
          property :location_id, as: 'locationId'
          property :party_id, as: 'partyId'
        end
      end
      
      class GeostoreElevationModelProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :blend_order, as: 'blendOrder'
          property :data_level, as: 'dataLevel'
          property :data_maxlevel, as: 'dataMaxlevel'
          property :elevation_data, as: 'elevationData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :full_child_data_available, as: 'fullChildDataAvailable'
          property :partial_child_data_available, as: 'partialChildDataAvailable'
        end
      end
      
      class GeostoreElevationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :average_elevation_meters, as: 'averageElevationMeters'
          property :peak, as: 'peak', class: Google::Apis::CivicinfoV2::GeostorePeakProto, decorator: Google::Apis::CivicinfoV2::GeostorePeakProto::Representation
      
        end
      end
      
      class GeostoreEntranceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :allowance, as: 'allowance'
          property :can_enter, as: 'canEnter'
          property :can_exit, as: 'canExit'
          collection :entry_rule, as: 'entryRule', class: Google::Apis::CivicinfoV2::GeostoreEntryRuleProto, decorator: Google::Apis::CivicinfoV2::GeostoreEntryRuleProto::Representation
      
          collection :qualifier_text, as: 'qualifierText', class: Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto, decorator: Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto::Representation
      
        end
      end
      
      class GeostoreEntranceReferenceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_id, as: 'featureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreEntryRuleProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :travel_pattern, as: 'travelPattern', class: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto, decorator: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto::Representation
      
        end
      end
      
      class GeostoreEstablishmentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bizbuilder_reference, as: 'bizbuilderReference', class: Google::Apis::CivicinfoV2::GeostoreBizBuilderReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreBizBuilderReferenceProto::Representation
      
          property :hours, as: 'hours', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          property :opening_hours, as: 'openingHours', class: Google::Apis::CivicinfoV2::GeostoreOpeningHoursProto, decorator: Google::Apis::CivicinfoV2::GeostoreOpeningHoursProto::Representation
      
          property :price_info, as: 'priceInfo', class: Google::Apis::CivicinfoV2::GeostorePriceInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceInfoProto::Representation
      
          property :routing_destination, as: 'routingDestination', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :service_area, as: 'serviceArea', class: Google::Apis::CivicinfoV2::GeostoreServiceAreaProto, decorator: Google::Apis::CivicinfoV2::GeostoreServiceAreaProto::Representation
      
          collection :telephone, as: 'telephone', class: Google::Apis::CivicinfoV2::GeostoreTelephoneProto, decorator: Google::Apis::CivicinfoV2::GeostoreTelephoneProto::Representation
      
          property :type, as: 'type'
        end
      end
      
      class GeostoreEvChargerProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :connectors, as: 'connectors', class: Google::Apis::CivicinfoV2::GeostoreConnectorProto, decorator: Google::Apis::CivicinfoV2::GeostoreConnectorProto::Representation
      
          property :ev_station, as: 'evStation', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :evse_id, as: 'evseId'
          collection :uid, as: 'uid', class: Google::Apis::CivicinfoV2::GeostoreOperatorUidProto, decorator: Google::Apis::CivicinfoV2::GeostoreOperatorUidProto::Representation
      
        end
      end
      
      class GeostoreEvStationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :associated_host, as: 'associatedHost', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :ev_chargers, as: 'evChargers', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :external_id, as: 'externalId', class: Google::Apis::CivicinfoV2::GeostoreExternalStationIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreExternalStationIdProto::Representation
      
          collection :gelfs_id, as: 'gelfsId', class: Google::Apis::CivicinfoV2::GeostoreGelfsLocationIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreGelfsLocationIdProto::Representation
      
          collection :ocpi_id, as: 'ocpiId', class: Google::Apis::CivicinfoV2::GeostoreEMobilityLocationIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreEMobilityLocationIdProto::Representation
      
          property :oem_restriction, as: 'oemRestriction'
        end
      end
      
      class GeostoreExceptionalHoursProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :hours, as: 'hours', class: Google::Apis::CivicinfoV2::GeostoreBusinessHoursProto, decorator: Google::Apis::CivicinfoV2::GeostoreBusinessHoursProto::Representation
      
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :range, as: 'range', class: Google::Apis::CivicinfoV2::GeostoreTimeIntervalProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeIntervalProto::Representation
      
        end
      end
      
      class GeostoreExistenceConfirmationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :originator, as: 'originator', class: Google::Apis::CivicinfoV2::GeostoreDataAgentProto, decorator: Google::Apis::CivicinfoV2::GeostoreDataAgentProto::Representation
      
          property :utc_confirmation_receipt_time, as: 'utcConfirmationReceiptTime', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :utc_confirmation_time, as: 'utcConfirmationTime', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
        end
      end
      
      class GeostoreExistenceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :close_reason, as: 'closeReason'
          property :closed, as: 'closed'
          property :end_as_of_date, as: 'endAsOfDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :end_date, as: 'endDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :prevent_revival, as: 'preventRevival'
          property :removed, as: 'removed'
          property :removed_reason, as: 'removedReason'
          property :start_date, as: 'startDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
        end
      end
      
      class GeostoreExternalStationIdProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :source, as: 'source'
        end
      end
      
      class GeostoreFeatureFieldMetadataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :field_provenance, as: 'fieldProvenance', class: Google::Apis::CivicinfoV2::GeostoreFieldProvenance, decorator: Google::Apis::CivicinfoV2::GeostoreFieldProvenance::Representation
      
        end
      end
      
      class GeostoreFeatureHistoryMetadataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_birth_timestamp_us, :numeric_string => true, as: 'featureBirthTimestampUs'
          property :last_modification_timestamp_us, :numeric_string => true, as: 'lastModificationTimestampUs'
          property :removal_timestamp_us, :numeric_string => true, as: 'removalTimestampUs'
        end
      end
      
      class GeostoreFeatureIdForwardingsProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :duplicate_of, as: 'duplicateOf', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :forwarded_id, as: 'forwardedId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :inactive_duplicate, as: 'inactiveDuplicate', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :replaced_by, as: 'replacedBy', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdListProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdListProto::Representation
      
          property :transitively_duplicate_of, as: 'transitivelyDuplicateOf', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreFeatureIdListProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :id, as: 'id', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreFeatureIdProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cell_id, :numeric_string => true, as: 'cellId'
          property :fprint, :numeric_string => true, as: 'fprint'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
        end
      end
      
      class GeostoreFeatureListProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :feature, as: 'feature', class: Google::Apis::CivicinfoV2::GeostoreFeatureProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureProto::Representation
      
          property :key, :base64 => true, as: 'key'
          property :secondary_key, :base64 => true, as: 'secondaryKey'
        end
      end
      
      class GeostoreFeatureMetadataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bulk_updatable, as: 'bulkUpdatable'
          property :core_version_token, :base64 => true, as: 'coreVersionToken'
          property :feature_replacement_info, as: 'featureReplacementInfo', class: Google::Apis::CivicinfoV2::GeostoreFeatureReplacementInfoProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureReplacementInfoProto::Representation
      
          property :field_metadata, as: 'fieldMetadata', class: Google::Apis::CivicinfoV2::GeostoreFeatureFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureFieldMetadataProto::Representation
      
          property :forwardings, as: 'forwardings', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdForwardingsProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdForwardingsProto::Representation
      
          property :history, as: 'history', class: Google::Apis::CivicinfoV2::GeostoreFeatureHistoryMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureHistoryMetadataProto::Representation
      
          property :version_token, :base64 => true, as: 'versionToken'
        end
      end
      
      class GeostoreFeaturePropertyIdProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :attachment_type_id, :numeric_string => true, as: 'attachmentTypeId'
          property :attribute_id, as: 'attributeId'
          property :claim_type, as: 'claimType'
          property :field_type, as: 'fieldType'
          property :kg_property_id, as: 'kgPropertyId'
        end
      end
      
      class GeostoreFeatureProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :access_point, as: 'accessPoint', class: Google::Apis::CivicinfoV2::GeostoreAccessPointProto, decorator: Google::Apis::CivicinfoV2::GeostoreAccessPointProto::Representation
      
          collection :address, as: 'address', class: Google::Apis::CivicinfoV2::GeostoreAddressProto, decorator: Google::Apis::CivicinfoV2::GeostoreAddressProto::Representation
      
          property :anchored_geometry, as: 'anchoredGeometry', class: Google::Apis::CivicinfoV2::GeostoreAnchoredGeometryProto, decorator: Google::Apis::CivicinfoV2::GeostoreAnchoredGeometryProto::Representation
      
          collection :associated_ev_charging_station, as: 'associatedEvChargingStation', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :attachment, as: 'attachment', class: Google::Apis::CivicinfoV2::GeostoreAttachmentsAttachmentProto, decorator: Google::Apis::CivicinfoV2::GeostoreAttachmentsAttachmentProto::Representation
      
          collection :attribute, as: 'attribute', class: Google::Apis::CivicinfoV2::GeostoreAttributeProto, decorator: Google::Apis::CivicinfoV2::GeostoreAttributeProto::Representation
      
          property :best_locale, as: 'bestLocale', class: Google::Apis::CivicinfoV2::GeostoreBestLocaleProto, decorator: Google::Apis::CivicinfoV2::GeostoreBestLocaleProto::Representation
      
          property :border, as: 'border', class: Google::Apis::CivicinfoV2::GeostoreBorderProto, decorator: Google::Apis::CivicinfoV2::GeostoreBorderProto::Representation
      
          property :bound, as: 'bound', class: Google::Apis::CivicinfoV2::GeostoreRectProto, decorator: Google::Apis::CivicinfoV2::GeostoreRectProto::Representation
      
          property :building, as: 'building', class: Google::Apis::CivicinfoV2::GeostoreBuildingProto, decorator: Google::Apis::CivicinfoV2::GeostoreBuildingProto::Representation
      
          property :business_chain, as: 'businessChain', class: Google::Apis::CivicinfoV2::GeostoreBusinessChainProto, decorator: Google::Apis::CivicinfoV2::GeostoreBusinessChainProto::Representation
      
          property :center, as: 'center', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          collection :child, as: 'child', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :covering, as: 'covering', class: Google::Apis::CivicinfoV2::GeostoreCellCoveringProto, decorator: Google::Apis::CivicinfoV2::GeostoreCellCoveringProto::Representation
      
          property :data_source, as: 'dataSource', class: Google::Apis::CivicinfoV2::GeostoreDataSourceProto, decorator: Google::Apis::CivicinfoV2::GeostoreDataSourceProto::Representation
      
          property :detailed3d_model, as: 'detailed3dModel', class: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto::Representation
      
          property :display_data, as: 'displayData', class: Google::Apis::CivicinfoV2::GeostoreDisplayDataProto, decorator: Google::Apis::CivicinfoV2::GeostoreDisplayDataProto::Representation
      
          property :disputed_area, as: 'disputedArea', class: Google::Apis::CivicinfoV2::GeostoreDisputedAreaProto, decorator: Google::Apis::CivicinfoV2::GeostoreDisputedAreaProto::Representation
      
          property :doodle, as: 'doodle', class: Google::Apis::CivicinfoV2::GeostoreDoodleProto, decorator: Google::Apis::CivicinfoV2::GeostoreDoodleProto::Representation
      
          property :elevation, as: 'elevation', class: Google::Apis::CivicinfoV2::GeostoreElevationProto, decorator: Google::Apis::CivicinfoV2::GeostoreElevationProto::Representation
      
          property :elevation_model, as: 'elevationModel', class: Google::Apis::CivicinfoV2::GeostoreElevationModelProto, decorator: Google::Apis::CivicinfoV2::GeostoreElevationModelProto::Representation
      
          property :entrance, as: 'entrance', class: Google::Apis::CivicinfoV2::GeostoreEntranceProto, decorator: Google::Apis::CivicinfoV2::GeostoreEntranceProto::Representation
      
          property :establishment, as: 'establishment', class: Google::Apis::CivicinfoV2::GeostoreEstablishmentProto, decorator: Google::Apis::CivicinfoV2::GeostoreEstablishmentProto::Representation
      
          property :ev_charger, as: 'evCharger', class: Google::Apis::CivicinfoV2::GeostoreEvChargerProto, decorator: Google::Apis::CivicinfoV2::GeostoreEvChargerProto::Representation
      
          property :ev_station, as: 'evStation', class: Google::Apis::CivicinfoV2::GeostoreEvStationProto, decorator: Google::Apis::CivicinfoV2::GeostoreEvStationProto::Representation
      
          collection :exempt_regulated_area, as: 'exemptRegulatedArea', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :existence_confirmations, as: 'existenceConfirmations', class: Google::Apis::CivicinfoV2::GeostoreExistenceConfirmationProto, decorator: Google::Apis::CivicinfoV2::GeostoreExistenceConfirmationProto::Representation
      
          collection :experimental_data, as: 'experimentalData'
          collection :feature_originators, as: 'featureOriginators', class: Google::Apis::CivicinfoV2::GeostoreDataAgentProto, decorator: Google::Apis::CivicinfoV2::GeostoreDataAgentProto::Representation
      
          property :future_geometry, as: 'futureGeometry', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :future_geometry_for, as: 'futureGeometryFor', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :geometry3d, as: 'geometry3d', class: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto::Representation
      
          property :geometry_precision_meters, as: 'geometryPrecisionMeters'
          property :geopolitical, as: 'geopolitical', class: Google::Apis::CivicinfoV2::GeostoreGeopoliticalProto, decorator: Google::Apis::CivicinfoV2::GeostoreGeopoliticalProto::Representation
      
          property :geopolitical_geometry, as: 'geopoliticalGeometry', class: Google::Apis::CivicinfoV2::GeostoreGeopoliticalGeometryProto, decorator: Google::Apis::CivicinfoV2::GeostoreGeopoliticalGeometryProto::Representation
      
          collection :html_text, as: 'htmlText', class: Google::Apis::CivicinfoV2::GeostoreHtmlTextProto, decorator: Google::Apis::CivicinfoV2::GeostoreHtmlTextProto::Representation
      
          property :id, as: 'id', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :inferred_geometry, as: 'inferredGeometry', class: Google::Apis::CivicinfoV2::GeostoreInferredGeometryProto, decorator: Google::Apis::CivicinfoV2::GeostoreInferredGeometryProto::Representation
      
          property :interior_covering, as: 'interiorCovering', class: Google::Apis::CivicinfoV2::GeostoreCellCoveringProto, decorator: Google::Apis::CivicinfoV2::GeostoreCellCoveringProto::Representation
      
          property :internal, as: 'internal', class: Google::Apis::CivicinfoV2::GeostoreInternalFeatureProto, decorator: Google::Apis::CivicinfoV2::GeostoreInternalFeatureProto::Representation
      
          property :intersection, as: 'intersection', class: Google::Apis::CivicinfoV2::GeostoreIntersectionProto, decorator: Google::Apis::CivicinfoV2::GeostoreIntersectionProto::Representation
      
          property :intersection_group, as: 'intersectionGroup', class: Google::Apis::CivicinfoV2::GeostoreIntersectionGroupProto, decorator: Google::Apis::CivicinfoV2::GeostoreIntersectionGroupProto::Representation
      
          collection :kg_property, as: 'kgProperty', class: Google::Apis::CivicinfoV2::FreebasePropertyValue, decorator: Google::Apis::CivicinfoV2::FreebasePropertyValue::Representation
      
          property :knowledge_graph_reference, as: 'knowledgeGraphReference', class: Google::Apis::CivicinfoV2::GeostoreKnowledgeGraphReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreKnowledgeGraphReferenceProto::Representation
      
          property :land_use, as: 'landUse', class: Google::Apis::CivicinfoV2::GeostoreLandUseProto, decorator: Google::Apis::CivicinfoV2::GeostoreLandUseProto::Representation
      
          property :lane_marker, as: 'laneMarker', class: Google::Apis::CivicinfoV2::GeostoreLaneMarkerProto, decorator: Google::Apis::CivicinfoV2::GeostoreLaneMarkerProto::Representation
      
          property :level, as: 'level', class: Google::Apis::CivicinfoV2::GeostoreLevelProto, decorator: Google::Apis::CivicinfoV2::GeostoreLevelProto::Representation
      
          property :locale, as: 'locale', class: Google::Apis::CivicinfoV2::GeostoreLocaleProto, decorator: Google::Apis::CivicinfoV2::GeostoreLocaleProto::Representation
      
          property :logical_border, as: 'logicalBorder', class: Google::Apis::CivicinfoV2::GeostoreLogicalBorderProto, decorator: Google::Apis::CivicinfoV2::GeostoreLogicalBorderProto::Representation
      
          property :median, as: 'median', class: Google::Apis::CivicinfoV2::GeostoreMedianProto, decorator: Google::Apis::CivicinfoV2::GeostoreMedianProto::Representation
      
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFeatureMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureMetadataProto::Representation
      
          collection :name, as: 'name', class: Google::Apis::CivicinfoV2::GeostoreNameProto, decorator: Google::Apis::CivicinfoV2::GeostoreNameProto::Representation
      
          property :operations, as: 'operations', class: Google::Apis::CivicinfoV2::GeostoreOperationsProto, decorator: Google::Apis::CivicinfoV2::GeostoreOperationsProto::Representation
      
          property :original_id, as: 'originalId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :parent, as: 'parent', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :parking, as: 'parking', class: Google::Apis::CivicinfoV2::GeostoreParkingProto, decorator: Google::Apis::CivicinfoV2::GeostoreParkingProto::Representation
      
          collection :point, as: 'point', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          property :political, as: 'political', class: Google::Apis::CivicinfoV2::GeostorePoliticalProto, decorator: Google::Apis::CivicinfoV2::GeostorePoliticalProto::Representation
      
          collection :polygon, as: 'polygon', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
          property :polygon_for_display, as: 'polygonForDisplay', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
          collection :polyline, as: 'polyline', class: Google::Apis::CivicinfoV2::GeostorePolyLineProto, decorator: Google::Apis::CivicinfoV2::GeostorePolyLineProto::Representation
      
          property :pose, as: 'pose', class: Google::Apis::CivicinfoV2::GeostorePoseProto, decorator: Google::Apis::CivicinfoV2::GeostorePoseProto::Representation
      
          property :preferred_viewport, as: 'preferredViewport', class: Google::Apis::CivicinfoV2::GeostoreRectProto, decorator: Google::Apis::CivicinfoV2::GeostoreRectProto::Representation
      
          collection :property_value_status, as: 'propertyValueStatus', class: Google::Apis::CivicinfoV2::GeostorePropertyValueStatusProto, decorator: Google::Apis::CivicinfoV2::GeostorePropertyValueStatusProto::Representation
      
          collection :protected_field_containers, as: 'protectedFieldContainers', class: Google::Apis::CivicinfoV2::GeostoreProtectedFieldContainerProto, decorator: Google::Apis::CivicinfoV2::GeostoreProtectedFieldContainerProto::Representation
      
          property :rank, as: 'rank'
          property :rank_details, as: 'rankDetails', class: Google::Apis::CivicinfoV2::GeostoreRankDetailsProto, decorator: Google::Apis::CivicinfoV2::GeostoreRankDetailsProto::Representation
      
          property :raw_gconcept_instance_container, as: 'rawGconceptInstanceContainer', class: Google::Apis::CivicinfoV2::GeostoreOntologyRawGConceptInstanceContainerProto, decorator: Google::Apis::CivicinfoV2::GeostoreOntologyRawGConceptInstanceContainerProto::Representation
      
          property :regulated_area, as: 'regulatedArea', class: Google::Apis::CivicinfoV2::GeostoreRegulatedAreaProto, decorator: Google::Apis::CivicinfoV2::GeostoreRegulatedAreaProto::Representation
      
          collection :related_border, as: 'relatedBorder', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :related_entrance, as: 'relatedEntrance', class: Google::Apis::CivicinfoV2::GeostoreEntranceReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreEntranceReferenceProto::Representation
      
          collection :related_feature, as: 'relatedFeature', class: Google::Apis::CivicinfoV2::GeostoreRelationProto, decorator: Google::Apis::CivicinfoV2::GeostoreRelationProto::Representation
      
          collection :related_terminal_point, as: 'relatedTerminalPoint', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :related_timezone, as: 'relatedTimezone', class: Google::Apis::CivicinfoV2::GeostoreTimezoneProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimezoneProto::Representation
      
          property :restriction_group, as: 'restrictionGroup', class: Google::Apis::CivicinfoV2::GeostoreRestrictionGroupProto, decorator: Google::Apis::CivicinfoV2::GeostoreRestrictionGroupProto::Representation
      
          property :road_disruption, as: 'roadDisruption', class: Google::Apis::CivicinfoV2::GeostoreRoadDisruptionProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadDisruptionProto::Representation
      
          property :road_monitor, as: 'roadMonitor', class: Google::Apis::CivicinfoV2::GeostoreRoadMonitorProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadMonitorProto::Representation
      
          property :route, as: 'route', class: Google::Apis::CivicinfoV2::GeostoreRouteProto, decorator: Google::Apis::CivicinfoV2::GeostoreRouteProto::Representation
      
          property :school_district, as: 'schoolDistrict', class: Google::Apis::CivicinfoV2::GeostoreSchoolDistrictProto, decorator: Google::Apis::CivicinfoV2::GeostoreSchoolDistrictProto::Representation
      
          property :segment, as: 'segment', class: Google::Apis::CivicinfoV2::GeostoreSegmentProto, decorator: Google::Apis::CivicinfoV2::GeostoreSegmentProto::Representation
      
          property :segment_path, as: 'segmentPath', class: Google::Apis::CivicinfoV2::GeostoreSegmentPathProto, decorator: Google::Apis::CivicinfoV2::GeostoreSegmentPathProto::Representation
      
          collection :separated_claims, as: 'separatedClaims', class: Google::Apis::CivicinfoV2::GeostoreClaimProto, decorator: Google::Apis::CivicinfoV2::GeostoreClaimProto::Representation
      
          property :sign, as: 'sign', class: Google::Apis::CivicinfoV2::GeostoreRoadSignProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadSignProto::Representation
      
          property :signpost, as: 'signpost', class: Google::Apis::CivicinfoV2::GeostoreSignpostProto, decorator: Google::Apis::CivicinfoV2::GeostoreSignpostProto::Representation
      
          property :ski_boundary, as: 'skiBoundary', class: Google::Apis::CivicinfoV2::GeostoreSkiBoundaryProto, decorator: Google::Apis::CivicinfoV2::GeostoreSkiBoundaryProto::Representation
      
          property :ski_lift, as: 'skiLift', class: Google::Apis::CivicinfoV2::GeostoreSkiLiftProto, decorator: Google::Apis::CivicinfoV2::GeostoreSkiLiftProto::Representation
      
          property :ski_trail, as: 'skiTrail', class: Google::Apis::CivicinfoV2::GeostoreSkiTrailProto, decorator: Google::Apis::CivicinfoV2::GeostoreSkiTrailProto::Representation
      
          property :social_reference, as: 'socialReference', class: Google::Apis::CivicinfoV2::GeostoreSocialReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreSocialReferenceProto::Representation
      
          collection :source_info, as: 'sourceInfo', class: Google::Apis::CivicinfoV2::GeostoreSourceInfoProto, decorator: Google::Apis::CivicinfoV2::GeostoreSourceInfoProto::Representation
      
          collection :source_tied_claims, as: 'sourceTiedClaims', class: Google::Apis::CivicinfoV2::GeostoreClaimProto, decorator: Google::Apis::CivicinfoV2::GeostoreClaimProto::Representation
      
          property :status, as: 'status', class: Google::Apis::CivicinfoV2::GeostoreExistenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreExistenceProto::Representation
      
          collection :storefront_geometry, as: 'storefrontGeometry', class: Google::Apis::CivicinfoV2::GeostoreAnchoredGeometryProto, decorator: Google::Apis::CivicinfoV2::GeostoreAnchoredGeometryProto::Representation
      
          property :storefront_geometry_model, as: 'storefrontGeometryModel', class: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto::Representation
      
          property :synthetic_geometry, as: 'syntheticGeometry'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :three_dim_model, as: 'threeDimModel', class: Google::Apis::CivicinfoV2::GeostoreThreeDimensionalModelProto, decorator: Google::Apis::CivicinfoV2::GeostoreThreeDimensionalModelProto::Representation
      
          property :toll_cluster, as: 'tollCluster', class: Google::Apis::CivicinfoV2::GeostoreTollClusterProto, decorator: Google::Apis::CivicinfoV2::GeostoreTollClusterProto::Representation
      
          property :toll_path, as: 'tollPath', class: Google::Apis::CivicinfoV2::GeostoreTollPathProto, decorator: Google::Apis::CivicinfoV2::GeostoreTollPathProto::Representation
      
          collection :track, as: 'track', class: Google::Apis::CivicinfoV2::GeostoreTrackProto, decorator: Google::Apis::CivicinfoV2::GeostoreTrackProto::Representation
      
          property :transit_line, as: 'transitLine', class: Google::Apis::CivicinfoV2::GeostoreTransitLineProto, decorator: Google::Apis::CivicinfoV2::GeostoreTransitLineProto::Representation
      
          property :transit_line_variant, as: 'transitLineVariant', class: Google::Apis::CivicinfoV2::GeostoreTransitLineVariantProto, decorator: Google::Apis::CivicinfoV2::GeostoreTransitLineVariantProto::Representation
      
          property :transit_station, as: 'transitStation', class: Google::Apis::CivicinfoV2::GeostoreTransitStationProto, decorator: Google::Apis::CivicinfoV2::GeostoreTransitStationProto::Representation
      
          property :type, as: 'type'
          property :vertical_ordering, as: 'verticalOrdering', class: Google::Apis::CivicinfoV2::GeostoreVerticalOrderingProto, decorator: Google::Apis::CivicinfoV2::GeostoreVerticalOrderingProto::Representation
      
          property :visualization_area, as: 'visualizationArea', class: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto::Representation
      
          property :water_removed_polygon, as: 'waterRemovedPolygon', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
          collection :website, as: 'website', class: Google::Apis::CivicinfoV2::GeostoreUrlProto, decorator: Google::Apis::CivicinfoV2::GeostoreUrlProto::Representation
      
        end
      end
      
      class GeostoreFeatureReplacementInfoProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :derived_from, as: 'derivedFrom', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :replaced_by, as: 'replacedBy', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreFieldMetadataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :internal, as: 'internal', class: Google::Apis::CivicinfoV2::GeostoreInternalFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreInternalFieldMetadataProto::Representation
      
        end
      end
      
      class GeostoreFieldProvenance
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :field_path, as: 'fieldPath', class: Google::Apis::CivicinfoV2::GeostoreStableFieldPathProto, decorator: Google::Apis::CivicinfoV2::GeostoreStableFieldPathProto::Representation
      
          property :provenance, as: 'provenance', class: Google::Apis::CivicinfoV2::GeostoreProvenanceProto, decorator: Google::Apis::CivicinfoV2::GeostoreProvenanceProto::Representation
      
        end
      end
      
      class GeostoreFieldWithRightsProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :attribute_id, as: 'attributeId'
          property :feature_property_id, as: 'featurePropertyId', class: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto::Representation
      
          property :field_type, as: 'fieldType'
          property :min_rights_level, as: 'minRightsLevel'
        end
      end
      
      class GeostoreFlowLineProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :curvature, as: 'curvature', class: Google::Apis::CivicinfoV2::GeostoreCurvatureProto, decorator: Google::Apis::CivicinfoV2::GeostoreCurvatureProto::Representation
      
          property :track, as: 'track', class: Google::Apis::CivicinfoV2::GeostoreTrackProto, decorator: Google::Apis::CivicinfoV2::GeostoreTrackProto::Representation
      
        end
      end
      
      class GeostoreFoodMenuItemOptionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :allergen_absent, as: 'allergenAbsent'
          collection :allergen_present, as: 'allergenPresent'
          property :calories, as: 'calories'
          collection :ingredients, as: 'ingredients', class: Google::Apis::CivicinfoV2::GeostoreIngredient, decorator: Google::Apis::CivicinfoV2::GeostoreIngredient::Representation
      
          collection :media, as: 'media', class: Google::Apis::CivicinfoV2::GeostoreMediaItemProto, decorator: Google::Apis::CivicinfoV2::GeostoreMediaItemProto::Representation
      
          collection :name_info, as: 'nameInfo', class: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto::Representation
      
          property :nutrition_facts, as: 'nutritionFacts', class: Google::Apis::CivicinfoV2::GeostorePriceInfoFoodNutritionFacts, decorator: Google::Apis::CivicinfoV2::GeostorePriceInfoFoodNutritionFacts::Representation
      
          property :portion_size, as: 'portionSize', class: Google::Apis::CivicinfoV2::GeostorePortionSize, decorator: Google::Apis::CivicinfoV2::GeostorePortionSize::Representation
      
          collection :preparation_methods, as: 'preparationMethods'
          property :price, as: 'price', class: Google::Apis::CivicinfoV2::GeostorePriceRangeProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceRangeProto::Representation
      
          collection :restriction, as: 'restriction'
          property :serves_num_people, as: 'servesNumPeople'
          property :spiciness, as: 'spiciness'
        end
      end
      
      class GeostoreFoodMenuItemProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :item_option, as: 'itemOption', class: Google::Apis::CivicinfoV2::GeostoreFoodMenuItemOptionProto, decorator: Google::Apis::CivicinfoV2::GeostoreFoodMenuItemOptionProto::Representation
      
          collection :name_info, as: 'nameInfo', class: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto::Representation
      
        end
      end
      
      class GeostoreGConceptInstanceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :gconcept_id, as: 'gconceptId'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :prominence, as: 'prominence'
        end
      end
      
      class GeostoreGelfsLocationIdProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :country_code, as: 'countryCode'
          property :location_id, as: 'locationId'
          property :provider_id, as: 'providerId'
        end
      end
      
      class GeostoreGeometry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lod, as: 'lod'
          property :multipoint, as: 'multipoint', class: Google::Apis::CivicinfoV2::GeostoreMultiPoint, decorator: Google::Apis::CivicinfoV2::GeostoreMultiPoint::Representation
      
          property :multisurface, as: 'multisurface', class: Google::Apis::CivicinfoV2::GeostoreMultiSurface, decorator: Google::Apis::CivicinfoV2::GeostoreMultiSurface::Representation
      
          collection :semantics, as: 'semantics', class: Google::Apis::CivicinfoV2::GeostoreSemantic, decorator: Google::Apis::CivicinfoV2::GeostoreSemantic::Representation
      
          property :solid, as: 'solid', class: Google::Apis::CivicinfoV2::GeostoreSolid, decorator: Google::Apis::CivicinfoV2::GeostoreSolid::Representation
      
        end
      end
      
      class GeostoreGeometryComposition
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :excludes_geometry_of, as: 'excludesGeometryOf', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :includes_geometry_of, as: 'includesGeometryOf', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreGeometryStoreReferenceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :footprint, :base64 => true, as: 'footprint'
          property :geometry, as: 'geometry', class: Google::Apis::CivicinfoV2::GeostoreCityJsonProto, decorator: Google::Apis::CivicinfoV2::GeostoreCityJsonProto::Representation
      
          property :geometry_id, as: 'geometryId'
        end
      end
      
      class GeostoreGeopoliticalGeometryProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :rest_of_world_polygon, as: 'restOfWorldPolygon', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
          property :self_polygon, as: 'selfPolygon', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
        end
      end
      
      class GeostoreGeopoliticalProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :conveys_attribution_to, as: 'conveysAttributionTo'
          collection :region_specific_name, as: 'regionSpecificName', class: Google::Apis::CivicinfoV2::GeostoreRegionSpecificNameProto, decorator: Google::Apis::CivicinfoV2::GeostoreRegionSpecificNameProto::Representation
      
          collection :regional_polygon_adjustment, as: 'regionalPolygonAdjustment', class: Google::Apis::CivicinfoV2::GeostoreRegionalPolygonAdjustmentProto, decorator: Google::Apis::CivicinfoV2::GeostoreRegionalPolygonAdjustmentProto::Representation
      
          collection :regional_polygon_composing_claims, as: 'regionalPolygonComposingClaims', class: Google::Apis::CivicinfoV2::GeostoreRegionalPolygonComposingClaimsProto, decorator: Google::Apis::CivicinfoV2::GeostoreRegionalPolygonComposingClaimsProto::Representation
      
        end
      end
      
      class GeostoreGradeLevelProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :index, as: 'index'
          property :level, as: 'level'
        end
      end
      
      class GeostoreHtmlTextProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :text, as: 'text', class: Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto, decorator: Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto::Representation
      
          property :type, as: 'type'
        end
      end
      
      class GeostoreIndexedComponentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :begin_fraction, as: 'beginFraction'
          property :end_fraction, as: 'endFraction'
          property :index, as: 'index'
          property :segment, as: 'segment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreIndexedTollCluster
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cluster, as: 'cluster', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :index, as: 'index'
        end
      end
      
      class GeostoreInferredGeometryProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :defines_geometry_for, as: 'definesGeometryFor', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :geometry_composition, as: 'geometryComposition', class: Google::Apis::CivicinfoV2::GeostoreGeometryComposition, decorator: Google::Apis::CivicinfoV2::GeostoreGeometryComposition::Representation
      
        end
      end
      
      class GeostoreIngredient
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :name_info, as: 'nameInfo', class: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto::Representation
      
        end
      end
      
      class GeostoreInternalFeatureProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :polygon_shape_id, as: 'polygonShapeId'
          collection :protected_field_handles, as: 'protectedFieldHandles', class: Google::Apis::CivicinfoV2::GeostoreProtectedFieldHandleProto, decorator: Google::Apis::CivicinfoV2::GeostoreProtectedFieldHandleProto::Representation
      
          property :rest_of_world_polygon_shape_id, as: 'restOfWorldPolygonShapeId'
          property :rights_status, as: 'rightsStatus', class: Google::Apis::CivicinfoV2::GeostoreRightsStatusProto, decorator: Google::Apis::CivicinfoV2::GeostoreRightsStatusProto::Representation
      
          property :self_polygon_shape_id, as: 'selfPolygonShapeId'
          property :water_removed_polygon_shape_id, as: 'waterRemovedPolygonShapeId'
        end
      end
      
      class GeostoreInternalFieldMetadataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_auto, as: 'isAuto'
          property :source_summary, as: 'sourceSummary', class: Google::Apis::CivicinfoV2::GeostoreInternalSourceSummaryProto, decorator: Google::Apis::CivicinfoV2::GeostoreInternalSourceSummaryProto::Representation
      
        end
      end
      
      class GeostoreInternalSegmentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :travel_allowance, as: 'travelAllowance', class: Google::Apis::CivicinfoV2::GeostoreRestrictionProto, decorator: Google::Apis::CivicinfoV2::GeostoreRestrictionProto::Representation
      
        end
      end
      
      class GeostoreInternalSourceSummaryProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dataset, as: 'dataset'
          property :provider, as: 'provider'
        end
      end
      
      class GeostoreIntersectionGroupProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :child_group, as: 'childGroup', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :group_type, as: 'groupType'
          collection :intersection, as: 'intersection', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :parent_group, as: 'parentGroup', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreIntersectionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :intersection_group, as: 'intersectionGroup', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :out_segment, as: 'outSegment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :segment, as: 'segment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :toll_cluster, as: 'tollCluster', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreIntersectionTraversalProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :from_segment, as: 'fromSegment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :intersection_group, as: 'intersectionGroup', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :to_segment, as: 'toSegment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreJobMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :duration, as: 'duration'
          collection :job_related_categories, as: 'jobRelatedCategories', class: Google::Apis::CivicinfoV2::GeostoreJobRelatedCategory, decorator: Google::Apis::CivicinfoV2::GeostoreJobRelatedCategory::Representation
      
          property :job_type_id, as: 'jobTypeId'
          property :job_type_mid, as: 'jobTypeMid'
        end
      end
      
      class GeostoreJobRelatedCategory
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :gcid, as: 'gcid'
          property :language, as: 'language'
          property :name, as: 'name'
        end
      end
      
      class GeostoreKnowledgeGraphReferenceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
        end
      end
      
      class GeostoreLandUseProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :land_use_category, as: 'landUseCategory'
        end
      end
      
      class GeostoreLandmarkReferenceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_type, as: 'featureType'
          property :landmark, as: 'landmark', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :travel_mode, as: 'travelMode'
        end
      end
      
      class GeostoreLaneConnection
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :bounding_marker, as: 'boundingMarker', class: Google::Apis::CivicinfoV2::GeostoreBoundingMarkerProto, decorator: Google::Apis::CivicinfoV2::GeostoreBoundingMarkerProto::Representation
      
          property :connection_token, as: 'connectionToken'
          property :curve, as: 'curve', class: Google::Apis::CivicinfoV2::GeostoreCurveConnectionProto, decorator: Google::Apis::CivicinfoV2::GeostoreCurveConnectionProto::Representation
      
          property :flow, as: 'flow', class: Google::Apis::CivicinfoV2::GeostoreFlowLineProto, decorator: Google::Apis::CivicinfoV2::GeostoreFlowLineProto::Representation
      
          property :lane_connection_id, :numeric_string => true, as: 'laneConnectionId'
          property :lane_id, :numeric_string => true, as: 'laneId'
          property :lane_number, as: 'laneNumber'
          property :primary_connection, as: 'primaryConnection'
          property :segment, as: 'segment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :yield_to_other_connections, as: 'yieldToOtherConnections'
        end
      end
      
      class GeostoreLaneMarkerProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :barrier_materials, as: 'barrierMaterials', class: Google::Apis::CivicinfoV2::GeostoreBarrierLogicalMaterialProto, decorator: Google::Apis::CivicinfoV2::GeostoreBarrierLogicalMaterialProto::Representation
      
          property :crossing_pattern, as: 'crossingPattern', class: Google::Apis::CivicinfoV2::GeostoreCrossingStripePatternProto, decorator: Google::Apis::CivicinfoV2::GeostoreCrossingStripePatternProto::Representation
      
          property :linear_pattern, as: 'linearPattern', class: Google::Apis::CivicinfoV2::GeostoreLinearStripePatternProto, decorator: Google::Apis::CivicinfoV2::GeostoreLinearStripePatternProto::Representation
      
        end
      end
      
      class GeostoreLaneProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :bounding_marker, as: 'boundingMarker', class: Google::Apis::CivicinfoV2::GeostoreBoundingMarkerProto, decorator: Google::Apis::CivicinfoV2::GeostoreBoundingMarkerProto::Representation
      
          property :conjoined_category, as: 'conjoinedCategory'
          property :distance_to_next_lane, as: 'distanceToNextLane'
          property :flow, as: 'flow', class: Google::Apis::CivicinfoV2::GeostoreFlowLineProto, decorator: Google::Apis::CivicinfoV2::GeostoreFlowLineProto::Representation
      
          collection :lane_connection, as: 'laneConnection', class: Google::Apis::CivicinfoV2::GeostoreLaneConnection, decorator: Google::Apis::CivicinfoV2::GeostoreLaneConnection::Representation
      
          property :lane_divider_crossing, as: 'laneDividerCrossing'
          property :lane_follows_segment_begin_fraction, as: 'laneFollowsSegmentBeginFraction'
          property :lane_follows_segment_end_fraction, as: 'laneFollowsSegmentEndFraction'
          property :lane_id, :numeric_string => true, as: 'laneId'
          property :lane_number, as: 'laneNumber'
          property :lane_token, as: 'laneToken'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :outer_lane_divider_crossing, as: 'outerLaneDividerCrossing'
          collection :pavement_legends, as: 'pavementLegends', class: Google::Apis::CivicinfoV2::GeostorePavementLegendProto, decorator: Google::Apis::CivicinfoV2::GeostorePavementLegendProto::Representation
      
          collection :restriction, as: 'restriction', class: Google::Apis::CivicinfoV2::GeostoreRestrictionProto, decorator: Google::Apis::CivicinfoV2::GeostoreRestrictionProto::Representation
      
          property :shared, as: 'shared'
          property :sometimes_drivable_shoulder, as: 'sometimesDrivableShoulder'
          collection :stop_line, as: 'stopLine', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :surface, as: 'surface'
          collection :toll_payments, as: 'tollPayments', class: Google::Apis::CivicinfoV2::GeostoreTollPayment, decorator: Google::Apis::CivicinfoV2::GeostoreTollPayment::Representation
      
          collection :traffic_flow_adjustments, as: 'trafficFlowAdjustments', class: Google::Apis::CivicinfoV2::GeostoreTrafficFlowAdjustment, decorator: Google::Apis::CivicinfoV2::GeostoreTrafficFlowAdjustment::Representation
      
          property :type, as: 'type'
          property :width, as: 'width'
        end
      end
      
      class GeostoreLanguageTaggedTextProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language, as: 'language'
          property :text, as: 'text'
        end
      end
      
      class GeostoreLevelProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :building, as: 'building', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :number, as: 'number'
        end
      end
      
      class GeostoreLinearStripePatternProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :line, as: 'line', class: Google::Apis::CivicinfoV2::GeostorePhysicalLineProto, decorator: Google::Apis::CivicinfoV2::GeostorePhysicalLineProto::Representation
      
        end
      end
      
      class GeostoreLocaleLanguageProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language, as: 'language'
          property :official, as: 'official'
          property :preference, as: 'preference'
          property :speaking_percent, as: 'speakingPercent'
          property :writing_percent, as: 'writingPercent'
        end
      end
      
      class GeostoreLocaleProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :language, as: 'language', class: Google::Apis::CivicinfoV2::GeostoreLocaleLanguageProto, decorator: Google::Apis::CivicinfoV2::GeostoreLocaleLanguageProto::Representation
      
          property :localization_policy_id, as: 'localizationPolicyId'
        end
      end
      
      class GeostoreLogicalBorderProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :border_segment, as: 'borderSegment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :status, as: 'status'
          collection :viewer_region_code, as: 'viewerRegionCode'
        end
      end
      
      class GeostoreMaterial
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :diffuse_color, as: 'diffuseColor', class: Google::Apis::CivicinfoV2::GeostoreRgbColor, decorator: Google::Apis::CivicinfoV2::GeostoreRgbColor::Representation
      
          property :is_smooth, as: 'isSmooth'
          property :name, as: 'name'
          property :shininess, as: 'shininess'
          property :transparency, as: 'transparency'
        end
      end
      
      class GeostoreMaterialSpec
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :materials_index, as: 'materialsIndex'
        end
      end
      
      class GeostoreMediaItemProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :google_url, as: 'googleUrl'
          property :media_format, as: 'mediaFormat'
          property :media_key, as: 'mediaKey'
          property :media_size, as: 'mediaSize', class: Google::Apis::CivicinfoV2::GeostoreMediaSize, decorator: Google::Apis::CivicinfoV2::GeostoreMediaSize::Representation
      
        end
      end
      
      class GeostoreMediaSize
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :original_height_px, as: 'originalHeightPx'
          property :original_width_px, as: 'originalWidthPx'
        end
      end
      
      class GeostoreMedianProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :geometry_segment_loop, as: 'geometrySegmentLoop', class: Google::Apis::CivicinfoV2::GeostoreSegmentLoopProto, decorator: Google::Apis::CivicinfoV2::GeostoreSegmentLoopProto::Representation
      
        end
      end
      
      class GeostoreMultiPoint
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :x_indices, as: 'xIndices'
        end
      end
      
      class GeostoreMultiSurface
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :surfaces, as: 'surfaces', class: Google::Apis::CivicinfoV2::GeostoreSurface, decorator: Google::Apis::CivicinfoV2::GeostoreSurface::Representation
      
        end
      end
      
      class GeostoreNameProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :flag, as: 'flag'
          property :language, as: 'language'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :raw_text, as: 'rawText'
          property :short_text, as: 'shortText'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :text, as: 'text'
        end
      end
      
      class GeostoreNutritionFact
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lower_amount, as: 'lowerAmount'
          property :unit, as: 'unit'
          property :upper_amount, as: 'upperAmount'
        end
      end
      
      class GeostoreOntologyRawGConceptInstanceContainerProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :instance, as: 'instance', class: Google::Apis::CivicinfoV2::GeostoreOntologyRawGConceptInstanceProto, decorator: Google::Apis::CivicinfoV2::GeostoreOntologyRawGConceptInstanceProto::Representation
      
        end
      end
      
      class GeostoreOntologyRawGConceptInstanceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :instance, as: 'instance', class: Google::Apis::CivicinfoV2::GeostoreGConceptInstanceProto, decorator: Google::Apis::CivicinfoV2::GeostoreGConceptInstanceProto::Representation
      
          property :is_added_by_edit, as: 'isAddedByEdit'
          property :is_inferred, as: 'isInferred'
          property :provider, as: 'provider'
          property :source_dataset, as: 'sourceDataset'
        end
      end
      
      class GeostoreOpeningHoursProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :exception, as: 'exception', class: Google::Apis::CivicinfoV2::GeostoreExceptionalHoursProto, decorator: Google::Apis::CivicinfoV2::GeostoreExceptionalHoursProto::Representation
      
          property :regular_hours, as: 'regularHours', class: Google::Apis::CivicinfoV2::GeostoreBusinessHoursProto, decorator: Google::Apis::CivicinfoV2::GeostoreBusinessHoursProto::Representation
      
        end
      end
      
      class GeostoreOperationsProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :temporary_closure, as: 'temporaryClosure', class: Google::Apis::CivicinfoV2::GeostoreTemporaryClosureProto, decorator: Google::Apis::CivicinfoV2::GeostoreTemporaryClosureProto::Representation
      
        end
      end
      
      class GeostoreOperatorUidProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :operator_id, as: 'operatorId'
          property :uid, as: 'uid'
        end
      end
      
      class GeostoreOverrideBorderStatusProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :country_code, as: 'countryCode'
          property :status, as: 'status'
        end
      end
      
      class GeostorePaintedElementLogicalColorProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :color, as: 'color'
        end
      end
      
      class GeostoreParkingAllowanceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :allowance_type, as: 'allowanceType'
          property :is_discount, as: 'isDiscount'
          collection :min_purchase_for_validation, as: 'minPurchaseForValidation', class: Google::Apis::CivicinfoV2::FreebaseTopic, decorator: Google::Apis::CivicinfoV2::FreebaseTopic::Representation
      
          collection :permit_type, as: 'permitType', class: Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto, decorator: Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto::Representation
      
          collection :service_type, as: 'serviceType'
          collection :time_based_rate, as: 'timeBasedRate', class: Google::Apis::CivicinfoV2::GeostoreTimeBasedRateProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeBasedRateProto::Representation
      
          property :vehicle_type, as: 'vehicleType'
        end
      end
      
      class GeostoreParkingAssociationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :associated_parking_feature, as: 'associatedParkingFeature', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :is_onsite, as: 'isOnsite'
        end
      end
      
      class GeostoreParkingProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :allowance, as: 'allowance', class: Google::Apis::CivicinfoV2::GeostoreParkingAllowanceProto, decorator: Google::Apis::CivicinfoV2::GeostoreParkingAllowanceProto::Representation
      
          property :opening_hours, as: 'openingHours', class: Google::Apis::CivicinfoV2::GeostoreOpeningHoursProto, decorator: Google::Apis::CivicinfoV2::GeostoreOpeningHoursProto::Representation
      
          collection :parking_association, as: 'parkingAssociation', class: Google::Apis::CivicinfoV2::GeostoreParkingAssociationProto, decorator: Google::Apis::CivicinfoV2::GeostoreParkingAssociationProto::Representation
      
          property :parking_available, as: 'parkingAvailable'
          collection :parking_provider_feature, as: 'parkingProviderFeature', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :restriction, as: 'restriction', class: Google::Apis::CivicinfoV2::GeostoreParkingRestrictionProto, decorator: Google::Apis::CivicinfoV2::GeostoreParkingRestrictionProto::Representation
      
        end
      end
      
      class GeostoreParkingRestrictionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :restricted_hours, as: 'restrictedHours', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          property :restriction_type, as: 'restrictionType'
          collection :service_type, as: 'serviceType'
          collection :vehicle_type, as: 'vehicleType'
        end
      end
      
      class GeostorePavementLegendProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :pavement_legend_id, :numeric_string => true, as: 'pavementLegendId'
          property :start_fraction, as: 'startFraction'
          property :text, as: 'text'
          property :type, as: 'type'
        end
      end
      
      class GeostorePeakProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :prominence_meters, as: 'prominenceMeters'
        end
      end
      
      class GeostorePedestrianCrossingProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :angle_degrees, as: 'angleDegrees'
          property :cross_anywhere, as: 'crossAnywhere'
          property :crossing_type, as: 'crossingType'
          property :offset, as: 'offset'
          collection :restriction, as: 'restriction', class: Google::Apis::CivicinfoV2::GeostoreRestrictionProto, decorator: Google::Apis::CivicinfoV2::GeostoreRestrictionProto::Representation
      
          property :width, as: 'width'
        end
      end
      
      class GeostorePhysicalLineProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dash_length_meters, as: 'dashLengthMeters'
          property :gap_color, as: 'gapColor', class: Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto, decorator: Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto::Representation
      
          property :gap_length_meters, as: 'gapLengthMeters'
          collection :material, as: 'material'
          property :paint_color, as: 'paintColor', class: Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto, decorator: Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto::Representation
      
          property :pattern, as: 'pattern'
          property :physical_line_token, as: 'physicalLineToken'
        end
      end
      
      class GeostorePointCurvatureProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :curvature_status, as: 'curvatureStatus'
          property :radians_per_meter, as: 'radiansPerMeter'
          property :start_point_fraction, as: 'startPointFraction'
        end
      end
      
      class GeostorePointProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :lat_e7, as: 'latE7'
          property :lng_e7, as: 'lngE7'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
        end
      end
      
      class GeostorePointWithHeightProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :altitude_meters, as: 'altitudeMeters'
          property :point, as: 'point', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
        end
      end
      
      class GeostorePoliticalProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :capital, as: 'capital', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :claim, as: 'claim', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :gross_domestic_product_usd_millions, as: 'grossDomesticProductUsdMillions'
          property :literacy_percent, as: 'literacyPercent'
          property :population, :numeric_string => true, as: 'population'
        end
      end
      
      class GeostorePolyLineProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          collection :vertex, as: 'vertex', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
        end
      end
      
      class GeostorePolygonProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :base_meters, as: 'baseMeters'
          property :cell_id, :numeric_string => true, as: 'cellId'
          property :encoded, :base64 => true, as: 'encoded'
          property :height_meters, as: 'heightMeters'
          collection :loop, as: 'loop', class: Google::Apis::CivicinfoV2::GeostorePolyLineProto, decorator: Google::Apis::CivicinfoV2::GeostorePolyLineProto::Representation
      
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :unsuitable_for_display, as: 'unsuitableForDisplay'
        end
      end
      
      class GeostorePortionSize
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :quantity, as: 'quantity'
          collection :unit, as: 'unit', class: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto::Representation
      
        end
      end
      
      class GeostorePoseProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :altitude, as: 'altitude'
          property :index, as: 'index'
          property :lat, as: 'lat'
          property :lng, as: 'lng'
          property :pitch, as: 'pitch'
          property :roll, as: 'roll'
          property :yaw, as: 'yaw'
        end
      end
      
      class GeostorePositionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :column, as: 'column'
          property :row, as: 'row'
        end
      end
      
      class GeostorePriceInfoFoodNutritionFacts
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :calories, as: 'calories', class: Google::Apis::CivicinfoV2::GeostoreCaloriesFact, decorator: Google::Apis::CivicinfoV2::GeostoreCaloriesFact::Representation
      
          property :cholesterol, as: 'cholesterol', class: Google::Apis::CivicinfoV2::GeostoreNutritionFact, decorator: Google::Apis::CivicinfoV2::GeostoreNutritionFact::Representation
      
          property :protein, as: 'protein', class: Google::Apis::CivicinfoV2::GeostoreNutritionFact, decorator: Google::Apis::CivicinfoV2::GeostoreNutritionFact::Representation
      
          property :sodium, as: 'sodium', class: Google::Apis::CivicinfoV2::GeostoreNutritionFact, decorator: Google::Apis::CivicinfoV2::GeostoreNutritionFact::Representation
      
          property :total_carbohydrate, as: 'totalCarbohydrate', class: Google::Apis::CivicinfoV2::GeostoreNutritionFact, decorator: Google::Apis::CivicinfoV2::GeostoreNutritionFact::Representation
      
          property :total_fat, as: 'totalFat', class: Google::Apis::CivicinfoV2::GeostoreNutritionFact, decorator: Google::Apis::CivicinfoV2::GeostoreNutritionFact::Representation
      
        end
      end
      
      class GeostorePriceInfoProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :price_list, as: 'priceList', class: Google::Apis::CivicinfoV2::GeostorePriceListProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListProto::Representation
      
          collection :price_list_url, as: 'priceListUrl', class: Google::Apis::CivicinfoV2::GeostoreUrlListProto, decorator: Google::Apis::CivicinfoV2::GeostoreUrlListProto::Representation
      
          property :status, as: 'status', class: Google::Apis::CivicinfoV2::GeostorePriceInfoStatus, decorator: Google::Apis::CivicinfoV2::GeostorePriceInfoStatus::Representation
      
        end
      end
      
      class GeostorePriceInfoStatus
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_verified, as: 'isVerified'
        end
      end
      
      class GeostorePriceListNameInfoProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :description, as: 'description'
          property :id, as: 'id'
          property :language, as: 'language'
          property :name, as: 'name'
        end
      end
      
      class GeostorePriceListProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :aggregator_id, :numeric_string => true, as: 'aggregatorId'
          property :available_time, as: 'availableTime', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          collection :cuisines, as: 'cuisines'
          collection :name_info, as: 'nameInfo', class: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto::Representation
      
          collection :section, as: 'section', class: Google::Apis::CivicinfoV2::GeostorePriceListSectionProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListSectionProto::Representation
      
          property :source_url, as: 'sourceUrl', class: Google::Apis::CivicinfoV2::GeostoreUrlListProto, decorator: Google::Apis::CivicinfoV2::GeostoreUrlListProto::Representation
      
        end
      end
      
      class GeostorePriceListSectionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :call_to_action, as: 'callToAction', class: Google::Apis::CivicinfoV2::GeostoreCallToActionProto, decorator: Google::Apis::CivicinfoV2::GeostoreCallToActionProto::Representation
      
          collection :food_item, as: 'foodItem', class: Google::Apis::CivicinfoV2::GeostoreFoodMenuItemProto, decorator: Google::Apis::CivicinfoV2::GeostoreFoodMenuItemProto::Representation
      
          collection :item, as: 'item', class: Google::Apis::CivicinfoV2::GeostoreComposableItemProto, decorator: Google::Apis::CivicinfoV2::GeostoreComposableItemProto::Representation
      
          collection :item_type, as: 'itemType'
          property :language, as: 'language'
          collection :media, as: 'media', class: Google::Apis::CivicinfoV2::GeostoreMediaItemProto, decorator: Google::Apis::CivicinfoV2::GeostoreMediaItemProto::Representation
      
          collection :name_info, as: 'nameInfo', class: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto::Representation
      
        end
      end
      
      class GeostorePriceRangeProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :currency, as: 'currency'
          property :lower_price, as: 'lowerPrice'
          property :units, as: 'units'
          property :upper_price, as: 'upperPrice'
        end
      end
      
      class GeostorePropertyValueStatusProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :property_id, as: 'propertyId', class: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto::Representation
      
          property :value_status, as: 'valueStatus'
        end
      end
      
      class GeostoreProtectedFieldContainerProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_property_id, as: 'featurePropertyId', class: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto::Representation
      
          collection :values, as: 'values', class: Google::Apis::CivicinfoV2::GeostoreProtectedFieldValueProto, decorator: Google::Apis::CivicinfoV2::GeostoreProtectedFieldValueProto::Representation
      
        end
      end
      
      class GeostoreProtectedFieldHandleProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_property_id, as: 'featurePropertyId', class: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto::Representation
      
          property :payload_id, :numeric_string => true, as: 'payloadId'
        end
      end
      
      class GeostoreProtectedFieldValueProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :encrypted_fieldproto, :base64 => true, as: 'encryptedFieldproto'
        end
      end
      
      class GeostoreProvenanceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dataset, as: 'dataset'
          property :provider, as: 'provider'
        end
      end
      
      class GeostoreRampProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :max_connected_priority, as: 'maxConnectedPriority'
        end
      end
      
      class GeostoreRankDetailsProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :signal, as: 'signal', class: Google::Apis::CivicinfoV2::GeostoreRankSignalProto, decorator: Google::Apis::CivicinfoV2::GeostoreRankSignalProto::Representation
      
          property :signal_mixer_type, as: 'signalMixerType'
        end
      end
      
      class GeostoreRankSignalProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :rank, as: 'rank'
          property :raw_scalar, as: 'rawScalar'
          property :raw_string, as: 'rawString'
          property :type, as: 'type'
        end
      end
      
      class GeostoreRawDataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :key, as: 'key'
          property :value_string, as: 'valueString'
        end
      end
      
      class GeostoreRawMetadataProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :conflation_method, as: 'conflationMethod'
          property :description, as: 'description'
          property :key, as: 'key'
          property :label, as: 'label'
        end
      end
      
      class GeostoreRectProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :hi, as: 'hi', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
          property :lo, as: 'lo', class: Google::Apis::CivicinfoV2::GeostorePointProto, decorator: Google::Apis::CivicinfoV2::GeostorePointProto::Representation
      
        end
      end
      
      class GeostoreRegionSpecificNameProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :displayable_as_alternative_name, as: 'displayableAsAlternativeName'
          property :name, as: 'name', class: Google::Apis::CivicinfoV2::GeostoreNameProto, decorator: Google::Apis::CivicinfoV2::GeostoreNameProto::Representation
      
          property :region_code, as: 'regionCode'
        end
      end
      
      class GeostoreRegionalPolygonAdjustmentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :polygon_to_add, as: 'polygonToAdd', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
          property :polygon_to_subtract, as: 'polygonToSubtract', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
          property :region_code, as: 'regionCode'
        end
      end
      
      class GeostoreRegionalPolygonComposingClaimsProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :region_code, as: 'regionCode'
          collection :region_excluded_claims, as: 'regionExcludedClaims', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :region_included_claims, as: 'regionIncludedClaims', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreRegulatedAreaProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :required_emissions_sticker, as: 'requiredEmissionsSticker'
          collection :restriction, as: 'restriction', class: Google::Apis::CivicinfoV2::GeostoreRestrictionProto, decorator: Google::Apis::CivicinfoV2::GeostoreRestrictionProto::Representation
      
        end
      end
      
      class GeostoreRelationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :other_feature_country_code, as: 'otherFeatureCountryCode'
          property :other_feature_id, as: 'otherFeatureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :other_feature_name, as: 'otherFeatureName', class: Google::Apis::CivicinfoV2::GeostoreNameProto, decorator: Google::Apis::CivicinfoV2::GeostoreNameProto::Representation
      
          property :other_feature_territorial_administrator, as: 'otherFeatureTerritorialAdministrator'
          property :other_feature_type, as: 'otherFeatureType'
          property :overlap_fraction, as: 'overlapFraction'
          property :relation, as: 'relation'
          property :relation_is_reversed, as: 'relationIsReversed'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
        end
      end
      
      class GeostoreRestrictionGroupProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_variable, as: 'isVariable'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          collection :related_signposts, as: 'relatedSignposts', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :segment, as: 'segment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :travel_pattern_restrictions, as: 'travelPatternRestrictions', class: Google::Apis::CivicinfoV2::GeostoreTravelPatternRestrictionProto, decorator: Google::Apis::CivicinfoV2::GeostoreTravelPatternRestrictionProto::Representation
      
        end
      end
      
      class GeostoreRestrictionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :autonomous_driving_products, as: 'autonomousDrivingProducts'
          property :intersection_group, as: 'intersectionGroup', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :is_variable, as: 'isVariable'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :restriction_group, as: 'restrictionGroup', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :restriction_id, :numeric_string => true, as: 'restrictionId'
          property :restriction_token, as: 'restrictionToken'
          property :schedule, as: 'schedule', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          property :scope, as: 'scope'
          property :style, as: 'style'
          collection :subpath, as: 'subpath', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :time_applicability, as: 'timeApplicability'
          collection :travel_mode, as: 'travelMode'
          property :travel_pattern, as: 'travelPattern', class: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto, decorator: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto::Representation
      
          property :type, as: 'type'
          property :vehicle_attribute_filter, as: 'vehicleAttributeFilter', class: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto, decorator: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto::Representation
      
        end
      end
      
      class GeostoreRgbColor
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :blue, as: 'blue'
          property :green, as: 'green'
          property :red, as: 'red'
        end
      end
      
      class GeostoreRightsStatusProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :field_with_rights, as: 'fieldWithRights', class: Google::Apis::CivicinfoV2::GeostoreFieldWithRightsProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldWithRightsProto::Representation
      
        end
      end
      
      class GeostoreRoadBarrierProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :barrier_type, as: 'barrierType'
          property :end_fraction, as: 'endFraction'
          property :is_regularly_moved, as: 'isRegularlyMoved'
          property :road_barrier_id, :numeric_string => true, as: 'roadBarrierId'
          property :start_fraction, as: 'startFraction'
        end
      end
      
      class GeostoreRoadConditionalProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :time_schedule, as: 'timeSchedule', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          property :vehicle_attribute, as: 'vehicleAttribute', class: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto, decorator: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto::Representation
      
          collection :vehicle_type, as: 'vehicleType'
        end
      end
      
      class GeostoreRoadDisruptionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :affected_intersection_traversals, as: 'affectedIntersectionTraversals', class: Google::Apis::CivicinfoV2::GeostoreIntersectionTraversalProto, decorator: Google::Apis::CivicinfoV2::GeostoreIntersectionTraversalProto::Representation
      
          collection :affected_segment_portions, as: 'affectedSegmentPortions', class: Google::Apis::CivicinfoV2::GeostoreSegmentPortionProto, decorator: Google::Apis::CivicinfoV2::GeostoreSegmentPortionProto::Representation
      
          collection :affected_travel_modes, as: 'affectedTravelModes'
          property :affected_vehicle_filter, as: 'affectedVehicleFilter', class: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto, decorator: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto::Representation
      
          property :cause, as: 'cause', class: Google::Apis::CivicinfoV2::GeostoreCauseProto, decorator: Google::Apis::CivicinfoV2::GeostoreCauseProto::Representation
      
          property :current_state, as: 'currentState', class: Google::Apis::CivicinfoV2::GeostoreTimestampedStateProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimestampedStateProto::Representation
      
          property :future_state, as: 'futureState', class: Google::Apis::CivicinfoV2::GeostoreTimestampedStateProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimestampedStateProto::Representation
      
          property :last_active_start_datetime, as: 'lastActiveStartDatetime', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :last_inactive_start_datetime, as: 'lastInactiveStartDatetime', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :planned_schedule, as: 'plannedSchedule', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          property :safety_alert_details, as: 'safetyAlertDetails', class: Google::Apis::CivicinfoV2::GeostoreSafetyAlertDetails, decorator: Google::Apis::CivicinfoV2::GeostoreSafetyAlertDetails::Representation
      
          property :schedule_resumption_time, as: 'scheduleResumptionTime', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
        end
      end
      
      class GeostoreRoadEnclosureProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :enclosure_type, as: 'enclosureType'
          property :end_fraction, as: 'endFraction'
          property :start_fraction, as: 'startFraction'
        end
      end
      
      class GeostoreRoadMonitorProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :monitored_road, as: 'monitoredRoad', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreRoadSignComponentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :feature_id, as: 'featureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :feature_type, as: 'featureType'
          property :major_position, as: 'majorPosition'
          property :minor_position, as: 'minorPosition'
          property :route_direction, as: 'routeDirection'
          property :semantic_type, as: 'semanticType'
          property :text, as: 'text', class: Google::Apis::CivicinfoV2::GeostoreNameProto, decorator: Google::Apis::CivicinfoV2::GeostoreNameProto::Representation
      
        end
      end
      
      class GeostoreRoadSignProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :component, as: 'component', class: Google::Apis::CivicinfoV2::GeostoreRoadSignComponentProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadSignComponentProto::Representation
      
        end
      end
      
      class GeostoreRouteAssociationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_preference, as: 'displayPreference'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :route, as: 'route', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :route_direction, as: 'routeDirection'
        end
      end
      
      class GeostoreRouteProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :child_type, as: 'childType'
        end
      end
      
      class GeostoreSafetyAlertDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :subject, as: 'subject'
        end
      end
      
      class GeostoreScale
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :x, as: 'x'
          property :y, as: 'y'
          property :z, as: 'z'
        end
      end
      
      class GeostoreSchoolDistrictProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :type, as: 'type'
        end
      end
      
      class GeostoreSegmentLoopProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :component, as: 'component', class: Google::Apis::CivicinfoV2::GeostoreIndexedComponentProto, decorator: Google::Apis::CivicinfoV2::GeostoreIndexedComponentProto::Representation
      
        end
      end
      
      class GeostoreSegmentPathProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :subpath, as: 'subpath', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreSegmentPortionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_fraction, as: 'endFraction'
          property :segment_id, as: 'segmentId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :start_fraction, as: 'startFraction'
        end
      end
      
      class GeostoreSegmentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :accident_prone_spot, as: 'accidentProneSpot', class: Google::Apis::CivicinfoV2::GeostoreAccidentProneSpotProto, decorator: Google::Apis::CivicinfoV2::GeostoreAccidentProneSpotProto::Representation
      
          collection :advisory_maximum_speed, as: 'advisoryMaximumSpeed', class: Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto, decorator: Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto::Representation
      
          property :avg_speed_kph, as: 'avgSpeedKph'
          property :avg_speed_kph_metadata, as: 'avgSpeedKphMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :barrier, as: 'barrier'
          property :barrier_metadata, as: 'barrierMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :bicycle_facility, as: 'bicycleFacility'
          property :bicycle_safety, as: 'bicycleSafety'
          property :condition, as: 'condition'
          property :condition_metadata, as: 'conditionMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :construction_begin_date, as: 'constructionBeginDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :construction_end_date, as: 'constructionEndDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :construction_status, as: 'constructionStatus'
          property :construction_status_metadata, as: 'constructionStatusMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :covered, as: 'covered'
          property :distance_to_edge, as: 'distanceToEdge'
          property :distance_to_edge_metadata, as: 'distanceToEdgeMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :edge_follows_segment_begin_fraction, as: 'edgeFollowsSegmentBeginFraction'
          property :edge_follows_segment_end_fraction, as: 'edgeFollowsSegmentEndFraction'
          property :elevation, as: 'elevation'
          property :elevation_metadata, as: 'elevationMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :endpoint, as: 'endpoint'
          property :endpoint_metadata, as: 'endpointMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          collection :grade_level, as: 'gradeLevel', class: Google::Apis::CivicinfoV2::GeostoreGradeLevelProto, decorator: Google::Apis::CivicinfoV2::GeostoreGradeLevelProto::Representation
      
          collection :inner_barrier, as: 'innerBarrier', class: Google::Apis::CivicinfoV2::GeostoreRoadBarrierProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadBarrierProto::Representation
      
          property :internal, as: 'internal', class: Google::Apis::CivicinfoV2::GeostoreInternalSegmentProto, decorator: Google::Apis::CivicinfoV2::GeostoreInternalSegmentProto::Representation
      
          property :interpolation_offset_meters, as: 'interpolationOffsetMeters'
          property :intersection, as: 'intersection', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :is_max_permitted_speed_derived, as: 'isMaxPermittedSpeedDerived'
          collection :lane, as: 'lane', class: Google::Apis::CivicinfoV2::GeostoreLaneProto, decorator: Google::Apis::CivicinfoV2::GeostoreLaneProto::Representation
      
          collection :legal_maximum_speed, as: 'legalMaximumSpeed', class: Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto, decorator: Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto::Representation
      
          collection :legal_minimum_speed, as: 'legalMinimumSpeed', class: Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto, decorator: Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto::Representation
      
          property :max_permitted_speed_kph, as: 'maxPermittedSpeedKph'
          property :max_permitted_speed_kph_metadata, as: 'maxPermittedSpeedKphMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :on_right, as: 'onRight'
          collection :outer_barrier, as: 'outerBarrier', class: Google::Apis::CivicinfoV2::GeostoreRoadBarrierProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadBarrierProto::Representation
      
          property :pedestrian_crossing, as: 'pedestrianCrossing', class: Google::Apis::CivicinfoV2::GeostorePedestrianCrossingProto, decorator: Google::Apis::CivicinfoV2::GeostorePedestrianCrossingProto::Representation
      
          property :pedestrian_facility, as: 'pedestrianFacility'
          property :pedestrian_grade, as: 'pedestrianGrade'
          property :priority, as: 'priority'
          property :priority_metadata, as: 'priorityMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :ramp, as: 'ramp', class: Google::Apis::CivicinfoV2::GeostoreRampProto, decorator: Google::Apis::CivicinfoV2::GeostoreRampProto::Representation
      
          collection :related_median, as: 'relatedMedian', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :restriction, as: 'restriction', class: Google::Apis::CivicinfoV2::GeostoreRestrictionProto, decorator: Google::Apis::CivicinfoV2::GeostoreRestrictionProto::Representation
      
          collection :road_disruption, as: 'roadDisruption', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :road_enclosure, as: 'roadEnclosure', class: Google::Apis::CivicinfoV2::GeostoreRoadEnclosureProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadEnclosureProto::Representation
      
          collection :road_monitor, as: 'roadMonitor', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :road_sign, as: 'roadSign', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :route, as: 'route', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :route_association, as: 'routeAssociation', class: Google::Apis::CivicinfoV2::GeostoreRouteAssociationProto, decorator: Google::Apis::CivicinfoV2::GeostoreRouteAssociationProto::Representation
      
          property :separated_roadways, as: 'separatedRoadways'
          property :sibling, as: 'sibling', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :signpost, as: 'signpost', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :slope, as: 'slope', class: Google::Apis::CivicinfoV2::GeostoreSlopeProto, decorator: Google::Apis::CivicinfoV2::GeostoreSlopeProto::Representation
      
          property :surface, as: 'surface'
          property :surface_metadata, as: 'surfaceMetadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          collection :sweep, as: 'sweep', class: Google::Apis::CivicinfoV2::GeostoreSweepProto, decorator: Google::Apis::CivicinfoV2::GeostoreSweepProto::Representation
      
          property :toll_road, as: 'tollRoad'
          collection :traffic_controls, as: 'trafficControls', class: Google::Apis::CivicinfoV2::GeostoreTrafficControlProto, decorator: Google::Apis::CivicinfoV2::GeostoreTrafficControlProto::Representation
      
          property :usage, as: 'usage'
          collection :visible_landmark, as: 'visibleLandmark', class: Google::Apis::CivicinfoV2::GeostoreLandmarkReferenceProto, decorator: Google::Apis::CivicinfoV2::GeostoreLandmarkReferenceProto::Representation
      
        end
      end
      
      class GeostoreSemantic
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :type, as: 'type'
        end
      end
      
      class GeostoreServiceAreaProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :served_feature, as: 'servedFeature', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreServicedStopProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :index, as: 'index'
        end
      end
      
      class GeostoreSignProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_invalidated, as: 'isInvalidated'
          property :position, as: 'position', class: Google::Apis::CivicinfoV2::GeostorePositionProto, decorator: Google::Apis::CivicinfoV2::GeostorePositionProto::Representation
      
          property :sign_id, :numeric_string => true, as: 'signId'
          property :text, as: 'text'
          property :type, as: 'type'
        end
      end
      
      class GeostoreSignpostProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_movable_post, as: 'isMovablePost'
          property :segment, as: 'segment', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :sign, as: 'sign', class: Google::Apis::CivicinfoV2::GeostoreSignProto, decorator: Google::Apis::CivicinfoV2::GeostoreSignProto::Representation
      
        end
      end
      
      class GeostoreSkiBoundaryProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :type, as: 'type'
        end
      end
      
      class GeostoreSkiLiftProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :type, as: 'type'
        end
      end
      
      class GeostoreSkiTrailProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :difficulty, as: 'difficulty'
          property :type, as: 'type'
        end
      end
      
      class GeostoreSlopeProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :slope_value, as: 'slopeValue'
          property :start_point_fraction, as: 'startPointFraction'
        end
      end
      
      class GeostoreSlowDown
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class GeostoreSocialReferenceProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :base_gaia_id, :numeric_string => true, as: 'baseGaiaId'
          property :claimed_gaia_id, :numeric_string => true, as: 'claimedGaiaId'
          property :gaia_id_for_display, :numeric_string => true, as: 'gaiaIdForDisplay'
        end
      end
      
      class GeostoreSolid
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :shells, as: 'shells', class: Google::Apis::CivicinfoV2::GeostoreMultiSurface, decorator: Google::Apis::CivicinfoV2::GeostoreMultiSurface::Representation
      
        end
      end
      
      class GeostoreSourceInfoProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :attribution_url, as: 'attributionUrl', class: Google::Apis::CivicinfoV2::GeostoreUrlProto, decorator: Google::Apis::CivicinfoV2::GeostoreUrlProto::Representation
      
          property :collection_date, as: 'collectionDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :cookie, as: 'cookie'
          property :dataset, as: 'dataset'
          property :gaia_id, :numeric_string => true, as: 'gaiaId'
          property :impersonation_user, as: 'impersonationUser', class: Google::Apis::CivicinfoV2::GeostoreUserProto, decorator: Google::Apis::CivicinfoV2::GeostoreUserProto::Representation
      
          property :layer, as: 'layer'
          property :ogr_fid, :numeric_string => true, as: 'ogrFid'
          property :provider, as: 'provider'
          collection :raw_data, as: 'rawData', class: Google::Apis::CivicinfoV2::GeostoreRawDataProto, decorator: Google::Apis::CivicinfoV2::GeostoreRawDataProto::Representation
      
          property :release, as: 'release'
          property :source_id, as: 'sourceId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :stream_id, as: 'streamId'
          property :temporary_data, as: 'temporaryData', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :user, as: 'user', class: Google::Apis::CivicinfoV2::GeostoreUserProto, decorator: Google::Apis::CivicinfoV2::GeostoreUserProto::Representation
      
        end
      end
      
      class GeostoreSpeedLimitProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :category, as: 'category'
          collection :condition, as: 'condition', class: Google::Apis::CivicinfoV2::GeostoreRoadConditionalProto, decorator: Google::Apis::CivicinfoV2::GeostoreRoadConditionalProto::Representation
      
          property :source_type, as: 'sourceType'
          property :speed_with_unit, as: 'speedWithUnit', class: Google::Apis::CivicinfoV2::GeostoreSpeedProto, decorator: Google::Apis::CivicinfoV2::GeostoreSpeedProto::Representation
      
          property :unlimited_speed, as: 'unlimitedSpeed', class: Google::Apis::CivicinfoV2::GeostoreUnlimitedSpeedProto, decorator: Google::Apis::CivicinfoV2::GeostoreUnlimitedSpeedProto::Representation
      
          property :variable_speed, as: 'variableSpeed', class: Google::Apis::CivicinfoV2::GeostoreVariableSpeedProto, decorator: Google::Apis::CivicinfoV2::GeostoreVariableSpeedProto::Representation
      
        end
      end
      
      class GeostoreSpeedProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :speed, as: 'speed'
          property :unit, as: 'unit'
        end
      end
      
      class GeostoreStableFieldPathProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :field_path, as: 'fieldPath', class: Google::Apis::CivicinfoV2::GeostoreStableFieldSelector, decorator: Google::Apis::CivicinfoV2::GeostoreStableFieldSelector::Representation
      
        end
      end
      
      class GeostoreStableFieldSelector
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :field_num, as: 'fieldNum'
          property :version_token, as: 'versionToken'
        end
      end
      
      class GeostoreStop
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class GeostoreSurface
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :loops, as: 'loops', class: Google::Apis::CivicinfoV2::GeostoreMultiPoint, decorator: Google::Apis::CivicinfoV2::GeostoreMultiPoint::Representation
      
          collection :material_specs, as: 'materialSpecs', class: Google::Apis::CivicinfoV2::GeostoreMaterialSpec, decorator: Google::Apis::CivicinfoV2::GeostoreMaterialSpec::Representation
      
          property :semantics_index, as: 'semanticsIndex'
        end
      end
      
      class GeostoreSweepProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :other_segment_feature_id, as: 'otherSegmentFeatureId', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :polygon, as: 'polygon', class: Google::Apis::CivicinfoV2::GeostorePolygonProto, decorator: Google::Apis::CivicinfoV2::GeostorePolygonProto::Representation
      
          property :sweep_curve, as: 'sweepCurve', class: Google::Apis::CivicinfoV2::GeostoreCurveConnectionProto, decorator: Google::Apis::CivicinfoV2::GeostoreCurveConnectionProto::Representation
      
          property :sweep_token, as: 'sweepToken'
        end
      end
      
      class GeostoreTelephoneProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :call_rate, as: 'callRate', class: Google::Apis::CivicinfoV2::GeostorePriceRangeProto, decorator: Google::Apis::CivicinfoV2::GeostorePriceRangeProto::Representation
      
          property :contact_category, as: 'contactCategory'
          collection :flag, as: 'flag'
          property :is_shared_number, as: 'isSharedNumber'
          collection :label, as: 'label', class: Google::Apis::CivicinfoV2::GeostoreNameProto, decorator: Google::Apis::CivicinfoV2::GeostoreNameProto::Representation
      
          collection :language, as: 'language'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :number, as: 'number', class: Google::Apis::CivicinfoV2::TelephoneNumber, decorator: Google::Apis::CivicinfoV2::TelephoneNumber::Representation
      
          property :phone_number, as: 'phoneNumber', class: Google::Apis::CivicinfoV2::I18nPhonenumbersPhoneNumber, decorator: Google::Apis::CivicinfoV2::I18nPhonenumbersPhoneNumber::Representation
      
          collection :service_location_feature, as: 'serviceLocationFeature', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :type, as: 'type'
        end
      end
      
      class GeostoreTemporaryClosureProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_as_of_date, as: 'endAsOfDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :end_date, as: 'endDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :start_as_of_date, as: 'startAsOfDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
          property :start_date, as: 'startDate', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
        end
      end
      
      class GeostoreTextAffixProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language, as: 'language'
          property :prefix, as: 'prefix'
          property :suffix, as: 'suffix'
        end
      end
      
      class GeostoreThreeDimensionalModelProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :point_indices, as: 'pointIndices'
          collection :points, as: 'points', class: Google::Apis::CivicinfoV2::GeostorePointWithHeightProto, decorator: Google::Apis::CivicinfoV2::GeostorePointWithHeightProto::Representation
      
        end
      end
      
      class GeostoreTimeBasedRateProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :duration_based_rate, as: 'durationBasedRate', class: Google::Apis::CivicinfoV2::GeostoreDurationBasedRateProto, decorator: Google::Apis::CivicinfoV2::GeostoreDurationBasedRateProto::Representation
      
          property :tax_included, as: 'taxIncluded'
          property :valid_end_within, as: 'validEndWithin', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          property :valid_start_within, as: 'validStartWithin', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
        end
      end
      
      class GeostoreTimeComponentProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :component_type, as: 'componentType'
          collection :interval, as: 'interval', class: Google::Apis::CivicinfoV2::GeostoreTimeIntervalProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeIntervalProto::Representation
      
        end
      end
      
      class GeostoreTimeEndpointProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :day, as: 'day'
          property :day_type, as: 'dayType'
          property :hour, as: 'hour'
          property :minute, as: 'minute'
          property :month, as: 'month'
          property :second, as: 'second'
          property :week, as: 'week'
          property :week_type, as: 'weekType'
          property :year, as: 'year'
        end
      end
      
      class GeostoreTimeIntervalProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :begin, as: 'begin', class: Google::Apis::CivicinfoV2::GeostoreTimeEndpointProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeEndpointProto::Representation
      
          property :end, as: 'end', class: Google::Apis::CivicinfoV2::GeostoreTimeEndpointProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeEndpointProto::Representation
      
          property :inverted, as: 'inverted'
          property :occasion, as: 'occasion'
          property :type, as: 'type'
        end
      end
      
      class GeostoreTimeScheduleProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :component, as: 'component', class: Google::Apis::CivicinfoV2::GeostoreTimeComponentProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeComponentProto::Representation
      
        end
      end
      
      class GeostoreTimestampedStateProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :state, as: 'state'
          property :utc_datetime, as: 'utcDatetime', class: Google::Apis::CivicinfoV2::GeostoreDateTimeProto, decorator: Google::Apis::CivicinfoV2::GeostoreDateTimeProto::Representation
      
        end
      end
      
      class GeostoreTimezoneProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
        end
      end
      
      class GeostoreTollClusterProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :intersection, as: 'intersection', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
        end
      end
      
      class GeostoreTollClusterSequence
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :indexed_toll_clusters, as: 'indexedTollClusters', class: Google::Apis::CivicinfoV2::GeostoreIndexedTollCluster, decorator: Google::Apis::CivicinfoV2::GeostoreIndexedTollCluster::Representation
      
        end
      end
      
      class GeostoreTollPathProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :toll_cluster_sequence, as: 'tollClusterSequence', class: Google::Apis::CivicinfoV2::GeostoreTollClusterSequence, decorator: Google::Apis::CivicinfoV2::GeostoreTollClusterSequence::Representation
      
        end
      end
      
      class GeostoreTollPayment
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :method_prop, as: 'method'
        end
      end
      
      class GeostoreTrackProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :index, as: 'index'
          collection :pose, as: 'pose', class: Google::Apis::CivicinfoV2::GeostorePoseProto, decorator: Google::Apis::CivicinfoV2::GeostorePoseProto::Representation
      
        end
      end
      
      class GeostoreTrafficControlProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :freeflow_at_toll, as: 'freeflowAtToll'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :type, as: 'type'
        end
      end
      
      class GeostoreTrafficFlowAdjustment
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :slow_down, as: 'slowDown', class: Google::Apis::CivicinfoV2::GeostoreSlowDown, decorator: Google::Apis::CivicinfoV2::GeostoreSlowDown::Representation
      
          property :stop, as: 'stop', class: Google::Apis::CivicinfoV2::GeostoreStop, decorator: Google::Apis::CivicinfoV2::GeostoreStop::Representation
      
        end
      end
      
      class GeostoreTransform
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :deprecated_scale, as: 'DEPRECATEDScale'
          property :scale, as: 'scale', class: Google::Apis::CivicinfoV2::GeostoreScale, decorator: Google::Apis::CivicinfoV2::GeostoreScale::Representation
      
          property :translate, as: 'translate', class: Google::Apis::CivicinfoV2::GeostoreTranslate, decorator: Google::Apis::CivicinfoV2::GeostoreTranslate::Representation
      
        end
      end
      
      class GeostoreTransitAgencyAssociationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :agency, as: 'agency', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :station_code, as: 'stationCode'
        end
      end
      
      class GeostoreTransitLineProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :agency, as: 'agency', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :label_background_color, as: 'labelBackgroundColor'
          property :label_text_color, as: 'labelTextColor'
          collection :stations, as: 'stations', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          property :vehicle_type, as: 'vehicleType'
        end
      end
      
      class GeostoreTransitLineVariantProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :line_concept, as: 'lineConcept', class: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto, decorator: Google::Apis::CivicinfoV2::GeostoreFeatureIdProto::Representation
      
          collection :stops, as: 'stops', class: Google::Apis::CivicinfoV2::GeostoreServicedStopProto, decorator: Google::Apis::CivicinfoV2::GeostoreServicedStopProto::Representation
      
        end
      end
      
      class GeostoreTransitStationProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :agency_associations, as: 'agencyAssociations', class: Google::Apis::CivicinfoV2::GeostoreTransitAgencyAssociationProto, decorator: Google::Apis::CivicinfoV2::GeostoreTransitAgencyAssociationProto::Representation
      
        end
      end
      
      class GeostoreTranslate
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :x, as: 'x'
          property :y, as: 'y'
          property :z, as: 'z'
        end
      end
      
      class GeostoreTravelPatternProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :direction, as: 'direction'
          property :operation, as: 'operation'
          collection :terms, as: 'terms', class: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto, decorator: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto::Representation
      
          property :time_schedule, as: 'timeSchedule', class: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto, decorator: Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto::Representation
      
          property :travel_mode, as: 'travelMode'
          property :vehicle_attribute_filter, as: 'vehicleAttributeFilter', class: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto, decorator: Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto::Representation
      
          property :vehicle_occupancy_range, as: 'vehicleOccupancyRange', class: Google::Apis::CivicinfoV2::GeostoreVehicleOccupancyRangeProto, decorator: Google::Apis::CivicinfoV2::GeostoreVehicleOccupancyRangeProto::Representation
      
        end
      end
      
      class GeostoreTravelPatternRestrictionProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :restriction_type, as: 'restrictionType'
          property :travel_pattern, as: 'travelPattern', class: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto, decorator: Google::Apis::CivicinfoV2::GeostoreTravelPatternProto::Representation
      
        end
      end
      
      class GeostoreTrsAffineTransform
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :rotate, as: 'rotate', class: Google::Apis::CivicinfoV2::GeostoreTrsRotate, decorator: Google::Apis::CivicinfoV2::GeostoreTrsRotate::Representation
      
          property :scale, as: 'scale', class: Google::Apis::CivicinfoV2::GeostoreTrsScale, decorator: Google::Apis::CivicinfoV2::GeostoreTrsScale::Representation
      
          property :translate, as: 'translate', class: Google::Apis::CivicinfoV2::GeostoreTrsTranslate, decorator: Google::Apis::CivicinfoV2::GeostoreTrsTranslate::Representation
      
        end
      end
      
      class GeostoreTrsRotate
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :x, as: 'x'
          property :y, as: 'y'
          property :z, as: 'z'
        end
      end
      
      class GeostoreTrsScale
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :x, as: 'x'
          property :y, as: 'y'
          property :z, as: 'z'
        end
      end
      
      class GeostoreTrsTranslate
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :x, as: 'x'
          property :y, as: 'y'
          property :z, as: 'z'
        end
      end
      
      class GeostoreUnlimitedSpeedProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class GeostoreUrlListProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :url, as: 'url', class: Google::Apis::CivicinfoV2::GeostoreUrlProto, decorator: Google::Apis::CivicinfoV2::GeostoreUrlProto::Representation
      
        end
      end
      
      class GeostoreUrlProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :language, as: 'language'
          property :metadata, as: 'metadata', class: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto, decorator: Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto::Representation
      
          property :pagerank, as: 'pagerank'
          property :url, as: 'url'
        end
      end
      
      class GeostoreUserProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :encrypted_gaia_id, :base64 => true, as: 'encryptedGaiaId'
          property :encryption_key_name, as: 'encryptionKeyName'
          property :keystore_config_id, as: 'keystoreConfigId'
          property :username, as: 'username'
        end
      end
      
      class GeostoreVariableSpeedProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :fallback_speed, as: 'fallbackSpeed', class: Google::Apis::CivicinfoV2::GeostoreSpeedProto, decorator: Google::Apis::CivicinfoV2::GeostoreSpeedProto::Representation
      
        end
      end
      
      class GeostoreVehicleAttributeFilterProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :axle_count, as: 'axleCount', class: Google::Apis::CivicinfoV2::GeostoreCountComparisonProto, decorator: Google::Apis::CivicinfoV2::GeostoreCountComparisonProto::Representation
      
          property :has_trailer, as: 'hasTrailer'
          collection :hazardous_goods, as: 'hazardousGoods'
          collection :num_trailers, as: 'numTrailers', class: Google::Apis::CivicinfoV2::GeostoreCountComparisonProto, decorator: Google::Apis::CivicinfoV2::GeostoreCountComparisonProto::Representation
      
          collection :toll_pass, as: 'tollPass'
          collection :trailer_length, as: 'trailerLength', class: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto, decorator: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto::Representation
      
          collection :vehicle_emissions_category, as: 'vehicleEmissionsCategory'
          collection :vehicle_height, as: 'vehicleHeight', class: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto, decorator: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto::Representation
      
          collection :vehicle_length, as: 'vehicleLength', class: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto, decorator: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto::Representation
      
          collection :vehicle_type, as: 'vehicleType'
          collection :vehicle_weight, as: 'vehicleWeight', class: Google::Apis::CivicinfoV2::GeostoreWeightComparisonProto, decorator: Google::Apis::CivicinfoV2::GeostoreWeightComparisonProto::Representation
      
          collection :vehicle_width, as: 'vehicleWidth', class: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto, decorator: Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto::Representation
      
        end
      end
      
      class GeostoreVehicleOccupancyRangeProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :max_occupancy, as: 'maxOccupancy'
          property :min_occupancy, as: 'minOccupancy'
        end
      end
      
      class GeostoreVerticalOrderingProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :level, as: 'level'
        end
      end
      
      class GeostoreWeightComparisonProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :comparison, as: 'comparison'
          property :comparison_operator, as: 'comparisonOperator'
          property :weight_with_unit, as: 'weightWithUnit', class: Google::Apis::CivicinfoV2::GeostoreWeightProto, decorator: Google::Apis::CivicinfoV2::GeostoreWeightProto::Representation
      
        end
      end
      
      class GeostoreWeightProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :unit, as: 'unit'
          property :weight, as: 'weight'
        end
      end
      
      class GoogleTypeDateTime
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :day, as: 'day'
          property :hours, as: 'hours'
          property :minutes, as: 'minutes'
          property :month, as: 'month'
          property :nanos, as: 'nanos'
          property :seconds, as: 'seconds'
          property :time_zone, as: 'timeZone', class: Google::Apis::CivicinfoV2::GoogleTypeTimeZone, decorator: Google::Apis::CivicinfoV2::GoogleTypeTimeZone::Representation
      
          property :utc_offset, as: 'utcOffset'
          property :year, as: 'year'
        end
      end
      
      class GoogleTypeTimeZone
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :version, as: 'version'
        end
      end
      
      class I18nPhonenumbersPhoneNumber
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :country_code, as: 'countryCode'
          property :country_code_source, as: 'countryCodeSource'
          property :extension, as: 'extension'
          property :italian_leading_zero, as: 'italianLeadingZero'
          property :national_number, :numeric_string => true, as: 'nationalNumber'
          property :number_of_leading_zeros, as: 'numberOfLeadingZeros'
          property :preferred_domestic_carrier_code, as: 'preferredDomesticCarrierCode'
          property :raw_input, as: 'rawInput'
        end
      end
      
      class Interval
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end, as: 'end'
          property :start, as: 'start'
        end
      end
      
      class KeGovernanceTypedRegions
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :region_type, as: 'regionType'
          collection :regions, as: 'regions'
        end
      end
      
      class KnowledgeGraphDateTimeProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :days, as: 'days'
          property :hours, as: 'hours'
          property :microseconds, as: 'microseconds'
          property :minutes, as: 'minutes'
          property :months, as: 'months'
          property :seconds, as: 'seconds'
          property :tz_offset, :numeric_string => true, as: 'tzOffset'
          property :years, as: 'years'
        end
      end
      
      class KnowledgeGraphNestedStruct
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :predicate_objs, as: 'predicateObjs', class: Google::Apis::CivicinfoV2::KnowledgeGraphPredicateObjs, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphPredicateObjs::Representation
      
        end
      end
      
      class KnowledgeGraphPredicateObjs
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :objs, as: 'objs', class: Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj::Representation
      
          property :pred, as: 'pred'
        end
      end
      
      class KnowledgeGraphProto
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :data, :base64 => true, as: 'data'
          property :descriptor_full_name, as: 'descriptorFullName'
        end
      end
      
      class KnowledgeGraphProvenance
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :access_required, as: 'accessRequired'
          property :creator, as: 'creator'
          property :dataset_mid, :numeric_string => true, as: 'datasetMid'
          property :is_supporting_data, as: 'isSupportingData'
          property :lg_metadata, as: 'lgMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgLivegraphProvenanceMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgLivegraphProvenanceMetadata::Representation
      
          property :policy_metadata, as: 'policyMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgPolicyMetadata::Representation
      
          property :process, as: 'process'
          collection :restrictions, as: 'restrictions'
          property :source_category, as: 'sourceCategory'
          property :source_content_reference, as: 'sourceContentReference', class: Google::Apis::CivicinfoV2::KnowledgeGraphSourceContentReference, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphSourceContentReference::Representation
      
          property :source_doc_id, :numeric_string => true, as: 'sourceDocId'
          property :source_url, as: 'sourceUrl'
          property :spii_certification, as: 'spiiCertification', class: Google::Apis::CivicinfoV2::StorageGraphBfgSpiiCertification, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgSpiiCertification::Representation
      
        end
      end
      
      class KnowledgeGraphQualifier
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :pred, as: 'pred'
          property :value, as: 'value', class: Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj::Representation
      
        end
      end
      
      class KnowledgeGraphQualifierSet
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :qualifiers, as: 'qualifiers', class: Google::Apis::CivicinfoV2::KnowledgeGraphQualifier, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphQualifier::Representation
      
        end
      end
      
      class KnowledgeGraphSourceContentReference
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :id_namespace, as: 'idNamespace'
        end
      end
      
      class KnowledgeGraphTriple
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_negation, as: 'isNegation'
          property :obj, as: 'obj', class: Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj::Representation
      
          property :pred, as: 'pred'
          collection :provenance, as: 'provenance', class: Google::Apis::CivicinfoV2::KnowledgeGraphProvenance, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphProvenance::Representation
      
          collection :qualifier_sets, as: 'qualifierSets', class: Google::Apis::CivicinfoV2::KnowledgeGraphQualifierSet, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphQualifierSet::Representation
      
          property :sub, as: 'sub'
        end
      end
      
      class KnowledgeGraphTripleObj
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bool_value, as: 'boolValue'
          property :datetime_value, as: 'datetimeValue', class: Google::Apis::CivicinfoV2::KnowledgeGraphDateTimeProto, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphDateTimeProto::Representation
      
          property :double_value, as: 'doubleValue'
          property :duration_value, :numeric_string => true, as: 'durationValue'
          property :id_value, as: 'idValue'
          property :int64_value, :numeric_string => true, as: 'int64Value'
          property :locale, as: 'locale'
          property :nested_struct_value, as: 'nestedStructValue', class: Google::Apis::CivicinfoV2::KnowledgeGraphNestedStruct, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphNestedStruct::Representation
      
          property :proto_value, as: 'protoValue', class: Google::Apis::CivicinfoV2::KnowledgeGraphProto, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphProto::Representation
      
          property :s2cell_id, :numeric_string => true, as: 's2cellId'
          property :string_value, as: 'stringValue'
          property :uint64_value, :numeric_string => true, as: 'uint64Value'
          property :uri_value, as: 'uriValue'
        end
      end
      
      class KnowledgeGraphTripleSet
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :triple, as: 'triple', class: Google::Apis::CivicinfoV2::KnowledgeGraphTriple, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphTriple::Representation
      
        end
      end
      
      class Proto2BridgeMessageSet
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :message_set_extension, as: 'messageSetExtension', class: Google::Apis::CivicinfoV2::StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata::Representation
      
        end
      end
      
      class StorageGraphBfgAuthorityFeedbackMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :is_triple_in_scope, as: 'isTripleInScope'
        end
      end
      
      class StorageGraphBfgLegalRequestMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bug_id, :numeric_string => true, as: 'bugId'
        end
      end
      
      class StorageGraphBfgLivegraphProvenanceMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :direct_write_record_ids, as: 'directWriteRecordIds'
          property :lg_internal_writer_id, :numeric_string => true, as: 'lgInternalWriterId'
          property :provenance_only_addition, as: 'provenanceOnlyAddition'
          collection :triangulation_key, as: 'triangulationKey'
          property :weak_data, as: 'weakData'
        end
      end
      
      class StorageGraphBfgLlmPolicyMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :data_access_restrictions, as: 'dataAccessRestrictions'
        end
      end
      
      class StorageGraphBfgLmsPolicyMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :client_ids_allowed, as: 'clientIdsAllowed'
          property :is_editorial, as: 'isEditorial'
          collection :modifications_allowed, as: 'modificationsAllowed'
          property :regions_allowed, as: 'regionsAllowed', class: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions, decorator: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions::Representation
      
          property :regions_disallowed, as: 'regionsDisallowed', class: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions, decorator: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions::Representation
      
          property :requires_attribution, as: 'requiresAttribution'
          property :requires_first_party_only, as: 'requiresFirstPartyOnly'
          property :requires_linkback, as: 'requiresLinkback'
          property :requires_share_alike, as: 'requiresShareAlike'
        end
      end
      
      class StorageGraphBfgPolicyMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :availability_end_timestamp, as: 'availabilityEndTimestamp'
          property :availability_start_timestamp, as: 'availabilityStartTimestamp'
          property :knowledge_panel_syndication_policy_metadata, as: 'knowledgePanelSyndicationPolicyMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata::Representation
      
          collection :legal_allowed_regions, as: 'legalAllowedRegions', class: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions, decorator: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions::Representation
      
          collection :legal_removal_regions, as: 'legalRemovalRegions', class: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions, decorator: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions::Representation
      
          property :llm_policy_metadata, as: 'llmPolicyMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgLlmPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgLlmPolicyMetadata::Representation
      
          property :lms_policy_metadata, as: 'lmsPolicyMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgLmsPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgLmsPolicyMetadata::Representation
      
          collection :policy_data_scope_keys, as: 'policyDataScopeKeys'
          property :policy_source_type, as: 'policySourceType'
          property :rwj_policy_metadata, as: 'rwjPolicyMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgRwjPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgRwjPolicyMetadata::Representation
      
          property :ump_policy_metadata, as: 'umpPolicyMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgUmpPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgUmpPolicyMetadata::Representation
      
        end
      end
      
      class StorageGraphBfgProvenance
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :access_required, as: 'accessRequired'
          property :access_required_int, as: 'accessRequiredInt'
          property :authoring_timestamp, :numeric_string => true, as: 'authoringTimestamp'
          property :creator, as: 'creator'
          property :dataset, as: 'dataset'
          property :extraction_pattern, :base64 => true, as: 'extractionPattern'
          property :extraction_timestamp, :numeric_string => true, as: 'extractionTimestamp'
          property :freebase_attribution, as: 'freebaseAttribution'
          property :is_supporting_data, as: 'isSupportingData'
          property :lg_metadata, as: 'lgMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgLivegraphProvenanceMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgLivegraphProvenanceMetadata::Representation
      
          property :policy_metadata, as: 'policyMetadata', class: Google::Apis::CivicinfoV2::StorageGraphBfgPolicyMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgPolicyMetadata::Representation
      
          property :process, as: 'process'
          property :provenance_extension, as: 'provenanceExtension', class: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet, decorator: Google::Apis::CivicinfoV2::Proto2BridgeMessageSet::Representation
      
          property :ranking_token, as: 'rankingToken'
          property :requires_triangulation, as: 'requiresTriangulation'
          collection :restrictions, as: 'restrictions'
          property :source, as: 'source'
          collection :source_category, as: 'sourceCategory'
          property :source_content_reference, as: 'sourceContentReference', class: Google::Apis::CivicinfoV2::KnowledgeGraphSourceContentReference, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphSourceContentReference::Representation
      
          collection :source_doc_id, as: 'sourceDocId'
          property :spii_certification, as: 'spiiCertification', class: Google::Apis::CivicinfoV2::StorageGraphBfgSpiiCertification, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgSpiiCertification::Representation
      
        end
      end
      
      class StorageGraphBfgPublicInformationMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :attribution_url, as: 'attributionUrl'
          property :last_verified_date, :numeric_string => true, as: 'lastVerifiedDate'
        end
      end
      
      class StorageGraphBfgRwjPolicyMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :eligible_surfaces, as: 'eligibleSurfaces'
        end
      end
      
      class StorageGraphBfgSpiiCertification
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authority_feedback, as: 'authorityFeedback', class: Google::Apis::CivicinfoV2::StorageGraphBfgAuthorityFeedbackMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgAuthorityFeedbackMetadata::Representation
      
          property :legal_request, as: 'legalRequest', class: Google::Apis::CivicinfoV2::StorageGraphBfgLegalRequestMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgLegalRequestMetadata::Representation
      
          property :public_information, as: 'publicInformation', class: Google::Apis::CivicinfoV2::StorageGraphBfgPublicInformationMetadata, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgPublicInformationMetadata::Representation
      
        end
      end
      
      class StorageGraphBfgTriple
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :deleted_on, :numeric_string => true, as: 'deletedOn'
          collection :deletion_provenance, as: 'deletionProvenance', class: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance::Representation
      
          property :edge_weight, as: 'edgeWeight'
          property :expected_proto, as: 'expectedProto'
          property :forward_order, :numeric_string => true, as: 'forwardOrder'
          property :obj, as: 'obj'
          property :obj_type, as: 'objType'
          property :pred, as: 'pred'
          collection :provenance, as: 'provenance', class: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgProvenance::Representation
      
          collection :qualifier_sets, as: 'qualifierSets', class: Google::Apis::CivicinfoV2::KnowledgeGraphQualifierSet, decorator: Google::Apis::CivicinfoV2::KnowledgeGraphQualifierSet::Representation
      
          property :reverse_order, :numeric_string => true, as: 'reverseOrder'
          property :sub, as: 'sub'
          collection :subgraph_id, as: 'subgraphId'
          property :text_lang, as: 'textLang'
          property :timestamp, :numeric_string => true, as: 'timestamp'
        end
      end
      
      class StorageGraphBfgTripleSet
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :triple, as: 'triple', class: Google::Apis::CivicinfoV2::StorageGraphBfgTriple, decorator: Google::Apis::CivicinfoV2::StorageGraphBfgTriple::Representation
      
        end
      end
      
      class StorageGraphBfgUmpPolicyMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :availability_ends, as: 'availabilityEnds'
          property :availability_starts, as: 'availabilityStarts'
          property :regions_allowed, as: 'regionsAllowed', class: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions, decorator: Google::Apis::CivicinfoV2::KeGovernanceTypedRegions::Representation
      
        end
      end
      
      class TelephoneNumber
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :area_code, as: 'areaCode'
          property :country_code, as: 'countryCode'
          property :extension, as: 'extension'
          property :national_prefix, as: 'nationalPrefix'
          collection :number, as: 'number'
        end
      end
    end
  end
end
