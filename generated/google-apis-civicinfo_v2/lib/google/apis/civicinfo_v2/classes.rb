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
      
      # We divide up a week into individual open intervals. If any are present then
      # they must be arranged in strictly increasing order, with non-empty spaces
      # between successive intervals, and all times between 0 and 604800, the number
      # of seconds in a week.
      class BusinessHours
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `dayopen`
        # @return [Fixnum]
        attr_accessor :dayopen
      
        # 
        # Corresponds to the JSON property `interval`
        # @return [Array<Google::Apis::CivicinfoV2::Interval>]
        attr_accessor :interval
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dayopen = args[:dayopen] if args.key?(:dayopen)
          @interval = args[:interval] if args.key?(:interval)
        end
      end
      
      # 
      class CivicinfoApiprotosV2DivisionByAddressResponse
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `divisions`
        # @return [Hash<String,Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision>]
        attr_accessor :divisions
      
        # A simple representation of an address.
        # Corresponds to the JSON property `normalizedInput`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType]
        attr_accessor :normalized_input
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @divisions = args[:divisions] if args.key?(:divisions)
          @normalized_input = args[:normalized_input] if args.key?(:normalized_input)
        end
      end
      
      # The result of a division search query.
      class CivicinfoApiprotosV2DivisionSearchResponse
        include Google::Apis::Core::Hashable
      
        # Identifies what kind of resource this is. Value: the fixed string "civicinfo#
        # divisionSearchResponse".
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # 
        # Corresponds to the JSON property `results`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoApiprotosV2DivisionSearchResult>]
        attr_accessor :results
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @kind = args[:kind] if args.key?(:kind)
          @results = args[:results] if args.key?(:results)
        end
      end
      
      # Represents a political geographic division that matches the requested query.
      class CivicinfoApiprotosV2DivisionSearchResult
        include Google::Apis::Core::Hashable
      
        # Other Open Civic Data identifiers that refer to the same division -- for
        # example, those that refer to other political divisions whose boundaries are
        # defined to be coterminous with this one. For example, ocd-division/country:us/
        # state:wy will include an alias of ocd-division/country:us/state:wy/cd:1, since
        # Wyoming has only one Congressional district.
        # Corresponds to the JSON property `aliases`
        # @return [Array<String>]
        attr_accessor :aliases
      
        # The name of the division.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The unique Open Civic Data identifier for this division
        # Corresponds to the JSON property `ocdId`
        # @return [String]
        attr_accessor :ocd_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @aliases = args[:aliases] if args.key?(:aliases)
          @name = args[:name] if args.key?(:name)
          @ocd_id = args[:ocd_id] if args.key?(:ocd_id)
        end
      end
      
      # The list of elections available for this version of the API.
      class CivicinfoApiprotosV2ElectionsQueryResponse
        include Google::Apis::Core::Hashable
      
        # A list of available elections
        # Corresponds to the JSON property `elections`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaElection>]
        attr_accessor :elections
      
        # Identifies what kind of resource this is. Value: the fixed string "civicinfo#
        # electionsQueryResponse".
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @elections = args[:elections] if args.key?(:elections)
          @kind = args[:kind] if args.key?(:kind)
        end
      end
      
      # The result of a voter info lookup query.
      class CivicinfoApiprotosV2VoterInfoResponse
        include Google::Apis::Core::Hashable
      
        # Contests that will appear on the voter's ballot.
        # Corresponds to the JSON property `contests`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaContest>]
        attr_accessor :contests
      
        # Locations where a voter is eligible to drop off a completed ballot. The voter
        # must have received and completed a ballot prior to arriving at the location.
        # The location may not have ballots available on the premises. These locations
        # could be open on or before election day as indicated in the pollingHours field.
        # Corresponds to the JSON property `dropOffLocations`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation>]
        attr_accessor :drop_off_locations
      
        # Locations where the voter is eligible to vote early, prior to election day.
        # Corresponds to the JSON property `earlyVoteSites`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation>]
        attr_accessor :early_vote_sites
      
        # Information about the election that was queried.
        # Corresponds to the JSON property `election`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaElection]
        attr_accessor :election
      
        # Identifies what kind of resource this is. Value: the fixed string "civicinfo#
        # voterInfoResponse".
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # Specifies whether voters in the precinct vote only by mailing their ballots (
        # with the possible option of dropping off their ballots as well).
        # Corresponds to the JSON property `mailOnly`
        # @return [Boolean]
        attr_accessor :mail_only
        alias_method :mail_only?, :mail_only
      
        # A simple representation of an address.
        # Corresponds to the JSON property `normalizedInput`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType]
        attr_accessor :normalized_input
      
        # When there are multiple elections for a voter address, the otherElections
        # field is populated in the API response and there are two possibilities: 1. If
        # the earliest election is not the intended election, specify the election ID of
        # the desired election in a second API request using the electionId field. 2. If
        # these elections occur on the same day, the API doesn?t return any polling
        # location, contest, or election official information to ensure that an
        # additional query is made. For user-facing applications, we recommend
        # displaying these elections to the user to disambiguate. A second API request
        # using the electionId field should be made for the election that is relevant to
        # the user.
        # Corresponds to the JSON property `otherElections`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaElection>]
        attr_accessor :other_elections
      
        # Locations where the voter is eligible to vote on election day.
        # Corresponds to the JSON property `pollingLocations`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaPollingLocation>]
        attr_accessor :polling_locations
      
        # 
        # Corresponds to the JSON property `precinctId`
        # @return [String]
        attr_accessor :precinct_id
      
        # The precincts that match this voter's address. Will only be returned for
        # project IDs which have been allowlisted as "partner projects".
        # Corresponds to the JSON property `precincts`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaPrecinct>]
        attr_accessor :precincts
      
        # Local Election Information for the state that the voter votes in. For the US,
        # there will only be one element in this array.
        # Corresponds to the JSON property `state`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrationRegion>]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contests = args[:contests] if args.key?(:contests)
          @drop_off_locations = args[:drop_off_locations] if args.key?(:drop_off_locations)
          @early_vote_sites = args[:early_vote_sites] if args.key?(:early_vote_sites)
          @election = args[:election] if args.key?(:election)
          @kind = args[:kind] if args.key?(:kind)
          @mail_only = args[:mail_only] if args.key?(:mail_only)
          @normalized_input = args[:normalized_input] if args.key?(:normalized_input)
          @other_elections = args[:other_elections] if args.key?(:other_elections)
          @polling_locations = args[:polling_locations] if args.key?(:polling_locations)
          @precinct_id = args[:precinct_id] if args.key?(:precinct_id)
          @precincts = args[:precincts] if args.key?(:precincts)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # 
      class CivicinfoCommonGeocodedAddressAttributes
        include Google::Apis::Core::Hashable
      
        # Represents the best estimate of whether or not the input address was fully
        # understood and the address is correctly componentized. Mirrors the same-name
        # field in geostore.staging.AddressLinkupScoringProto.
        # Corresponds to the JSON property `addressUnderstood`
        # @return [Boolean]
        attr_accessor :address_understood
        alias_method :address_understood?, :address_understood
      
        # Indicates if this address has passed lint and can be added to MapFacts.
        # Mirrors the same-name field in geostore.staging.AddressLinkupProto.
        # Corresponds to the JSON property `addressValidForMapfacts`
        # @return [Boolean]
        attr_accessor :address_valid_for_mapfacts
        alias_method :address_valid_for_mapfacts?, :address_valid_for_mapfacts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @address_understood = args[:address_understood] if args.key?(:address_understood)
          @address_valid_for_mapfacts = args[:address_valid_for_mapfacts] if args.key?(:address_valid_for_mapfacts)
        end
      end
      
      # 
      class CivicinfoCommonGeocodedFeatureAttributes
        include Google::Apis::Core::Hashable
      
        # A measure of the precision of the feature's geocoded center. Mirrors geostore.
        # staging.AddressLinkupFeatureProto.feature_extent_in_meters.
        # Corresponds to the JSON property `featurePositionPrecisionMeters`
        # @return [Float]
        attr_accessor :feature_position_precision_meters
      
        # The query string sent to the geocoder that produced this feature
        # Corresponds to the JSON property `queryString`
        # @return [String]
        attr_accessor :query_string
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_position_precision_meters = args[:feature_position_precision_meters] if args.key?(:feature_position_precision_meters)
          @query_string = args[:query_string] if args.key?(:query_string)
        end
      end
      
      # Detailed summary of the result from geocoding an address
      class CivicinfoCommonGeocodingSummary
        include Google::Apis::Core::Hashable
      
        # Represents the best estimate of whether or not the input address was fully
        # understood and the address is correctly componentized. Mirrors the same-name
        # field in geostore.staging.AddressLinkupScoringProto.
        # Corresponds to the JSON property `addressUnderstood`
        # @return [Boolean]
        attr_accessor :address_understood
        alias_method :address_understood?, :address_understood
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `featureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :feature_id
      
        # The feature type for the FeatureProto returned by the geocoder
        # Corresponds to the JSON property `featureType`
        # @return [String]
        attr_accessor :feature_type
      
        # Precision of the center point (lat/long) of the geocoded FeatureProto
        # Corresponds to the JSON property `positionPrecisionMeters`
        # @return [Float]
        attr_accessor :position_precision_meters
      
        # The query sent to the geocoder
        # Corresponds to the JSON property `queryString`
        # @return [String]
        attr_accessor :query_string
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @address_understood = args[:address_understood] if args.key?(:address_understood)
          @feature_id = args[:feature_id] if args.key?(:feature_id)
          @feature_type = args[:feature_type] if args.key?(:feature_type)
          @position_precision_meters = args[:position_precision_meters] if args.key?(:position_precision_meters)
          @query_string = args[:query_string] if args.key?(:query_string)
        end
      end
      
      # Describes information about a regional election administrative area.
      class CivicinfoSchemaAdministrationRegion
        include Google::Apis::Core::Hashable
      
        # Encapsulates the information needed for blocklisting an entry.
        # Corresponds to the JSON property `blocklisted`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry]
        attr_accessor :blocklisted
      
        # The unique governmental code assigned for this region. In the US this is a
        # FIPS code
        # Corresponds to the JSON property `code`
        # @return [String]
        attr_accessor :code
      
        # These fields are used for indexing
        # Corresponds to the JSON property `datasetId`
        # @return [Fixnum]
        attr_accessor :dataset_id
      
        # The list of unofficial early vote site IDs for this region, if any.
        # Corresponds to the JSON property `earlyVoteSiteId`
        # @return [Array<String>]
        attr_accessor :early_vote_site_id
      
        # Information about an election administrative body (e.g. County Board of
        # Elections).
        # Corresponds to the JSON property `electionAdministrationBody`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrativeBody]
        attr_accessor :election_administration_body
      
        # TODO(csabnis) Remove this as we shouldn't need it.
        # Corresponds to the JSON property `electionId`
        # @return [Fixnum]
        attr_accessor :election_id
      
        # 
        # Corresponds to the JSON property `encompassingRegionCode`
        # @return [String]
        attr_accessor :encompassing_region_code
      
        # 
        # Corresponds to the JSON property `encompassingRegionId`
        # @return [String]
        attr_accessor :encompassing_region_id
      
        # 
        # Corresponds to the JSON property `internal_id`
        # @return [String]
        attr_accessor :internal_id
      
        # Describes information about a regional election administrative area.
        # Corresponds to the JSON property `local_jurisdiction`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaAdministrationRegion]
        attr_accessor :local_jurisdiction
      
        # Indicates that the proto was manually updated and should not be overwritten by
        # the pipeline.
        # Corresponds to the JSON property `manuallyUpdated`
        # @return [Boolean]
        attr_accessor :manually_updated
        alias_method :manually_updated?, :manually_updated
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The list of all polling location IDs for this region, including day-of.
        # Corresponds to the JSON property `pollingLocationId`
        # @return [Array<String>]
        attr_accessor :polling_location_id
      
        # A list of sources for this area. If multiple sources are listed the data has
        # been aggregated from those sources.
        # Corresponds to the JSON property `sources`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaSource>]
        attr_accessor :sources
      
        # Information pertaining to the version/history of an entity
        # Corresponds to the JSON property `version`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaVersion]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @blocklisted = args[:blocklisted] if args.key?(:blocklisted)
          @code = args[:code] if args.key?(:code)
          @dataset_id = args[:dataset_id] if args.key?(:dataset_id)
          @early_vote_site_id = args[:early_vote_site_id] if args.key?(:early_vote_site_id)
          @election_administration_body = args[:election_administration_body] if args.key?(:election_administration_body)
          @election_id = args[:election_id] if args.key?(:election_id)
          @encompassing_region_code = args[:encompassing_region_code] if args.key?(:encompassing_region_code)
          @encompassing_region_id = args[:encompassing_region_id] if args.key?(:encompassing_region_id)
          @internal_id = args[:internal_id] if args.key?(:internal_id)
          @local_jurisdiction = args[:local_jurisdiction] if args.key?(:local_jurisdiction)
          @manually_updated = args[:manually_updated] if args.key?(:manually_updated)
          @name = args[:name] if args.key?(:name)
          @polling_location_id = args[:polling_location_id] if args.key?(:polling_location_id)
          @sources = args[:sources] if args.key?(:sources)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Information about an election administrative body (e.g. County Board of
      # Elections).
      class CivicinfoSchemaAdministrativeBody
        include Google::Apis::Core::Hashable
      
        # A URL provided by this administrative body for information on absentee voting.
        # Corresponds to the JSON property `absenteeVotingInfoUrl`
        # @return [String]
        attr_accessor :absentee_voting_info_url
      
        # The address of the administrative body as a list of address lines. These come
        # from the source data in VIP 5.0 and are geocoded to populate the structured
        # physical_address field above that is ultimately returned in the API.
        # Corresponds to the JSON property `addressLine`
        # @return [Array<String>]
        attr_accessor :address_line
      
        # A URL provided by this administrative body to give contest information to the
        # voter.
        # Corresponds to the JSON property `ballotInfoUrl`
        # @return [String]
        attr_accessor :ballot_info_url
      
        # A URL provided by this administrative body to provide tracking information for
        # a provisional ballot. To support EAC guidelines for "Processing Provisional
        # Ballots"
        # Corresponds to the JSON property `ballotProvisionalTrackingUrl`
        # @return [String]
        attr_accessor :ballot_provisional_tracking_url
      
        # A URL provided by this administrative body to provide tracking information for
        # a ballot cast by mail.
        # Corresponds to the JSON property `ballotTrackingUrl`
        # @return [String]
        attr_accessor :ballot_tracking_url
      
        # A simple representation of an address.
        # Corresponds to the JSON property `correspondenceAddress`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType]
        attr_accessor :correspondence_address
      
        # A URL provided by this administrative body for looking up general election
        # information.
        # Corresponds to the JSON property `electionInfoUrl`
        # @return [String]
        attr_accessor :election_info_url
      
        # A last minute or emergency notification text would be placed here.
        # Corresponds to the JSON property `electionNoticeText`
        # @return [String]
        attr_accessor :election_notice_text
      
        # An optional url for additional information related to the election notice.
        # Corresponds to the JSON property `electionNoticeUrl`
        # @return [String]
        attr_accessor :election_notice_url
      
        # The election officials for this election administrative body.
        # Corresponds to the JSON property `electionOfficials`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaElectionOfficial>]
        attr_accessor :election_officials
      
        # A URL provided by this administrative body for confirming that the voter is
        # registered to vote.
        # Corresponds to the JSON property `electionRegistrationConfirmationUrl`
        # @return [String]
        attr_accessor :election_registration_confirmation_url
      
        # A URL provided by this administrative body for looking up how to register to
        # vote.
        # Corresponds to the JSON property `electionRegistrationUrl`
        # @return [String]
        attr_accessor :election_registration_url
      
        # A URL provided by this administrative body describing election rules to the
        # voter.
        # Corresponds to the JSON property `electionRulesUrl`
        # @return [String]
        attr_accessor :election_rules_url
      
        # A description of the hours of operation for this administrative body.
        # Corresponds to the JSON property `hoursOfOperation`
        # @return [String]
        attr_accessor :hours_of_operation
      
        # 
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # The name of this election administrative body.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # A simple representation of an address.
        # Corresponds to the JSON property `physicalAddress`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType]
        attr_accessor :physical_address
      
        # A description of the services this administrative body may provide.
        # Corresponds to the JSON property `voter_services`
        # @return [Array<String>]
        attr_accessor :voter_services
      
        # A URL provided by this administrative body for looking up where to vote.
        # Corresponds to the JSON property `votingLocationFinderUrl`
        # @return [String]
        attr_accessor :voting_location_finder_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @absentee_voting_info_url = args[:absentee_voting_info_url] if args.key?(:absentee_voting_info_url)
          @address_line = args[:address_line] if args.key?(:address_line)
          @ballot_info_url = args[:ballot_info_url] if args.key?(:ballot_info_url)
          @ballot_provisional_tracking_url = args[:ballot_provisional_tracking_url] if args.key?(:ballot_provisional_tracking_url)
          @ballot_tracking_url = args[:ballot_tracking_url] if args.key?(:ballot_tracking_url)
          @correspondence_address = args[:correspondence_address] if args.key?(:correspondence_address)
          @election_info_url = args[:election_info_url] if args.key?(:election_info_url)
          @election_notice_text = args[:election_notice_text] if args.key?(:election_notice_text)
          @election_notice_url = args[:election_notice_url] if args.key?(:election_notice_url)
          @election_officials = args[:election_officials] if args.key?(:election_officials)
          @election_registration_confirmation_url = args[:election_registration_confirmation_url] if args.key?(:election_registration_confirmation_url)
          @election_registration_url = args[:election_registration_url] if args.key?(:election_registration_url)
          @election_rules_url = args[:election_rules_url] if args.key?(:election_rules_url)
          @hours_of_operation = args[:hours_of_operation] if args.key?(:hours_of_operation)
          @id = args[:id] if args.key?(:id)
          @name = args[:name] if args.key?(:name)
          @physical_address = args[:physical_address] if args.key?(:physical_address)
          @voter_services = args[:voter_services] if args.key?(:voter_services)
          @voting_location_finder_url = args[:voting_location_finder_url] if args.key?(:voting_location_finder_url)
        end
      end
      
      # 
      class CivicinfoSchemaBallot
        include Google::Apis::Core::Hashable
      
        # The candidate choices for this contest. This field used to be flattened up to
        # the Contest message with the "flatten_message" annotation. Now, the candidates
        # are explicitly flattened in code to Contest.candidate.
        # Corresponds to the JSON property `ballotCandidates`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate>]
        attr_accessor :ballot_candidates
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ballot_candidates = args[:ballot_candidates] if args.key?(:ballot_candidates)
        end
      end
      
      # Encapsulates the information needed for blocklisting an entry.
      class CivicinfoSchemaBlocklistEntry
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `reason`
        # @return [String]
        attr_accessor :reason
      
        # 
        # Corresponds to the JSON property `reportedBy`
        # @return [String]
        attr_accessor :reported_by
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @reason = args[:reason] if args.key?(:reason)
          @reported_by = args[:reported_by] if args.key?(:reported_by)
        end
      end
      
      # Information about a candidate running for elected office.
      class CivicinfoSchemaCandidate
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `biography`
        # @return [String]
        attr_accessor :biography
      
        # This is always populated with the name of a single candidate, as opposed to
        # the name field above that may be a concatenation of names in a ticket. In a
        # joint ticket this field either refers to the name of the top ticket candidate
        # or the name of the running mate.
        # Corresponds to the JSON property `candidateName`
        # @return [String]
        attr_accessor :candidate_name
      
        # The URL for the candidate's campaign web site.
        # Corresponds to the JSON property `candidateUrl`
        # @return [String]
        attr_accessor :candidate_url
      
        # A list of known (social) media channels for this candidate.
        # Corresponds to the JSON property `channels`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaChannel>]
        attr_accessor :channels
      
        # The email address for the candidate's campaign.
        # Corresponds to the JSON property `email`
        # @return [String]
        attr_accessor :email
      
        # A simple representation of an address.
        # Corresponds to the JSON property `filedMailingAddress`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType]
        attr_accessor :filed_mailing_address
      
        # 
        # Corresponds to the JSON property `id`
        # @return [Fixnum]
        attr_accessor :id
      
        # Whether the candidate is an incumbent (i.e., currently holds the same office
        # this contest elects). If absent, this was unspecified in the source data.
        # Corresponds to the JSON property `isIncumbent`
        # @return [Boolean]
        attr_accessor :is_incumbent
        alias_method :is_incumbent?, :is_incumbent
      
        # Foreign key (e.g. object of /type/object/key predicate) for this candidate in
        # KG, if available. Foreign keys for candidates are based on the candidate's
        # identifier in the source dataset; right now, only BIP candidates get one, and
        # the FKs take the form /authority/civics/bip_candidate/$ctcl_uuid.
        # Corresponds to the JSON property `kgForeignKey`
        # @return [String]
        attr_accessor :kg_foreign_key
      
        # MID of candidate in knowledge graph, when available.
        # Corresponds to the JSON property `mid`
        # @return [String]
        attr_accessor :mid
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The order the candidate appears on the ballot for this contest.
        # Corresponds to the JSON property `orderOnBallot`
        # @return [Fixnum]
        attr_accessor :order_on_ballot
      
        # The full name of the party the candidate is a member of.
        # Corresponds to the JSON property `party`
        # @return [String]
        attr_accessor :party
      
        # Next ID: 23 A unique id from the connected Person object.
        # Corresponds to the JSON property `personId`
        # @return [String]
        attr_accessor :person_id
      
        # The voice phone number for the candidate's campaign office.
        # Corresponds to the JSON property `phone`
        # @return [String]
        attr_accessor :phone
      
        # A URL for a photo of the candidate.
        # Corresponds to the JSON property `photoUrl`
        # @return [String]
        attr_accessor :photo_url
      
        # The candidate's profession (e.g. businessman, lawyer), presumably pre-politics.
        # Corresponds to the JSON property `profession`
        # @return [String]
        attr_accessor :profession
      
        # Information about a candidate running for elected office.
        # Corresponds to the JSON property `runningMate`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate]
        attr_accessor :running_mate
      
        # A URL for a photo of the candidate, to be used only with Search.
        # Corresponds to the JSON property `searchImageUrl`
        # @return [String]
        attr_accessor :search_image_url
      
        # The source-specified order of this candidate on the ballot for this contest.
        # Corresponds to the JSON property `sortOrder`
        # @return [Fixnum]
        attr_accessor :sort_order
      
        # Upstream identifier, if they use a string
        # Corresponds to the JSON property `sourceId`
        # @return [String]
        attr_accessor :source_id
      
        # A list of proto fields that came from unofficial sources This is not surfaced
        # back in the API. We will use this to trim out the response if only official
        # data is requested.
        # Corresponds to the JSON property `unofficiallySourcedField`
        # @return [Array<String>]
        attr_accessor :unofficially_sourced_field
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @biography = args[:biography] if args.key?(:biography)
          @candidate_name = args[:candidate_name] if args.key?(:candidate_name)
          @candidate_url = args[:candidate_url] if args.key?(:candidate_url)
          @channels = args[:channels] if args.key?(:channels)
          @email = args[:email] if args.key?(:email)
          @filed_mailing_address = args[:filed_mailing_address] if args.key?(:filed_mailing_address)
          @id = args[:id] if args.key?(:id)
          @is_incumbent = args[:is_incumbent] if args.key?(:is_incumbent)
          @kg_foreign_key = args[:kg_foreign_key] if args.key?(:kg_foreign_key)
          @mid = args[:mid] if args.key?(:mid)
          @name = args[:name] if args.key?(:name)
          @order_on_ballot = args[:order_on_ballot] if args.key?(:order_on_ballot)
          @party = args[:party] if args.key?(:party)
          @person_id = args[:person_id] if args.key?(:person_id)
          @phone = args[:phone] if args.key?(:phone)
          @photo_url = args[:photo_url] if args.key?(:photo_url)
          @profession = args[:profession] if args.key?(:profession)
          @running_mate = args[:running_mate] if args.key?(:running_mate)
          @search_image_url = args[:search_image_url] if args.key?(:search_image_url)
          @sort_order = args[:sort_order] if args.key?(:sort_order)
          @source_id = args[:source_id] if args.key?(:source_id)
          @unofficially_sourced_field = args[:unofficially_sourced_field] if args.key?(:unofficially_sourced_field)
        end
      end
      
      # A social media or web channel for a candidate.
      class CivicinfoSchemaChannel
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Information about a contest that appears on a voter's ballot.
      class CivicinfoSchemaContest
        include Google::Apis::Core::Hashable
      
        # The candidates. The Ballot object is flattened in code to the Contest.
        # candidate field when it is returned through the API so this field doesn't need
        # to be exposed.
        # Corresponds to the JSON property `ballot`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaBallot]
        attr_accessor :ballot
      
        # A number specifying the position of this contest on the voter's ballot.
        # Corresponds to the JSON property `ballotPlacement`
        # @return [Fixnum]
        attr_accessor :ballot_placement
      
        # The official title on the ballot for this contest, only where available.
        # Corresponds to the JSON property `ballotTitle`
        # @return [String]
        attr_accessor :ballot_title
      
        # Encapsulates the information needed for blocklisting an entry.
        # Corresponds to the JSON property `blocklisted`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry]
        attr_accessor :blocklisted
      
        # The candidate choices for this contest. This field is populated by a manual
        # flattening in code of the Ballot.candidate field.
        # Corresponds to the JSON property `candidates`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaCandidate>]
        attr_accessor :candidates
      
        # Information about a contest that appears on a voter's ballot.
        # Corresponds to the JSON property `contestExt`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaContest]
        attr_accessor :contest_ext
      
        # The KG MID (type:/government/election) of this contest.
        # Corresponds to the JSON property `contestMid`
        # @return [String]
        attr_accessor :contest_mid
      
        # 
        # Corresponds to the JSON property `datasetId`
        # @return [Fixnum]
        attr_accessor :dataset_id
      
        # Describes the geographic scope of a contest.
        # Corresponds to the JSON property `district`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaElectoralDistrict]
        attr_accessor :district
      
        # 
        # Corresponds to the JSON property `electionId`
        # @return [Fixnum]
        attr_accessor :election_id
      
        # A description of any additional eligibility requirements for voting in this
        # contest.
        # Corresponds to the JSON property `electorateSpecifications`
        # @return [String]
        attr_accessor :electorate_specifications
      
        # The contest id for the general election. This is a vendor-specific identifier
        # that doesn't correspond to a CIS identifier.
        # Corresponds to the JSON property `generalElectionContestId`
        # @return [String]
        attr_accessor :general_election_contest_id
      
        # 
        # Corresponds to the JSON property `internal_id`
        # @return [String]
        attr_accessor :internal_id
      
        # 
        # Corresponds to the JSON property `isRetention`
        # @return [Boolean]
        attr_accessor :is_retention
        alias_method :is_retention?, :is_retention
      
        # Describes the geographic scope of a contest.
        # Corresponds to the JSON property `jurisdiction`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaElectoralDistrict]
        attr_accessor :jurisdiction
      
        # The levels of government of the office for this contest. There may be more
        # than one in cases where a jurisdiction effectively acts at two different
        # levels of government; for example, the mayor of the District of Columbia acts
        # at "locality" level, but also effectively at both "administrative-area-2" and "
        # administrative-area-1".
        # Corresponds to the JSON property `level`
        # @return [Array<String>]
        attr_accessor :level
      
        # The level of office for this contest. One of: federal, state, county, city,
        # other
        # Corresponds to the JSON property `level_v1`
        # @return [String]
        attr_accessor :level_v1
      
        # Localized descriptions of the office this candidate is running for in 300
        # characters or less. The entries should be treated as a map. The same locale
        # should not occur more than once.
        # Corresponds to the JSON property `localizedOfficeDescription`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaLocalizedString>]
        attr_accessor :localized_office_description
      
        # Indicates that the proto was manually updated and should not be overwritten by
        # the pipeline.
        # Corresponds to the JSON property `manuallyUpdated`
        # @return [Boolean]
        attr_accessor :manually_updated
        alias_method :manually_updated?, :manually_updated
      
        # The number of candidates that will be elected to office in this contest.
        # Corresponds to the JSON property `numberElected`
        # @return [Fixnum]
        attr_accessor :number_elected
      
        # The number of candidates that a voter may vote for in this contest.
        # Corresponds to the JSON property `numberVotingFor`
        # @return [Fixnum]
        attr_accessor :number_voting_for
      
        # The name of the office for this contest.
        # Corresponds to the JSON property `office`
        # @return [String]
        attr_accessor :office
      
        # The specific governmental body the office is a part of, including the
        # jurisdiction.
        # Corresponds to the JSON property `officeBody`
        # @return [String]
        attr_accessor :office_body
      
        # The category of the office. This should describe the governmental body w/o
        # geographic identifiers. For example, the NC State Senate might be described as
        # "State Senate". For now this is a string but we may deprecate it for an
        # enumeration in the future.
        # Corresponds to the JSON property `officeCategory`
        # @return [String]
        attr_accessor :office_category
      
        # A description of the office this candidate is running for in 300 characters or
        # less. The language is in the user's locale (obtained from the request). If the
        # locale cannot be determined, an available English description is returned.
        # Corresponds to the JSON property `officeDescription`
        # @return [String]
        attr_accessor :office_description
      
        # This is basically never populated and is implied by the type being "Primary"
        # in most cases. We'll add this back if it proves to be useful.
        # Corresponds to the JSON property `partisan`
        # @return [String]
        attr_accessor :partisan
      
        # If this is a partisan election, the name of the party/parties it is for.
        # Corresponds to the JSON property `primaryParties`
        # @return [Array<String>]
        attr_accessor :primary_parties
      
        # The set of ballot responses for the referendum. A ballot response represents a
        # line on the ballot. Common examples might include "yes" or "no" for referenda.
        # This field is only populated for contests of type 'Referendum'.
        # Corresponds to the JSON property `referendumBallotResponses`
        # @return [Array<String>]
        attr_accessor :referendum_ballot_responses
      
        # Specifies a short summary of the referendum that is typically on the ballot
        # below the title but above the text. This field is only populated for contests
        # of type 'Referendum'.
        # Corresponds to the JSON property `referendumBrief`
        # @return [String]
        attr_accessor :referendum_brief
      
        # A statement in opposition to the referendum. It does not necessarily appear on
        # the ballot. This field is only populated for contests of type 'Referendum'.
        # Corresponds to the JSON property `referendumConStatement`
        # @return [String]
        attr_accessor :referendum_con_statement
      
        # Specifies what effect abstaining (not voting) on the proposition will have (i.
        # e. whether abstaining is considered a vote against it). This field is only
        # populated for contests of type 'Referendum'.
        # Corresponds to the JSON property `referendumEffectOfAbstain`
        # @return [String]
        attr_accessor :referendum_effect_of_abstain
      
        # The threshold of votes that the referendum needs in order to pass, e.g. "two-
        # thirds". This field is only populated for contests of type 'Referendum'.
        # Corresponds to the JSON property `referendumPassageThreshold`
        # @return [String]
        attr_accessor :referendum_passage_threshold
      
        # A statement in favor of the referendum. It does not necessarily appear on the
        # ballot. This field is only populated for contests of type 'Referendum'.
        # Corresponds to the JSON property `referendumProStatement`
        # @return [String]
        attr_accessor :referendum_pro_statement
      
        # A brief description of the referendum. This field is only populated for
        # contests of type 'Referendum'.
        # Corresponds to the JSON property `referendumSubtitle`
        # @return [String]
        attr_accessor :referendum_subtitle
      
        # The full text of the referendum. This field is only populated for contests of
        # type 'Referendum'.
        # Corresponds to the JSON property `referendumText`
        # @return [String]
        attr_accessor :referendum_text
      
        # The title of the referendum (e.g. 'Proposition 42'). This field is only
        # populated for contests of type 'Referendum'.
        # Corresponds to the JSON property `referendumTitle`
        # @return [String]
        attr_accessor :referendum_title
      
        # A list of topics of a referendum. This field is only populated for contests of
        # the type 'Referendum'.
        # Corresponds to the JSON property `referendumTopic`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaReferendumTopic>]
        attr_accessor :referendum_topic
      
        # A link to the referendum. This field is only populated for contests of type '
        # Referendum'.
        # Corresponds to the JSON property `referendumUrl`
        # @return [String]
        attr_accessor :referendum_url
      
        # The roles which this office fulfills.
        # Corresponds to the JSON property `roles`
        # @return [Array<String>]
        attr_accessor :roles
      
        # Extra disambiguating text for distinct seats within the same office (and
        # district, where applicable).
        # Corresponds to the JSON property `seat`
        # @return [String]
        attr_accessor :seat
      
        # A list of sources for this contest. If multiple sources are listed, the data
        # has been aggregated from those sources.
        # Corresponds to the JSON property `sources`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaSource>]
        attr_accessor :sources
      
        # "Yes" or "No" depending on whether this a contest being held outside the
        # normal election cycle.
        # Corresponds to the JSON property `special`
        # @return [String]
        attr_accessor :special
      
        # When does the winner take office? "yyyy-MM-dd"
        # Corresponds to the JSON property `startDate`
        # @return [String]
        attr_accessor :start_date
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # Information pertaining to the version/history of an entity
        # Corresponds to the JSON property `version`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaVersion]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ballot = args[:ballot] if args.key?(:ballot)
          @ballot_placement = args[:ballot_placement] if args.key?(:ballot_placement)
          @ballot_title = args[:ballot_title] if args.key?(:ballot_title)
          @blocklisted = args[:blocklisted] if args.key?(:blocklisted)
          @candidates = args[:candidates] if args.key?(:candidates)
          @contest_ext = args[:contest_ext] if args.key?(:contest_ext)
          @contest_mid = args[:contest_mid] if args.key?(:contest_mid)
          @dataset_id = args[:dataset_id] if args.key?(:dataset_id)
          @district = args[:district] if args.key?(:district)
          @election_id = args[:election_id] if args.key?(:election_id)
          @electorate_specifications = args[:electorate_specifications] if args.key?(:electorate_specifications)
          @general_election_contest_id = args[:general_election_contest_id] if args.key?(:general_election_contest_id)
          @internal_id = args[:internal_id] if args.key?(:internal_id)
          @is_retention = args[:is_retention] if args.key?(:is_retention)
          @jurisdiction = args[:jurisdiction] if args.key?(:jurisdiction)
          @level = args[:level] if args.key?(:level)
          @level_v1 = args[:level_v1] if args.key?(:level_v1)
          @localized_office_description = args[:localized_office_description] if args.key?(:localized_office_description)
          @manually_updated = args[:manually_updated] if args.key?(:manually_updated)
          @number_elected = args[:number_elected] if args.key?(:number_elected)
          @number_voting_for = args[:number_voting_for] if args.key?(:number_voting_for)
          @office = args[:office] if args.key?(:office)
          @office_body = args[:office_body] if args.key?(:office_body)
          @office_category = args[:office_category] if args.key?(:office_category)
          @office_description = args[:office_description] if args.key?(:office_description)
          @partisan = args[:partisan] if args.key?(:partisan)
          @primary_parties = args[:primary_parties] if args.key?(:primary_parties)
          @referendum_ballot_responses = args[:referendum_ballot_responses] if args.key?(:referendum_ballot_responses)
          @referendum_brief = args[:referendum_brief] if args.key?(:referendum_brief)
          @referendum_con_statement = args[:referendum_con_statement] if args.key?(:referendum_con_statement)
          @referendum_effect_of_abstain = args[:referendum_effect_of_abstain] if args.key?(:referendum_effect_of_abstain)
          @referendum_passage_threshold = args[:referendum_passage_threshold] if args.key?(:referendum_passage_threshold)
          @referendum_pro_statement = args[:referendum_pro_statement] if args.key?(:referendum_pro_statement)
          @referendum_subtitle = args[:referendum_subtitle] if args.key?(:referendum_subtitle)
          @referendum_text = args[:referendum_text] if args.key?(:referendum_text)
          @referendum_title = args[:referendum_title] if args.key?(:referendum_title)
          @referendum_topic = args[:referendum_topic] if args.key?(:referendum_topic)
          @referendum_url = args[:referendum_url] if args.key?(:referendum_url)
          @roles = args[:roles] if args.key?(:roles)
          @seat = args[:seat] if args.key?(:seat)
          @sources = args[:sources] if args.key?(:sources)
          @special = args[:special] if args.key?(:special)
          @start_date = args[:start_date] if args.key?(:start_date)
          @type = args[:type] if args.key?(:type)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Message that encapsulates a deadline.
      class CivicinfoSchemaDeadline
        include Google::Apis::Core::Hashable
      
        # Date in ISO format (yyyy-MM-dd) e.g. 2012-11-06
        # Corresponds to the JSON property `date`
        # @return [String]
        attr_accessor :date
      
        # Time in ISO format (HH:mm:ss['Z'|('+'|'-')HH:mm]) e.g. 06:00:00-07:00
        # Corresponds to the JSON property `time`
        # @return [String]
        attr_accessor :time
      
        # Type of deadline.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @date = args[:date] if args.key?(:date)
          @time = args[:time] if args.key?(:time)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Information about the election that was queried.
      class CivicinfoSchemaElection
        include Google::Apis::Core::Hashable
      
        # Absentee ballot deadline. Only populated if there is a consistent deadline for
        # all regions covered by this election.
        # Corresponds to the JSON property `absenteeBallotDeadline`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaDeadline>]
        attr_accessor :absentee_ballot_deadline
      
        # If set, restrict the referers to these allowed URLs.
        # Corresponds to the JSON property `allowedReferer`
        # @return [Array<String>]
        attr_accessor :allowed_referer
      
        # The qps limit to send to the API. If qps to the API exceeds this amount send a
        # 503. This provides the Big Red Button. Just set to 0 to stop proxying.
        # Corresponds to the JSON property `apiProxyQpsLimit`
        # @return [Fixnum]
        attr_accessor :api_proxy_qps_limit
      
        # If we have a proxy election, what is the URL
        # Corresponds to the JSON property `apiProxyUrlBase`
        # @return [String]
        attr_accessor :api_proxy_url_base
      
        # How is the election specified
        # Corresponds to the JSON property `dataSourceType`
        # @return [String]
        attr_accessor :data_source_type
      
        # What is the default language for responses for this election
        # Corresponds to the JSON property `defaultLanguage`
        # @return [String]
        attr_accessor :default_language
      
        # Early vote start date in YYYY-MM-DD format. This field is only populated if
        # there is a consistent end date for all regions covered by this election.
        # Corresponds to the JSON property `earlyVoteEndDate`
        # @return [String]
        attr_accessor :early_vote_end_date
      
        # Early vote start date in YYYY-MM-DD format. This field is only populated if
        # there is a consistent start date for all regions covered by this election.
        # Corresponds to the JSON property `earlyVoteStartDate`
        # @return [String]
        attr_accessor :early_vote_start_date
      
        # Day of the election in YYYY-MM-DD format.
        # Corresponds to the JSON property `electionDay`
        # @return [String]
        attr_accessor :election_day
      
        # 
        # Corresponds to the JSON property `id`
        # @return [Fixnum]
        attr_accessor :id
      
        # Last updated
        # Corresponds to the JSON property `lastUpdated`
        # @return [Fixnum]
        attr_accessor :last_updated
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The political division of the election. Represented as an OCD Division ID.
        # Voters within these political jurisdictions are covered by this election. This
        # is typically a state such as ocd-division/country:us/state:ca or for the
        # midterms or general election the entire US (i.e. ocd-division/country:us).
        # Corresponds to the JSON property `ocdDivisionId`
        # @return [String]
        attr_accessor :ocd_division_id
      
        # A list of states whose free-form early voting hours are known to fully specify
        # their early vote dates, making the dates redundant to render in the UI.
        # Corresponds to the JSON property `redundantEvDatesStates`
        # @return [Array<String>]
        attr_accessor :redundant_ev_dates_states
      
        # 
        # Corresponds to the JSON property `shapeLookupBehavior`
        # @return [String]
        attr_accessor :shape_lookup_behavior
      
        # How are voters assigned to jurisdictions in this election Not exposed publicly
        # as it is irrelevant given that we have version separation
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # Specifies rules such that only certain responses are returned. Currently only
        # used in US elections. Allows for testing voter info data on prod URLs on a
        # state by state basis before making them generally available.
        # Corresponds to the JSON property `voterInfoAllowlist`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaResponseAllowlist]
        attr_accessor :voter_info_allowlist
      
        # Specifies rules such that only certain responses are returned. Currently only
        # used in US elections. Allows for testing voter info data on prod URLs on a
        # state by state basis before making them generally available.
        # Corresponds to the JSON property `voterInfoAllowlistAfterDatafeedApplication`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaResponseAllowlist]
        attr_accessor :voter_info_allowlist_after_datafeed_application
      
        # What is the status of the voter information for this election.
        # Corresponds to the JSON property `voterInfoStatus`
        # @return [String]
        attr_accessor :voter_info_status
      
        # Voter registration deadline. Only populated if there is a consistent deadline
        # for all regions covered by this election.
        # Corresponds to the JSON property `voterRegistrationDeadline`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaDeadline>]
        attr_accessor :voter_registration_deadline
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @absentee_ballot_deadline = args[:absentee_ballot_deadline] if args.key?(:absentee_ballot_deadline)
          @allowed_referer = args[:allowed_referer] if args.key?(:allowed_referer)
          @api_proxy_qps_limit = args[:api_proxy_qps_limit] if args.key?(:api_proxy_qps_limit)
          @api_proxy_url_base = args[:api_proxy_url_base] if args.key?(:api_proxy_url_base)
          @data_source_type = args[:data_source_type] if args.key?(:data_source_type)
          @default_language = args[:default_language] if args.key?(:default_language)
          @early_vote_end_date = args[:early_vote_end_date] if args.key?(:early_vote_end_date)
          @early_vote_start_date = args[:early_vote_start_date] if args.key?(:early_vote_start_date)
          @election_day = args[:election_day] if args.key?(:election_day)
          @id = args[:id] if args.key?(:id)
          @last_updated = args[:last_updated] if args.key?(:last_updated)
          @name = args[:name] if args.key?(:name)
          @ocd_division_id = args[:ocd_division_id] if args.key?(:ocd_division_id)
          @redundant_ev_dates_states = args[:redundant_ev_dates_states] if args.key?(:redundant_ev_dates_states)
          @shape_lookup_behavior = args[:shape_lookup_behavior] if args.key?(:shape_lookup_behavior)
          @type = args[:type] if args.key?(:type)
          @voter_info_allowlist = args[:voter_info_allowlist] if args.key?(:voter_info_allowlist)
          @voter_info_allowlist_after_datafeed_application = args[:voter_info_allowlist_after_datafeed_application] if args.key?(:voter_info_allowlist_after_datafeed_application)
          @voter_info_status = args[:voter_info_status] if args.key?(:voter_info_status)
          @voter_registration_deadline = args[:voter_registration_deadline] if args.key?(:voter_registration_deadline)
        end
      end
      
      # Information about individual election officials.
      class CivicinfoSchemaElectionOfficial
        include Google::Apis::Core::Hashable
      
        # The email address of the election official.
        # Corresponds to the JSON property `emailAddress`
        # @return [String]
        attr_accessor :email_address
      
        # The fax number of the election official.
        # Corresponds to the JSON property `faxNumber`
        # @return [String]
        attr_accessor :fax_number
      
        # 
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # The full name of the election official.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The office phone number of the election official.
        # Corresponds to the JSON property `officePhoneNumber`
        # @return [String]
        attr_accessor :office_phone_number
      
        # The title of the election official.
        # Corresponds to the JSON property `title`
        # @return [String]
        attr_accessor :title
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @email_address = args[:email_address] if args.key?(:email_address)
          @fax_number = args[:fax_number] if args.key?(:fax_number)
          @id = args[:id] if args.key?(:id)
          @name = args[:name] if args.key?(:name)
          @office_phone_number = args[:office_phone_number] if args.key?(:office_phone_number)
          @title = args[:title] if args.key?(:title)
        end
      end
      
      # Describes the geographic scope of a contest.
      class CivicinfoSchemaElectoralDistrict
        include Google::Apis::Core::Hashable
      
        # The id from the XML feed.
        # Corresponds to the JSON property `feedId`
        # @return [String]
        attr_accessor :feed_id
      
        # An identifier for this district, relative to its scope. For example, the 34th
        # State Senate district would have id "34" and a scope of stateUpper.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Foreign key (e.g. object of /type/object/key predicate) for this district in
        # KG, if available. KG foreign keys for districts take the form /authority/
        # civics/$canonical_ocd_id, with the specific exception that if the district is
        # being used in the context of a Congressional election, the alias that has a /
        # cd: component is preferred.
        # Corresponds to the JSON property `kgForeignKey`
        # @return [String]
        attr_accessor :kg_foreign_key
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The OCD Division ID for this district.
        # Corresponds to the JSON property `ocdId`
        # @return [String]
        attr_accessor :ocd_id
      
        # The geographic scope of this district. If unspecified the district's geography
        # is not known. One of: national, statewide, congressional, stateUpper,
        # stateLower, countywide, judicial, schoolBoard, cityWide, township,
        # countyCouncil, cityCouncil, ward, special
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        # The state that this district is in. This is not returned in the API for now.
        # This should be a lower case 2 digit abbreviation.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # An unverified OCD Division ID for this district. This could be an OCD ID we
        # don't know about yet. We were unable to find it in our copy of the master
        # repository.
        # Corresponds to the JSON property `unverifiedOcdId`
        # @return [String]
        attr_accessor :unverified_ocd_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feed_id = args[:feed_id] if args.key?(:feed_id)
          @id = args[:id] if args.key?(:id)
          @kg_foreign_key = args[:kg_foreign_key] if args.key?(:kg_foreign_key)
          @name = args[:name] if args.key?(:name)
          @ocd_id = args[:ocd_id] if args.key?(:ocd_id)
          @scope = args[:scope] if args.key?(:scope)
          @state = args[:state] if args.key?(:state)
          @unverified_ocd_id = args[:unverified_ocd_id] if args.key?(:unverified_ocd_id)
        end
      end
      
      # 
      class CivicinfoSchemaEntityAllowlist
        include Google::Apis::Core::Hashable
      
        # Which scopes of contest to serve. If missing, and contests above is true, we
        # will serve all contests
        # Corresponds to the JSON property `contestScope`
        # @return [Array<String>]
        attr_accessor :contest_scope
      
        # Whether to serve contests. This is further restricted by contest_scopes if set.
        # Corresponds to the JSON property `contests`
        # @return [Boolean]
        attr_accessor :contests
        alias_method :contests?, :contests
      
        # Whether to serve drop-off locations.
        # Corresponds to the JSON property `dropOff`
        # @return [Boolean]
        attr_accessor :drop_off
        alias_method :drop_off?, :drop_off
      
        # Whether to serve early-vote locations.
        # Corresponds to the JSON property `earlyVote`
        # @return [Boolean]
        attr_accessor :early_vote
        alias_method :early_vote?, :early_vote
      
        # The dataset(s) to which this allowlist applies. If unset, applies to all
        # datasets. Datasets control which entities are served, *not* which street
        # segments are looked up. So you don't need to include the Targetsmart dataset
        # ID to get voter-file-based objects. As a special case, 0 means "all positive-
        # numbered datasets," to allow allowlisting all VIP data at once without having
        # to worry about specific dataset IDs.
        # Corresponds to the JSON property `entityDatasetId`
        # @return [Array<Fixnum>]
        attr_accessor :entity_dataset_id
      
        # Entity types for expectation coverage. Does not affect what's served, but
        # instructs our coverage monitoring to not alert for low coverage.
        # Corresponds to the JSON property `expectLowCoverage`
        # @return [Array<String>]
        attr_accessor :expect_low_coverage
      
        # Whether to serve election-day polling locations.
        # Corresponds to the JSON property `pollingLocations`
        # @return [Boolean]
        attr_accessor :polling_locations
        alias_method :polling_locations?, :polling_locations
      
        # Whether to serve regions.
        # Corresponds to the JSON property `regions`
        # @return [Boolean]
        attr_accessor :regions
        alias_method :regions?, :regions
      
        # The US state(s) to which this allowlist applies. If unset, applies to all
        # states.
        # Corresponds to the JSON property `state`
        # @return [Array<String>]
        attr_accessor :state
      
        # Specifies which surfaces this allowlist applies to. If no SurfaceScope is
        # specified, the default is API only, with no start or end date.
        # Corresponds to the JSON property `surfaceScope`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaSurfaceScope]
        attr_accessor :surface_scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contest_scope = args[:contest_scope] if args.key?(:contest_scope)
          @contests = args[:contests] if args.key?(:contests)
          @drop_off = args[:drop_off] if args.key?(:drop_off)
          @early_vote = args[:early_vote] if args.key?(:early_vote)
          @entity_dataset_id = args[:entity_dataset_id] if args.key?(:entity_dataset_id)
          @expect_low_coverage = args[:expect_low_coverage] if args.key?(:expect_low_coverage)
          @polling_locations = args[:polling_locations] if args.key?(:polling_locations)
          @regions = args[:regions] if args.key?(:regions)
          @state = args[:state] if args.key?(:state)
          @surface_scope = args[:surface_scope] if args.key?(:surface_scope)
        end
      end
      
      # Describes a political geography.
      class CivicinfoSchemaGeographicDivision
        include Google::Apis::Core::Hashable
      
        # Any other valid OCD IDs that refer to the same division. Because OCD IDs are
        # meant to be human-readable and at least somewhat predictable, there are
        # occasionally several identifiers for a single division. These identifiers are
        # defined to be equivalent to one another, and one is always indicated as the
        # primary identifier. The primary identifier will be returned in ocd_id above,
        # and any other equivalent valid identifiers will be returned in this list. For
        # example, if this division's OCD ID is ocd-division/country:us/district:dc,
        # this will contain ocd-division/country:us/state:dc.
        # Corresponds to the JSON property `alsoKnownAs`
        # @return [Array<String>]
        attr_accessor :also_known_as
      
        # Describes a political geography.
        # Corresponds to the JSON property `beforeManualUpdate`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision]
        attr_accessor :before_manual_update
      
        # Encapsulates the information needed for blocklisting an entry.
        # Corresponds to the JSON property `blocklisted`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry]
        attr_accessor :blocklisted
      
        # Numerical value between 0 and 1 that expresses level of confidence that the
        # location looked up is actually part of this district.
        # Corresponds to the JSON property `confidence`
        # @return [Float]
        attr_accessor :confidence
      
        # This field is used for indexing
        # Corresponds to the JSON property `datasetId`
        # @return [Fixnum]
        attr_accessor :dataset_id
      
        # The division's Freebase ID.
        # Corresponds to the JSON property `freebaseId`
        # @return [String]
        attr_accessor :freebase_id
      
        # Describes a political geography.
        # Corresponds to the JSON property `geographicDivisionExt`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaGeographicDivision]
        attr_accessor :geographic_division_ext
      
        # The name of the division.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The unique Open Civic Data identifier for this division.
        # Corresponds to the JSON property `ocdId`
        # @return [String]
        attr_accessor :ocd_id
      
        # List of offices elected from this division. Only present in megastore.
        # Corresponds to the JSON property `office`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaOffice>]
        attr_accessor :office
      
        # Only present in query responses. List of keys in the offices object, one for
        # each office elected from this division. Will only be present if includeOffices
        # was true (or absent) in the request.
        # Corresponds to the JSON property `officeId`
        # @return [Array<String>]
        attr_accessor :office_id
      
        # Only present in query responses. List of indices in the offices array, one for
        # each office elected from this division. Will only be present if includeOffices
        # was true (or absent) in the request.
        # Corresponds to the JSON property `officeIndices`
        # @return [Array<Fixnum>]
        attr_accessor :office_indices
      
        # a message containing information about the source of this triple. Note for
        # freebase data: that this is an unpacking of the creator/attribution chain. The
        # creator below is the actual creator of the attribution node, and the rest of
        # the attribution data sits along side. Next id: 23
        # Corresponds to the JSON property `provenance`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgProvenance]
        attr_accessor :provenance
      
        # The geographic scope of the division. If unspecified, the division's geography
        # is not known. One of: national, statewide, congressional, stateUpper,
        # stateLower, countywide, judicial, schoolBoard, cityWide, township,
        # countyCouncil, cityCouncil, ward, special
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @also_known_as = args[:also_known_as] if args.key?(:also_known_as)
          @before_manual_update = args[:before_manual_update] if args.key?(:before_manual_update)
          @blocklisted = args[:blocklisted] if args.key?(:blocklisted)
          @confidence = args[:confidence] if args.key?(:confidence)
          @dataset_id = args[:dataset_id] if args.key?(:dataset_id)
          @freebase_id = args[:freebase_id] if args.key?(:freebase_id)
          @geographic_division_ext = args[:geographic_division_ext] if args.key?(:geographic_division_ext)
          @name = args[:name] if args.key?(:name)
          @ocd_id = args[:ocd_id] if args.key?(:ocd_id)
          @office = args[:office] if args.key?(:office)
          @office_id = args[:office_id] if args.key?(:office_id)
          @office_indices = args[:office_indices] if args.key?(:office_indices)
          @provenance = args[:provenance] if args.key?(:provenance)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # A localized string stored in the CIS DB.
      class CivicinfoSchemaLocalizedString
        include Google::Apis::Core::Hashable
      
        # The ISO 639-1 language code for this string, e.g. "en"
        # Corresponds to the JSON property `languageCode`
        # @return [String]
        attr_accessor :language_code
      
        # The actual text of this string.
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
      
      # Information about an Office held by one or more Officials.
      class CivicinfoSchemaOffice
        include Google::Apis::Core::Hashable
      
        # Information about an Office held by one or more Officials.
        # Corresponds to the JSON property `beforeManualUpdate`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaOffice]
        attr_accessor :before_manual_update
      
        # Encapsulates the information needed for blocklisting an entry.
        # Corresponds to the JSON property `blocklisted`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry]
        attr_accessor :blocklisted
      
        # The OCD ID of the division with which this office is associated.
        # Corresponds to the JSON property `divisionId`
        # @return [String]
        attr_accessor :division_id
      
        # The office's Freebase ID.
        # Corresponds to the JSON property `freebaseId`
        # @return [String]
        attr_accessor :freebase_id
      
        # A unique identifier for this office.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # The level of this elected office. One of: federal, state, county, city, other
        # Corresponds to the JSON property `level`
        # @return [String]
        attr_accessor :level
      
        # The levels of government of which this office is part. There may be more than
        # one in cases where a jurisdiction effectively acts at two different levels of
        # government; for example, the mayor of the District of Columbia acts at "
        # locality" level, but also effectively at both "administrative-area-2" and "
        # administrative-area-1".
        # Corresponds to the JSON property `levels`
        # @return [Array<String>]
        attr_accessor :levels
      
        # A unique identifier for this office, within the context of this request.
        # Identifiers are *not* long-lived: the same office may get different IDs on
        # different requests.
        # Corresponds to the JSON property `mapId`
        # @return [String]
        attr_accessor :map_id
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The office's Open Civic Data ID.
        # Corresponds to the JSON property `ocdId`
        # @return [String]
        attr_accessor :ocd_id
      
        # A list of people who presently hold the office. Only present in megastore.
        # Corresponds to the JSON property `official`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial>]
        attr_accessor :official
      
        # Only present in query responses. List of keys in the officials object of
        # people who presently hold this office.
        # Corresponds to the JSON property `officialId`
        # @return [Array<String>]
        attr_accessor :official_id
      
        # Only present in query responses. List of indices in the officials array of
        # people who presently hold this office.
        # Corresponds to the JSON property `officialIndices`
        # @return [Array<Fixnum>]
        attr_accessor :official_indices
      
        # The roles which this office fulfills. Roles are not meant to be exhaustive, or
        # to exactly specify the entire set of responsibilities of a given office, but
        # are meant to be rough categories that are useful for general selection from or
        # sorting of a list of offices.
        # Corresponds to the JSON property `roles`
        # @return [Array<String>]
        attr_accessor :roles
      
        # A list of sources for this office. If multiple sources are listed, the data
        # has been aggregated from those sources.
        # Corresponds to the JSON property `sources`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaSource>]
        attr_accessor :sources
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @before_manual_update = args[:before_manual_update] if args.key?(:before_manual_update)
          @blocklisted = args[:blocklisted] if args.key?(:blocklisted)
          @division_id = args[:division_id] if args.key?(:division_id)
          @freebase_id = args[:freebase_id] if args.key?(:freebase_id)
          @id = args[:id] if args.key?(:id)
          @level = args[:level] if args.key?(:level)
          @levels = args[:levels] if args.key?(:levels)
          @map_id = args[:map_id] if args.key?(:map_id)
          @name = args[:name] if args.key?(:name)
          @ocd_id = args[:ocd_id] if args.key?(:ocd_id)
          @official = args[:official] if args.key?(:official)
          @official_id = args[:official_id] if args.key?(:official_id)
          @official_indices = args[:official_indices] if args.key?(:official_indices)
          @roles = args[:roles] if args.key?(:roles)
          @sources = args[:sources] if args.key?(:sources)
        end
      end
      
      # Information about a person holding an elected office.
      class CivicinfoSchemaOfficial
        include Google::Apis::Core::Hashable
      
        # Addresses at which to contact the official. This represents the normalized
        # version of the raw_addresses field and will only be populated if raw addresses
        # are successfully normalized by the geocoder.
        # Corresponds to the JSON property `address`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType>]
        attr_accessor :address
      
        # Information about a person holding an elected office.
        # Corresponds to the JSON property `beforeManualUpdate`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial]
        attr_accessor :before_manual_update
      
        # Encapsulates the information needed for blocklisting an entry.
        # Corresponds to the JSON property `blocklisted`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry]
        attr_accessor :blocklisted
      
        # A list of known (social) media channels for this official.
        # Corresponds to the JSON property `channels`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaChannel>]
        attr_accessor :channels
      
        # The direct email addresses for the official.
        # Corresponds to the JSON property `emails`
        # @return [Array<String>]
        attr_accessor :emails
      
        # The official's Freebase ID.
        # Corresponds to the JSON property `freebaseId`
        # @return [String]
        attr_accessor :freebase_id
      
        # Detailed summary about the official's address's geocoding
        # Corresponds to the JSON property `geocodingSummaries`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoCommonGeocodingSummary>]
        attr_accessor :geocoding_summaries
      
        # A unique identifier for this official.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # A unique identifier for this official, within the context of this request.
        # Identifiers are *not* long-lived: the same official may get different IDs on
        # different requests.
        # Corresponds to the JSON property `mapId`
        # @return [String]
        attr_accessor :map_id
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The official's Open Civic Data ID. This field is reserved in case the spec is
        # completed.
        # Corresponds to the JSON property `ocdId`
        # @return [String]
        attr_accessor :ocd_id
      
        # Information about a person holding an elected office.
        # Corresponds to the JSON property `officialExt`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaOfficial]
        attr_accessor :official_ext
      
        # The full name of the party the official belongs to.
        # Corresponds to the JSON property `party`
        # @return [String]
        attr_accessor :party
      
        # The official's public contact phone numbers.
        # Corresponds to the JSON property `phones`
        # @return [Array<String>]
        attr_accessor :phones
      
        # A URL for a photo of the official. This represents the verified version of the
        # raw_photo_url field and will be populated only if the raw photo URL is
        # successfully validated. This URL will be be equal to the raw photo URL.
        # Corresponds to the JSON property `photoUrl`
        # @return [String]
        attr_accessor :photo_url
      
        # Raw, unnormalized addresses of the official taken directly from the source
        # feed.
        # Corresponds to the JSON property `rawAddresses`
        # @return [Array<String>]
        attr_accessor :raw_addresses
      
        # A raw, unverified URL for a photo of the official, taken directly from the
        # source feed.
        # Corresponds to the JSON property `rawPhotoUrl`
        # @return [String]
        attr_accessor :raw_photo_url
      
        # Raw, unverified URLs of the official's public websites, taken directly from
        # the source feed.
        # Corresponds to the JSON property `rawUrls`
        # @return [Array<String>]
        attr_accessor :raw_urls
      
        # Date when the officeholder first entered office in ISO format (yyyy-MM-dd) e.g.
        # 2012-11-06
        # Corresponds to the JSON property `startDate`
        # @return [String]
        attr_accessor :start_date
      
        # The official's public website URLs. This represents the verified version of
        # the raw_urls field and will be populated only if raw URLs are successfully
        # validated. Each URL will be be equal to its corresponding raw URL.
        # Corresponds to the JSON property `urls`
        # @return [Array<String>]
        attr_accessor :urls
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @address = args[:address] if args.key?(:address)
          @before_manual_update = args[:before_manual_update] if args.key?(:before_manual_update)
          @blocklisted = args[:blocklisted] if args.key?(:blocklisted)
          @channels = args[:channels] if args.key?(:channels)
          @emails = args[:emails] if args.key?(:emails)
          @freebase_id = args[:freebase_id] if args.key?(:freebase_id)
          @geocoding_summaries = args[:geocoding_summaries] if args.key?(:geocoding_summaries)
          @id = args[:id] if args.key?(:id)
          @map_id = args[:map_id] if args.key?(:map_id)
          @name = args[:name] if args.key?(:name)
          @ocd_id = args[:ocd_id] if args.key?(:ocd_id)
          @official_ext = args[:official_ext] if args.key?(:official_ext)
          @party = args[:party] if args.key?(:party)
          @phones = args[:phones] if args.key?(:phones)
          @photo_url = args[:photo_url] if args.key?(:photo_url)
          @raw_addresses = args[:raw_addresses] if args.key?(:raw_addresses)
          @raw_photo_url = args[:raw_photo_url] if args.key?(:raw_photo_url)
          @raw_urls = args[:raw_urls] if args.key?(:raw_urls)
          @start_date = args[:start_date] if args.key?(:start_date)
          @urls = args[:urls] if args.key?(:urls)
        end
      end
      
      # Message that encapsulates polling hours.
      class CivicinfoSchemaPollingHours
        include Google::Apis::Core::Hashable
      
        # Start date in ISO format (yyyy-MM-dd) e.g. 2012-11-06
        # Corresponds to the JSON property `endDate`
        # @return [String]
        attr_accessor :end_date
      
        # Or by appointment
        # Corresponds to the JSON property `oba`
        # @return [Boolean]
        attr_accessor :oba
        alias_method :oba?, :oba
      
        # Start date in ISO format (yyyy-MM-dd) e.g. 2012-11-06
        # Corresponds to the JSON property `startDate`
        # @return [String]
        attr_accessor :start_date
      
        # 
        # Corresponds to the JSON property `time`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaTimeInterval>]
        attr_accessor :time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_date = args[:end_date] if args.key?(:end_date)
          @oba = args[:oba] if args.key?(:oba)
          @start_date = args[:start_date] if args.key?(:start_date)
          @time = args[:time] if args.key?(:time)
        end
      end
      
      # A location where a voter can vote. This may be an early vote site, an election
      # day voting location, or a drop off location for a completed ballot.
      class CivicinfoSchemaPollingLocation
        include Google::Apis::Core::Hashable
      
        # A simple representation of an address.
        # Corresponds to the JSON property `address`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaSimpleAddressType]
        attr_accessor :address
      
        # The address of the polling location as a list of address lines. These come
        # from the source data in VIP 5.0 and are geocoded to populate the structured
        # address field above that is ultimately returned in the API.
        # Corresponds to the JSON property `addressLine`
        # @return [Array<String>]
        attr_accessor :address_line
      
        # Encapsulates the information needed for blocklisting an entry.
        # Corresponds to the JSON property `blocklisted`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaBlocklistEntry]
        attr_accessor :blocklisted
      
        # 
        # Corresponds to the JSON property `datasetId`
        # @return [Fixnum]
        attr_accessor :dataset_id
      
        # 
        # Corresponds to the JSON property `electionId`
        # @return [Fixnum]
        attr_accessor :election_id
      
        # The last date that this early vote site or drop off location may be used. This
        # field is not populated for polling locations.
        # Corresponds to the JSON property `endDate`
        # @return [String]
        attr_accessor :end_date
      
        # OCD IDs for this polling location constructed from the geocoding result
        # Corresponds to the JSON property `geocodedOcdId`
        # @return [Array<String>]
        attr_accessor :geocoded_ocd_id
      
        # Lat/Lng obtained from geocoding the polling location address.
        # Corresponds to the JSON property `geocodedPoint`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :geocoded_point
      
        # Detailed summary of the result from geocoding an address
        # Corresponds to the JSON property `geocodingSummary`
        # @return [Google::Apis::CivicinfoV2::CivicinfoCommonGeocodingSummary]
        attr_accessor :geocoding_summary
      
        # Validation status of the geocoding for the polling location
        # Corresponds to the JSON property `geocodingValidationStatus`
        # @return [String]
        attr_accessor :geocoding_validation_status
      
        # 
        # Corresponds to the JSON property `internal_id`
        # @return [String]
        attr_accessor :internal_id
      
        # Is this site a ballot drop off location. This is true if the site is a ballot
        # drop off location, regardless of whether it is also an early vote location.
        # Corresponds to the JSON property `isDropOffLocation`
        # @return [Boolean]
        attr_accessor :is_drop_off_location
        alias_method :is_drop_off_location?, :is_drop_off_location
      
        # These are additional fields related to the Early Vote Site objects. Surface in
        # API as a separate list. No need to expose publicly. This is true if the
        # location is an early vote location, regardless of whether it is also a drop
        # off location.
        # Corresponds to the JSON property `isEarlyVoteSite`
        # @return [Boolean]
        attr_accessor :is_early_vote_site
        alias_method :is_early_vote_site?, :is_early_vote_site
      
        # Latitude of the location, in degrees north of the equator. Only some locations
        # -- generally, ballot drop boxes for vote-by-mail elections -- will have this
        # set; for others, use a geocoding service like the Google Maps API to resolve
        # the address to a geographic point.
        # Corresponds to the JSON property `latitude`
        # @return [Float]
        attr_accessor :latitude
      
        # Longitude of the location, in degrees east of the Prime Meridian. Only some
        # locations -- generally, ballot drop boxes for vote-by-mail elections -- will
        # have this set; for others, use a geocoding service like the Google Maps API to
        # resolve the address to a geographic point.
        # Corresponds to the JSON property `longitude`
        # @return [Float]
        attr_accessor :longitude
      
        # Indicates that the proto was manually updated and should not be overwritten by
        # the pipeline.
        # Corresponds to the JSON property `manuallyUpdated`
        # @return [Boolean]
        attr_accessor :manually_updated
        alias_method :manually_updated?, :manually_updated
      
        # The name of the early vote site or drop off location. This field is not
        # populated for polling locations.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Notes about this location (e.g. accessibility ramp or entrance to use).
        # Corresponds to the JSON property `notes`
        # @return [String]
        attr_accessor :notes
      
        # The OCD IDs for this polling location. Only used for unofficially sourced EV
        # locations.
        # Corresponds to the JSON property `ocdId`
        # @return [Array<String>]
        attr_accessor :ocd_id
      
        # A description of when this location is open.
        # Corresponds to the JSON property `pollingHours`
        # @return [String]
        attr_accessor :polling_hours
      
        # The name of the polling location, as provided by the data provider.
        # Corresponds to the JSON property `providedLocationName`
        # @return [String]
        attr_accessor :provided_location_name
      
        # A list of sources for this location. If multiple sources are listed the data
        # has been aggregated from those sources.
        # Corresponds to the JSON property `sources`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaSource>]
        attr_accessor :sources
      
        # The first date that this early vote site or drop off location may be used.
        # This field is not populated for polling locations.
        # Corresponds to the JSON property `startDate`
        # @return [String]
        attr_accessor :start_date
      
        # Dates included in unstructured polling hours.
        # Corresponds to the JSON property `startEndDatesAreRedundant`
        # @return [Boolean]
        attr_accessor :start_end_dates_are_redundant
        alias_method :start_end_dates_are_redundant?, :start_end_dates_are_redundant
      
        # Polling hours in structured form.
        # Corresponds to the JSON property `structuredPollingHours`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaPollingHours>]
        attr_accessor :structured_polling_hours
      
        # Lat/Lng provided by the raw data source.
        # Corresponds to the JSON property `thirdPartyPoint`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :third_party_point
      
        # Information pertaining to the version/history of an entity
        # Corresponds to the JSON property `version`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaVersion]
        attr_accessor :version
      
        # Statistics about the proximity between a polling location and the street
        # segments that map to it.
        # Corresponds to the JSON property `voterProximityStats`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaVoterProximityStats]
        attr_accessor :voter_proximity_stats
      
        # The services provided by this early vote site or drop off location. This field
        # is not populated for polling locations.
        # Corresponds to the JSON property `voterServices`
        # @return [String]
        attr_accessor :voter_services
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @address = args[:address] if args.key?(:address)
          @address_line = args[:address_line] if args.key?(:address_line)
          @blocklisted = args[:blocklisted] if args.key?(:blocklisted)
          @dataset_id = args[:dataset_id] if args.key?(:dataset_id)
          @election_id = args[:election_id] if args.key?(:election_id)
          @end_date = args[:end_date] if args.key?(:end_date)
          @geocoded_ocd_id = args[:geocoded_ocd_id] if args.key?(:geocoded_ocd_id)
          @geocoded_point = args[:geocoded_point] if args.key?(:geocoded_point)
          @geocoding_summary = args[:geocoding_summary] if args.key?(:geocoding_summary)
          @geocoding_validation_status = args[:geocoding_validation_status] if args.key?(:geocoding_validation_status)
          @internal_id = args[:internal_id] if args.key?(:internal_id)
          @is_drop_off_location = args[:is_drop_off_location] if args.key?(:is_drop_off_location)
          @is_early_vote_site = args[:is_early_vote_site] if args.key?(:is_early_vote_site)
          @latitude = args[:latitude] if args.key?(:latitude)
          @longitude = args[:longitude] if args.key?(:longitude)
          @manually_updated = args[:manually_updated] if args.key?(:manually_updated)
          @name = args[:name] if args.key?(:name)
          @notes = args[:notes] if args.key?(:notes)
          @ocd_id = args[:ocd_id] if args.key?(:ocd_id)
          @polling_hours = args[:polling_hours] if args.key?(:polling_hours)
          @provided_location_name = args[:provided_location_name] if args.key?(:provided_location_name)
          @sources = args[:sources] if args.key?(:sources)
          @start_date = args[:start_date] if args.key?(:start_date)
          @start_end_dates_are_redundant = args[:start_end_dates_are_redundant] if args.key?(:start_end_dates_are_redundant)
          @structured_polling_hours = args[:structured_polling_hours] if args.key?(:structured_polling_hours)
          @third_party_point = args[:third_party_point] if args.key?(:third_party_point)
          @version = args[:version] if args.key?(:version)
          @voter_proximity_stats = args[:voter_proximity_stats] if args.key?(:voter_proximity_stats)
          @voter_services = args[:voter_services] if args.key?(:voter_services)
        end
      end
      
      # 
      class CivicinfoSchemaPrecinct
        include Google::Apis::Core::Hashable
      
        # ID of the AdministrationRegion message for this precinct. Corresponds to
        # LocalityId xml tag.
        # Corresponds to the JSON property `administrationRegionId`
        # @return [String]
        attr_accessor :administration_region_id
      
        # ID(s) of the Contest message(s) for this precinct.
        # Corresponds to the JSON property `contestId`
        # @return [Array<String>]
        attr_accessor :contest_id
      
        # Required. Dataset ID. What datasets our Precincts come from.
        # Corresponds to the JSON property `datasetId`
        # @return [Fixnum]
        attr_accessor :dataset_id
      
        # ID(s) of the PollingLocation message(s) for this precinct.
        # Corresponds to the JSON property `earlyVoteSiteId`
        # @return [Array<String>]
        attr_accessor :early_vote_site_id
      
        # ID(s) of the ElectoralDistrict message(s) for this precinct.
        # Corresponds to the JSON property `electoralDistrictId`
        # @return [Array<String>]
        attr_accessor :electoral_district_id
      
        # Required. A unique identifier for this precinct.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Specifies if the precinct runs mail-only elections.
        # Corresponds to the JSON property `mailOnly`
        # @return [Boolean]
        attr_accessor :mail_only
        alias_method :mail_only?, :mail_only
      
        # Required. The name of the precinct.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The number of the precinct.
        # Corresponds to the JSON property `number`
        # @return [String]
        attr_accessor :number
      
        # Encouraged. The OCD ID of the precinct
        # Corresponds to the JSON property `ocdId`
        # @return [Array<String>]
        attr_accessor :ocd_id
      
        # ID(s) of the PollingLocation message(s) for this precinct.
        # Corresponds to the JSON property `pollingLocationId`
        # @return [Array<String>]
        attr_accessor :polling_location_id
      
        # ID(s) of the SpatialBoundary message(s) for this precinct. Used to specify a
        # geometrical boundary of the precinct.
        # Corresponds to the JSON property `spatialBoundaryId`
        # @return [Array<String>]
        attr_accessor :spatial_boundary_id
      
        # If present, this proto corresponds to one portion of split precinct. Other
        # portions of this precinct are guaranteed to have the same `name`. If not
        # present, this proto represents a full precicnt.
        # Corresponds to the JSON property `splitName`
        # @return [String]
        attr_accessor :split_name
      
        # Information pertaining to the version/history of an entity
        # Corresponds to the JSON property `version`
        # @return [Google::Apis::CivicinfoV2::CivicinfoSchemaVersion]
        attr_accessor :version
      
        # Specifies the ward the precinct is contained within.
        # Corresponds to the JSON property `ward`
        # @return [String]
        attr_accessor :ward
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @administration_region_id = args[:administration_region_id] if args.key?(:administration_region_id)
          @contest_id = args[:contest_id] if args.key?(:contest_id)
          @dataset_id = args[:dataset_id] if args.key?(:dataset_id)
          @early_vote_site_id = args[:early_vote_site_id] if args.key?(:early_vote_site_id)
          @electoral_district_id = args[:electoral_district_id] if args.key?(:electoral_district_id)
          @id = args[:id] if args.key?(:id)
          @mail_only = args[:mail_only] if args.key?(:mail_only)
          @name = args[:name] if args.key?(:name)
          @number = args[:number] if args.key?(:number)
          @ocd_id = args[:ocd_id] if args.key?(:ocd_id)
          @polling_location_id = args[:polling_location_id] if args.key?(:polling_location_id)
          @spatial_boundary_id = args[:spatial_boundary_id] if args.key?(:spatial_boundary_id)
          @split_name = args[:split_name] if args.key?(:split_name)
          @version = args[:version] if args.key?(:version)
          @ward = args[:ward] if args.key?(:ward)
        end
      end
      
      # 
      class CivicinfoSchemaReferendumTopic
        include Google::Apis::Core::Hashable
      
        # The name of the topic. For example, "State Budget" or "Healthcare".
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
      
      # Specifies rules such that only certain responses are returned. Currently only
      # used in US elections. Allows for testing voter info data on prod URLs on a
      # state by state basis before making them generally available.
      class CivicinfoSchemaResponseAllowlist
        include Google::Apis::Core::Hashable
      
        # Allowlist controls by dataset and/or US state. These allowlists are
        # effectively OR'd together -- an entity is served if any applicable entry
        # clears it -- so you can mix varying levels of specificity in any order.
        # Corresponds to the JSON property `allowlistEntry`
        # @return [Array<Google::Apis::CivicinfoV2::CivicinfoSchemaEntityAllowlist>]
        attr_accessor :allowlist_entry
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allowlist_entry = args[:allowlist_entry] if args.key?(:allowlist_entry)
        end
      end
      
      # A simple representation of an address.
      class CivicinfoSchemaSimpleAddressType
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `addressLine`
        # @return [Array<String>]
        attr_accessor :address_line
      
        # 
        # Corresponds to the JSON property `city`
        # @return [String]
        attr_accessor :city
      
        # 
        # Corresponds to the JSON property `country`
        # @return [String]
        attr_accessor :country
      
        # The following fields are only used in countries that provide this sort of
        # information
        # Corresponds to the JSON property `county`
        # @return [String]
        attr_accessor :county
      
        # 
        # Corresponds to the JSON property `line1`
        # @return [String]
        attr_accessor :line1
      
        # The second line the address, if needed.
        # Corresponds to the JSON property `line2`
        # @return [String]
        attr_accessor :line2
      
        # The third line of the address, if needed.
        # Corresponds to the JSON property `line3`
        # @return [String]
        attr_accessor :line3
      
        # The name of the location.
        # Corresponds to the JSON property `locationName`
        # @return [String]
        attr_accessor :location_name
      
        # 
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # 
        # Corresponds to the JSON property `worldRegion`
        # @return [String]
        attr_accessor :world_region
      
        # 
        # Corresponds to the JSON property `zip`
        # @return [String]
        attr_accessor :zip
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @address_line = args[:address_line] if args.key?(:address_line)
          @city = args[:city] if args.key?(:city)
          @country = args[:country] if args.key?(:country)
          @county = args[:county] if args.key?(:county)
          @line1 = args[:line1] if args.key?(:line1)
          @line2 = args[:line2] if args.key?(:line2)
          @line3 = args[:line3] if args.key?(:line3)
          @location_name = args[:location_name] if args.key?(:location_name)
          @state = args[:state] if args.key?(:state)
          @world_region = args[:world_region] if args.key?(:world_region)
          @zip = args[:zip] if args.key?(:zip)
        end
      end
      
      # Contains information about the data source for the element containing it.
      class CivicinfoSchemaSource
        include Google::Apis::Core::Hashable
      
        # The hash of the dataset this information came from
        # Corresponds to the JSON property `hash`
        # @return [String]
        attr_accessor :hash_prop
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # 
        # Corresponds to the JSON property `official`
        # @return [Boolean]
        attr_accessor :official
        alias_method :official?, :official
      
        # The url that describes this source.
        # Corresponds to the JSON property `url`
        # @return [String]
        attr_accessor :url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hash_prop = args[:hash_prop] if args.key?(:hash_prop)
          @name = args[:name] if args.key?(:name)
          @official = args[:official] if args.key?(:official)
          @url = args[:url] if args.key?(:url)
        end
      end
      
      # Specifies which surfaces this allowlist applies to. If no SurfaceScope is
      # specified, the default is API only, with no start or end date.
      class CivicinfoSchemaSurfaceScope
        include Google::Apis::Core::Hashable
      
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
        # Corresponds to the JSON property `endDate`
        # @return [Google::Apis::CivicinfoV2::GoogleTypeDateTime]
        attr_accessor :end_date
      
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
        # Corresponds to the JSON property `startDate`
        # @return [Google::Apis::CivicinfoV2::GoogleTypeDateTime]
        attr_accessor :start_date
      
        # Surfaces to which this entity applies. Required.
        # Corresponds to the JSON property `surface`
        # @return [Array<String>]
        attr_accessor :surface
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_date = args[:end_date] if args.key?(:end_date)
          @start_date = args[:start_date] if args.key?(:start_date)
          @surface = args[:surface] if args.key?(:surface)
        end
      end
      
      # Message that encapsulates a time interval.
      class CivicinfoSchemaTimeInterval
        include Google::Apis::Core::Hashable
      
        # Closing time in ISO format (HH:mm:ss['Z'|('+'|'-')HH:mm]) e.g. 20:00:00-07:00
        # Corresponds to the JSON property `end`
        # @return [String]
        attr_accessor :end
      
        # Open time in ISO format (HH:mm:ss['Z'|('+'|'-')HH:mm]) e.g. 06:00:00-07:00
        # Corresponds to the JSON property `start`
        # @return [String]
        attr_accessor :start
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end = args[:end] if args.key?(:end)
          @start = args[:start] if args.key?(:start)
        end
      end
      
      # Information pertaining to the version/history of an entity
      class CivicinfoSchemaVersion
        include Google::Apis::Core::Hashable
      
        # Epoch millis when the entity was first created
        # Corresponds to the JSON property `createdAtMillis`
        # @return [Fixnum]
        attr_accessor :created_at_millis
      
        # Epoch millis when the entity was last modified
        # Corresponds to the JSON property `lastModifiedAtMillis`
        # @return [Fixnum]
        attr_accessor :last_modified_at_millis
      
        # Epoch millis when the data feed that contains the entity was last processed by
        # the pipeline
        # Corresponds to the JSON property `lastProcessedAtMillis`
        # @return [Fixnum]
        attr_accessor :last_processed_at_millis
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @created_at_millis = args[:created_at_millis] if args.key?(:created_at_millis)
          @last_modified_at_millis = args[:last_modified_at_millis] if args.key?(:last_modified_at_millis)
          @last_processed_at_millis = args[:last_processed_at_millis] if args.key?(:last_processed_at_millis)
        end
      end
      
      # Statistics about the proximity between a polling location and the street
      # segments that map to it.
      class CivicinfoSchemaVoterProximityStats
        include Google::Apis::Core::Hashable
      
        # Max distance between any street segment
        # Corresponds to the JSON property `maxDistanceMiles`
        # @return [Float]
        attr_accessor :max_distance_miles
      
        # Mean distance between each street segment and the polling location
        # Corresponds to the JSON property `meanDistanceMiles`
        # @return [Float]
        attr_accessor :mean_distance_miles
      
        # Min distance between any street segment and the polling location
        # Corresponds to the JSON property `minDistanceMiles`
        # @return [Float]
        attr_accessor :min_distance_miles
      
        # Normalized distance (by population density) to the polling location
        # Corresponds to the JSON property `normalizedDistanceByPopulationDensity`
        # @return [Float]
        attr_accessor :normalized_distance_by_population_density
      
        # Number of segments that map to the polling location
        # Corresponds to the JSON property `streetSegmentCount`
        # @return [Fixnum]
        attr_accessor :street_segment_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_distance_miles = args[:max_distance_miles] if args.key?(:max_distance_miles)
          @mean_distance_miles = args[:mean_distance_miles] if args.key?(:mean_distance_miles)
          @min_distance_miles = args[:min_distance_miles] if args.key?(:min_distance_miles)
          @normalized_distance_by_population_density = args[:normalized_distance_by_population_density] if args.key?(:normalized_distance_by_population_density)
          @street_segment_count = args[:street_segment_count] if args.key?(:street_segment_count)
        end
      end
      
      # Citation contains the information needed to correctly attribute the source of
      # data.
      class FreebaseCitation
        include Google::Apis::Core::Hashable
      
        # Mid of the dataset.
        # Corresponds to the JSON property `dataset`
        # @return [String]
        attr_accessor :dataset
      
        # If set to true, the citation is required to be displayed when the data is used.
        # Corresponds to the JSON property `isAttributionRequired`
        # @return [Boolean]
        attr_accessor :is_attribution_required
        alias_method :is_attribution_required?, :is_attribution_required
      
        # Name of the project of the data's origin.
        # Corresponds to the JSON property `project`
        # @return [String]
        attr_accessor :project
      
        # The name of the provider of this information.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        # A human readable statement of attribution.
        # Corresponds to the JSON property `statement`
        # @return [String]
        attr_accessor :statement
      
        # Uri link associated with this data.
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataset = args[:dataset] if args.key?(:dataset)
          @is_attribution_required = args[:is_attribution_required] if args.key?(:is_attribution_required)
          @project = args[:project] if args.key?(:project)
          @provider = args[:provider] if args.key?(:provider)
          @statement = args[:statement] if args.key?(:statement)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # An Id contains the identifiers used to reference this topic (entity) in the
      # Knowledge Graph. The Knowledge Graph supports several forms of identifiers: - "
      # mids" (machine ids) that are assigned at creation time, and support a
      # resolution mechanism that tracks topics after they are merged (for more about
      # mids, see go/kg-mid), - "ids" are human-readable ids (HRIDs) that are derived
      # from a namespace hierarchy stored in Knowledge Graph, and a set of rules, - "
      # guids" are low-level ids historically used in Freebase (pre-Knowledge Graph,
      # deprecated). Only the mid and id are supplied here. Note that mids can be
      # converted to guids or uint64s (see //metaweb/util/mid/mid.h).
      class FreebaseId
        include Google::Apis::Core::Hashable
      
        # "id" may be a human readable ID (HRID) or a MID. Originally it was intended to
        # always be a human readable ID, but that convention was not always followed so
        # clients should be wary. Not every topic has an id.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # The "mid" should be used whenever a globally unique, primary key into the
        # Knowledge Graph is needed. These keys are always prefixed with the "/m" and "/
        # g", (and more rarely the "/x" and "/t") namespaces, and are alphanumeric
        # strings consisting of lowercase letters excluding vowels, numbers and the
        # underscore character. (Applications should not assume a constant length for
        # these strings as Livegraph reserves the right to extend the number of
        # characters to accommodate more topics.)
        # Corresponds to the JSON property `mid`
        # @return [String]
        attr_accessor :mid
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @mid = args[:mid] if args.key?(:mid)
        end
      end
      
      # Represents a geopoint, which is one of the possible Value types.
      class FreebaseLatLong
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `latDeg`
        # @return [Float]
        attr_accessor :lat_deg
      
        # 
        # Corresponds to the JSON property `longDeg`
        # @return [Float]
        attr_accessor :long_deg
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @lat_deg = args[:lat_deg] if args.key?(:lat_deg)
          @long_deg = args[:long_deg] if args.key?(:long_deg)
        end
      end
      
      # Represents a measurements, which is one of the possible Value types. A
      # measurement value like "5.2 meter^2 / second" would be represented as:
      # magnitude: 5.2 unit ` unit_mid: "/m/mid_for_meter" power: 2 ` unit ` unit_mid:
      # "/m/mid_for_second" power: -1 `
      class FreebaseMeasurement
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `magnitude`
        # @return [Float]
        attr_accessor :magnitude
      
        # Repeated units are interpreted as a product. i.e. (meter ^ 1) * (second ^ -2)
        # Corresponds to the JSON property `unit`
        # @return [Array<Google::Apis::CivicinfoV2::FreebaseUnit>]
        attr_accessor :unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @magnitude = args[:magnitude] if args.key?(:magnitude)
          @unit = args[:unit] if args.key?(:unit)
        end
      end
      
      # List of ` predicate, ` object ` ` to be processed as a Nested Struct. Nested
      # Struct can be recursive. NestedStruct.property_value(i).value(j) may have
      # nested_struct field.
      class FreebaseNestedStruct
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `propertyValue`
        # @return [Array<Google::Apis::CivicinfoV2::FreebasePropertyValue>]
        attr_accessor :property_value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @property_value = args[:property_value] if args.key?(:property_value)
        end
      end
      
      # A PropertyValue associates properties with values in the context of a topic.
      class FreebasePropertyValue
        include Google::Apis::Core::Hashable
      
        # An Id contains the identifiers used to reference this topic (entity) in the
        # Knowledge Graph. The Knowledge Graph supports several forms of identifiers: - "
        # mids" (machine ids) that are assigned at creation time, and support a
        # resolution mechanism that tracks topics after they are merged (for more about
        # mids, see go/kg-mid), - "ids" are human-readable ids (HRIDs) that are derived
        # from a namespace hierarchy stored in Knowledge Graph, and a set of rules, - "
        # guids" are low-level ids historically used in Freebase (pre-Knowledge Graph,
        # deprecated). Only the mid and id are supplied here. Note that mids can be
        # converted to guids or uint64s (see //metaweb/util/mid/mid.h).
        # Corresponds to the JSON property `property`
        # @return [Google::Apis::CivicinfoV2::FreebaseId]
        attr_accessor :property
      
        # Indicates the total values that exist for this property, even if they aren't
        # all present in the value field, due to truncation.
        # Corresponds to the JSON property `totalValueCount`
        # @return [Fixnum]
        attr_accessor :total_value_count
      
        # The value associated with the property for the containing topic.
        # Corresponds to the JSON property `value`
        # @return [Array<Google::Apis::CivicinfoV2::FreebaseValue>]
        attr_accessor :value
      
        # If ValueStatus is not set at all, the implication is that there are well-known
        # value(s), specified in the "value" field. (It should be considered malformed
        # data to have value_status set when len(values) > 0.)
        # Corresponds to the JSON property `valueStatus`
        # @return [String]
        attr_accessor :value_status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @property = args[:property] if args.key?(:property)
          @total_value_count = args[:total_value_count] if args.key?(:total_value_count)
          @value = args[:value] if args.key?(:value)
          @value_status = args[:value_status] if args.key?(:value_status)
        end
      end
      
      # A Topic represents a Knowledge Graph entity with its associated properties and
      # their values.
      class FreebaseTopic
        include Google::Apis::Core::Hashable
      
        # An Id contains the identifiers used to reference this topic (entity) in the
        # Knowledge Graph. The Knowledge Graph supports several forms of identifiers: - "
        # mids" (machine ids) that are assigned at creation time, and support a
        # resolution mechanism that tracks topics after they are merged (for more about
        # mids, see go/kg-mid), - "ids" are human-readable ids (HRIDs) that are derived
        # from a namespace hierarchy stored in Knowledge Graph, and a set of rules, - "
        # guids" are low-level ids historically used in Freebase (pre-Knowledge Graph,
        # deprecated). Only the mid and id are supplied here. Note that mids can be
        # converted to guids or uint64s (see //metaweb/util/mid/mid.h).
        # Corresponds to the JSON property `id`
        # @return [Google::Apis::CivicinfoV2::FreebaseId]
        attr_accessor :id
      
        # The property-value bindings associated with the topic. Note that in the case
        # where a property is relevant to a topic based on its type, but no values of
        # that property are present for the topic, the PropertyValue will simply not
        # appear, rather than being present with a null value, or empty repeated value
        # list.
        # Corresponds to the JSON property `propertyValue`
        # @return [Array<Google::Apis::CivicinfoV2::FreebasePropertyValue>]
        attr_accessor :property_value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @property_value = args[:property_value] if args.key?(:property_value)
        end
      end
      
      # 
      class FreebaseUnit
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `power`
        # @return [Fixnum]
        attr_accessor :power
      
        # An Id contains the identifiers used to reference this topic (entity) in the
        # Knowledge Graph. The Knowledge Graph supports several forms of identifiers: - "
        # mids" (machine ids) that are assigned at creation time, and support a
        # resolution mechanism that tracks topics after they are merged (for more about
        # mids, see go/kg-mid), - "ids" are human-readable ids (HRIDs) that are derived
        # from a namespace hierarchy stored in Knowledge Graph, and a set of rules, - "
        # guids" are low-level ids historically used in Freebase (pre-Knowledge Graph,
        # deprecated). Only the mid and id are supplied here. Note that mids can be
        # converted to guids or uint64s (see //metaweb/util/mid/mid.h).
        # Corresponds to the JSON property `unit`
        # @return [Google::Apis::CivicinfoV2::FreebaseId]
        attr_accessor :unit
      
        # Deprecated fields.
        # Corresponds to the JSON property `unitMid`
        # @return [String]
        attr_accessor :unit_mid
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @power = args[:power] if args.key?(:power)
          @unit = args[:unit] if args.key?(:unit)
          @unit_mid = args[:unit_mid] if args.key?(:unit_mid)
        end
      end
      
      # Values are effectively a union of several possible Knowledge Graph types:
      # simple primitive datatypes such as booleans, integers and floats, references
      # to other Knowledge Graph topics (by id), or "compound values" which are
      # expressed as embedded topics with associated properties and values. Values
      # occur in indexed order (if any).
      class FreebaseValue
        include Google::Apis::Core::Hashable
      
        # key, uri, or datetime. Present when value is bool.
        # Corresponds to the JSON property `boolValue`
        # @return [Boolean]
        attr_accessor :bool_value
        alias_method :bool_value?, :bool_value
      
        # Citation contains the information needed to correctly attribute the source of
        # data.
        # Corresponds to the JSON property `citation`
        # @return [Google::Apis::CivicinfoV2::FreebaseCitation]
        attr_accessor :citation
      
        # A Topic represents a Knowledge Graph entity with its associated properties and
        # their values.
        # Corresponds to the JSON property `compoundValue`
        # @return [Google::Apis::CivicinfoV2::FreebaseTopic]
        attr_accessor :compound_value
      
        # Deletion provenance for this value.
        # Corresponds to the JSON property `deletionProvenance`
        # @return [Array<Google::Apis::CivicinfoV2::StorageGraphBfgProvenance>]
        attr_accessor :deletion_provenance
      
        # The lang of the display_value field.
        # Corresponds to the JSON property `displayLang`
        # @return [String]
        attr_accessor :display_lang
      
        # The display value of this value. This is a i18n-aware formatted value if
        # present.
        # Corresponds to the JSON property `displayValue`
        # @return [String]
        attr_accessor :display_value
      
        # An optional name for a proto field.
        # Corresponds to the JSON property `expectedProto`
        # @return [String]
        attr_accessor :expected_proto
      
        # Present when value is float.
        # Corresponds to the JSON property `floatValue`
        # @return [Float]
        attr_accessor :float_value
      
        # An Id contains the identifiers used to reference this topic (entity) in the
        # Knowledge Graph. The Knowledge Graph supports several forms of identifiers: - "
        # mids" (machine ids) that are assigned at creation time, and support a
        # resolution mechanism that tracks topics after they are merged (for more about
        # mids, see go/kg-mid), - "ids" are human-readable ids (HRIDs) that are derived
        # from a namespace hierarchy stored in Knowledge Graph, and a set of rules, - "
        # guids" are low-level ids historically used in Freebase (pre-Knowledge Graph,
        # deprecated). Only the mid and id are supplied here. Note that mids can be
        # converted to guids or uint64s (see //metaweb/util/mid/mid.h).
        # Corresponds to the JSON property `idValue`
        # @return [Google::Apis::CivicinfoV2::FreebaseId]
        attr_accessor :id_value
      
        # Index of the value relative to the containing property (if any). Knowledge
        # Graph supports a loose notion of indexing: some non-unique properties may have
        # indices, while others may not. Furthermore, for a single property, some values
        # may have indices (such as the top 5 actors in a film), while others may not (
        # the film's supporting cast). Un-indexed values will appear at the end of the
        # repeated value list. This field contains the index value only when is present
        # in the Knowledge Graph.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        # Present when value is int.
        # Corresponds to the JSON property `intValue`
        # @return [Fixnum]
        attr_accessor :int_value
      
        # Whenever the value is text with TYPE_TEXT, the lang field is populated with
        # the III LanguageCode associated with the string_value field.
        # Corresponds to the JSON property `lang`
        # @return [String]
        attr_accessor :lang
      
        # Represents a geopoint, which is one of the possible Value types.
        # Corresponds to the JSON property `latLongValue`
        # @return [Google::Apis::CivicinfoV2::FreebaseLatLong]
        attr_accessor :lat_long_value
      
        # Represents a measurements, which is one of the possible Value types. A
        # measurement value like "5.2 meter^2 / second" would be represented as:
        # magnitude: 5.2 unit ` unit_mid: "/m/mid_for_meter" power: 2 ` unit ` unit_mid:
        # "/m/mid_for_second" power: -1 `
        # Corresponds to the JSON property `measurementValue`
        # @return [Google::Apis::CivicinfoV2::FreebaseMeasurement]
        attr_accessor :measurement_value
      
        # List of ` predicate, ` object ` ` to be processed as a Nested Struct. Nested
        # Struct can be recursive. NestedStruct.property_value(i).value(j) may have
        # nested_struct field.
        # Corresponds to the JSON property `nestedStruct`
        # @return [Google::Apis::CivicinfoV2::FreebaseNestedStruct]
        attr_accessor :nested_struct
      
        # Provenance for this value.
        # Corresponds to the JSON property `provenance`
        # @return [Array<Google::Apis::CivicinfoV2::StorageGraphBfgProvenance>]
        attr_accessor :provenance
      
        # Similar to string_value/etc but contains raw bytes.
        # Corresponds to the JSON property `rawValue`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :raw_value
      
        # Present when value is text, enum,
        # Corresponds to the JSON property `stringValue`
        # @return [String]
        attr_accessor :string_value
      
        # 
        # Corresponds to the JSON property `subgraphId`
        # @return [Array<Fixnum>]
        attr_accessor :subgraph_id
      
        # The ISO-8601 timestamp corresponding to when this value was created (when it
        # was written to the Knowledge Graph). Deprecated in favor of timestamp_usec.
        # Corresponds to the JSON property `timestamp`
        # @return [String]
        attr_accessor :timestamp
      
        # The microsecond timestamp corresponding to when this value was created.
        # Corresponds to the JSON property `timestampUsec`
        # @return [Fixnum]
        attr_accessor :timestamp_usec
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bool_value = args[:bool_value] if args.key?(:bool_value)
          @citation = args[:citation] if args.key?(:citation)
          @compound_value = args[:compound_value] if args.key?(:compound_value)
          @deletion_provenance = args[:deletion_provenance] if args.key?(:deletion_provenance)
          @display_lang = args[:display_lang] if args.key?(:display_lang)
          @display_value = args[:display_value] if args.key?(:display_value)
          @expected_proto = args[:expected_proto] if args.key?(:expected_proto)
          @float_value = args[:float_value] if args.key?(:float_value)
          @id_value = args[:id_value] if args.key?(:id_value)
          @index = args[:index] if args.key?(:index)
          @int_value = args[:int_value] if args.key?(:int_value)
          @lang = args[:lang] if args.key?(:lang)
          @lat_long_value = args[:lat_long_value] if args.key?(:lat_long_value)
          @measurement_value = args[:measurement_value] if args.key?(:measurement_value)
          @nested_struct = args[:nested_struct] if args.key?(:nested_struct)
          @provenance = args[:provenance] if args.key?(:provenance)
          @raw_value = args[:raw_value] if args.key?(:raw_value)
          @string_value = args[:string_value] if args.key?(:string_value)
          @subgraph_id = args[:subgraph_id] if args.key?(:subgraph_id)
          @timestamp = args[:timestamp] if args.key?(:timestamp)
          @timestamp_usec = args[:timestamp_usec] if args.key?(:timestamp_usec)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # This class holds information about a single access point. An access point
      # establishes a relationship between a feature (like a POI or building) and some
      # other feature. For example, consider a TYPE_LOCALITY feature like Seattle. An
      # access point might be the TYPE_AIRPORT feature for Seattle-Tacoma
      # International Airport. The airport feature defines the access point to gain
      # airplane-based access to Seattle. A feature like Seattle will typically have
      # multiple access points. You can get to Seattle using airplanes, various forms
      # of public transit, or by driving a car. Thus Seattle would have multiple
      # access points. You may be able to get to Seattle by flying into SeaTac, or you
      # might be able to fly into Boeing Field, or Paine Field in Everett. You could
      # drive in from the North/South using I-5, or you could drive in from the East
      # using I-90. Many access points are from the road network. Thus the access
      # point for some building at 123 Main Street would likely be a segment that
      # defines the 100-200 block of "Main Street". A feature at the corner of "
      # Hollywood" and "Vine" streets might have access points from both named streets.
      # Access points are an optional field. Data editors may ignore them when
      # creating features or editing other fields. In these cases, other quality teams
      # will synthesize and update them. Several fields are also optional, as they are
      # derivable from other fields. Access points to non-TYPE_SEGMENT features should
      # always have the following fields set: - feature_type - feature_id - point
      # Location and reference fields: BASIC vs DERIVABLE Access points to
      # TYPE_SEGMENT features must have all the following BASIC fields: - feature_type
      # (of the segment, e.g. TYPE_ROAD or TYPE_VIRTUAL_SEGMENT) - point_off_segment (
      # or point; see "fuzzy point" note below) - unsuitable_travel_mode (may be empty)
      # - level (indoor access points only) The following are DERIVABLE fields, which
      # should only be added if the supplier is confident about their accuracy: -
      # feature_id - point_on_segment - segment_position Editing clients are
      # encouraged to set all fields, but they may set only the BASIC fields, in which
      # case quality teams may use the BASIC fields to snap to an appropriate segment
      # and derive the remaining fields. Example: The segment is split, so that the
      # portion that the access point is on has a new feature ID. Quality teams notice
      # that the point_on_segment is no longer on the segment with feature_id, finds
      # the new nearest segment based on feature_type and existing point_on_segment,
      # and re-derives a new feature_id, point_on_segment, and segment_position,
      # keeping other fields consistent. Fuzzy point special case If the editor does
      # not have side-of-road information for access points or is otherwise unsure of
      # the precise placement of the access point, it may supply the point field (and
      # not point_off_segment) as basic data instead, in which case quality teams may
      # generate the point_off_segment. Identity Access points are considered
      # semantically equivalent if they have the same geometry, including derived
      # fields, and the same references to other features (feature_id,
      # level_feature_id). For the exact definition, see cs/symbol:geostore::
      # AreAccessPointsEquivalent.
      class GeostoreAccessPointProto
        include Google::Apis::Core::Hashable
      
        # RESERVED
        # Corresponds to the JSON property `canEnter`
        # @return [Boolean]
        attr_accessor :can_enter
        alias_method :can_enter?, :can_enter
      
        # RESERVED
        # Corresponds to the JSON property `canExit`
        # @return [Boolean]
        attr_accessor :can_exit
        alias_method :can_exit?, :can_exit
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `featureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :feature_id
      
        # The type of the feature. Required, to allow handling the access point
        # differently based on feature type. For access points to non-TYPE_SEGMENT
        # features, this cached type also makes things easier for clients that aren't
        # running a bucketing map-reduce. For access points to TYPE_SEGMENT features,
        # this is used to find to find the nearest segment of the given type.
        # Corresponds to the JSON property `featureType`
        # @return [Fixnum]
        attr_accessor :feature_type
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `levelFeatureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :level_feature_id
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # For access points to non-TYPE_SEGMENT features, the location of the access
        # point. For access points to TYPE_SEGMENT features, this can be supplied as a
        # fuzzy access point that is not guaranteed to be on the correct side of road.
        # It should not be used by end clients in case of TYPE_SEGMENT access points.
        # Corresponds to the JSON property `point`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :point
      
        # If the access point is defined by a TYPE_SEGMENT feature, this is the location
        # of the access point displaced slightly to the correct side of the segment.
        # This offset is in a direction perpendicular to the direction of travel along
        # the segment. The actual offset distance is unspecified. It would typically be
        # relatively small (approximately 1 meter). You can subtract the "off segment"
        # point from the "on segment" point to get a vector of unknown length pointing
        # from "on segment" point to the "off segment" point. You can then scale that
        # vector to whatever length you want. Note that extending this displacement
        # vector a large distance (10s of meters) may result in a new point that is in
        # the middle of some other feature (park, street, intersection). This is the
        # preferred basic geometry field for incoming data from editing clients and
        # importers, if side-of-road is well-established.
        # Corresponds to the JSON property `pointOffSegment`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :point_off_segment
      
        # If the access point is defined by a TYPE_SEGMENT feature, this is the point on
        # the centerline of the segment that is closest to the actual access point. May
        # be re-derived if necessary to maintain precise placement on segment.
        # Corresponds to the JSON property `pointOnSegment`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :point_on_segment
      
        # 
        # Corresponds to the JSON property `priority`
        # @return [String]
        attr_accessor :priority
      
        # If the access point is defined by a TYPE_SEGMENT feature, this is the location
        # of the access point expressed as a fractional distance along the segment. The
        # value runs from 0 to 1 inclusive. May be re-derived if necessary to maintain
        # precise placement on segment.
        # Corresponds to the JSON property `segmentPosition`
        # @return [Float]
        attr_accessor :segment_position
      
        # This list represents the travel modes for which this access-point should be
        # avoided. If this list is empty, the access-point is suitable for any travel
        # mode. If all access points are unsuitable for the current travel mode, client
        # should revert to other heuristics (e.g. feature center). This is only used for
        # access points to TYPE_SEGMENT features; access points to non-TYPE_SEGMENT
        # features, e.g. TYPE_ESTABLISHMENT_POI features with gcid:transit_station
        # GConcepts are just identified by feature_type and feature_id.
        # Corresponds to the JSON property `unsuitableTravelMode`
        # @return [Array<String>]
        attr_accessor :unsuitable_travel_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @can_enter = args[:can_enter] if args.key?(:can_enter)
          @can_exit = args[:can_exit] if args.key?(:can_exit)
          @feature_id = args[:feature_id] if args.key?(:feature_id)
          @feature_type = args[:feature_type] if args.key?(:feature_type)
          @level_feature_id = args[:level_feature_id] if args.key?(:level_feature_id)
          @metadata = args[:metadata] if args.key?(:metadata)
          @point = args[:point] if args.key?(:point)
          @point_off_segment = args[:point_off_segment] if args.key?(:point_off_segment)
          @point_on_segment = args[:point_on_segment] if args.key?(:point_on_segment)
          @priority = args[:priority] if args.key?(:priority)
          @segment_position = args[:segment_position] if args.key?(:segment_position)
          @unsuitable_travel_mode = args[:unsuitable_travel_mode] if args.key?(:unsuitable_travel_mode)
        end
      end
      
      # Describes the bounds of a stretch of this segment that is considered accident-
      # prone.
      class GeostoreAccidentProneSpotProto
        include Google::Apis::Core::Hashable
      
        # Values must be in the range [0,1], with begin <= end.
        # Corresponds to the JSON property `accidentBeginFraction`
        # @return [Float]
        attr_accessor :accident_begin_fraction
      
        # 
        # Corresponds to the JSON property `accidentEndFraction`
        # @return [Float]
        attr_accessor :accident_end_fraction
      
        # Identifier for this accident prone spot. If multiple segments reference the
        # same id, those are presumed to be the same accident prone spot (spanning
        # multiple segments). A segment cannot reference the same id multiple times (but
        # it could reference multiple different ids).
        # Corresponds to the JSON property `accidentProneSpotId`
        # @return [Fixnum]
        attr_accessor :accident_prone_spot_id
      
        # 
        # Corresponds to the JSON property `sourceAuthority`
        # @return [String]
        attr_accessor :source_authority
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accident_begin_fraction = args[:accident_begin_fraction] if args.key?(:accident_begin_fraction)
          @accident_end_fraction = args[:accident_end_fraction] if args.key?(:accident_end_fraction)
          @accident_prone_spot_id = args[:accident_prone_spot_id] if args.key?(:accident_prone_spot_id)
          @source_authority = args[:source_authority] if args.key?(:source_authority)
        end
      end
      
      # This class represents a parsed field within an address. NOTE: if you add a
      # field to this proto, please update the AreAddressComponentsEquivalent()
      # function in google3/geostore/base/internal/addresscomponent.cc
      class GeostoreAddressComponentProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `featureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :feature_id
      
        # For components of TYPE_FEATURE or TYPE_LANDMARK, this is the feature type (
        # TYPE_COUNTRY, TYPE_LOCALITY, TYPE_ESTABLISHMENT_POI etc.). Note that some
        # features may not actually exist in the geostore (e.g. a village that we've
        # never heard of), in which case the feature_id will be missing but the
        # feature_type is still specified. Please refer to
        # IsValidAddressComponentFeatureType() in google3/geostore/base/public/
        # addresscomponent.h for the definitive list of feature types allowed for the
        # type (either TYPE_FEATURE or TYPE_LANDMARK) of components.
        # Corresponds to the JSON property `featureType`
        # @return [Fixnum]
        attr_accessor :feature_type
      
        # The order of this address component relative to the ones that share the same
        # feature_type in the AddressProto. For now, the primary use of this index field
        # is to handle ordering issue of multiple occurrences of AddressComponentProto
        # with feature_type of TYPE_ROUTE (and subtypes), or TYPE_POLITICAL, where the
        # order of the address components matters as there are dependencies. 0 is the
        # smallest valid index value, representing the most specific address component.
        # Index value of 1 represents a relatively less specific address component of
        # the same feature_type on which the 0-indexed address component depends.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        # The parsed_name field contains one or more names of an address component. Its
        # actual contents depends on where in the Geo/Google stack you are reading a
        # feature: 1. When an address is initially parsed via a feed or other raw input
        # and structured as an AddressProto, parsed_name should contain the set of names
        # that corresponds to the (possibly normalized) raw text from the raw input. 2.
        # In MapFacts, the address component may be linked to an actual feature via
        # feature_id. Any address formatting directly from MapFacts should follow links
        # to retrieve names when possible. The parsed_name contents may be formatted
        # directly if the address component is unlinked following the same rules as
        # selecting and formatting the name of a feature. The cached parsed_name is
        # regularly refreshed from the linked feature with the minimal set of names for
        # address components (usually just a single, preferred name, in the local
        # language, plus a Latin-script name: go/story-of-ac-names). 3. In serving
        # systems, the names of linked features may be denormalized into the parsed_name
        # field to facilitate quicker address formatting or for simple data filtering (e.
        # g. finding all geocodes in California by name). If reading a feature from such
        # a system, the parsed_name field could contain multiple names in multiple
        # languages that reflect a cached copy of the names associated with the linked
        # features. Formatting of such names should follow the same rules as selecting
        # and formatting the name of a feature itself.
        # Corresponds to the JSON property `parsedName`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreNameProto>]
        attr_accessor :parsed_name
      
        # This class represents a range of numbers in an address. It is an optional
        # additional field in the 'AddressComponentProto' message. This structure can be
        # used to model both single addresses and address ranges. There are two primary
        # use-cases for address ranges: definitions and references. Ranges are being
        # defined when they are present on the addresses of segment features. Ranges are
        # being referenced when they are present on non-segment features. NOTE: If you
        # add fields in this proto, consider updating the AreAddressRangesEquivalent()
        # function in google3/geostore/base/internal/addressrange.cc
        # Corresponds to the JSON property `range`
        # @return [Google::Apis::CivicinfoV2::GeostoreAddressRangeProto]
        attr_accessor :range
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        # Additional text to append before and/or after the parsed_name, when the
        # address is formatted. Multiple instance should represent translations.
        # Currently, this is only permitted on TYPE_LANDMARK components, and only one
        # instance is permitted.
        # Corresponds to the JSON property `textAffix`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTextAffixProto>]
        attr_accessor :text_affix
      
        # Every address component has a type. Most address components correspond to one
        # of the feature types defined in FeatureProto, so rather than defining a
        # separate category system here, instead we mark them as TYPE_FEATURE and store
        # the FeatureProto type in the feature_type() field. This is how we handle
        # countries, cities, streets, etc. However, there are a few types of address
        # components that do not have a corresponding feature type (e.g. PO boxes).
        # These components have their type defined here. An address component of
        # TYPE_STREET_NUMBER may correspond to a physical entity that defines a street
        # number, such as a geocoded address or a land parcel. In this case, the address
        # component may have a link to the corresponding feature. A good reference for
        # what types of address components are possible is the xAL standard, which is a
        # published XML schema: http://www.oasis-open.org/committees/ciq/download.shtml.
        # This standard is the basis of the PostalAddress protocol message.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_id = args[:feature_id] if args.key?(:feature_id)
          @feature_type = args[:feature_type] if args.key?(:feature_type)
          @index = args[:index] if args.key?(:index)
          @parsed_name = args[:parsed_name] if args.key?(:parsed_name)
          @range = args[:range] if args.key?(:range)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
          @text_affix = args[:text_affix] if args.key?(:text_affix)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Represents the unparsed portion of an address with an associated language.
      class GeostoreAddressLinesProto
        include Google::Apis::Core::Hashable
      
        # The external form of a Google International Identifiers Initiative (III)
        # LanguageCode object. See google3/i18n/identifiers/languagecode.h for details.
        # We place extra restrictions on languages in addition to what the III library
        # requires. See http://go/geo-schema-reference/feature-properties/languages.md
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # These lines are in display order.
        # Corresponds to the JSON property `line`
        # @return [Array<String>]
        attr_accessor :line
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @line = args[:line] if args.key?(:line)
        end
      end
      
      # This class represents an address, partial address, or address range. It is
      # intended to be attached to features to identify their address(es). Some
      # important points about addresses: - The addresses in the Geo Schema do *not*
      # include a component for the name of the feature, i.e. they are not self-
      # referential. For example, the name of a feature might be "Zack's Pizza" and
      # its address would be "123 Main Street". Similarly, streets, cities, and
      # counties do not include themselves as part of their address. The address of "
      # Seattle" is "King County, Washington, USA". If want to construct an address
      # that *does* include the feature name, you can simply prepend it to the other
      # address components. - Lakes, mountains, and other natural features do not
      # normally have addresses. Countries also do not have addresses because they are
      # at the top of the political hierarchy. - Address components in the Geo Schema
      # are listed in a particular order, independent of the conventions used by the
      # country in which they occur. The basic order is "smallest to largest" starting
      # with street numbers and routes, then political features, and ending with
      # postal features. The exact rules are defined by the implementation of the
      # AddressComponentOrdering::IsLessThan() function. - Some types of address
      # components may occur more than once in an address. For example, a UK address
      # with a "dependent thoroughfare" would have two components of TYPE_ROUTE (i.e.
      # street names). These are listed in the order they are normally written.
      class GeostoreAddressProto
        include Google::Apis::Core::Hashable
      
        # The unparsed portion (lines) of the address. An address can have multiple
        # unparsed portions. Multiple unparsed portions sharing the same language should
        # be modeled as one address_lines instance having multiple lines. Historically,
        # we also supported unparsed portions in different languages, but we no longer
        # do. Consequently, only one value is allowed for this field despite the fact
        # that it is repeated. See go/address-lines-multi-language for information about
        # why we made this change. If any components are filled in, this is supplemental
        # to (i.e. disjoint from) them. Furthermore, this must be the most specific
        # portion of the address (except for the portion, if any, stored in the name
        # field of feature.proto). Unparsed lines are always formatted together in a
        # block. Other address components are never formatted between the address lines.
        # This doesn't imply that the address lines are always either the first or the
        # last part of the formatted output.
        # Corresponds to the JSON property `addressLines`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAddressLinesProto>]
        attr_accessor :address_lines
      
        # A list of parsed address components, e.g. the street, city, etc. An address
        # range is one type of component.
        # Corresponds to the JSON property `component`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAddressComponentProto>]
        attr_accessor :component
      
        # ** DEPRECATED ** This field is now deprecated (see b/33268032). If you want to
        # store cross street information as part of an address, use the address_lines
        # field.
        # Corresponds to the JSON property `crossStreet`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAddressComponentProto>]
        attr_accessor :cross_street
      
        # Flag to indicate whether this is the single recommended address. Only certain
        # features are allowed to have multiple addresses, and of those, only some are
        # allowed to specify a primary address.
        # Corresponds to the JSON property `isPrimaryAddress`
        # @return [Boolean]
        attr_accessor :is_primary_address
        alias_method :is_primary_address?, :is_primary_address
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # This class represents an address, partial address, or address range. It is
        # intended to be attached to features to identify their address(es). Some
        # important points about addresses: - The addresses in the Geo Schema do *not*
        # include a component for the name of the feature, i.e. they are not self-
        # referential. For example, the name of a feature might be "Zack's Pizza" and
        # its address would be "123 Main Street". Similarly, streets, cities, and
        # counties do not include themselves as part of their address. The address of "
        # Seattle" is "King County, Washington, USA". If want to construct an address
        # that *does* include the feature name, you can simply prepend it to the other
        # address components. - Lakes, mountains, and other natural features do not
        # normally have addresses. Countries also do not have addresses because they are
        # at the top of the political hierarchy. - Address components in the Geo Schema
        # are listed in a particular order, independent of the conventions used by the
        # country in which they occur. The basic order is "smallest to largest" starting
        # with street numbers and routes, then political features, and ending with
        # postal features. The exact rules are defined by the implementation of the
        # AddressComponentOrdering::IsLessThan() function. - Some types of address
        # components may occur more than once in an address. For example, a UK address
        # with a "dependent thoroughfare" would have two components of TYPE_ROUTE (i.e.
        # street names). These are listed in the order they are normally written.
        # Corresponds to the JSON property `partialDenormalization`
        # @return [Google::Apis::CivicinfoV2::GeostoreAddressProto]
        attr_accessor :partial_denormalization
      
        # The opaque ID of the address template that contains rules for structuring this
        # address. The id of the address template can be retrieved using google3/
        # geostore/address_templates/public/address_templates.h
        # Corresponds to the JSON property `templateId`
        # @return [String]
        attr_accessor :template_id
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @address_lines = args[:address_lines] if args.key?(:address_lines)
          @component = args[:component] if args.key?(:component)
          @cross_street = args[:cross_street] if args.key?(:cross_street)
          @is_primary_address = args[:is_primary_address] if args.key?(:is_primary_address)
          @metadata = args[:metadata] if args.key?(:metadata)
          @partial_denormalization = args[:partial_denormalization] if args.key?(:partial_denormalization)
          @template_id = args[:template_id] if args.key?(:template_id)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
        end
      end
      
      # This class represents a range of numbers in an address. It is an optional
      # additional field in the 'AddressComponentProto' message. This structure can be
      # used to model both single addresses and address ranges. There are two primary
      # use-cases for address ranges: definitions and references. Ranges are being
      # defined when they are present on the addresses of segment features. Ranges are
      # being referenced when they are present on non-segment features. NOTE: If you
      # add fields in this proto, consider updating the AreAddressRangesEquivalent()
      # function in google3/geostore/base/internal/addressrange.cc
      class GeostoreAddressRangeProto
        include Google::Apis::Core::Hashable
      
        # Two or more address numbers. Each number represents an address that was
        # mentioned by the data provider.
        # Corresponds to the JSON property `number`
        # @return [Array<Fixnum>]
        attr_accessor :number
      
        # For address range definitions: Two or more interpolation parameter values. The
        # length of this array must match the length of the number array, and each
        # parameter number specifies the position of the corresponding address number.
        # Each value is an interpolation between 0.0 and 1.0 inclusive. The value is
        # proportional to the distance traveled along the segment's polyline starting at
        # its origin. The parameters must be provided in increasing order and the values
        # in the number array must be in strictly increasing or decreasing order. We
        # make an exception for singleton addresses, which are represented as two copies
        # of a (number, parameter) pair, for backwards compatibility. For address range
        # references: This array must be empty.
        # Corresponds to the JSON property `parameter`
        # @return [Array<Float>]
        attr_accessor :parameter
      
        # If specified, the prefix or suffix is applied to all numbers in the range. For
        # example, this can be used to indicate that addresses B1 through B99 are on one
        # side of the street, while A1 through A99 are on the other side of the street.
        # Corresponds to the JSON property `prefix`
        # @return [String]
        attr_accessor :prefix
      
        # If 'same_parity' is true, then all 'number' values must have the same parity (
        # even or odd), and this address range only includes addresses whose parity is
        # the same as the given 'number' values.
        # Corresponds to the JSON property `sameParity`
        # @return [Boolean]
        attr_accessor :same_parity
        alias_method :same_parity?, :same_parity
      
        # 
        # Corresponds to the JSON property `suffix`
        # @return [String]
        attr_accessor :suffix
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @number = args[:number] if args.key?(:number)
          @parameter = args[:parameter] if args.key?(:parameter)
          @prefix = args[:prefix] if args.key?(:prefix)
          @same_parity = args[:same_parity] if args.key?(:same_parity)
          @suffix = args[:suffix] if args.key?(:suffix)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
        end
      end
      
      # A feature’s geometry that is populated from the 3D Geometry Store. Please see
      # go/a3d-and-mapfacts for design details.
      class GeostoreAnchoredGeometryProto
        include Google::Apis::Core::Hashable
      
        # The ID to be used to fetch the feature’s geometry from the 3D Geometry Store.
        # Corresponds to the JSON property `geometryId`
        # @return [String]
        attr_accessor :geometry_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @geometry_id = args[:geometry_id] if args.key?(:geometry_id)
        end
      end
      
      # Contains additional ways to describe the appearance of a CityObject, e.g.
      # definitions of materials and textures that can apply to geometry surfaces.
      class GeostoreAppearance
        include Google::Apis::Core::Hashable
      
        # Predefined materials that may be referenced from geometric primitives.
        # Corresponds to the JSON property `materials`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreMaterial>]
        attr_accessor :materials
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @materials = args[:materials] if args.key?(:materials)
        end
      end
      
      # A container for speed limits that allows tagging with a correctness trust
      # level.
      class GeostoreAppliedSpeedLimitProto
        include Google::Apis::Core::Hashable
      
        # A speed limit, containing both the limit and the conditions in which it
        # applies.
        # Corresponds to the JSON property `speedLimit`
        # @return [Google::Apis::CivicinfoV2::GeostoreSpeedLimitProto]
        attr_accessor :speed_limit
      
        # The level of trust we have in this speed limit value.
        # Corresponds to the JSON property `trustLevel`
        # @return [String]
        attr_accessor :trust_level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @speed_limit = args[:speed_limit] if args.key?(:speed_limit)
          @trust_level = args[:trust_level] if args.key?(:trust_level)
        end
      end
      
      # An AttachmentProto contains structured data of a client-specified type. An
      # attachment is uniquely identified by the combination of its attachment_id and
      # client_name_space fields.
      class GeostoreAttachmentsAttachmentProto
        include Google::Apis::Core::Hashable
      
        # attachment_id distinguishes messages of the same type_id associated with the
        # same feature. It can not be set to 0x0.
        # Corresponds to the JSON property `attachmentId`
        # @return [Fixnum]
        attr_accessor :attachment_id
      
        # This field specifies a namespace identifier that can be used to track the
        # sources of attachments in a human friendly format. Name spaces must be at most
        # 64 characters long and must be composed entirely of alphanumeric characters,
        # hyphens, and underscores. No other characters are allowed.
        # Corresponds to the JSON property `clientNameSpace`
        # @return [String]
        attr_accessor :client_name_space
      
        # comment is a human-readable string that is logged whenever this attachment is
        # processed by the framework.
        # Corresponds to the JSON property `comment`
        # @return [String]
        attr_accessor :comment
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `messages`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :messages
      
        # type_id determines the type of the actual attachment that should be set in the
        # messages MessageSet. It can not be set to 0x0.
        # Corresponds to the JSON property `typeId`
        # @return [Fixnum]
        attr_accessor :type_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attachment_id = args[:attachment_id] if args.key?(:attachment_id)
          @client_name_space = args[:client_name_space] if args.key?(:client_name_space)
          @comment = args[:comment] if args.key?(:comment)
          @messages = args[:messages] if args.key?(:messages)
          @type_id = args[:type_id] if args.key?(:type_id)
        end
      end
      
      # Used to represent the unique id of an attribute.
      class GeostoreAttributeIdProto
        include Google::Apis::Core::Hashable
      
        # The id of the attribute. Stored as a stripped format of the gcid (e.g. "foo"
        # instead of "gcid:att_foo").
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Set because it's required, but not really meaningful in geostore (always set
        # to "Geo").
        # Corresponds to the JSON property `providerId`
        # @return [String]
        attr_accessor :provider_id
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @provider_id = args[:provider_id] if args.key?(:provider_id)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Protocol buffer for attaching attributes and values to instances. This is for
      # assigning a particular attribute and value to a repository item, not for
      # metadata. For protocol buffers that represents metadata about attributes and
      # values, see CanonicalAttribute in itemclass.proto and ValueSpace in valuespace.
      # proto.
      class GeostoreAttributeProto
        include Google::Apis::Core::Hashable
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `applicationData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :application_data
      
        # 
        # Corresponds to the JSON property `attributeDisplay`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAttributeValueDisplayProto>]
        attr_accessor :attribute_display
      
        # 
        # Corresponds to the JSON property `booleanValue`
        # @return [Boolean]
        attr_accessor :boolean_value
        alias_method :boolean_value?, :boolean_value
      
        # Used to represent the unique id of an attribute.
        # Corresponds to the JSON property `canonicalAttributeId`
        # @return [Google::Apis::CivicinfoV2::GeostoreAttributeIdProto]
        attr_accessor :canonical_attribute_id
      
        # 
        # Corresponds to the JSON property `doubleValue`
        # @return [Float]
        attr_accessor :double_value
      
        # For those attribute ids that expect their values to be taken from an
        # enumeration-style set of values, that value's gcid should be stored here, e.g.
        # "gcid:attval_yes".
        # Corresponds to the JSON property `enumIdValue`
        # @return [String]
        attr_accessor :enum_id_value
      
        # 
        # Corresponds to the JSON property `floatValue`
        # @return [Float]
        attr_accessor :float_value
      
        # 
        # Corresponds to the JSON property `int64Value`
        # @return [Fixnum]
        attr_accessor :int64_value
      
        # 
        # Corresponds to the JSON property `integerValue`
        # @return [Fixnum]
        attr_accessor :integer_value
      
        # Used to represent the unique id of an attribute.
        # Corresponds to the JSON property `itemClassId`
        # @return [Google::Apis::CivicinfoV2::GeostoreAttributeIdProto]
        attr_accessor :item_class_id
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `protoValue`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :proto_value
      
        # The attribute value falls into one of these fields, based on value_type:
        # Corresponds to the JSON property `stringValue`
        # @return [String]
        attr_accessor :string_value
      
        # 
        # Corresponds to the JSON property `uint32Value`
        # @return [Fixnum]
        attr_accessor :uint32_value
      
        # Used to store language-specific names of this attribute's value (e.g. a
        # translation into another language).
        # Corresponds to the JSON property `valueDisplay`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAttributeValueDisplayProto>]
        attr_accessor :value_display
      
        # Used to represent the unique id of an attribute.
        # Corresponds to the JSON property `valueSpaceId`
        # @return [Google::Apis::CivicinfoV2::GeostoreAttributeIdProto]
        attr_accessor :value_space_id
      
        # 
        # Corresponds to the JSON property `valueType`
        # @return [String]
        attr_accessor :value_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @application_data = args[:application_data] if args.key?(:application_data)
          @attribute_display = args[:attribute_display] if args.key?(:attribute_display)
          @boolean_value = args[:boolean_value] if args.key?(:boolean_value)
          @canonical_attribute_id = args[:canonical_attribute_id] if args.key?(:canonical_attribute_id)
          @double_value = args[:double_value] if args.key?(:double_value)
          @enum_id_value = args[:enum_id_value] if args.key?(:enum_id_value)
          @float_value = args[:float_value] if args.key?(:float_value)
          @int64_value = args[:int64_value] if args.key?(:int64_value)
          @integer_value = args[:integer_value] if args.key?(:integer_value)
          @item_class_id = args[:item_class_id] if args.key?(:item_class_id)
          @metadata = args[:metadata] if args.key?(:metadata)
          @proto_value = args[:proto_value] if args.key?(:proto_value)
          @string_value = args[:string_value] if args.key?(:string_value)
          @uint32_value = args[:uint32_value] if args.key?(:uint32_value)
          @value_display = args[:value_display] if args.key?(:value_display)
          @value_space_id = args[:value_space_id] if args.key?(:value_space_id)
          @value_type = args[:value_type] if args.key?(:value_type)
        end
      end
      
      # Used to help display language-specific names of attributes.
      class GeostoreAttributeValueDisplayProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # 
        # Corresponds to the JSON property `synonym`
        # @return [String]
        attr_accessor :synonym
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @synonym = args[:synonym] if args.key?(:synonym)
        end
      end
      
      # 
      class GeostoreBarrierLogicalMaterialProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `material`
        # @return [Array<String>]
        attr_accessor :material
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @material = args[:material] if args.key?(:material)
        end
      end
      
      # A BestLocaleProto holds information about the best-match locale for a feature.
      # Clients may use this information to determine the appropriate local name of a
      # feature. Field-level metadata for this best locale.
      class GeostoreBestLocaleProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `locale`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :locale
      
        # The ID of the localization policy to apply when selecting a name for a feature.
        # This field should always be set. If feature_id is also defined, this field
        # should have the same localization policy ID as the referenced locale feature.
        # Localization policy IDs are arbitrary identifiers (up to some number of bytes;
        # see geostore/base/public/constants.h) that uniquely distinguish a set of
        # language-selection rules.
        # Corresponds to the JSON property `localizationPolicyId`
        # @return [String]
        attr_accessor :localization_policy_id
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @locale = args[:locale] if args.key?(:locale)
          @localization_policy_id = args[:localization_policy_id] if args.key?(:localization_policy_id)
          @metadata = args[:metadata] if args.key?(:metadata)
        end
      end
      
      # 
      class GeostoreBezierParams
        include Google::Apis::Core::Hashable
      
        # Internal Bezier handles. One can be used for a quadratic curve, two for cubic
        # Beziers.
        # Corresponds to the JSON property `controlPoint`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreControlPoint>]
        attr_accessor :control_point
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @control_point = args[:control_point] if args.key?(:control_point)
        end
      end
      
      # The reference to a BizBuilder listing. For details on BizBuilder see http://
      # g3doc/commerce/bizbuilder/backend/g3doc/index.md
      class GeostoreBizBuilderReferenceProto
        include Google::Apis::Core::Hashable
      
        # Listing id. Used in queries to BizBuilder backend for listing access.
        # Corresponds to the JSON property `id`
        # @return [Fixnum]
        attr_accessor :id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
        end
      end
      
      # A border represents a line of division between two features of the same type (
      # i.e. United States and Mexico, but not California and Mexico). Borders are
      # only used for features that tile an area. For example, country features have
      # borders with one another because they tile an area of land. Country features
      # do not have borders with province features because those two types of features
      # may intersect with each other. The geometry of a border will often be similar (
      # or derived from) the geometry of the two features that it separates. However,
      # it is useful to have borders represented by stand-alone features for map-
      # styling purposes. Ideally, the geometry in a border feature would be exactly
      # the same as the common edges of the polygonal geometry of the two features.
      # This may not always be true in practice. At some point in the future we would
      # like to build a network of borders for features that are supposed to tile with
      # each other. The network would be composed of different border types meeting at
      # endpoint intersections. In the process of building this network, we would
      # perform small geometry corrections to ensure that the borders align properly
      # at all zoom levels. Border features are intended primarily for map drawing,
      # and they would rarely be useful for geocoding. One exception would be for
      # famous borders like the "Mason Dixon Line" or the "Berlin Wall." The standard
      # feature properties have the following interpretations: name - Borders rarely
      # have names unless they notable in their own right (e.g. "Mason Dixon Line", "
      # Berlin Wall"). point - A border should not have point geometry. polyline - A
      # border should have a single polyline that represents the division between the
      # two features. polygon - A border should not have polygon geometry.
      class GeostoreBorderProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `featureIdLeft`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :feature_id_left
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `featureIdRight`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :feature_id_right
      
        # The logical borders which this border is a part of.
        # Corresponds to the JSON property `logicalBorder`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :logical_border
      
        # List of border status overrides. Due to legal reasons, we may be required to
        # display some borders differently on some domains for instance.
        # Corresponds to the JSON property `overrideStatus`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreOverrideBorderStatusProto>]
        attr_accessor :override_status
      
        # The border status identifies the legal status of the border line.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # The type of the features this border separates. Should always be a subtype of
        # TYPE_POLITICAL. NOTE: as of December 2019, we currently require this to be
        # equal to TYPE_COUNTRY or TYPE_ADMINISTRATIVE_AREA1. In the future, we may
        # support TYPE_BORDER for lower types of political features.
        # Corresponds to the JSON property `type`
        # @return [Fixnum]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_id_left = args[:feature_id_left] if args.key?(:feature_id_left)
          @feature_id_right = args[:feature_id_right] if args.key?(:feature_id_right)
          @logical_border = args[:logical_border] if args.key?(:logical_border)
          @override_status = args[:override_status] if args.key?(:override_status)
          @status = args[:status] if args.key?(:status)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # LINT.IfChange(BoundingMarkerProto)
      class GeostoreBoundingMarkerProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `boundingMarker`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :bounding_marker
      
        # The identification for this bounding marker. This ID is locally and
        # historically unique within LaneProto.bounding_marker or LaneConnection.
        # bounding_marker.
        # Corresponds to the JSON property `boundingMarkerId`
        # @return [Fixnum]
        attr_accessor :bounding_marker_id
      
        # This proto contains attributes relevant to physical lane markers.
        # Corresponds to the JSON property `boundingMarkerPattern`
        # @return [Google::Apis::CivicinfoV2::GeostoreLaneMarkerProto]
        attr_accessor :bounding_marker_pattern
      
        # Whether there is a bounding marker for this lane or lane connection (within
        # the flowline adjacency fractions below, if set). Value may be: - HAS_NO_VALUE:
        # there is no bounding marker - HAS_UNKNOWN_VALUE: there is a bounding marker,
        # but it is not modeled by a separate lane marker feature (as far as we know) (
        # PROPERTY_VALUE_STATUS_UNSPECIFIED is not allowed to be set)
        # Corresponds to the JSON property `boundingMarkerStatus`
        # @return [String]
        attr_accessor :bounding_marker_status
      
        # A token that can be used to identify the version of the data about this
        # bounding marker.
        # Corresponds to the JSON property `boundingMarkerToken`
        # @return [String]
        attr_accessor :bounding_marker_token
      
        # Which part of the flowline does this association refer to? These should be
        # between 0 and 1. These are optionally set, but can be approximated
        # geometrically if they aren’t set. NOTE: These refer to the geometry of this
        # feature.
        # Corresponds to the JSON property `flowlineAdjacencyBeginFraction`
        # @return [Float]
        attr_accessor :flowline_adjacency_begin_fraction
      
        # 
        # Corresponds to the JSON property `flowlineAdjacencyEndFraction`
        # @return [Float]
        attr_accessor :flowline_adjacency_end_fraction
      
        # Which part of the marker track does this association refer to? These should be
        # between 0 and 1. These are optionally set, but can be approximated
        # geometrically if they aren’t set. NOTE: These refer to the geometry of the
        # marker feature.
        # Corresponds to the JSON property `markerAdjacencyBeginFraction`
        # @return [Float]
        attr_accessor :marker_adjacency_begin_fraction
      
        # 
        # Corresponds to the JSON property `markerAdjacencyEndFraction`
        # @return [Float]
        attr_accessor :marker_adjacency_end_fraction
      
        # Which side of the flowline does the marker occur on.
        # Corresponds to the JSON property `side`
        # @return [String]
        attr_accessor :side
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bounding_marker = args[:bounding_marker] if args.key?(:bounding_marker)
          @bounding_marker_id = args[:bounding_marker_id] if args.key?(:bounding_marker_id)
          @bounding_marker_pattern = args[:bounding_marker_pattern] if args.key?(:bounding_marker_pattern)
          @bounding_marker_status = args[:bounding_marker_status] if args.key?(:bounding_marker_status)
          @bounding_marker_token = args[:bounding_marker_token] if args.key?(:bounding_marker_token)
          @flowline_adjacency_begin_fraction = args[:flowline_adjacency_begin_fraction] if args.key?(:flowline_adjacency_begin_fraction)
          @flowline_adjacency_end_fraction = args[:flowline_adjacency_end_fraction] if args.key?(:flowline_adjacency_end_fraction)
          @marker_adjacency_begin_fraction = args[:marker_adjacency_begin_fraction] if args.key?(:marker_adjacency_begin_fraction)
          @marker_adjacency_end_fraction = args[:marker_adjacency_end_fraction] if args.key?(:marker_adjacency_end_fraction)
          @side = args[:side] if args.key?(:side)
        end
      end
      
      # This protocol buffer holds the building-specific attributes for features of
      # type TYPE_COMPOUND_BUILDING.
      class GeostoreBuildingProto
        include Google::Apis::Core::Hashable
      
        # The height of the base of this building, in meters above ground-level, if
        # known.
        # Corresponds to the JSON property `baseHeightMetersAgl`
        # @return [Float]
        attr_accessor :base_height_meters_agl
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `defaultDisplayLevel`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :default_display_level
      
        # The number of floors above the base of the building, if known. For example a
        # regular 1-story building would set this to "1". Use a value of
        # GeostoreConstants::kDefaultHeightPerFloor when converting "floors" to "
        # height_meters".
        # Corresponds to the JSON property `floors`
        # @return [Fixnum]
        attr_accessor :floors
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `floorsMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :floors_metadata
      
        # The height of the building above its base, in meters, if known.
        # Corresponds to the JSON property `heightMeters`
        # @return [Float]
        attr_accessor :height_meters
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `heightMetersMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :height_meters_metadata
      
        # The levels in this building, in no particular order. These levels refer back
        # to the building via another strong reference (the LevelProto.building field).
        # Corresponds to the JSON property `level`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :level
      
        # "Structure" denotes a physical architecture of the building that is readily
        # visible. This attribute is useful in that rarer structures can make good
        # landmarks.
        # Corresponds to the JSON property `structure`
        # @return [String]
        attr_accessor :structure
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_height_meters_agl = args[:base_height_meters_agl] if args.key?(:base_height_meters_agl)
          @default_display_level = args[:default_display_level] if args.key?(:default_display_level)
          @floors = args[:floors] if args.key?(:floors)
          @floors_metadata = args[:floors_metadata] if args.key?(:floors_metadata)
          @height_meters = args[:height_meters] if args.key?(:height_meters)
          @height_meters_metadata = args[:height_meters_metadata] if args.key?(:height_meters_metadata)
          @level = args[:level] if args.key?(:level)
          @structure = args[:structure] if args.key?(:structure)
        end
      end
      
      # This holds data specific to business chain features.
      class GeostoreBusinessChainProto
        include Google::Apis::Core::Hashable
      
        # Canonical GConcepts describe the ideal state of the GConcepts of this business
        # chain's members.
        # Corresponds to the JSON property `canonicalGconcepts`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreCanonicalGConceptProto>]
        attr_accessor :canonical_gconcepts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @canonical_gconcepts = args[:canonical_gconcepts] if args.key?(:canonical_gconcepts)
        end
      end
      
      # A BusinessHoursProto stores a weekly schedule of opening hours for a business (
      # represented as a BusinessHours message) together with other closely related
      # information that is Geo-specific.
      class GeostoreBusinessHoursProto
        include Google::Apis::Core::Hashable
      
        # We divide up a week into individual open intervals. If any are present then
        # they must be arranged in strictly increasing order, with non-empty spaces
        # between successive intervals, and all times between 0 and 604800, the number
        # of seconds in a week.
        # Corresponds to the JSON property `data`
        # @return [Google::Apis::CivicinfoV2::BusinessHours]
        attr_accessor :data
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data = args[:data] if args.key?(:data)
          @metadata = args[:metadata] if args.key?(:metadata)
        end
      end
      
      # Message containing calls to action specified by the business owner.
      class GeostoreCallToActionProto
        include Google::Apis::Core::Hashable
      
        # Required.
        # Corresponds to the JSON property `ctaType`
        # @return [String]
        attr_accessor :cta_type
      
        # A web location for a Feature. URLs should always be stored in repeated fields
        # because some objects (eg. transit schedules in Brussels) have different URLs
        # for different languages.
        # Corresponds to the JSON property `url`
        # @return [Google::Apis::CivicinfoV2::GeostoreUrlProto]
        attr_accessor :url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cta_type = args[:cta_type] if args.key?(:cta_type)
          @url = args[:url] if args.key?(:url)
        end
      end
      
      # This message denotes calories information with an upper bound and lower bound
      # range.
      class GeostoreCaloriesFact
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `lowerAmount`
        # @return [Fixnum]
        attr_accessor :lower_amount
      
        # Unit of the given calories information.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        # 
        # Corresponds to the JSON property `upperAmount`
        # @return [Fixnum]
        attr_accessor :upper_amount
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @lower_amount = args[:lower_amount] if args.key?(:lower_amount)
          @unit = args[:unit] if args.key?(:unit)
          @upper_amount = args[:upper_amount] if args.key?(:upper_amount)
        end
      end
      
      # This proto represents a canonical gconcept of a business chain's members.
      class GeostoreCanonicalGConceptProto
        include Google::Apis::Core::Hashable
      
        # A GConceptInstanceProto contains a GConceptID (which is the unique identifier
        # of a GConcept, a category in the Geo Ontology).
        # Corresponds to the JSON property `gconcept`
        # @return [Google::Apis::CivicinfoV2::GeostoreGConceptInstanceProto]
        attr_accessor :gconcept
      
        # Whether the gconcept must be on a member. This must be true for a primary
        # gconcept.
        # Corresponds to the JSON property `isRequired`
        # @return [Boolean]
        attr_accessor :is_required
        alias_method :is_required?, :is_required
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gconcept = args[:gconcept] if args.key?(:gconcept)
          @is_required = args[:is_required] if args.key?(:is_required)
        end
      end
      
      # This represents a particular cause of a Road Disruption.
      class GeostoreCauseProto
        include Google::Apis::Core::Hashable
      
        # The category of the cause of this disruption (when we don't have an actual
        # instance).
        # Corresponds to the JSON property `causeCategory`
        # @return [String]
        attr_accessor :cause_category
      
        # KG MID of a /time/event that caused this disruption (possibly including area
        # disruptions).
        # Corresponds to the JSON property `eventMid`
        # @return [String]
        attr_accessor :event_mid
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `roadDisruptionId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :road_disruption_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cause_category = args[:cause_category] if args.key?(:cause_category)
          @event_mid = args[:event_mid] if args.key?(:event_mid)
          @road_disruption_id = args[:road_disruption_id] if args.key?(:road_disruption_id)
        end
      end
      
      # This protocol buffer holds S2 cell covering for the feature. See util/geometry/
      # s2cell_union.h for more information on S2 cells. See geostore/base/public/
      # cellcovering.h for utility functions.
      class GeostoreCellCoveringProto
        include Google::Apis::Core::Hashable
      
        # Array of S2 cell ids that represent the covering. There is no preset limit on
        # how many cells can be used.
        # Corresponds to the JSON property `cellId`
        # @return [Array<Fixnum>]
        attr_accessor :cell_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cell_id = args[:cell_id] if args.key?(:cell_id)
        end
      end
      
      # 
      class GeostoreCircleParams
        include Google::Apis::Core::Hashable
      
        # Arc radius. Must be greater than half-distance between two endpoints.
        # Corresponds to the JSON property `radius`
        # @return [Float]
        attr_accessor :radius
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @radius = args[:radius] if args.key?(:radius)
        end
      end
      
      # CityJsonProto is a custom proto representation of the portion of the CityJSON
      # spec (https://www.cityjson.org/) relevant to internal projects. See go/
      # cityjsonproto-design for more information about the modeling and design
      # decisions implemented here. LINT.IfChange
      class GeostoreCityJsonProto
        include Google::Apis::Core::Hashable
      
        # Contains additional ways to describe the appearance of a CityObject, e.g.
        # definitions of materials and textures that can apply to geometry surfaces.
        # Corresponds to the JSON property `appearance`
        # @return [Google::Apis::CivicinfoV2::GeostoreAppearance]
        attr_accessor :appearance
      
        # City objects associated with this CityJsonProto.
        # Corresponds to the JSON property `cityObjects`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreCityObject>]
        attr_accessor :city_objects
      
        # Vertices as local coordinates represented as a flattened list: [x1,y1,z1,x2,y2,
        # z2,x3,y3,z3]. Vertices are relative to a local coordinate system and rounded
        # to their nearest integer value. See `transform` for how vertices can be
        # transformed from a local coordinate system into an Earth-centered, Earth-fixed
        # coordinate system. Vertices are flattened for space efficiency, memory
        # locality, and processing performance. To access the x,y,z coordinates of
        # vertex N, read the values at indices 3N, 3N+1, and 3N+2.
        # Corresponds to the JSON property `flattenedVertices`
        # @return [Array<Fixnum>]
        attr_accessor :flattened_vertices
      
        # Information for transforming a point from an "old" to "new" coordinate frame.
        # Applied as follows: vertex_new = scale * vertex_old + translate
        # Corresponds to the JSON property `transform`
        # @return [Google::Apis::CivicinfoV2::GeostoreTransform]
        attr_accessor :transform
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @appearance = args[:appearance] if args.key?(:appearance)
          @city_objects = args[:city_objects] if args.key?(:city_objects)
          @flattened_vertices = args[:flattened_vertices] if args.key?(:flattened_vertices)
          @transform = args[:transform] if args.key?(:transform)
        end
      end
      
      # Representation of an object with geometry.
      class GeostoreCityObject
        include Google::Apis::Core::Hashable
      
        # Contains additional characteristics of a CityJsonProto CityObject, defined in
        # google3/geostore/base/proto/cityjson.proto.
        # Corresponds to the JSON property `attributes`
        # @return [Google::Apis::CivicinfoV2::GeostoreCityObjectAttributes]
        attr_accessor :attributes
      
        # Geometries associated with this object.
        # Corresponds to the JSON property `geometries`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreGeometry>]
        attr_accessor :geometries
      
        # The ID of this CityObject, which must be unique within this CityJsonProto. The
        # ID does not have a meaning outside this CityJsonProto.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Type of object represented, e.g. building.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attributes = args[:attributes] if args.key?(:attributes)
          @geometries = args[:geometries] if args.key?(:geometries)
          @id = args[:id] if args.key?(:id)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Contains additional characteristics of a CityJsonProto CityObject, defined in
      # google3/geostore/base/proto/cityjson.proto.
      class GeostoreCityObjectAttributes
        include Google::Apis::Core::Hashable
      
        # Internal model for an affine transformation that should be set with one of: *
        # Builder library: google3/geostore/base/cityjson/cityjsonproto_builder.h *
        # Converter functions: google3/geostore/base/cityjson/affine/
        # trs_affine_transform_converter.h This is an internal data model for an affine
        # transformation made up of translation, rotation, and scaling components (TRS)
        # and clients should rely on the public data model exposed through the read and
        # write client converters in the code path above. The affine transformation is
        # specific to a CityObject and is separate from the CityJson transform used to
        # store coordinates (http://shortn/_KfZkBDA3ar). A local-to-world affine
        # transform. In the local frame, +X/+Y/+Z corresponds to left/up/forward. The
        # world frame is ECEF, see http://shortn/_ganDgJ43vt for more on ECEF
        # coordinates. The affine transform is stored in a decomposed form including a
        # scale, rotation, and translation component (commonly known as the TRS
        # properties). This allows for efficient storage of the affine transform. To
        # convert a point from local coordinates to ECEF, perform a scale followed by a
        # rotation and finally a translation. To convert a point from ECEF to local
        # coordinates, perform the inverse transform. This representation does not
        # support shearing. NOTE: Clients are explicitly discouraged from relying on any
        # assumptions about the local frame axes besides left/up/forward.
        # Corresponds to the JSON property `trsAffineTransform`
        # @return [Google::Apis::CivicinfoV2::GeostoreTrsAffineTransform]
        attr_accessor :trs_affine_transform
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @trs_affine_transform = args[:trs_affine_transform] if args.key?(:trs_affine_transform)
        end
      end
      
      # Claims represent unstructured data meant for consumption by a downstream LLM.
      # Despite having a language code, these are not intended for direct human user
      # consumption (except maybe by the editors who provided them) and clients
      # generally shouldn't be creating multiple (redundant) versions of the same
      # claim in different languages.
      class GeostoreClaimProto
        include Google::Apis::Core::Hashable
      
        # The actual text of the claim. Limited to 10KiB.
        # Corresponds to the JSON property `claimText`
        # @return [String]
        attr_accessor :claim_text
      
        # The collection of claims to which this particular claim belongs. Each claim
        # type can generally be assumed to come from one particular team/source; claims
        # should generally be non-overlapping in content within a claim type but could
        # easily overlap between ClaimTypes.
        # Corresponds to the JSON property `claimType`
        # @return [String]
        attr_accessor :claim_type
      
        # The language of the claim text, in standard Google III format. Must accord
        # with go/mapfacts-languages. This is not necessary, but is an option for
        # clients who believe this may improve the understanding of the text.
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # A unique string to identify this particular claim across time. How this is
        # used is up to clients; common approaches might be montonically increasing
        # timestamps or fingerprints of other contents. Probably one should never use
        # the same 'revision' value to mean two different combinations of claim_type,
        # topic and claim_text (but it's up to the ClaimType author).
        # Corresponds to the JSON property `revision`
        # @return [String]
        attr_accessor :revision
      
        # Whatever the 'topic' of the claim is within the claim type. This is pretty
        # free-form; examples might be "hours", "Customer Service", or "tiramisu". It
        # must be unique within a given claim type. Topic must be valid UTF8, must not
        # have leading/trailing whitespace, must not contain control or non-printable
        # characters and must be <= 512 bytes. Case factors into equality.
        # Corresponds to the JSON property `topic`
        # @return [String]
        attr_accessor :topic
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @claim_text = args[:claim_text] if args.key?(:claim_text)
          @claim_type = args[:claim_type] if args.key?(:claim_type)
          @language = args[:language] if args.key?(:language)
          @metadata = args[:metadata] if args.key?(:metadata)
          @revision = args[:revision] if args.key?(:revision)
          @topic = args[:topic] if args.key?(:topic)
        end
      end
      
      # Generic item proto. This is intended to have only certain aspects filled (e.g.
      # photo only, name + price). Valid combinations of properties are enforced by
      # linters.
      class GeostoreComposableItemProto
        include Google::Apis::Core::Hashable
      
        # Message containing calls to action specified by the business owner.
        # Corresponds to the JSON property `callToAction`
        # @return [Google::Apis::CivicinfoV2::GeostoreCallToActionProto]
        attr_accessor :call_to_action
      
        # 
        # Corresponds to the JSON property `jobMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreJobMetadata]
        attr_accessor :job_metadata
      
        # Any photos describing this item.
        # Corresponds to the JSON property `media`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreMediaItemProto>]
        attr_accessor :media
      
        # The repeated name_info field is for price list sections listed in multiple
        # languages. At least one name_info containing id must be specified. There
        # should be at most one name_info for any given language. When representing a
        # job item, there should be exactly one name_info specified.
        # Corresponds to the JSON property `nameInfo`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto>]
        attr_accessor :name_info
      
        # Represents if an item is offered at a business. For TYPE_JOB, this represents
        # if this job is offered by the corresponding business
        # Corresponds to the JSON property `offered`
        # @return [String]
        attr_accessor :offered
      
        # This message represents a price range of an attribute. The meaning of the
        # price bounds is domain specific. But mainly they are soft bounds for a normal
        # usage. E.g. "restaurant prices" are subject to a higher level of "soft" bounds
        # than "museum admission price" NOTE: In the future, it could be useful to have
        # a 'factor' field. For example, if you get billed per 2 hours or per 30 minutes.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::CivicinfoV2::GeostorePriceRangeProto]
        attr_accessor :price
      
        # Represents which price format is being used by this item, which determines the
        # usage/meaning of the “price” field above. Optional – the default value is
        # legal and safe (represents no price if the “price” field is unset).
        # Corresponds to the JSON property `priceFormat`
        # @return [String]
        attr_accessor :price_format
      
        # Numerical score which can be provided by data sources to indicate preferred
        # item ordering. This is purely a hint – we are not required to followed it if
        # we have a different order we think is better. Higher scores represent items
        # that should be shown more prominently/earlier. Optional.
        # Corresponds to the JSON property `rankingHint`
        # @return [Float]
        attr_accessor :ranking_hint
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @call_to_action = args[:call_to_action] if args.key?(:call_to_action)
          @job_metadata = args[:job_metadata] if args.key?(:job_metadata)
          @media = args[:media] if args.key?(:media)
          @name_info = args[:name_info] if args.key?(:name_info)
          @offered = args[:offered] if args.key?(:offered)
          @price = args[:price] if args.key?(:price)
          @price_format = args[:price_format] if args.key?(:price_format)
          @ranking_hint = args[:ranking_hint] if args.key?(:ranking_hint)
        end
      end
      
      # Each EV Charger has one or more connectors, which have various ~static
      # characteristics.
      class GeostoreConnectorProto
        include Google::Apis::Core::Hashable
      
        # The max current of the connector in amperes. This should be in the range (0,
        # 500] amps.
        # Corresponds to the JSON property `maxCurrentAmps`
        # @return [Float]
        attr_accessor :max_current_amps
      
        # The max power of the connector in kilowatts. This should be in the range (0,
        # 500] kW.
        # Corresponds to the JSON property `maxPowerKw`
        # @return [Float]
        attr_accessor :max_power_kw
      
        # The max voltage of the connector in volts. This should be in the range (0,
        # 1000] volts.
        # Corresponds to the JSON property `maxVoltageVolts`
        # @return [Float]
        attr_accessor :max_voltage_volts
      
        # required
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_current_amps = args[:max_current_amps] if args.key?(:max_current_amps)
          @max_power_kw = args[:max_power_kw] if args.key?(:max_power_kw)
          @max_voltage_volts = args[:max_voltage_volts] if args.key?(:max_voltage_volts)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # 
      class GeostoreControlPoint
        include Google::Apis::Core::Hashable
      
        # We use this parameterization to make curves change predictable when endpoints
        # move. Each point P is defined in terms of the straight edge [S, E] between the
        # start point of the curve S and its end point E. *P / / / S *------------* E
        # Counter-clockwise angle between vector SE and vector SP.
        # Corresponds to the JSON property `angleDegrees`
        # @return [Float]
        attr_accessor :angle_degrees
      
        # Distance(S, P) in units of Distance(S, E).
        # Corresponds to the JSON property `distanceMultiplier`
        # @return [Float]
        attr_accessor :distance_multiplier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @angle_degrees = args[:angle_degrees] if args.key?(:angle_degrees)
          @distance_multiplier = args[:distance_multiplier] if args.key?(:distance_multiplier)
        end
      end
      
      # A count value tagged with a comparison operator. This can be used for axle
      # count, trailer count, etc.
      class GeostoreCountComparisonProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `comparisonOperator`
        # @return [String]
        attr_accessor :comparison_operator
      
        # 
        # Corresponds to the JSON property `count`
        # @return [Fixnum]
        attr_accessor :count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @comparison_operator = args[:comparison_operator] if args.key?(:comparison_operator)
          @count = args[:count] if args.key?(:count)
        end
      end
      
      # Possible patterns of a crossing stripe (any element that denotes a point on a
      # segment or lane at which the vehicle must stop or yield). These include
      # crosswalks, stop, and yield lines.
      class GeostoreCrossingStripePatternProto
        include Google::Apis::Core::Hashable
      
        # Describes a single physical marker line. NOTE: PhysicalLineProto could be
        # compared against one another by making them comparable via
        # GetComparablePhysicalLine() in google3/geostore/base/internal/lane_marker.cc.
        # Any fields that don't contribute to the definition of a physical line in the
        # real world should be bundled with the annotative fields near the bottom and
        # excluded in GetComparablePhysicalLine(). LINT.IfChange
        # Corresponds to the JSON property `borderLine`
        # @return [Google::Apis::CivicinfoV2::GeostorePhysicalLineProto]
        attr_accessor :border_line
      
        # 
        # Corresponds to the JSON property `borderPattern`
        # @return [String]
        attr_accessor :border_pattern
      
        # Colors found on this crossing.
        # Corresponds to the JSON property `color`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto>]
        attr_accessor :color
      
        # 
        # Corresponds to the JSON property `stripePattern`
        # @return [String]
        attr_accessor :stripe_pattern
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @border_line = args[:border_line] if args.key?(:border_line)
          @border_pattern = args[:border_pattern] if args.key?(:border_pattern)
          @color = args[:color] if args.key?(:color)
          @stripe_pattern = args[:stripe_pattern] if args.key?(:stripe_pattern)
        end
      end
      
      # 
      class GeostoreCurvatureProto
        include Google::Apis::Core::Hashable
      
        # Curvature values at points along the flowline. A linear interpolation between
        # two successive points will yield the curvature value at intermediate points.
        # Corresponds to the JSON property `pointCurvature`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePointCurvatureProto>]
        attr_accessor :point_curvature
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @point_curvature = args[:point_curvature] if args.key?(:point_curvature)
        end
      end
      
      # Protocol buffer describing a curve that connects two externally specified
      # endpoints.
      class GeostoreCurveConnectionProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `bezierParams`
        # @return [Google::Apis::CivicinfoV2::GeostoreBezierParams]
        attr_accessor :bezier_params
      
        # 
        # Corresponds to the JSON property `circleParams`
        # @return [Google::Apis::CivicinfoV2::GeostoreCircleParams]
        attr_accessor :circle_params
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bezier_params = args[:bezier_params] if args.key?(:bezier_params)
          @circle_params = args[:circle_params] if args.key?(:circle_params)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # A 'Data Agent' is the entity (generally an organization or group) that is
      # responsible for the creation or dissemination of a piece or pieces of data.
      # These currently fall into two non-exclusive categories: 1. Entities that
      # generate data (i.e. translate from real-life observations into digital data).
      # See http://kg/schema/dataworld/data_originator. 2. Entities that provide data
      # as data sets (e.g. in the form of feeds). See http://kg/schema/dataworld/
      # data_provider.
      class GeostoreDataAgentProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `mid`
        # @return [String]
        attr_accessor :mid
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mid = args[:mid] if args.key?(:mid)
        end
      end
      
      # Every data source used to construct a data repository has an associated
      # feature that provides more information about it. The standard feature
      # properties have the following interpretations: bound - The bounds must
      # includes all features that refer to this data source, so that bucketing
      # MapReduce passes work correctly. name - The provider name associated with this
      # data source. It is expected to remain constant from release to release, and
      # between datasets. address - should be empty. point, polyline, polygon - should
      # be empty. source_info - should not be set. child - should be empty.
      class GeostoreDataSourceProto
        include Google::Apis::Core::Hashable
      
        # This is the URL of a website representing this DataSource as a whole. If this
        # DataSource feature is specific to a particular dataset or product, the page
        # may contain information relevant to that dataset or product or may be the main
        # page of the organization.
        # Corresponds to the JSON property `attributionUrl`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreUrlProto>]
        attr_accessor :attribution_url
      
        # A UTF8 string that will be inserted in copyright messages to refer to this
        # copyright owner, e.g. "Tele Atlas".
        # Corresponds to the JSON property `copyrightOwner`
        # @return [String]
        attr_accessor :copyright_owner
      
        # The copyright year of this data (which may be different than the year of the
        # release date), e.g. 2005.
        # Corresponds to the JSON property `copyrightYear`
        # @return [Fixnum]
        attr_accessor :copyright_year
      
        # A free-form description of this data source. Ideally the description should
        # include: - Where the data was obtained (URL, company name, individual, etc). -
        # Where to find detailed documentation. - A brief summary of the licensing terms.
        # - As much internal and external contact information as possible (e.g. who to
        # ask about licensing questions, interpreting the data, updating the data,
        # fixing bugs in the importer, etc).
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # The build information of the importer binary used to generate this data source.
        # Corresponds to the JSON property `importerBuildInfo`
        # @return [String]
        attr_accessor :importer_build_info
      
        # The build target of the importer binary used to generate this data source.
        # Corresponds to the JSON property `importerBuildTarget`
        # @return [String]
        attr_accessor :importer_build_target
      
        # The Perforce client information of the importer binary used to generate this
        # data source.
        # Corresponds to the JSON property `importerClientInfo`
        # @return [String]
        attr_accessor :importer_client_info
      
        # If the importer was built as an MPM, the version number can be stored in this
        # field. As with build_info, this can be useful when tracking down issues that
        # may be due to the use of a particular binary.
        # Corresponds to the JSON property `importerMpmVersion`
        # @return [String]
        attr_accessor :importer_mpm_version
      
        # The timestamp of the importer binary used to generate this data source.
        # Corresponds to the JSON property `importerTimestamp`
        # @return [String]
        attr_accessor :importer_timestamp
      
        # The provider type of this data source.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        # For every key that is used in raw_data from this source, there must be a
        # corresponding entry in raw_metadata that describes this key.
        # Corresponds to the JSON property `rawMetadata`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRawMetadataProto>]
        attr_accessor :raw_metadata
      
        # A release string that doesn't have to be a date. This is provided so that we
        # can preserve provider release strings that aren't based on dates. If you don't
        # set it, the release_date will get formatted into this field for debugging
        # purposes.
        # Corresponds to the JSON property `release`
        # @return [String]
        attr_accessor :release
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `releaseDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :release_date
      
        # A data provider defined string describing the source dataset from which the
        # features of this data source were generated. For example, the MultiNet "fra"
        # dataset produces features for both France and Monaco.
        # Corresponds to the JSON property `sourceDataset`
        # @return [String]
        attr_accessor :source_dataset
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attribution_url = args[:attribution_url] if args.key?(:attribution_url)
          @copyright_owner = args[:copyright_owner] if args.key?(:copyright_owner)
          @copyright_year = args[:copyright_year] if args.key?(:copyright_year)
          @description = args[:description] if args.key?(:description)
          @importer_build_info = args[:importer_build_info] if args.key?(:importer_build_info)
          @importer_build_target = args[:importer_build_target] if args.key?(:importer_build_target)
          @importer_client_info = args[:importer_client_info] if args.key?(:importer_client_info)
          @importer_mpm_version = args[:importer_mpm_version] if args.key?(:importer_mpm_version)
          @importer_timestamp = args[:importer_timestamp] if args.key?(:importer_timestamp)
          @provider = args[:provider] if args.key?(:provider)
          @raw_metadata = args[:raw_metadata] if args.key?(:raw_metadata)
          @release = args[:release] if args.key?(:release)
          @release_date = args[:release_date] if args.key?(:release_date)
          @source_dataset = args[:source_dataset] if args.key?(:source_dataset)
        end
      end
      
      # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
      # time type. Direct usage is error-prone due to the conflation of physical time
      # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
      # with an additional google.type.TimeOfDay for precision finer-grained than a
      # day. (For google.type.DateTime, go/prototime#types cites go/httat#
      # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
      # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
      # conversion functions between DateTimeProto and Abseil's civil time types.
      class GeostoreDateTimeProto
        include Google::Apis::Core::Hashable
      
        # This attribute describes the precision of the date and time. It would be
        # unusual for a data provider to provide a precision along with their date. It
        # is more likely that the precision of a date will be inferred from the date
        # format. For example "19th century" is likely to be correct to the century,
        # while "1800" is probably correct to the year. The precision should be
        # semantically interpreted as a cast, so a DateTimeProto object with a seconds
        # value corresponding to 2018-03-28 18:40:00 UTC and a precision of MONTH should
        # be interpreted as "March 2018". The enums above are only some of the possible
        # precision levels for dates and times. Clients may wish to add more precision
        # enums in the future. However, these enums must be ordered by decreasing
        # duration. Clients should be able to write date formatting code that looks like
        # this: if (datetime.precision() <= DateTimeProto::PRECISION_CENTURY) ` date =
        # FormatCenturyDate(proto.seconds()); ` else if (proto.precision() <= case
        # DateTimeProto::PRECISION_DECADE) ` date = FormatDecadeDate(proto.seconds()); `
        # else ` ... ` See geostore/base/public/datetime.h for date formatting utility
        # functions.
        # Corresponds to the JSON property `precision`
        # @return [String]
        attr_accessor :precision
      
        # Number of seconds since (or before) the UNIX epoch (January 1, 1970). This is
        # also the standard epoch for Java and Python time representations. If it is
        # important for this time be displayed correctly for different time zones,
        # convert the time to Coordinated Universal Time (UTC).
        # Corresponds to the JSON property `seconds`
        # @return [Float]
        attr_accessor :seconds
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @precision = args[:precision] if args.key?(:precision)
          @seconds = args[:seconds] if args.key?(:seconds)
        end
      end
      
      # A dimension value tagged with a comparison operator. This can be used for
      # height, width, or length.
      class GeostoreDimensionComparisonProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `comparisonOperator`
        # @return [String]
        attr_accessor :comparison_operator
      
        # A dimension with a numerical value and unit. This can be a height, width, or
        # length.
        # Corresponds to the JSON property `dimensionWithUnit`
        # @return [Google::Apis::CivicinfoV2::GeostoreDimensionProto]
        attr_accessor :dimension_with_unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @comparison_operator = args[:comparison_operator] if args.key?(:comparison_operator)
          @dimension_with_unit = args[:dimension_with_unit] if args.key?(:dimension_with_unit)
        end
      end
      
      # A dimension with a numerical value and unit. This can be a height, width, or
      # length.
      class GeostoreDimensionProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `dimension`
        # @return [Float]
        attr_accessor :dimension
      
        # 
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dimension = args[:dimension] if args.key?(:dimension)
          @unit = args[:unit] if args.key?(:unit)
        end
      end
      
      # This holds data specific to rendering a POI on a map. It's derived from data
      # already in MapFacts, e.g. containing features and the feature's point field.
      # If empty, this proto should be ignored for rendering. See go/maps-render-
      # alignment for motivation and more details.
      class GeostoreDisplayDataProto
        include Google::Apis::Core::Hashable
      
        # The location where this feature should be rendered.
        # Corresponds to the JSON property `displayLocation`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :display_location
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @display_location = args[:display_location] if args.key?(:display_location)
        end
      end
      
      # This protocol buffer is used to store information about disputed areas. E.g.,
      # the political power that administers a disputed area or the countries that
      # claim it. It should only be used for features of TYPE_DISPUTED_AREA.
      class GeostoreDisputedAreaProto
        include Google::Apis::Core::Hashable
      
        # If present this feature is administered by the power present in the field. In
        # most cases this will be a two letter ISO-3166 region code, but may be a
        # descriptive string if no region code is available.
        # Corresponds to the JSON property `administeredBy`
        # @return [String]
        attr_accessor :administered_by
      
        # Feature IDs (usually a country feature ID) of all parties who claim this
        # feature. No claimants means the claim by the country that contains it (based
        # on country polygon) is not disputed.
        # Corresponds to the JSON property `claimant`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :claimant
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @administered_by = args[:administered_by] if args.key?(:administered_by)
          @claimant = args[:claimant] if args.key?(:claimant)
        end
      end
      
      # This protocol buffer holds the doodle-specific attributes for features of type
      # TYPE_DOODLE.
      class GeostoreDoodleProto
        include Google::Apis::Core::Hashable
      
        # The type of this feature -- see comments above.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # A single cost which will apply based on the duration of utilization. The cost
      # may apply once, or repeatedly on some interval, to account for the total
      # utilization. If the duration expressed by range_start_seconds and
      # range_end_seconds do not cover the entire duration of the utilization (i.e.
      # from 0 to some time greater than the total utilization time), this must be
      # combined with other DurationBasedRateProtos such that the entire duration of
      # the utilization is accounted for. See go/rate-schema for more details.
      class GeostoreDurationBasedRateProto
        include Google::Apis::Core::Hashable
      
        # If true, represents that the rate is free; i.e. the price is 0 in any currency.
        # If this is true, price must be empty.
        # Corresponds to the JSON property `isFree`
        # @return [Boolean]
        attr_accessor :is_free
        alias_method :is_free?, :is_free
      
        # The billable unit of the rate; i.e. after having utilized the service for
        # exactly periodicity_seconds, the total cost should increase by ‘price’. For
        # example, if the rate expresses a price per hour, then periodicity_seconds
        # should be set to 3600. If this is unset, then the rate does not vary based on
        # duration, and price represents a flat cost. May only be set if price is
        # nonempty.
        # Corresponds to the JSON property `periodicitySeconds`
        # @return [Fixnum]
        attr_accessor :periodicity_seconds
      
        # The total price, in each applicable currency, of utilizing the service for
        # periodicity_seconds, or for the entire duration expressed by
        # range_start_seconds and range_end_seconds if periodicity_seconds is 0. Each
        # entry should have an ID of /measurement_unit/money_value and consist of two
        # properties: one with an ID of /measurement_unit/money_value/amount and a float
        # value with the amount, and another with the ID /measurement_unit/money_value/
        # currency and an ID value with the MID of the proper currency. May only be set
        # if is_free is false.
        # Corresponds to the JSON property `price`
        # @return [Array<Google::Apis::CivicinfoV2::FreebaseTopic>]
        attr_accessor :price
      
        # Upper bound for durations to match, exclusive. Unset implies indefinite.
        # Corresponds to the JSON property `rangeEndSeconds`
        # @return [Fixnum]
        attr_accessor :range_end_seconds
      
        # Lower bound for durations to match, inclusive. Required; a value of 0
        # expresses that the price applies from the start of the utilization period.
        # Corresponds to the JSON property `rangeStartSeconds`
        # @return [Fixnum]
        attr_accessor :range_start_seconds
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_free = args[:is_free] if args.key?(:is_free)
          @periodicity_seconds = args[:periodicity_seconds] if args.key?(:periodicity_seconds)
          @price = args[:price] if args.key?(:price)
          @range_end_seconds = args[:range_end_seconds] if args.key?(:range_end_seconds)
          @range_start_seconds = args[:range_start_seconds] if args.key?(:range_start_seconds)
        end
      end
      
      # An EMobility Location ID is a unique identifier for a physical location
      # containing one or more EV chargers. See go/e-mobility-ids.
      class GeostoreEMobilityLocationIdProto
        include Google::Apis::Core::Hashable
      
        # The ISO 3166-1 alpha-2 country code of the organization that assigned this E-
        # Mobility location ID.
        # Corresponds to the JSON property `countryCode`
        # @return [String]
        attr_accessor :country_code
      
        # The unique identifier for the location within the organization's platform. Per
        # go/e-mobility-ids this should be an alphanumeric string with at most 30
        # characters. For compatibility with existing feeds that do not conform to this,
        # periods, underscores, and dashes are additionally allowed, along with an
        # extended maximum length of 96 characters.
        # Corresponds to the JSON property `locationId`
        # @return [String]
        attr_accessor :location_id
      
        # The 3-character ID of the organization that assigned this location ID. Party
        # ID is generally allocated by IDACS or the country registrar. For example, in
        # the UK, Applegreen Electric is 'APG' (per https://www.evroam.org.uk/id-
        # register).
        # Corresponds to the JSON property `partyId`
        # @return [String]
        attr_accessor :party_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_code = args[:country_code] if args.key?(:country_code)
          @location_id = args[:location_id] if args.key?(:location_id)
          @party_id = args[:party_id] if args.key?(:party_id)
        end
      end
      
      # Represents raster digital elevation model data.
      class GeostoreElevationModelProto
        include Google::Apis::Core::Hashable
      
        # Defines the relative order in which terrain data should be rendered. Features
        # with higher blend_order should be blended on top of features with lower
        # blend_order. NOTE: this is backwards from the way BlendRank works in
        # Magrathean.
        # Corresponds to the JSON property `blendOrder`
        # @return [Fixnum]
        attr_accessor :blend_order
      
        # The zoom level at which this data is defined. Level 0 is world level data, and
        # each increase in zoom level corresponds to a factor of 2 increase in scale.
        # Corresponds to the JSON property `dataLevel`
        # @return [Fixnum]
        attr_accessor :data_level
      
        # The maximum (finest) level at which this terrain data has sufficient
        # resolution to be displayed.
        # Corresponds to the JSON property `dataMaxlevel`
        # @return [Fixnum]
        attr_accessor :data_maxlevel
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `elevationData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :elevation_data
      
        # If true, all of the data contained in this feature is available at the next
        # highest (more detailed) level. If this is true, partial_child_data_available
        # should also be true.
        # Corresponds to the JSON property `fullChildDataAvailable`
        # @return [Boolean]
        attr_accessor :full_child_data_available
        alias_method :full_child_data_available?, :full_child_data_available
      
        # If true, at least part of the data contained in this feature is available at
        # the next highest (more detailed) level.
        # Corresponds to the JSON property `partialChildDataAvailable`
        # @return [Boolean]
        attr_accessor :partial_child_data_available
        alias_method :partial_child_data_available?, :partial_child_data_available
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @blend_order = args[:blend_order] if args.key?(:blend_order)
          @data_level = args[:data_level] if args.key?(:data_level)
          @data_maxlevel = args[:data_maxlevel] if args.key?(:data_maxlevel)
          @elevation_data = args[:elevation_data] if args.key?(:elevation_data)
          @full_child_data_available = args[:full_child_data_available] if args.key?(:full_child_data_available)
          @partial_child_data_available = args[:partial_child_data_available] if args.key?(:partial_child_data_available)
        end
      end
      
      # This protocol buffer holds elevation and related data.
      class GeostoreElevationProto
        include Google::Apis::Core::Hashable
      
        # The average elevation of the feature in meters above the local mean sea level.
        # Corresponds to the JSON property `averageElevationMeters`
        # @return [Float]
        attr_accessor :average_elevation_meters
      
        # This protocol buffer holds related data for features of type TYPE_PEAK and
        # TYPE_VOLCANO.
        # Corresponds to the JSON property `peak`
        # @return [Google::Apis::CivicinfoV2::GeostorePeakProto]
        attr_accessor :peak
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @average_elevation_meters = args[:average_elevation_meters] if args.key?(:average_elevation_meters)
          @peak = args[:peak] if args.key?(:peak)
        end
      end
      
      # This protocol buffer holds entrance-specific attributes for features of type
      # TYPE_ENTRANCE.
      class GeostoreEntranceProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `allowance`
        # @return [String]
        attr_accessor :allowance
      
        # DEPRECATED. Please use enter_or_exit instead.
        # Corresponds to the JSON property `canEnter`
        # @return [Boolean]
        attr_accessor :can_enter
        alias_method :can_enter?, :can_enter
      
        # Whether the target can be entered through this entrance. Whether the target
        # can be exited through this entrance.
        # Corresponds to the JSON property `canExit`
        # @return [Boolean]
        attr_accessor :can_exit
        alias_method :can_exit?, :can_exit
      
        # A list of rules governing entry through this entrance. If the list is empty,
        # no specific rules apply to this entrance, implying general allowance.
        # Corresponds to the JSON property `entryRule`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreEntryRuleProto>]
        attr_accessor :entry_rule
      
        # Language-tagged text that qualifies the entrance, such as usages or
        # restrictions.
        # Corresponds to the JSON property `qualifierText`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto>]
        attr_accessor :qualifier_text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allowance = args[:allowance] if args.key?(:allowance)
          @can_enter = args[:can_enter] if args.key?(:can_enter)
          @can_exit = args[:can_exit] if args.key?(:can_exit)
          @entry_rule = args[:entry_rule] if args.key?(:entry_rule)
          @qualifier_text = args[:qualifier_text] if args.key?(:qualifier_text)
        end
      end
      
      # Models a relationship between a feature and its entrance or exit.
      class GeostoreEntranceReferenceProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `featureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :feature_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_id = args[:feature_id] if args.key?(:feature_id)
        end
      end
      
      # Defines a set of conditions based on travel patterns for entry.
      class GeostoreEntryRuleProto
        include Google::Apis::Core::Hashable
      
        # Describes the travel patterns which must be met for a travel-related attribute
        # to apply. TravelPatternProto makes a positive assertion about the travel-
        # related attribute: If the TravelPatternProto is met, then the attribute
        # applies. TravelPatternProto itself matches patterns against positive or
        # negative criteria. For example, a TravelPatternProto may describe a pattern
        # composed of "not within X time schedule" and "driving X vehicle type". Each
        # criterion specifies a way of matching against a given instance of travel. For
        # instance: - A time schedule matches if a specific point in travel time falls
        # within the time schedule. - An occupancy matches if the vehicle's occupancy
        # falls within the range specified. A TravelPatternProto contains one or more
        # criteria. To model multiple criteria, a TravelPatternProto must specify the
        # boolean operation to combine the multiple criteria terms with (e.g. "A and B"
        # or "A or B"). The TravelPatternProto as whole may be negated ("not (A or B))",
        # regardless of whether it's a singular criterion or multiple criteria (via
        # terms). This allows us to express complex criteria without denormalizing the
        # negation. For instance: "(A && !(B || C || D))" vs "(A && !B) || (A && !C) || (
        # A && !D)". Use the geostore::TravelPattern library to validate and
        # canonicalize TravelPatternProtos. LINT.IfChange
        # Corresponds to the JSON property `travelPattern`
        # @return [Google::Apis::CivicinfoV2::GeostoreTravelPatternProto]
        attr_accessor :travel_pattern
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @travel_pattern = args[:travel_pattern] if args.key?(:travel_pattern)
        end
      end
      
      # This protocol buffer holds establishment-specific attributes for features of
      # type TYPE_ESTABLISHMENT.
      class GeostoreEstablishmentProto
        include Google::Apis::Core::Hashable
      
        # The reference to a BizBuilder listing. For details on BizBuilder see http://
        # g3doc/commerce/bizbuilder/backend/g3doc/index.md
        # Corresponds to the JSON property `bizbuilderReference`
        # @return [Google::Apis::CivicinfoV2::GeostoreBizBuilderReferenceProto]
        attr_accessor :bizbuilder_reference
      
        # Regular opening hours for the establishment (weekly schedule).
        # Corresponds to the JSON property `hours`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :hours
      
        # Message to represent opening hours including regular weekly hours and a set of
        # exceptions.
        # Corresponds to the JSON property `openingHours`
        # @return [Google::Apis::CivicinfoV2::GeostoreOpeningHoursProto]
        attr_accessor :opening_hours
      
        # Pricing for products and services offered. Example: menus for restaurants.
        # Corresponds to the JSON property `priceInfo`
        # @return [Google::Apis::CivicinfoV2::GeostorePriceInfoProto]
        attr_accessor :price_info
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `routingDestination`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :routing_destination
      
        # This proto represents the geographic area served by an establishment. WARNING:
        # This proto is not meant to be used directly. Please use the provided libraries.
        # http://google3/geostore/base/public/service_area.h http://google3/java/com/
        # google/geostore/base/ServiceArea.java
        # Corresponds to the JSON property `serviceArea`
        # @return [Google::Apis::CivicinfoV2::GeostoreServiceAreaProto]
        attr_accessor :service_area
      
        # Telephone number and related information.
        # Corresponds to the JSON property `telephone`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTelephoneProto>]
        attr_accessor :telephone
      
        # ** DEPRECATED ** This is deprecated in favor of the top-level (in FeatureProto)
        # set of GConcepts. The type of establishment -- see comments above.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bizbuilder_reference = args[:bizbuilder_reference] if args.key?(:bizbuilder_reference)
          @hours = args[:hours] if args.key?(:hours)
          @opening_hours = args[:opening_hours] if args.key?(:opening_hours)
          @price_info = args[:price_info] if args.key?(:price_info)
          @routing_destination = args[:routing_destination] if args.key?(:routing_destination)
          @service_area = args[:service_area] if args.key?(:service_area)
          @telephone = args[:telephone] if args.key?(:telephone)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Holds information about a specific Electric Vehicle (EV) Supply Equipment,
      # also known as an EVSE. This is analogous to an individual parking slot, only
      # usable for a single EV at a given time. go/evcs-data.
      class GeostoreEvChargerProto
        include Google::Apis::Core::Hashable
      
        # The connectors present on this EV Charger.
        # Corresponds to the JSON property `connectors`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreConnectorProto>]
        attr_accessor :connectors
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `evStation`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :ev_station
      
        # EVSE ID is a unique global identifier for a particular EV Charger. This is a
        # human-readable identifier that is compliant with the eMI3 standard for EVSE
        # identification, e.g. "FR*123*Eabcdef". This identifier is not operator-
        # specific, and is printed on the EV Charger / EVSE itself.
        # Corresponds to the JSON property `evseId`
        # @return [String]
        attr_accessor :evse_id
      
        # The set of Operator UIDs known to apply to this EV Charger.
        # Corresponds to the JSON property `uid`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreOperatorUidProto>]
        attr_accessor :uid
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @connectors = args[:connectors] if args.key?(:connectors)
          @ev_station = args[:ev_station] if args.key?(:ev_station)
          @evse_id = args[:evse_id] if args.key?(:evse_id)
          @uid = args[:uid] if args.key?(:uid)
        end
      end
      
      # Holds information about an Electric Vehicle Charging Station. go/evcs-data.
      class GeostoreEvStationProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `associatedHost`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :associated_host
      
        # The feature IDs of the EV chargers associated with this station.
        # Corresponds to the JSON property `evChargers`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :ev_chargers
      
        # 
        # Corresponds to the JSON property `externalId`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreExternalStationIdProto>]
        attr_accessor :external_id
      
        # An identifier from a GELFS (Google EV Location Feed Specification) feed.
        # Corresponds to the JSON property `gelfsId`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreGelfsLocationIdProto>]
        attr_accessor :gelfs_id
      
        # An identifier from a OCPI (Open Charge Point Interface) feed, which uses the
        # standard E-mobility ID format.
        # Corresponds to the JSON property `ocpiId`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreEMobilityLocationIdProto>]
        attr_accessor :ocpi_id
      
        # 
        # Corresponds to the JSON property `oemRestriction`
        # @return [String]
        attr_accessor :oem_restriction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @associated_host = args[:associated_host] if args.key?(:associated_host)
          @ev_chargers = args[:ev_chargers] if args.key?(:ev_chargers)
          @external_id = args[:external_id] if args.key?(:external_id)
          @gelfs_id = args[:gelfs_id] if args.key?(:gelfs_id)
          @ocpi_id = args[:ocpi_id] if args.key?(:ocpi_id)
          @oem_restriction = args[:oem_restriction] if args.key?(:oem_restriction)
        end
      end
      
      # An ExceptionalHoursProto holds information about exceptional (non-regular)
      # hours for a business, such as holiday hours.
      class GeostoreExceptionalHoursProto
        include Google::Apis::Core::Hashable
      
        # A BusinessHoursProto stores a weekly schedule of opening hours for a business (
        # represented as a BusinessHours message) together with other closely related
        # information that is Geo-specific.
        # Corresponds to the JSON property `hours`
        # @return [Google::Apis::CivicinfoV2::GeostoreBusinessHoursProto]
        attr_accessor :hours
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # The dates for which this exception applies, expressed as a half open interval.
        # For example, an exception that applies for the entire month of December 2015
        # should have a range December 1, 2015 to January 1, 2016. Any regular hours
        # that start on days in this range are ignored and replaced by the exceptional
        # hours for that day. The TimeIntervalProto for the range must be a fully
        # specified, non-empty, and non-inverted range of dates. Concretely, the
        # requirements are: * the range must be a TYPE_RANGE interval * the interval may
        # not be inverted * the endpoints of the interval must specify a year, month,
        # and day * the day_type of each endpoint must be type DAY_OF_MONTH * the
        # endpoints may not specify hour, minute, second, week, or week_type * the begin
        # endpoint must predate the end endpoint
        # Corresponds to the JSON property `range`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeIntervalProto]
        attr_accessor :range
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hours = args[:hours] if args.key?(:hours)
          @metadata = args[:metadata] if args.key?(:metadata)
          @range = args[:range] if args.key?(:range)
        end
      end
      
      # A message representing a confirmation that a feature exists in the real world
      # as of a given time.
      class GeostoreExistenceConfirmationProto
        include Google::Apis::Core::Hashable
      
        # A 'Data Agent' is the entity (generally an organization or group) that is
        # responsible for the creation or dissemination of a piece or pieces of data.
        # These currently fall into two non-exclusive categories: 1. Entities that
        # generate data (i.e. translate from real-life observations into digital data).
        # See http://kg/schema/dataworld/data_originator. 2. Entities that provide data
        # as data sets (e.g. in the form of feeds). See http://kg/schema/dataworld/
        # data_provider.
        # Corresponds to the JSON property `originator`
        # @return [Google::Apis::CivicinfoV2::GeostoreDataAgentProto]
        attr_accessor :originator
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `utcConfirmationReceiptTime`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :utc_confirmation_receipt_time
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `utcConfirmationTime`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :utc_confirmation_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @originator = args[:originator] if args.key?(:originator)
          @utc_confirmation_receipt_time = args[:utc_confirmation_receipt_time] if args.key?(:utc_confirmation_receipt_time)
          @utc_confirmation_time = args[:utc_confirmation_time] if args.key?(:utc_confirmation_time)
        end
      end
      
      # 
      class GeostoreExistenceProto
        include Google::Apis::Core::Hashable
      
        # Structured reason for the permanent closure (if any).
        # Corresponds to the JSON property `closeReason`
        # @return [String]
        attr_accessor :close_reason
      
        # Indicates whether the place is closed (permanently or temporarily), i.e., not
        # operational in the present, but was in the past. WARNING: New code should
        # prefer go/geo-schema-reference:operational-status.
        # Corresponds to the JSON property `closed`
        # @return [Boolean]
        attr_accessor :closed
        alias_method :closed?, :closed
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `endAsOfDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :end_as_of_date
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `endDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :end_date
      
        # Whether downstream infrastructure should suppress this feature being
        # reinstated. Reinstatement includes: - clearing `removed=true`. - merging this
        # feature into another (active) feature. - creating a new feature that
        # duplicates this feature. IMPORTANT: Duplicate suppression is expensive, so
        # this field should only be set to true when necessary.
        # Corresponds to the JSON property `preventRevival`
        # @return [Boolean]
        attr_accessor :prevent_revival
        alias_method :prevent_revival?, :prevent_revival
      
        # Indicates whether the feature is marked as removed in the Geo repository.
        # Removed features are still present in the Geo repository but are considered to
        # be in an inactive state (not valid for lint purposes, not retrievable except
        # explicitly by feature ID, etc.). NOTE: If you have access to a complete
        # FeatureProto, do NOT read this bit directly to find out whether a feature is
        # removed. Instead, rely on the IsFeatureRemoved() API, available in C++ (
        # geostore/base/public/feature.h) and Java (geostore/base/Feature.java).
        # Corresponds to the JSON property `removed`
        # @return [Boolean]
        attr_accessor :removed
        alias_method :removed?, :removed
      
        # Structured reason why the feature is marked as removed. Relevant only when
        # removed == true.
        # Corresponds to the JSON property `removedReason`
        # @return [String]
        attr_accessor :removed_reason
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `startDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :start_date
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @close_reason = args[:close_reason] if args.key?(:close_reason)
          @closed = args[:closed] if args.key?(:closed)
          @end_as_of_date = args[:end_as_of_date] if args.key?(:end_as_of_date)
          @end_date = args[:end_date] if args.key?(:end_date)
          @prevent_revival = args[:prevent_revival] if args.key?(:prevent_revival)
          @removed = args[:removed] if args.key?(:removed)
          @removed_reason = args[:removed_reason] if args.key?(:removed_reason)
          @start_date = args[:start_date] if args.key?(:start_date)
        end
      end
      
      # Information Regarding the External (3P) Representation of the Electric Vehicle
      # Charging Station.
      class GeostoreExternalStationIdProto
        include Google::Apis::Core::Hashable
      
        # required
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # required
        # Corresponds to the JSON property `source`
        # @return [String]
        attr_accessor :source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @source = args[:source] if args.key?(:source)
        end
      end
      
      # Provenance information for sub-fields of this feature - go/subfield-provenance.
      class GeostoreFeatureFieldMetadataProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `fieldProvenance`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFieldProvenance>]
        attr_accessor :field_provenance
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @field_provenance = args[:field_provenance] if args.key?(:field_provenance)
        end
      end
      
      # Metadata related to the history of a given feature in the Geo repository.
      class GeostoreFeatureHistoryMetadataProto
        include Google::Apis::Core::Hashable
      
        # The timestamp (in microseconds since the UNIX epoch) when this feature first
        # went live in the Geo repository. Note that this has no relation to the birth
        # data of that geographical entity in the real world.
        # Corresponds to the JSON property `featureBirthTimestampUs`
        # @return [Fixnum]
        attr_accessor :feature_birth_timestamp_us
      
        # The timestamp (in microseconds since the UNIX epoch) of the last modification
        # to the feature. Note this includes attachment modifications. The feature's
        # initial creation is also considered as a modification. This is useful for
        # those that consume features via both listening to notifications and reading
        # from repository snapshots. This timestamp can be used to decide whether a
        # feature in the snapshot was already seen in a more recent state through the
        # notifications.
        # Corresponds to the JSON property `lastModificationTimestampUs`
        # @return [Fixnum]
        attr_accessor :last_modification_timestamp_us
      
        # The timestamp (in microseconds since the UNIX epoch) of the deletion time of
        # the feature. If the feature is currently removed, this field gets populated
        # with the timestamp the feature first became removed after being live (or being
        # removed from beginning). This field won't be set if the feature is live.
        # Corresponds to the JSON property `removalTimestampUs`
        # @return [Fixnum]
        attr_accessor :removal_timestamp_us
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_birth_timestamp_us = args[:feature_birth_timestamp_us] if args.key?(:feature_birth_timestamp_us)
          @last_modification_timestamp_us = args[:last_modification_timestamp_us] if args.key?(:last_modification_timestamp_us)
          @removal_timestamp_us = args[:removal_timestamp_us] if args.key?(:removal_timestamp_us)
        end
      end
      
      # Feature ID forwardings. There are many different types of ID forwardings, some
      # of which are attached to live features, others to removed features. This
      # information is available in multiple forms (with different completeness
      # guarantees): (1) in RPC responses to read requests to the live Geo repository;
      # (2) on disk, as part of the metadata section of features found in the (
      # inactive) features snapshots; (3) on disk, as part of a separate
      # feature_id_forwardings side table.
      class GeostoreFeatureIdForwardingsProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `duplicateOf`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :duplicate_of
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `forwardedId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :forwarded_id
      
        # If other features have been marked as DUPLICATE of this feature, this is the
        # set of all such feature IDs. All feature IDs in this set should be for removed
        # (aka inactive) features. Note that in the context of historical read requests
        # against MapFacts (when ReadRequest.version_selection.timestamp is set), this
        # field won't be set.
        # Corresponds to the JSON property `inactiveDuplicate`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :inactive_duplicate
      
        # DEPRECATED - Use feature.metadata.feature_replacement_info instead. This field
        # was never populated.
        # Corresponds to the JSON property `replacedBy`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdListProto]
        attr_accessor :replaced_by
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `transitivelyDuplicateOf`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :transitively_duplicate_of
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duplicate_of = args[:duplicate_of] if args.key?(:duplicate_of)
          @forwarded_id = args[:forwarded_id] if args.key?(:forwarded_id)
          @inactive_duplicate = args[:inactive_duplicate] if args.key?(:inactive_duplicate)
          @replaced_by = args[:replaced_by] if args.key?(:replaced_by)
          @transitively_duplicate_of = args[:transitively_duplicate_of] if args.key?(:transitively_duplicate_of)
        end
      end
      
      # 
      class GeostoreFeatureIdListProto
        include Google::Apis::Core::Hashable
      
        # The list of feature IDs. While the exact semantics of these IDs are usage-
        # dependent, the list should never be empty or contain duplicates.
        # Corresponds to the JSON property `id`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
        end
      end
      
      # A globally unique identifier associated with each feature. We use 128-bit
      # identifiers so that we have lots of bits available to distinguish between
      # features. The feature id currently consists of a 64-bit "cell id" that **
      # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
      # bit fingerprint of other identifying information. See more on each respective
      # field in its comments. Feature ids are first assigned when the data is created
      # in MapFacts. After initial creation of the feature, they are immutable. This
      # means that the only properties that you should rely on are that they are
      # unique, and that cell_ids often - but not always - preserve spatial locality.
      # The degree of locality varies as the feature undergoes geometry changes, and
      # should not in general be considered a firm guarantee of the location of any
      # particular feature. In fact, some locationless features have randomized cell
      # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
      # the id field of features will be globally unique. Using the fprint allows
      # consumers who don't need the spatial benefit of cell ids to uniquely identify
      # features in a 64-bit address space. This property is not guaranteed for other
      # sources of FeatureProtos.
      class GeostoreFeatureIdProto
        include Google::Apis::Core::Hashable
      
        # The S2CellId corresponding to the approximate location of this feature as of
        # when it was first created. This can be of variable accuracy, ranging from the
        # exact centroid of the feature at creation, a very large S2 Cell, or even being
        # completely randomized for locationless features. Cell ids have the nice
        # property that they follow a space-filling curve over the surface of the earth.
        # (See s2cellid.h for details.) WARNING: Clients should only use cell IDs to
        # perform spatial locality optimizations. There is no strict guarantee that the
        # cell ID of a feature is related to the current geometry of the feature in any
        # way.
        # Corresponds to the JSON property `cellId`
        # @return [Fixnum]
        attr_accessor :cell_id
      
        # A 64-bit fingerprint used to identify features. Most clients should rely on
        # MapFacts or OneRing to choose fingerprints. If creating new fprints, the
        # strategy should be chosen so that the chance of collision is remote or non-
        # existent, and the distribution should be reasonably uniform. For example, if
        # the source data assigns unique ids to features, then a fingerprint of the
        # provider name, version, and source id is sufficient.
        # Corresponds to the JSON property `fprint`
        # @return [Fixnum]
        attr_accessor :fprint
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cell_id = args[:cell_id] if args.key?(:cell_id)
          @fprint = args[:fprint] if args.key?(:fprint)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
        end
      end
      
      # Note: when adding/updating field numbers in FeatureListProto also make same
      # changes to UnparsedFeatureListproto below.
      class GeostoreFeatureListProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `feature`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureProto>]
        attr_accessor :feature
      
        # 
        # Corresponds to the JSON property `key`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :key
      
        # 
        # Corresponds to the JSON property `secondaryKey`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :secondary_key
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature = args[:feature] if args.key?(:feature)
          @key = args[:key] if args.key?(:key)
          @secondary_key = args[:secondary_key] if args.key?(:secondary_key)
        end
      end
      
      # General metadata related to a given feature in the Geo repository.
      class GeostoreFeatureMetadataProto
        include Google::Apis::Core::Hashable
      
        # This field indicates whether the feature is subject to bulk updates. Caution
        # must be exercised while editing such features since the changes made by the
        # edits will be overwritten by the bulk update (if the feature is bulk updated).
        # See go/mapfacts-abu for more information.
        # Corresponds to the JSON property `bulkUpdatable`
        # @return [String]
        attr_accessor :bulk_updatable
      
        # core_version_token is an opaque token representing the version of the core
        # fields of the feature. This field is not updated when attachments are changed.
        # Corresponds to the JSON property `coreVersionToken`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :core_version_token
      
        # Metadata to track feature derivations and replacements. This is used to track
        # feature provenance (particularly for road segments).
        # Corresponds to the JSON property `featureReplacementInfo`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureReplacementInfoProto]
        attr_accessor :feature_replacement_info
      
        # Provenance information for sub-fields of this feature - go/subfield-provenance.
        # Corresponds to the JSON property `fieldMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureFieldMetadataProto]
        attr_accessor :field_metadata
      
        # Feature ID forwardings. There are many different types of ID forwardings, some
        # of which are attached to live features, others to removed features. This
        # information is available in multiple forms (with different completeness
        # guarantees): (1) in RPC responses to read requests to the live Geo repository;
        # (2) on disk, as part of the metadata section of features found in the (
        # inactive) features snapshots; (3) on disk, as part of a separate
        # feature_id_forwardings side table.
        # Corresponds to the JSON property `forwardings`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdForwardingsProto]
        attr_accessor :forwardings
      
        # Metadata related to the history of a given feature in the Geo repository.
        # Corresponds to the JSON property `history`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureHistoryMetadataProto]
        attr_accessor :history
      
        # version_token is an opaque token representing the version of this feature. It
        # can be used as a concurrency token when sending edits.
        # Corresponds to the JSON property `versionToken`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :version_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bulk_updatable = args[:bulk_updatable] if args.key?(:bulk_updatable)
          @core_version_token = args[:core_version_token] if args.key?(:core_version_token)
          @feature_replacement_info = args[:feature_replacement_info] if args.key?(:feature_replacement_info)
          @field_metadata = args[:field_metadata] if args.key?(:field_metadata)
          @forwardings = args[:forwardings] if args.key?(:forwardings)
          @history = args[:history] if args.key?(:history)
          @version_token = args[:version_token] if args.key?(:version_token)
        end
      end
      
      # Message to represent a "feature property" as an abstract construct. Most
      # feature properties are mapped one to one with the EditProto field types.
      # However in some cases the EditProto field type granularity is too coarse to
      # support use-cases that rely on feature properties (such as per-value rights
      # tracking). When that is the case, the feature property is augmented with a
      # secondary field.
      class GeostoreFeaturePropertyIdProto
        include Google::Apis::Core::Hashable
      
        # Required when field_type == ATTACHMENT.
        # Corresponds to the JSON property `attachmentTypeId`
        # @return [Fixnum]
        attr_accessor :attachment_type_id
      
        # Required when field_type == FEATURE_ATTRIBUTE.
        # Corresponds to the JSON property `attributeId`
        # @return [String]
        attr_accessor :attribute_id
      
        # Required when field_type == SOURCE_TIED_CLAIM or SEPARATED_CLAIM.
        # Corresponds to the JSON property `claimType`
        # @return [String]
        attr_accessor :claim_type
      
        # 
        # Corresponds to the JSON property `fieldType`
        # @return [String]
        attr_accessor :field_type
      
        # Required when field_type == KNOWLEDGE_GRAPH_PROPERTY.
        # Corresponds to the JSON property `kgPropertyId`
        # @return [String]
        attr_accessor :kg_property_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attachment_type_id = args[:attachment_type_id] if args.key?(:attachment_type_id)
          @attribute_id = args[:attribute_id] if args.key?(:attribute_id)
          @claim_type = args[:claim_type] if args.key?(:claim_type)
          @field_type = args[:field_type] if args.key?(:field_type)
          @kg_property_id = args[:kg_property_id] if args.key?(:kg_property_id)
        end
      end
      
      # Every entry in the GeoStore database is called a "feature". A feature is
      # represented as a discriminated union of all the different feature types, where
      # the actual feature type is specified by the "type" field. There are also
      # various fields that are meaningful for most or all feature types, such as
      # bounding regions and names. Every feature has a globally unique id that can be
      # used to refer to it from other features.
      class GeostoreFeatureProto
        include Google::Apis::Core::Hashable
      
        # Optional access point information. Access points hold detailed information
        # about routing endpoints. For example, the main Google office is at "1600
        # Amphitheatre Parkway". The feature representing that office has a polygon, a
        # center, and an address with components for the street number, route, locality,
        # etc. The access point information, on the other hand, identifies the specific
        # segment, the latitude/longitude of the driveway, and so forth.
        # Corresponds to the JSON property `accessPoint`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAccessPointProto>]
        attr_accessor :access_point
      
        # Address for this feature. A Geo Schema address is designed to model a mailing
        # address, so only features that have mailing addresses in the real world may
        # have addresses. Each feature should have only one address. If you want to
        # describe the geographic location of a feature which does not have a mailing
        # address with respect to other well-known features, some other schema
        # constructs should be used. Note that the field is defined as repeated though
        # features that use this field with its intended semantics are constrained to
        # have a single address even if they may have multiple mailing addresses in the
        # real world. The “single address” rule is enforced by lint. Current exceptions
        # to the single address rule and mailing address rule are described in the g3doc.
        # Bear note that the schema team is actively working on eliminating these
        # exceptions. http://go/geo-addresses Note the following conventions: -
        # Addresses follow the postal hierarchy, not the political hierarchy. Addresses
        # may have components that refer to political entities when those entities also
        # appear in the postal hierarchy. - As stated previously, but it bears repeating,
        # addresses on features are mailing addresses. In many cases the physical
        # address and the mailing address are the same but the address stored on a
        # feature represents the mailing address of the feature. An example of a non-
        # physical mailing address would be a PO Box. - These addresses are commonly
        # defined and verifiable by a governmental authority (e.g. the United States
        # Postal Service in the United States, Royal Mail in the United Kingdom,
        # Correios in Brazil, etc.) and should follow conventions and rules defined by
        # those authorities.
        # Corresponds to the JSON property `address`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAddressProto>]
        attr_accessor :address
      
        # A feature’s geometry that is populated from the 3D Geometry Store. Please see
        # go/a3d-and-mapfacts for design details.
        # Corresponds to the JSON property `anchoredGeometry`
        # @return [Google::Apis::CivicinfoV2::GeostoreAnchoredGeometryProto]
        attr_accessor :anchored_geometry
      
        # Identifies an EV charging station that is associated with this feature.
        # Corresponds to the JSON property `associatedEvChargingStation`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :associated_ev_charging_station
      
        # The collection of attachments for this feature. Documentation: http://go/geo-
        # attachments
        # Corresponds to the JSON property `attachment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAttachmentsAttachmentProto>]
        attr_accessor :attachment
      
        # ** DEPRECATED ** A list of attributes that describe defined aspects of this
        # feature. An attribute must be a concrete, high quality, and editable piece of
        # information about a feature, and must be used on some general consumer facing
        # Google property. The data types used for attributes must be primitive types or
        # reusable in a generic manner.
        # Corresponds to the JSON property `attribute`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAttributeProto>]
        attr_accessor :attribute
      
        # A BestLocaleProto holds information about the best-match locale for a feature.
        # Clients may use this information to determine the appropriate local name of a
        # feature. Field-level metadata for this best locale.
        # Corresponds to the JSON property `bestLocale`
        # @return [Google::Apis::CivicinfoV2::GeostoreBestLocaleProto]
        attr_accessor :best_locale
      
        # A border represents a line of division between two features of the same type (
        # i.e. United States and Mexico, but not California and Mexico). Borders are
        # only used for features that tile an area. For example, country features have
        # borders with one another because they tile an area of land. Country features
        # do not have borders with province features because those two types of features
        # may intersect with each other. The geometry of a border will often be similar (
        # or derived from) the geometry of the two features that it separates. However,
        # it is useful to have borders represented by stand-alone features for map-
        # styling purposes. Ideally, the geometry in a border feature would be exactly
        # the same as the common edges of the polygonal geometry of the two features.
        # This may not always be true in practice. At some point in the future we would
        # like to build a network of borders for features that are supposed to tile with
        # each other. The network would be composed of different border types meeting at
        # endpoint intersections. In the process of building this network, we would
        # perform small geometry corrections to ensure that the borders align properly
        # at all zoom levels. Border features are intended primarily for map drawing,
        # and they would rarely be useful for geocoding. One exception would be for
        # famous borders like the "Mason Dixon Line" or the "Berlin Wall." The standard
        # feature properties have the following interpretations: name - Borders rarely
        # have names unless they notable in their own right (e.g. "Mason Dixon Line", "
        # Berlin Wall"). point - A border should not have point geometry. polyline - A
        # border should have a single polyline that represents the division between the
        # two features. polygon - A border should not have polygon geometry.
        # Corresponds to the JSON property `border`
        # @return [Google::Apis::CivicinfoV2::GeostoreBorderProto]
        attr_accessor :border
      
        # A latitude-longitude rectangle, represented as two diagonally opposite points "
        # lo" and "hi". The rectangle is considered to be a closed region, i.e. it
        # includes its boundary. The latitude bounds must be in the range -90 to 90
        # degrees inclusive, and the longitude bounds must be in the range -180 to 180
        # degrees inclusive. Various cases include: - If lo == hi, the rectangle
        # consists of a single point. - If lo.longitude > hi.longitude, the longitude
        # range is "inverted" (the rectangle crosses the 180 degree longitude line). -
        # If lo.longitude == -180 degrees and hi.longitude = 180 degrees, the rectangle
        # includes all longitudes. - If lo.longitude = 180 degrees and hi.longitude = -
        # 180 degrees, the longitude range is empty. - If lo.latitude > hi.latitude, the
        # latitude range is empty.
        # Corresponds to the JSON property `bound`
        # @return [Google::Apis::CivicinfoV2::GeostoreRectProto]
        attr_accessor :bound
      
        # This protocol buffer holds the building-specific attributes for features of
        # type TYPE_COMPOUND_BUILDING.
        # Corresponds to the JSON property `building`
        # @return [Google::Apis::CivicinfoV2::GeostoreBuildingProto]
        attr_accessor :building
      
        # This holds data specific to business chain features.
        # Corresponds to the JSON property `businessChain`
        # @return [Google::Apis::CivicinfoV2::GeostoreBusinessChainProto]
        attr_accessor :business_chain
      
        # The conceptual center of the feature, used for routing. For cities, this would
        # be the center of the downtown, or maybe the location of city hall. For states
        # and countries it might be the capital city. Most feature types will not have a
        # conceptual center - by default, routing will use the centroid of the feature's
        # geometry. If you need a feature center point consider using
        # GetFeatureGeometryCenter() function from geostore/base/public/feature.h rather
        # than reading from this field directly.
        # Corresponds to the JSON property `center`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :center
      
        # Features can define themselves as a collection of other features. For example,
        # a route is a collection of road segments, and a feature for the "Great Lakes"
        # could be defined as lakes Superior, Michigan, Huron, Erie, and Ontario. It is
        # not recommended to design a multi level tree using the child field to build up
        # a feature because it requires fetching many features to see the details of the
        # feature. In practice this is used to model archipelago, route, transit (
        # agencies, lines, trips, departures), and river features. The geometry of a
        # feature is implicitly defined by its children, so if a feature has children
        # then it should not have any points, polylines, or polygons. In general, this
        # field should not be used to represent political or postal hierarchies. For
        # example, a county would not list its cities as children, because the county is
        # not defined in terms of its cities (it also contains unincorporated areas, etc.
        # ).
        # Corresponds to the JSON property `child`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :child
      
        # This protocol buffer holds S2 cell covering for the feature. See util/geometry/
        # s2cell_union.h for more information on S2 cells. See geostore/base/public/
        # cellcovering.h for utility functions.
        # Corresponds to the JSON property `covering`
        # @return [Google::Apis::CivicinfoV2::GeostoreCellCoveringProto]
        attr_accessor :covering
      
        # Every data source used to construct a data repository has an associated
        # feature that provides more information about it. The standard feature
        # properties have the following interpretations: bound - The bounds must
        # includes all features that refer to this data source, so that bucketing
        # MapReduce passes work correctly. name - The provider name associated with this
        # data source. It is expected to remain constant from release to release, and
        # between datasets. address - should be empty. point, polyline, polygon - should
        # be empty. source_info - should not be set. child - should be empty.
        # Corresponds to the JSON property `dataSource`
        # @return [Google::Apis::CivicinfoV2::GeostoreDataSourceProto]
        attr_accessor :data_source
      
        # A Geometry Store ID and the geometry materialized from the record associated
        # with that ID.
        # Corresponds to the JSON property `detailed3dModel`
        # @return [Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto]
        attr_accessor :detailed3d_model
      
        # This holds data specific to rendering a POI on a map. It's derived from data
        # already in MapFacts, e.g. containing features and the feature's point field.
        # If empty, this proto should be ignored for rendering. See go/maps-render-
        # alignment for motivation and more details.
        # Corresponds to the JSON property `displayData`
        # @return [Google::Apis::CivicinfoV2::GeostoreDisplayDataProto]
        attr_accessor :display_data
      
        # This protocol buffer is used to store information about disputed areas. E.g.,
        # the political power that administers a disputed area or the countries that
        # claim it. It should only be used for features of TYPE_DISPUTED_AREA.
        # Corresponds to the JSON property `disputedArea`
        # @return [Google::Apis::CivicinfoV2::GeostoreDisputedAreaProto]
        attr_accessor :disputed_area
      
        # This protocol buffer holds the doodle-specific attributes for features of type
        # TYPE_DOODLE.
        # Corresponds to the JSON property `doodle`
        # @return [Google::Apis::CivicinfoV2::GeostoreDoodleProto]
        attr_accessor :doodle
      
        # This protocol buffer holds elevation and related data.
        # Corresponds to the JSON property `elevation`
        # @return [Google::Apis::CivicinfoV2::GeostoreElevationProto]
        attr_accessor :elevation
      
        # Represents raster digital elevation model data.
        # Corresponds to the JSON property `elevationModel`
        # @return [Google::Apis::CivicinfoV2::GeostoreElevationModelProto]
        attr_accessor :elevation_model
      
        # This protocol buffer holds entrance-specific attributes for features of type
        # TYPE_ENTRANCE.
        # Corresponds to the JSON property `entrance`
        # @return [Google::Apis::CivicinfoV2::GeostoreEntranceProto]
        attr_accessor :entrance
      
        # This protocol buffer holds establishment-specific attributes for features of
        # type TYPE_ESTABLISHMENT.
        # Corresponds to the JSON property `establishment`
        # @return [Google::Apis::CivicinfoV2::GeostoreEstablishmentProto]
        attr_accessor :establishment
      
        # Holds information about a specific Electric Vehicle (EV) Supply Equipment,
        # also known as an EVSE. This is analogous to an individual parking slot, only
        # usable for a single EV at a given time. go/evcs-data.
        # Corresponds to the JSON property `evCharger`
        # @return [Google::Apis::CivicinfoV2::GeostoreEvChargerProto]
        attr_accessor :ev_charger
      
        # Holds information about an Electric Vehicle Charging Station. go/evcs-data.
        # Corresponds to the JSON property `evStation`
        # @return [Google::Apis::CivicinfoV2::GeostoreEvStationProto]
        attr_accessor :ev_station
      
        # A list of feature ids of polygon based restrictions that do not apply to this
        # feature. This may only include features of TYPE_REGULATED_AREA that also have
        # a feature.regulated_area.restriction field defined. Setting this field opts
        # the feature out of all restrictions set on that regulated area.
        # Corresponds to the JSON property `exemptRegulatedArea`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :exempt_regulated_area
      
        # These represent the last times the feature was confirmed to exist. There
        # should be no more than one confirmation from any single confirmer.
        # Corresponds to the JSON property `existenceConfirmations`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreExistenceConfirmationProto>]
        attr_accessor :existence_confirmations
      
        # Used specifically to store arbitrary data for Geo experiments. This field
        # should never be set in prod MapFacts. See go/geo-data-prototyping. This field
        # should not be interacted with directly. Instead, use the APIs in geo::
        # experimentation (C++) or com.google.geo.experimentation (Java) (e.g. Get/
        # SetExperimentalProto functions in C++ or the ExperimentalProto class in Java).
        # Corresponds to the JSON property `experimentalData`
        # @return [Array<Hash<String,Object>>]
        attr_accessor :experimental_data
      
        # These represent the 'originators' of the feature as a whole.
        # Corresponds to the JSON property `featureOriginators`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreDataAgentProto>]
        attr_accessor :feature_originators
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `futureGeometry`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :future_geometry
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `futureGeometryFor`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :future_geometry_for
      
        # A Geometry Store ID and the geometry materialized from the record associated
        # with that ID.
        # Corresponds to the JSON property `geometry3d`
        # @return [Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto]
        attr_accessor :geometry3d
      
        # If set, the feature's actual location can be assumed to be somewhere within a
        # circle of this radius, centered on the feature's location. More information on
        # this field at go/gpm-definition-update. NOTE: Only applicable to features with
        # 'point' geometry. Please contact geo-schema-team@ if you have non-point use
        # cases for which this field would be useful.
        # Corresponds to the JSON property `geometryPrecisionMeters`
        # @return [Float]
        attr_accessor :geometry_precision_meters
      
        # This protocol buffer is used to store geopolitical information about the
        # feature that override the base state of the feature. For example, the name of
        # the feature from different regions' POV. This protocol buffer can be used on
        # any feature involved in a geopolitical situation and is not limited to
        # TYPE_POLITICAL features.
        # Corresponds to the JSON property `geopolitical`
        # @return [Google::Apis::CivicinfoV2::GeostoreGeopoliticalProto]
        attr_accessor :geopolitical
      
        # Geopolitical (unsimplified) polygons for a feature for different geopolitical
        # use cases. See go/unsimplified-poly.
        # Corresponds to the JSON property `geopoliticalGeometry`
        # @return [Google::Apis::CivicinfoV2::GeostoreGeopoliticalGeometryProto]
        attr_accessor :geopolitical_geometry
      
        # ** DEPRECATED ** Features can have zero or more HTML texts associated with
        # them. These might be HTML balloons used by Google Earth, for example.
        # Corresponds to the JSON property `htmlText`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreHtmlTextProto>]
        attr_accessor :html_text
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `id`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :id
      
        # Inferred geometry defines the geometry of a feature as the union or exclusion
        # of the geometry of other features. For instance, the geometry of a timezone
        # can be specified as the union of all the countries it applies to. In this
        # scenario, the timezone will can be considered a "composite feature", while the
        # countries are its "composing features". A composite feature must have a
        # bidirectional reference between itself and all its composing features. A
        # composite feature refers to its composing features via `geometry_composition`,
        # while the composing features must refer back to the composing feature via `
        # defines_geometry_for`. See: go/inferred-geometry and go/geo-schema:composite-
        # geometry-editor for more details.
        # Corresponds to the JSON property `inferredGeometry`
        # @return [Google::Apis::CivicinfoV2::GeostoreInferredGeometryProto]
        attr_accessor :inferred_geometry
      
        # This protocol buffer holds S2 cell covering for the feature. See util/geometry/
        # s2cell_union.h for more information on S2 cells. See geostore/base/public/
        # cellcovering.h for utility functions.
        # Corresponds to the JSON property `interiorCovering`
        # @return [Google::Apis::CivicinfoV2::GeostoreCellCoveringProto]
        attr_accessor :interior_covering
      
        # InternalFeatureProto represents fields for data that are more about other data
        # within the FeatureProto than about the feature itself. This could be data that'
        # s set by editors directly(ish) (e.g. trust or rights data), or data set
        # internally by MapFacts based on other data (e.g. polygon shape IDs).
        # Corresponds to the JSON property `internal`
        # @return [Google::Apis::CivicinfoV2::GeostoreInternalFeatureProto]
        attr_accessor :internal
      
        # A TYPE_INTERSECTION feature represents a common endpoint of one or more
        # segments in a transportation network at which the segments are connected. An
        # intersection in the real world may be more complicated than that (e.g.,
        # comprise multiple segment endpoints or have extra attributes), which can be
        # modeled with an additional TYPE_INTERSECTION_GROUP feature, if needed (see
        # intersectiongroup.proto). The standard feature properties are interpreted as
        # follows: name - This should always be empty. Intersections that have a "
        # special" name (e.g. Reads Corner intersection, PEI, Canada) should point to a
        # separate TYPE_INTERSECTION_GROUP feature that captures it. Intersections which
        # are named according to their cross streets do not need this requirement, since
        # their name can be determined by looking at the routes associated with each
        # segment. address - This should always be empty. point - Specifies the center
        # of the intersection. This should be the last vertex of all the segments which
        # terminate at this intersection. polyline - This should always be empty.
        # polygon - This should always be empty. child - This should always be empty.
        # Corresponds to the JSON property `intersection`
        # @return [Google::Apis::CivicinfoV2::GeostoreIntersectionProto]
        attr_accessor :intersection
      
        # A group of intersections that a user is likely to perceive as a single
        # intersection. The user's concept of a real-world intersection includes turn
        # lanes or a whole roundabout (a logical intersection). For the purposes of
        # modeling turn restrictions and lane connections, a smaller grouping is needed
        # to model the "core" part of the intersection where there are no lane markings.
        # This is called a core or artifact group. An intersection group must contain at
        # least two intersections or add some information (e.g. a name or a polygon)
        # compared to the intersection itself, or else must not exist. The standard
        # feature properties are interpreted as follows: name - Can be used to specify
        # any "special" names associated with this intersection (e.g. Reads Corner
        # intersection, PEI, Canada). Intersections that are named according to their
        # cross streets do not need to specify this field, since this can be determined
        # by looking at the routes associated with each segment. address - This should
        # always be empty. point - Specifies the center of the intersection. This is
        # basically the point where the intersection name should be rendered. Can be
        # omitted in favor of a polygon. polyline - This should always be empty. polygon
        # - Specifies the two-dimensional extent of the intersection. This may
        # substitute to the point field, though having a center set is desirable in this
        # case. child - This should always be empty. For more, see go/geo-schema-
        # reference:intersection-groups.
        # Corresponds to the JSON property `intersectionGroup`
        # @return [Google::Apis::CivicinfoV2::GeostoreIntersectionGroupProto]
        attr_accessor :intersection_group
      
        # Properties that apply to this feature whose schema is defined in the Knowledge
        # Graph schema (see https://hume.google.com/graph/schema). Not all properties
        # that exist in the KG schema can be asserted via this mechanism. The set of
        # properties that are allowed to be set on a feature depends on the feature's
        # GConcepts (and feature type). For instance, only gcid:country features may
        # have the /geo/type/country/president property (made up example, since that
        # property doesn't actually exist in the KG schema). GConcept hierarchy is taken
        # into account for deciding the set of allowed properties. Additionally, the
        # specific properties allowed are further constrained by the list specified at
        # go/kg-property-allowlist. NOTE: not all types of properties are allowed to
        # appear in the Geo Schema. For now, we limit ourselves to properties whose
        # value type is TYPE_BOOL, TYPE_COMPOUND, TYPE_DATETIME, TYPE_FLOAT, TYPE_ID,
        # TYPE_INT, TYPE_NESTED_STRUCT, TYPE_TEXT, or TYPE_URI. NOTE(b/35039936): We are
        # in the process of changing how a KG property with multiple values is stored in
        # this field. Currently, such a KG property is stored in a single instance of
        # the kg_property field. However, we will be changing this so that each value
        # will be stored in its own instance of kg_property. Any client that wants to
        # read from this field should be prepared to read data represented in either
        # format. See b/35039936 or the announcement at http://g/geo-schema-announce/
        # 7IXR3Fex8to/7yFyT5UoAwAJ for an example and more details. The mechanism to
        # assert that a KG property has no value is via the property_value_status field
        # below. freebase.PropertyValue.value_status is not allowed be set here for
        # consistency reason.
        # Corresponds to the JSON property `kgProperty`
        # @return [Array<Google::Apis::CivicinfoV2::FreebasePropertyValue>]
        attr_accessor :kg_property
      
        # The reference to an entity in the KnowledgeGraph. For details on the
        # KnowledgeGraph see http://goto/kg.
        # Corresponds to the JSON property `knowledgeGraphReference`
        # @return [Google::Apis::CivicinfoV2::GeostoreKnowledgeGraphReferenceProto]
        attr_accessor :knowledge_graph_reference
      
        # Holds information about the broad category of land use applicable to a feature:
        # residential, commercial, or mixed. For more info, view go/
        # building_usage_one_pager.
        # Corresponds to the JSON property `landUse`
        # @return [Google::Apis::CivicinfoV2::GeostoreLandUseProto]
        attr_accessor :land_use
      
        # This proto contains attributes relevant to physical lane markers.
        # Corresponds to the JSON property `laneMarker`
        # @return [Google::Apis::CivicinfoV2::GeostoreLaneMarkerProto]
        attr_accessor :lane_marker
      
        # A feature used to represent a logical level, e.g. floor. A feature belonging
        # to a given level should point to the level feature using relation
        # RELATION_ON_LEVEL. The standard feature properties are interpreted as follows:
        # name - Levels should have names according to the following: * Short, elevator-
        # style names, such as "L" for "Lobby" and "2" for "Second floor", must be
        # included and must be tagged with FLAG_ABBREVIATED. There must be an
        # unambiguous "best" abbreviated name. * Longer names such as "Ticketing" or "
        # Upper Level" may be present when the level has a specific name. * Non-
        # abbreviated names should only be added if they are known to meaningfully
        # expand upon the abbreviated name. For example, the long name "Observation Deck
        # 2" for the abbreviated name "OD2" is a good additional name. In contrast, the
        # name "Level 2" for the abbreviated name "2" is not desired. address - This
        # should always be empty. point, polyline, polygon, center - These should never
        # be set (since we are representing a logical entity). preferred_viewport - This
        # should be the approximate extent of the level. child - This should always be
        # empty.
        # Corresponds to the JSON property `level`
        # @return [Google::Apis::CivicinfoV2::GeostoreLevelProto]
        attr_accessor :level
      
        # A locale is a meta-feature that describes the geographic extent of
        # localization preferences such as the local language, and formatting
        # conventions for numbers, dates and monetary values. Multilingual areas may be
        # contained by multiple locales. We try to model locales fine-grained enough for
        # deciding which languages are typically used within a city. For example, while
        # French is an official language for all of Switzerland, we would prefer to have
        # Zurich contained by a separate (more fine-grained) Swiss-German locale
        # indicating that German, not French, is the predominantly spoken language in
        # this city. Note that language borders are frequently considered a political
        # question and often don't have clearly defined extents. For example, California
        # has a significant Spanish-speaking population, but Spanish is not an official
        # language of California.
        # Corresponds to the JSON property `locale`
        # @return [Google::Apis::CivicinfoV2::GeostoreLocaleProto]
        attr_accessor :locale
      
        # A logical border is a grouping of border features, which together model a
        # divide between two regions. The borders within this grouping share common
        # attributes, such as the regions they divide, and may represent a conceptual
        # group of borders, of which may be wholly disputed, wholly undisputed, or a
        # mixture of disputed and undisputed. Note that any borders within this group
        # may be part of multiple logical borders. A logical border is required to have
        # a name describing what the grouping represents (e.g. "US - Mexico Border", "
        # Kosovo - Serbia Border (Disputed)").
        # Corresponds to the JSON property `logicalBorder`
        # @return [Google::Apis::CivicinfoV2::GeostoreLogicalBorderProto]
        attr_accessor :logical_border
      
        # Defines the fields associated with a median feature (a feature representing a
        # road median).
        # Corresponds to the JSON property `median`
        # @return [Google::Apis::CivicinfoV2::GeostoreMedianProto]
        attr_accessor :median
      
        # General metadata related to a given feature in the Geo repository.
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureMetadataProto]
        attr_accessor :metadata
      
        # The name(s) of this feature. A feature may have different names in different
        # languages, colloquial or "vanity" names, etc.
        # Corresponds to the JSON property `name`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreNameProto>]
        attr_accessor :name
      
        # Information about a feature's operations, e.g. when the feature is temporarily
        # closed.
        # Corresponds to the JSON property `operations`
        # @return [Google::Apis::CivicinfoV2::GeostoreOperationsProto]
        attr_accessor :operations
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `originalId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :original_id
      
        # 
        # Corresponds to the JSON property `parent`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :parent
      
        # Used to describe the parking facilities provided by or available to a feature.
        # Features of TYPE_ROAD or TYPE_COMPOUND can have a ParkingProto (with
        # parking_provider_feature unset) that describes the parking facilities provided
        # by that feature. Features of TYPE_COMPOUND or TYPE_ESTABLISHMENT_POI can have
        # a ParkingProto (with parking_provider_feature set) to indicate that the
        # feature has dedicated parking and provide details about it, and defer some
        # details of the parking facilities to the referent feature(s). Detailed
        # information at go/mapfacts-parking and go/parking-schema.
        # Corresponds to the JSON property `parking`
        # @return [Google::Apis::CivicinfoV2::GeostoreParkingProto]
        attr_accessor :parking
      
        # Defines the geometry of the feature. The geometry may be specified as an
        # arbitrary union of points, poses, polylines, tracks, and polygons. Points,
        # poses, polylines, and tracks are assumed to represent regions of unspecified
        # size or width rather than regions of zero area. Most features should have some
        # sort of geometry. Geometry may be synthesized if none is available (e.g.,
        # polygons for postal codes). The synthetic_geometry flag should be set in that
        # case. Point is currently enforced as a non-repeating field for all feature
        # types, though it is defined as repeating in case future modeling requires
        # multiple points. The number of allowed polylines, tracks, or polygons vary
        # based on feature type. A feature can have at most one pose (it is an optional
        # field).
        # Corresponds to the JSON property `point`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePointProto>]
        attr_accessor :point
      
        # This protocol buffer is included from feature.proto as an optional message.
        # Political features represent the different ways that people are divided into
        # geographical regions. This protocol buffer is applicable only to
        # TYPE_POLITICAL features and is used to store political information from the
        # feature's point of view.
        # Corresponds to the JSON property `political`
        # @return [Google::Apis::CivicinfoV2::GeostorePoliticalProto]
        attr_accessor :political
      
        # 
        # Corresponds to the JSON property `polygon`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePolygonProto>]
        attr_accessor :polygon
      
        # A general non-self-intersecting spherical polygon, consisting of one or more
        # loops defining multiple disconnected regions possibly with holes. All loops
        # should be oriented CCW around the region they define. This applies to the
        # exterior loop(s) as well as any holes. Within MapFacts (and underlying
        # infrastructure) the data fields may be replaced by a single shape_id stored in
        # internal_feature. Any such PolygonProtos shouldn't be expected to work with
        # public functions in //geostore/base/public/polygon.h.
        # Corresponds to the JSON property `polygonForDisplay`
        # @return [Google::Apis::CivicinfoV2::GeostorePolygonProto]
        attr_accessor :polygon_for_display
      
        # 
        # Corresponds to the JSON property `polyline`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePolyLineProto>]
        attr_accessor :polyline
      
        # A pose is an object's position in space, as well as its orientation. All
        # fields except lat and lng are optional. All fields are in the WGS-84 ellipsoid,
        # and rotations are right-hand rule (i.e. if the right hand thumb points along
        # a vector, curled fingers indicate positive rotation direction). An un-rotated
        # pose would be pointing due North, along the surface of the ellipsoid.
        # Rotations are applied in the order: yaw, pitch, roll. Note that the rotation
        # axes are rotated along with the model for each rotation step. Example:
        # Consider a car (w/ driver seat on the left side of the car) sitting perfectly
        # flat on the ground with: * Front (Windshield) facing due North. * Right Side (
        # Passenger door) facing due East. * Top (Roof) pointing up to the Sky. Yaw:
        # rotation around axis coming out of floor of car (i.e. compass heading), i.e.,
        # 0° = Facing North, 90° = Facing East, -90° = Facing West, 180° = Facing South
        # Pitch: rotation around axis coming out of passenger door, i.e., tilting front
        # of car (nose) up == positive pitch, tilting nose down == negative pitch Roll:
        # rotation around axis coming out of windshield of car, i.e. car leaning to the
        # right (passenger side door closer to ground) == positive roll, car leaning to
        # the left (driver side door closer to ground) == negative roll WARNING: This
        # proto is not meant to be used directly. Please use the provided libraries: //
        # geostore/base/public/pose.h //java/com/google/geostore/base/Pose.java
        # Corresponds to the JSON property `pose`
        # @return [Google::Apis::CivicinfoV2::GeostorePoseProto]
        attr_accessor :pose
      
        # A latitude-longitude rectangle, represented as two diagonally opposite points "
        # lo" and "hi". The rectangle is considered to be a closed region, i.e. it
        # includes its boundary. The latitude bounds must be in the range -90 to 90
        # degrees inclusive, and the longitude bounds must be in the range -180 to 180
        # degrees inclusive. Various cases include: - If lo == hi, the rectangle
        # consists of a single point. - If lo.longitude > hi.longitude, the longitude
        # range is "inverted" (the rectangle crosses the 180 degree longitude line). -
        # If lo.longitude == -180 degrees and hi.longitude = 180 degrees, the rectangle
        # includes all longitudes. - If lo.longitude = 180 degrees and hi.longitude = -
        # 180 degrees, the longitude range is empty. - If lo.latitude > hi.latitude, the
        # latitude range is empty.
        # Corresponds to the JSON property `preferredViewport`
        # @return [Google::Apis::CivicinfoV2::GeostoreRectProto]
        attr_accessor :preferred_viewport
      
        # The value status of properties on this feature. For example, this specifies
        # whether the feature is known to have no name (this is the value status of the '
        # FEATURE_NAME' property). Only property IDs which have no specific value are
        # allowed to have a value status. Note: not all field types will be supported,
        # please contact geo schema team if you want to enable this field for a field
        # type that is not currently supported.
        # Corresponds to the JSON property `propertyValueStatus`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePropertyValueStatusProto>]
        attr_accessor :property_value_status
      
        # Sets of protected fields present in the FeatureProto. No two values should
        # share an FPID.
        # Corresponds to the JSON property `protectedFieldContainers`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreProtectedFieldContainerProto>]
        attr_accessor :protected_field_containers
      
        # WARNING: Please do NOT introduce new uses of this field; treat it as if it
        # were deprecated. For appropriate ranking contacts, see g3doc/company/teams/
        # gdeng/geo-schema-reference/home/feature-properties/rank.md. A floating-point
        # number between 0.0 and 1.0 indicating how "important" we think this feature is.
        # This can be used to decide which features to render on maps, and how to rank
        # results when the user does a search. The rank can depend on any number of
        # factors such as the number of references to this feature in web pages,
        # geographic size, population, number of referring geographic entities, "
        # priority" information encoded in the source data, etc.
        # Corresponds to the JSON property `rank`
        # @return [Float]
        attr_accessor :rank
      
        # This message is embedded within a FeatureProto. It has rank calculation
        # details such as available rank signals and rank signal mixer used to compute
        # final rank. For more details, see go/oyster-rank.
        # Corresponds to the JSON property `rankDetails`
        # @return [Google::Apis::CivicinfoV2::GeostoreRankDetailsProto]
        attr_accessor :rank_details
      
        # The container for all GConceptInstances associated with a feature.
        # Corresponds to the JSON property `rawGconceptInstanceContainer`
        # @return [Google::Apis::CivicinfoV2::GeostoreOntologyRawGConceptInstanceContainerProto]
        attr_accessor :raw_gconcept_instance_container
      
        # A collection of information that applies to a polygonal area.
        # Corresponds to the JSON property `regulatedArea`
        # @return [Google::Apis::CivicinfoV2::GeostoreRegulatedAreaProto]
        attr_accessor :regulated_area
      
        # For TYPE_COUNTRY or TYPE_ADMINISTRATIVE_AREA1 features, this field defines the
        # associated TYPE_BORDERs which reference this feature. The linked TYPE_BORDERs
        # must have the feature.border set, pointing to this feature. TYPE_COUNTRY or
        # TYPE_ADMINISTRATIVE_AREA1 features must have this field set for each
        # TYPE_BORDER referencing them.
        # Corresponds to the JSON property `relatedBorder`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :related_border
      
        # Logical relationship to other features that are entrances or exits to this
        # feature.
        # Corresponds to the JSON property `relatedEntrance`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreEntranceReferenceProto>]
        attr_accessor :related_entrance
      
        # Geographic or logical relationships to other features. Importers don't need to
        # fill a geographic relationship in - it is handled by related feature
        # processing by a standalone pipeline. Adding "contained by" country relations
        # is however encouraged (and required for TYPE_ROUTE features). WARNING: Updates
        # to this field handled by standalone pipelines are NOT atomic with regard to
        # updates to the features being referenced; we do not guarantee that a given
        # MapFacts snapshot will be consistent between this field and the related
        # features.
        # Corresponds to the JSON property `relatedFeature`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRelationProto>]
        attr_accessor :related_feature
      
        # Terminal points associated with this feature. For instance, an airport
        # terminal may have specifically designated pickup and drop-off points.
        # Corresponds to the JSON property `relatedTerminalPoint`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :related_terminal_point
      
        # Contains time zones known to be associated with a feature. Most features are
        # associated with the single time zone that contains them. However, some larger
        # features (countries, continents, etc.) are associated with all of the time
        # zones they contain. Most features can have any number of related time zones,
        # but TYPE_SEGMENT and TYPE_ESTABLISHMENT_POI features can have at most 1.
        # Corresponds to the JSON property `relatedTimezone`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTimezoneProto>]
        attr_accessor :related_timezone
      
        # A restriction group represents common properties of a set of restrictions on
        # segments that are associated with the same underlying cause across a
        # geographic region. Every segment referenced by this restriction group should
        # have at least one restriction that refers backs to this restriction group. The
        # standard feature properties have the following interpretations: name - A name
        # that represents the name for this restriction group. kg_property - A reference
        # back to a KG event in case this restriction group belongs to an event in KG. /
        # geo/type/restriction_group/associated_event contains a mid to the associated
        # event.
        # Corresponds to the JSON property `restrictionGroup`
        # @return [Google::Apis::CivicinfoV2::GeostoreRestrictionGroupProto]
        attr_accessor :restriction_group
      
        # A road disruption is any temporary deviation from the 'normal' state of the
        # road network that impacts users' travel experience. The normal state means
        # roads follow their specified sets of restrictions and allow safe driving at a
        # relatively normal speed for the road. Disruptions may not always be negative,
        # e.g. a road that is normally closed has been opened as an emergency evacuation
        # route.
        # Corresponds to the JSON property `roadDisruption`
        # @return [Google::Apis::CivicinfoV2::GeostoreRoadDisruptionProto]
        attr_accessor :road_disruption
      
        # A road monitor is a device that observes traffic for road violations like
        # speeding or running a red light. These are modeled within MapFacts so that
        # navigation services can warn users when they drive along road segments that
        # are monitored.
        # Corresponds to the JSON property `roadMonitor`
        # @return [Google::Apis::CivicinfoV2::GeostoreRoadMonitorProto]
        attr_accessor :road_monitor
      
        # A route is a collection of segments that forms a logical group - usually a
        # named road or highway. Segments can belong to more than one route, and the
        # segments of one route may be a subset of the segments of another route (e.g. I-
        # 5 N is a subset of I-5). Segments in the collection that define the route do
        # not need to constitute a single uninterrupted line, there can be disconnects.
        # The standard feature properties are interpreted as follows: name - Routes
        # should have one or more names. (While unnamed roads certainly exist in the
        # real world, we choose not to create route features for such roads. Instead,
        # the unnamed segments are merely not part of any route.) address - This should
        # always be empty. type - Specifies a particular route subtype, see feature.
        # proto. point - This should always be empty. polyline - This should always be
        # empty. polygon - This should always be empty. child - The pairs of segments
        # that belong to this route (a given route should always reference segments in
        # both travel directions).
        # Corresponds to the JSON property `route`
        # @return [Google::Apis::CivicinfoV2::GeostoreRouteProto]
        attr_accessor :route
      
        # This protocol buffer holds school district specific attributes for features of
        # TYPE_SCHOOL_DISTRICT.
        # Corresponds to the JSON property `schoolDistrict`
        # @return [Google::Apis::CivicinfoV2::GeostoreSchoolDistrictProto]
        attr_accessor :school_district
      
        # WARNING!! If you add new fields to SegmentProto (or submessages), you must: *
        # Maybe update the SegmentSplitter, if there is special logic when a segment is
        # split, e.g. to adjust fractional attributes; most straightforward attributes *
        # should* be copied over automatically: java/com/google/geostore/base/
        # SegmentSplitter.java * Update the SegmentMerger to correctly copy, update, or
        # delete the fields upon a segment merge: java/com/google/geostore/base/
        # SegmentMerger.java * Determine whether the fields are irrelevant for rendering
        # high priority roads at far-out zoom levels, and if not clear them:
        # ClearFeature() in maps/render/process-high-priority-roads.cc * Determine
        # whether the fields are required for rendering, and if not clear them:
        # StripFeature() in maps/render/bucketing-util.cc * Update the tests that ensure
        # the above packages are aware of all SegmentProto fields, or the new fields
        # will a) break the Versatile build and/or b) cause performance regressions due
        # to segment merge failures: - process-high-priority-roads_test.cc - bucketing-
        # util_test.cc LINT.IfChange
        # Corresponds to the JSON property `segment`
        # @return [Google::Apis::CivicinfoV2::GeostoreSegmentProto]
        attr_accessor :segment
      
        # A segment path describes a path through a short set of segments. The segment
        # path can be used for any purpose. At the moment, only TYPE_ROAD_SIGN features
        # can have associated segment paths: The segment path lists the segments that
        # refer to the sign. These are the segments for which the sign is applicable.
        # The sign's physical location is independent of the segments in the path.
        # Corresponds to the JSON property `segmentPath`
        # @return [Google::Apis::CivicinfoV2::GeostoreSegmentPathProto]
        attr_accessor :segment_path
      
        # Claims about a feature that are not tied to their source(s) and can be kept
        # indefinitely even if the source is removed. Claims are not specific to any
        # particular feature type, e.g. they could exist for POIs, for segments, for
        # business chains, etc.
        # Corresponds to the JSON property `separatedClaims`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreClaimProto>]
        attr_accessor :separated_claims
      
        # A RoadSignProto holds the details of a road sign. Currently this is simply a
        # list of the items that appear on the sign and their relative position.
        # Corresponds to the JSON property `sign`
        # @return [Google::Apis::CivicinfoV2::GeostoreRoadSignProto]
        attr_accessor :sign
      
        # Signposts are features representing a physical pole that has one or more signs
        # attached that inform drivers about the road itself, e.g. stops and yields,
        # speed limits, lane merges. SignpostProto does NOT model signposts with signs
        # providing navigational guidance; see go/geo-schema:modeling-signs-2025.
        # Corresponds to the JSON property `signpost`
        # @return [Google::Apis::CivicinfoV2::GeostoreSignpostProto]
        attr_accessor :signpost
      
        # This protocol buffer holds attributes for features of TYPE_SKI_BOUNDARY.
        # Corresponds to the JSON property `skiBoundary`
        # @return [Google::Apis::CivicinfoV2::GeostoreSkiBoundaryProto]
        attr_accessor :ski_boundary
      
        # This protocol buffer holds attributes for features of TYPE_SKI_LIFT.
        # Corresponds to the JSON property `skiLift`
        # @return [Google::Apis::CivicinfoV2::GeostoreSkiLiftProto]
        attr_accessor :ski_lift
      
        # This protocol buffer holds attributes for features of TYPE_SKI_TRAIL.
        # Corresponds to the JSON property `skiTrail`
        # @return [Google::Apis::CivicinfoV2::GeostoreSkiTrailProto]
        attr_accessor :ski_trail
      
        # MapFacts GAIA ID assigned to this feature. These values are virtual GAIA IDs
        # from MapFacts, and as such are not stored in Focus.
        # Corresponds to the JSON property `socialReference`
        # @return [Google::Apis::CivicinfoV2::GeostoreSocialReferenceProto]
        attr_accessor :social_reference
      
        # A list of the data sources that were used to construct this feature, together
        # with optional "raw data" in the provider's format. Raw data should not be used
        # by production clients but may be useful for exploring data that is not
        # currently converted to a canonical form. WARNING! New uses of this field are
        # strongly discouraged!
        # Corresponds to the JSON property `sourceInfo`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreSourceInfoProto>]
        attr_accessor :source_info
      
        # Claims about a feature that are tied to / dependent upon their source(s).
        # Claims are not specific to any particular feature type, e.g. they could exist
        # for POIs, for segments, for business chains, etc.
        # Corresponds to the JSON property `sourceTiedClaims`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreClaimProto>]
        attr_accessor :source_tied_claims
      
        # All features can have "existence" information associated with them.
        # Corresponds to the JSON property `status`
        # @return [Google::Apis::CivicinfoV2::GeostoreExistenceProto]
        attr_accessor :status
      
        # Represents information about the store front geometry. Only
        # TYPE_ESTABLISHMENT_POI should have this field set.
        # Corresponds to the JSON property `storefrontGeometry`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAnchoredGeometryProto>]
        attr_accessor :storefront_geometry
      
        # A Geometry Store ID and the geometry materialized from the record associated
        # with that ID.
        # Corresponds to the JSON property `storefrontGeometryModel`
        # @return [Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto]
        attr_accessor :storefront_geometry_model
      
        # We prefer features that have geometry over those that do not. In some cases we
        # synthesize geometry (e.g., polygons for postal codes). This flag is set to
        # indicate features that have such synthetic geometry.
        # Corresponds to the JSON property `syntheticGeometry`
        # @return [Boolean]
        attr_accessor :synthetic_geometry
        alias_method :synthetic_geometry?, :synthetic_geometry
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        # Captures full model representing the feature's 3D geometry. Should only be
        # found on TYPE_COMPOUND_BUILDING features for now, but not part of the
        # BuildingProto extension for possible future extensions.
        # Corresponds to the JSON property `threeDimModel`
        # @return [Google::Apis::CivicinfoV2::GeostoreThreeDimensionalModelProto]
        attr_accessor :three_dim_model
      
        # A collection of information that applies to a toll cluster.
        # Corresponds to the JSON property `tollCluster`
        # @return [Google::Apis::CivicinfoV2::GeostoreTollClusterProto]
        attr_accessor :toll_cluster
      
        # A TollPathProto describes the sequential travel across one or more /geo/type/
        # toll_cluster features. Traveling across a toll path may entail paying a fee,
        # buying a toll pass, etc (although we don't model this in FeatureProto). To
        # travel across a toll path, one must travel between toll clusters in the exact
        # order specified. See go/geo-schema:toll-paths for more information.
        # Corresponds to the JSON property `tollPath`
        # @return [Google::Apis::CivicinfoV2::GeostoreTollPathProto]
        attr_accessor :toll_path
      
        # Defines the geometry of a feature as a sequence of 6D poses, including lat,
        # lng, altitude, roll, pitch, and yaw. Only lat and lng are typically required.
        # Each track has an index so that they can be viewed in a stable order.
        # Corresponds to the JSON property `track`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTrackProto>]
        attr_accessor :track
      
        # A transit line is a named set of transit trips that are advertised to
        # passengers under a common name, and a number of attributes that are true for
        # all those trips. There is no requirement for each trip to travel through the
        # same list of stops or use the same legs, so a line can contain trips in
        # opposite directions or with variations in the sequence of stops. See go/
        # oysterpedia for an overview of the transit feature types. The standard feature
        # properties are interpreted as follows: name - The names of this line,
        # including both long and short names, if available. Short names like "10" or "
        # Blue" should carry the FLAG_ABBREVIATED, long names like "Dublin/Pleasanton
        # line" should not. The preferred name (one per language) for displaying the
        # line on its own (e.g., as a search result for the line) should carry the
        # FLAG_PREFERRED. website - The official web page describing this line. Repeated
        # if multilingual. Line features have no geometry (neither points nor polylines
        # nor polygons). Within Transit Oyster, geometry can be found in legs.
        # Additional data only in Transit Oyster: child - The legs of this line, in no
        # particular order. source_info - Specifies the GTFS routes that match this
        # feature. Each is given as a PROVIDER_GOOGLE_TRANSIT source_info where dataset
        # is the feed name and cookie is the route_id.
        # Corresponds to the JSON property `transitLine`
        # @return [Google::Apis::CivicinfoV2::GeostoreTransitLineProto]
        attr_accessor :transit_line
      
        # A line variant is a specific instantiation of a line concept, denoted by the
        # ordered set of stops and collection of segments that it traverses. Line
        # variants are modeled as TYPE_ROUTE features with gcid:transit_line_variant.
        # This proto stores line-variant-specific information that is not generally
        # applicable to all routes. Schema Design Doc: go/transit-line-concepts-and-
        # variants
        # Corresponds to the JSON property `transitLineVariant`
        # @return [Google::Apis::CivicinfoV2::GeostoreTransitLineVariantProto]
        attr_accessor :transit_line_variant
      
        # Encapsulates information related to an individual transit station.
        # Corresponds to the JSON property `transitStation`
        # @return [Google::Apis::CivicinfoV2::GeostoreTransitStationProto]
        attr_accessor :transit_station
      
        # The type of this feature -- see comments above.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # A proto representing a vertical ordering of a feature. NOTE: This shouldn’t be
        # used if a more specific field can be used instead. E.g., for TYPE_SEGMENT
        # features grade_level field should be preferred. For indoor features
        # RELATION_ON_LEVEL should be preferred. See go/aboutgrades for comparison of
        # various types of levels available.
        # Corresponds to the JSON property `verticalOrdering`
        # @return [Google::Apis::CivicinfoV2::GeostoreVerticalOrderingProto]
        attr_accessor :vertical_ordering
      
        # A Geometry Store ID and the geometry materialized from the record associated
        # with that ID.
        # Corresponds to the JSON property `visualizationArea`
        # @return [Google::Apis::CivicinfoV2::GeostoreGeometryStoreReferenceProto]
        attr_accessor :visualization_area
      
        # A general non-self-intersecting spherical polygon, consisting of one or more
        # loops defining multiple disconnected regions possibly with holes. All loops
        # should be oriented CCW around the region they define. This applies to the
        # exterior loop(s) as well as any holes. Within MapFacts (and underlying
        # infrastructure) the data fields may be replaced by a single shape_id stored in
        # internal_feature. Any such PolygonProtos shouldn't be expected to work with
        # public functions in //geostore/base/public/polygon.h.
        # Corresponds to the JSON property `waterRemovedPolygon`
        # @return [Google::Apis::CivicinfoV2::GeostorePolygonProto]
        attr_accessor :water_removed_polygon
      
        # The official website of this feature. Stored as a repeated field to allow for
        # multilingual official websites (see comments in url.proto).
        # Corresponds to the JSON property `website`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreUrlProto>]
        attr_accessor :website
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @access_point = args[:access_point] if args.key?(:access_point)
          @address = args[:address] if args.key?(:address)
          @anchored_geometry = args[:anchored_geometry] if args.key?(:anchored_geometry)
          @associated_ev_charging_station = args[:associated_ev_charging_station] if args.key?(:associated_ev_charging_station)
          @attachment = args[:attachment] if args.key?(:attachment)
          @attribute = args[:attribute] if args.key?(:attribute)
          @best_locale = args[:best_locale] if args.key?(:best_locale)
          @border = args[:border] if args.key?(:border)
          @bound = args[:bound] if args.key?(:bound)
          @building = args[:building] if args.key?(:building)
          @business_chain = args[:business_chain] if args.key?(:business_chain)
          @center = args[:center] if args.key?(:center)
          @child = args[:child] if args.key?(:child)
          @covering = args[:covering] if args.key?(:covering)
          @data_source = args[:data_source] if args.key?(:data_source)
          @detailed3d_model = args[:detailed3d_model] if args.key?(:detailed3d_model)
          @display_data = args[:display_data] if args.key?(:display_data)
          @disputed_area = args[:disputed_area] if args.key?(:disputed_area)
          @doodle = args[:doodle] if args.key?(:doodle)
          @elevation = args[:elevation] if args.key?(:elevation)
          @elevation_model = args[:elevation_model] if args.key?(:elevation_model)
          @entrance = args[:entrance] if args.key?(:entrance)
          @establishment = args[:establishment] if args.key?(:establishment)
          @ev_charger = args[:ev_charger] if args.key?(:ev_charger)
          @ev_station = args[:ev_station] if args.key?(:ev_station)
          @exempt_regulated_area = args[:exempt_regulated_area] if args.key?(:exempt_regulated_area)
          @existence_confirmations = args[:existence_confirmations] if args.key?(:existence_confirmations)
          @experimental_data = args[:experimental_data] if args.key?(:experimental_data)
          @feature_originators = args[:feature_originators] if args.key?(:feature_originators)
          @future_geometry = args[:future_geometry] if args.key?(:future_geometry)
          @future_geometry_for = args[:future_geometry_for] if args.key?(:future_geometry_for)
          @geometry3d = args[:geometry3d] if args.key?(:geometry3d)
          @geometry_precision_meters = args[:geometry_precision_meters] if args.key?(:geometry_precision_meters)
          @geopolitical = args[:geopolitical] if args.key?(:geopolitical)
          @geopolitical_geometry = args[:geopolitical_geometry] if args.key?(:geopolitical_geometry)
          @html_text = args[:html_text] if args.key?(:html_text)
          @id = args[:id] if args.key?(:id)
          @inferred_geometry = args[:inferred_geometry] if args.key?(:inferred_geometry)
          @interior_covering = args[:interior_covering] if args.key?(:interior_covering)
          @internal = args[:internal] if args.key?(:internal)
          @intersection = args[:intersection] if args.key?(:intersection)
          @intersection_group = args[:intersection_group] if args.key?(:intersection_group)
          @kg_property = args[:kg_property] if args.key?(:kg_property)
          @knowledge_graph_reference = args[:knowledge_graph_reference] if args.key?(:knowledge_graph_reference)
          @land_use = args[:land_use] if args.key?(:land_use)
          @lane_marker = args[:lane_marker] if args.key?(:lane_marker)
          @level = args[:level] if args.key?(:level)
          @locale = args[:locale] if args.key?(:locale)
          @logical_border = args[:logical_border] if args.key?(:logical_border)
          @median = args[:median] if args.key?(:median)
          @metadata = args[:metadata] if args.key?(:metadata)
          @name = args[:name] if args.key?(:name)
          @operations = args[:operations] if args.key?(:operations)
          @original_id = args[:original_id] if args.key?(:original_id)
          @parent = args[:parent] if args.key?(:parent)
          @parking = args[:parking] if args.key?(:parking)
          @point = args[:point] if args.key?(:point)
          @political = args[:political] if args.key?(:political)
          @polygon = args[:polygon] if args.key?(:polygon)
          @polygon_for_display = args[:polygon_for_display] if args.key?(:polygon_for_display)
          @polyline = args[:polyline] if args.key?(:polyline)
          @pose = args[:pose] if args.key?(:pose)
          @preferred_viewport = args[:preferred_viewport] if args.key?(:preferred_viewport)
          @property_value_status = args[:property_value_status] if args.key?(:property_value_status)
          @protected_field_containers = args[:protected_field_containers] if args.key?(:protected_field_containers)
          @rank = args[:rank] if args.key?(:rank)
          @rank_details = args[:rank_details] if args.key?(:rank_details)
          @raw_gconcept_instance_container = args[:raw_gconcept_instance_container] if args.key?(:raw_gconcept_instance_container)
          @regulated_area = args[:regulated_area] if args.key?(:regulated_area)
          @related_border = args[:related_border] if args.key?(:related_border)
          @related_entrance = args[:related_entrance] if args.key?(:related_entrance)
          @related_feature = args[:related_feature] if args.key?(:related_feature)
          @related_terminal_point = args[:related_terminal_point] if args.key?(:related_terminal_point)
          @related_timezone = args[:related_timezone] if args.key?(:related_timezone)
          @restriction_group = args[:restriction_group] if args.key?(:restriction_group)
          @road_disruption = args[:road_disruption] if args.key?(:road_disruption)
          @road_monitor = args[:road_monitor] if args.key?(:road_monitor)
          @route = args[:route] if args.key?(:route)
          @school_district = args[:school_district] if args.key?(:school_district)
          @segment = args[:segment] if args.key?(:segment)
          @segment_path = args[:segment_path] if args.key?(:segment_path)
          @separated_claims = args[:separated_claims] if args.key?(:separated_claims)
          @sign = args[:sign] if args.key?(:sign)
          @signpost = args[:signpost] if args.key?(:signpost)
          @ski_boundary = args[:ski_boundary] if args.key?(:ski_boundary)
          @ski_lift = args[:ski_lift] if args.key?(:ski_lift)
          @ski_trail = args[:ski_trail] if args.key?(:ski_trail)
          @social_reference = args[:social_reference] if args.key?(:social_reference)
          @source_info = args[:source_info] if args.key?(:source_info)
          @source_tied_claims = args[:source_tied_claims] if args.key?(:source_tied_claims)
          @status = args[:status] if args.key?(:status)
          @storefront_geometry = args[:storefront_geometry] if args.key?(:storefront_geometry)
          @storefront_geometry_model = args[:storefront_geometry_model] if args.key?(:storefront_geometry_model)
          @synthetic_geometry = args[:synthetic_geometry] if args.key?(:synthetic_geometry)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
          @three_dim_model = args[:three_dim_model] if args.key?(:three_dim_model)
          @toll_cluster = args[:toll_cluster] if args.key?(:toll_cluster)
          @toll_path = args[:toll_path] if args.key?(:toll_path)
          @track = args[:track] if args.key?(:track)
          @transit_line = args[:transit_line] if args.key?(:transit_line)
          @transit_line_variant = args[:transit_line_variant] if args.key?(:transit_line_variant)
          @transit_station = args[:transit_station] if args.key?(:transit_station)
          @type = args[:type] if args.key?(:type)
          @vertical_ordering = args[:vertical_ordering] if args.key?(:vertical_ordering)
          @visualization_area = args[:visualization_area] if args.key?(:visualization_area)
          @water_removed_polygon = args[:water_removed_polygon] if args.key?(:water_removed_polygon)
          @website = args[:website] if args.key?(:website)
        end
      end
      
      # Metadata to track feature derivations and replacements. This is used to track
      # feature provenance (particularly for road segments).
      class GeostoreFeatureReplacementInfoProto
        include Google::Apis::Core::Hashable
      
        # This feature was created to replace other features that are referenced by this
        # field.
        # Corresponds to the JSON property `derivedFrom`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :derived_from
      
        # This feature was replaced by other features that are referenced by this this
        # field.
        # Corresponds to the JSON property `replacedBy`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :replaced_by
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @derived_from = args[:derived_from] if args.key?(:derived_from)
          @replaced_by = args[:replaced_by] if args.key?(:replaced_by)
        end
      end
      
      # Internal field metadata. This part is not exposed to downstream consumers of
      # the repository (read-only clients) but is available to upstream providers to
      # the repository (read-write clients).
      class GeostoreFieldMetadataProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `internal`
        # @return [Google::Apis::CivicinfoV2::GeostoreInternalFieldMetadataProto]
        attr_accessor :internal
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @internal = args[:internal] if args.key?(:internal)
        end
      end
      
      # 
      class GeostoreFieldProvenance
        include Google::Apis::Core::Hashable
      
        # Represents all fields for which this SourceInfo is valid. NOTE: Field paths
        # are rooted at FeatureProto level.
        # Corresponds to the JSON property `fieldPath`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreStableFieldPathProto>]
        attr_accessor :field_path
      
        # This is a minimal version of SourceInfoProto.
        # Corresponds to the JSON property `provenance`
        # @return [Google::Apis::CivicinfoV2::GeostoreProvenanceProto]
        attr_accessor :provenance
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @field_path = args[:field_path] if args.key?(:field_path)
          @provenance = args[:provenance] if args.key?(:provenance)
        end
      end
      
      # Proto used to represent rights for a feature property id. See go/geo-rights
      # for more details. NOTE: Use google3/geostore/provenance/public/rights.h or
      # google3/java/com/google/geostore/provenance/rights/Rights.java instead of
      # accessing this proto directly.
      class GeostoreFieldWithRightsProto
        include Google::Apis::Core::Hashable
      
        # **DEPRECATED** Never set.
        # Corresponds to the JSON property `attributeId`
        # @return [String]
        attr_accessor :attribute_id
      
        # Message to represent a "feature property" as an abstract construct. Most
        # feature properties are mapped one to one with the EditProto field types.
        # However in some cases the EditProto field type granularity is too coarse to
        # support use-cases that rely on feature properties (such as per-value rights
        # tracking). When that is the case, the feature property is augmented with a
        # secondary field.
        # Corresponds to the JSON property `featurePropertyId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto]
        attr_accessor :feature_property_id
      
        # **DEPRECATED** The field type for which this entry tracks rights. There may be
        # multiple entries for the same field type - prefer feature_property_id to
        # uniquely identify a particular entry.
        # Corresponds to the JSON property `fieldType`
        # @return [Fixnum]
        attr_accessor :field_type
      
        # The minimum rights level among all current values for this feature property id.
        # Corresponds to the JSON property `minRightsLevel`
        # @return [String]
        attr_accessor :min_rights_level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attribute_id = args[:attribute_id] if args.key?(:attribute_id)
          @feature_property_id = args[:feature_property_id] if args.key?(:feature_property_id)
          @field_type = args[:field_type] if args.key?(:field_type)
          @min_rights_level = args[:min_rights_level] if args.key?(:min_rights_level)
        end
      end
      
      # Wrapper to hold data related to a lane’s track, extendable for future data.
      class GeostoreFlowLineProto
        include Google::Apis::Core::Hashable
      
        # RESERVED
        # Corresponds to the JSON property `curvature`
        # @return [Google::Apis::CivicinfoV2::GeostoreCurvatureProto]
        attr_accessor :curvature
      
        # 
        # Corresponds to the JSON property `track`
        # @return [Google::Apis::CivicinfoV2::GeostoreTrackProto]
        attr_accessor :track
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @curvature = args[:curvature] if args.key?(:curvature)
          @track = args[:track] if args.key?(:track)
        end
      end
      
      # Example: the choice of chicken, beef, or tofu for the Thai Basil dish. Each
      # option would have its own name, price, allergen info, etc. Note: This proto
      # stores both food and service items despite the name.
      class GeostoreFoodMenuItemOptionProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `allergenAbsent`
        # @return [Array<String>]
        attr_accessor :allergen_absent
      
        # 
        # Corresponds to the JSON property `allergenPresent`
        # @return [Array<String>]
        attr_accessor :allergen_present
      
        # 
        # Corresponds to the JSON property `calories`
        # @return [Fixnum]
        attr_accessor :calories
      
        # Ingredients of the food dish option.
        # Corresponds to the JSON property `ingredients`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreIngredient>]
        attr_accessor :ingredients
      
        # Photos of the food dish option.
        # Corresponds to the JSON property `media`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreMediaItemProto>]
        attr_accessor :media
      
        # The repeated name_info field here is for item options with names or
        # descriptions listed in multiple languages. When an item option has no names or
        # descriptions, the size of the repeated field name_info may be 0. For example,
        # when a food menu item does not have multiple options, the item option proto is
        # used only to specify price and nutritional information, so it will not have a
        # name_info field. There should be at most one name_info for any given language.
        # Corresponds to the JSON property `nameInfo`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto>]
        attr_accessor :name_info
      
        # This message represents nutrition facts for a food dish.
        # Corresponds to the JSON property `nutritionFacts`
        # @return [Google::Apis::CivicinfoV2::GeostorePriceInfoFoodNutritionFacts]
        attr_accessor :nutrition_facts
      
        # This message denotes the serving portion size of a food dish.
        # Corresponds to the JSON property `portionSize`
        # @return [Google::Apis::CivicinfoV2::GeostorePortionSize]
        attr_accessor :portion_size
      
        # Methods on how the food dish option is prepared.
        # Corresponds to the JSON property `preparationMethods`
        # @return [Array<String>]
        attr_accessor :preparation_methods
      
        # This message represents a price range of an attribute. The meaning of the
        # price bounds is domain specific. But mainly they are soft bounds for a normal
        # usage. E.g. "restaurant prices" are subject to a higher level of "soft" bounds
        # than "museum admission price" NOTE: In the future, it could be useful to have
        # a 'factor' field. For example, if you get billed per 2 hours or per 30 minutes.
        # Corresponds to the JSON property `price`
        # @return [Google::Apis::CivicinfoV2::GeostorePriceRangeProto]
        attr_accessor :price
      
        # 
        # Corresponds to the JSON property `restriction`
        # @return [Array<String>]
        attr_accessor :restriction
      
        # Number of people can be served by this food dish option.
        # Corresponds to the JSON property `servesNumPeople`
        # @return [Fixnum]
        attr_accessor :serves_num_people
      
        # 
        # Corresponds to the JSON property `spiciness`
        # @return [String]
        attr_accessor :spiciness
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allergen_absent = args[:allergen_absent] if args.key?(:allergen_absent)
          @allergen_present = args[:allergen_present] if args.key?(:allergen_present)
          @calories = args[:calories] if args.key?(:calories)
          @ingredients = args[:ingredients] if args.key?(:ingredients)
          @media = args[:media] if args.key?(:media)
          @name_info = args[:name_info] if args.key?(:name_info)
          @nutrition_facts = args[:nutrition_facts] if args.key?(:nutrition_facts)
          @portion_size = args[:portion_size] if args.key?(:portion_size)
          @preparation_methods = args[:preparation_methods] if args.key?(:preparation_methods)
          @price = args[:price] if args.key?(:price)
          @restriction = args[:restriction] if args.key?(:restriction)
          @serves_num_people = args[:serves_num_people] if args.key?(:serves_num_people)
          @spiciness = args[:spiciness] if args.key?(:spiciness)
        end
      end
      
      # A food menu item must have a name although it can have multiple names in
      # different languages. Example: Thai Basil. Price for this item is specified in
      # the item_option field. Since the price of an item may be unknown, e.g.
      # seasonal price, there is nothing that requires an item_option to be present in
      # the FoodMenuItemProto.
      class GeostoreFoodMenuItemProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `itemOption`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFoodMenuItemOptionProto>]
        attr_accessor :item_option
      
        # The repeated name_info field is for items listed in multiple languages.
        # Corresponds to the JSON property `nameInfo`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto>]
        attr_accessor :name_info
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @item_option = args[:item_option] if args.key?(:item_option)
          @name_info = args[:name_info] if args.key?(:name_info)
        end
      end
      
      # A GConceptInstanceProto contains a GConceptID (which is the unique identifier
      # of a GConcept, a category in the Geo Ontology).
      class GeostoreGConceptInstanceProto
        include Google::Apis::Core::Hashable
      
        # The unique identifier of a GConcept (e.g. "gcid:railway").
        # Corresponds to the JSON property `gconceptId`
        # @return [String]
        attr_accessor :gconcept_id
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # The relative prominence of this category to this feature according to the data
        # provider, as one of the values from the enum above. Prominence is a measure of
        # how well the given GConcept describes the feature. An example is a gas station
        # with convenience store and ATM. All three GConcepts are very relevant, but the
        # gas_station GConcept is the most prominent. If the prominence of this GConcept
        # is unknown, this field should not be set.
        # Corresponds to the JSON property `prominence`
        # @return [String]
        attr_accessor :prominence
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gconcept_id = args[:gconcept_id] if args.key?(:gconcept_id)
          @metadata = args[:metadata] if args.key?(:metadata)
          @prominence = args[:prominence] if args.key?(:prominence)
        end
      end
      
      # A GELFS ID for a location. NOTE: Hubject and Nobil feeds also use this message
      # to store location IDs, even though they do not currently use the GELFS format.
      # See b/482113813#comment4 for more information.
      class GeostoreGelfsLocationIdProto
        include Google::Apis::Core::Hashable
      
        # The ISO 3166-1 alpha-2 country code of the location.
        # Corresponds to the JSON property `countryCode`
        # @return [String]
        attr_accessor :country_code
      
        # Unique ID for the entity (station or charger) within the feed.
        # Corresponds to the JSON property `locationId`
        # @return [String]
        attr_accessor :location_id
      
        # The identifier of the source feed for this GELFS location ID. Provider IDs are
        # assigned to feeds as part of GELFS feed onboarding.
        # Corresponds to the JSON property `providerId`
        # @return [String]
        attr_accessor :provider_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_code = args[:country_code] if args.key?(:country_code)
          @location_id = args[:location_id] if args.key?(:location_id)
          @provider_id = args[:provider_id] if args.key?(:provider_id)
        end
      end
      
      # Representation of geometry including geometric primitives which are used as
      # building blocks to construct geometries of varying complexity. Geometries vary
      # both in type and in level-of-detail, enabling representation of any shape at
      # any level of granularity. All geometries are ultimately composed of `
      # MultiPoint`s, which reference the actual vertices. Only linear and planar
      # shapes are allowed, no curves or parametric surfaces.
      class GeostoreGeometry
        include Google::Apis::Core::Hashable
      
        # Level-of-detail (LoD) indicates how intricate the geometric representation is.
        # May be a single digit per CityGML standards or X.Y per TU Delft (visual
        # depiction at https://3d.bk.tudelft.nl/lod/). `CityObject`s may have multiple
        # geometries with the same LoD.
        # Corresponds to the JSON property `lod`
        # @return [String]
        attr_accessor :lod
      
        # A single line, loop, or set of points.
        # Corresponds to the JSON property `multipoint`
        # @return [Google::Apis::CivicinfoV2::GeostoreMultiPoint]
        attr_accessor :multipoint
      
        # A collection of arbitrary surfaces that have no prescribed topological
        # relationship.
        # Corresponds to the JSON property `multisurface`
        # @return [Google::Apis::CivicinfoV2::GeostoreMultiSurface]
        attr_accessor :multisurface
      
        # Predefined semantics that may be referenced from geometric primitives.
        # Corresponds to the JSON property `semantics`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreSemantic>]
        attr_accessor :semantics
      
        # A 3D shape, composed of a watertight exterior shell with optional interior
        # watertight shells.
        # Corresponds to the JSON property `solid`
        # @return [Google::Apis::CivicinfoV2::GeostoreSolid]
        attr_accessor :solid
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @lod = args[:lod] if args.key?(:lod)
          @multipoint = args[:multipoint] if args.key?(:multipoint)
          @multisurface = args[:multisurface] if args.key?(:multisurface)
          @semantics = args[:semantics] if args.key?(:semantics)
          @solid = args[:solid] if args.key?(:solid)
        end
      end
      
      # Encapsulates all the features which, together, define the geometry of a
      # feature. This happens by: 1. taking the union of all polygons of features
      # referenced in includes_geometry_of 2. subtracting the polygons of all the
      # features referenced in excludes_geometry_of
      class GeostoreGeometryComposition
        include Google::Apis::Core::Hashable
      
        # Features whose geometry to exclude while composing the geometry of this
        # feature.
        # Corresponds to the JSON property `excludesGeometryOf`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :excludes_geometry_of
      
        # Features whose geometry to include while composing the geometry of this
        # feature.
        # Corresponds to the JSON property `includesGeometryOf`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :includes_geometry_of
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @excludes_geometry_of = args[:excludes_geometry_of] if args.key?(:excludes_geometry_of)
          @includes_geometry_of = args[:includes_geometry_of] if args.key?(:includes_geometry_of)
        end
      end
      
      # A Geometry Store ID and the geometry materialized from the record associated
      # with that ID.
      class GeostoreGeometryStoreReferenceProto
        include Google::Apis::Core::Hashable
      
        # Geometry (in STGeography format) materialized from the footprint field of the
        # Geometry Store record associated with the geometry_id referenced above.
        # Corresponds to the JSON property `footprint`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :footprint
      
        # CityJsonProto is a custom proto representation of the portion of the CityJSON
        # spec (https://www.cityjson.org/) relevant to internal projects. See go/
        # cityjsonproto-design for more information about the modeling and design
        # decisions implemented here. LINT.IfChange
        # Corresponds to the JSON property `geometry`
        # @return [Google::Apis::CivicinfoV2::GeostoreCityJsonProto]
        attr_accessor :geometry
      
        # The ID of a record in the Geometry Store. This is internalized within MapFacts
        # and not exposed to clients.
        # Corresponds to the JSON property `geometryId`
        # @return [String]
        attr_accessor :geometry_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @footprint = args[:footprint] if args.key?(:footprint)
          @geometry = args[:geometry] if args.key?(:geometry)
          @geometry_id = args[:geometry_id] if args.key?(:geometry_id)
        end
      end
      
      # Geopolitical (unsimplified) polygons for a feature for different geopolitical
      # use cases. See go/unsimplified-poly.
      class GeostoreGeopoliticalGeometryProto
        include Google::Apis::Core::Hashable
      
        # A general non-self-intersecting spherical polygon, consisting of one or more
        # loops defining multiple disconnected regions possibly with holes. All loops
        # should be oriented CCW around the region they define. This applies to the
        # exterior loop(s) as well as any holes. Within MapFacts (and underlying
        # infrastructure) the data fields may be replaced by a single shape_id stored in
        # internal_feature. Any such PolygonProtos shouldn't be expected to work with
        # public functions in //geostore/base/public/polygon.h.
        # Corresponds to the JSON property `restOfWorldPolygon`
        # @return [Google::Apis::CivicinfoV2::GeostorePolygonProto]
        attr_accessor :rest_of_world_polygon
      
        # A general non-self-intersecting spherical polygon, consisting of one or more
        # loops defining multiple disconnected regions possibly with holes. All loops
        # should be oriented CCW around the region they define. This applies to the
        # exterior loop(s) as well as any holes. Within MapFacts (and underlying
        # infrastructure) the data fields may be replaced by a single shape_id stored in
        # internal_feature. Any such PolygonProtos shouldn't be expected to work with
        # public functions in //geostore/base/public/polygon.h.
        # Corresponds to the JSON property `selfPolygon`
        # @return [Google::Apis::CivicinfoV2::GeostorePolygonProto]
        attr_accessor :self_polygon
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @rest_of_world_polygon = args[:rest_of_world_polygon] if args.key?(:rest_of_world_polygon)
          @self_polygon = args[:self_polygon] if args.key?(:self_polygon)
        end
      end
      
      # This protocol buffer is used to store geopolitical information about the
      # feature that override the base state of the feature. For example, the name of
      # the feature from different regions' POV. This protocol buffer can be used on
      # any feature involved in a geopolitical situation and is not limited to
      # TYPE_POLITICAL features.
      class GeostoreGeopoliticalProto
        include Google::Apis::Core::Hashable
      
        # If present, some aspect of this feature (usually name or geometry) can signify
        # ownership of the area by the region specified. The string, if present, will be
        # a region code. E.g., suppose a TYPE_POSTAL_CODE feature has a Russian format
        # in Crimea (which is disputed by Ukraine), then this field would be set to "RU".
        # Corresponds to the JSON property `conveysAttributionTo`
        # @return [String]
        attr_accessor :conveys_attribution_to
      
        # Any specific handling of this feature's name from different regions' POVs.
        # This field can only contain up to one name per region/language combination (
        # each of which would be a separate RegionSpecificNameProto).
        # Corresponds to the JSON property `regionSpecificName`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRegionSpecificNameProto>]
        attr_accessor :region_specific_name
      
        # Adjustments to the base polygon of this feature to construct a region-specific
        # view. In general, this field is edited only by go/mf-triggers based on the
        # data written to regional_polygon_composing_claims. This field should only be
        # directly edited if there are region-specific adjustments that cannot be
        # represented using the geometry of this feature's claims, but note that
        # anything written to this field will be overwritten by go/mf-triggers if
        # regional_polygon_composing_claims is ever edited. See go/geopolitical-geometry-
        # schema for more information.
        # Corresponds to the JSON property `regionalPolygonAdjustment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRegionalPolygonAdjustmentProto>]
        attr_accessor :regional_polygon_adjustment
      
        # Feature's claim(s) which compose the region-specific polygon. This composition
        # will be used by go/mf-triggers to compose the specified region's view of this
        # feature's geometry. The difference between that polygon and this feature's
        # base polygon will be stored in regional_polygon_adjustment below. Edits to
        # this field will overwrite anything already stored in
        # regional_polygon_adjustment. See go/geopolitical-geometry-schema for more
        # information.
        # Corresponds to the JSON property `regionalPolygonComposingClaims`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRegionalPolygonComposingClaimsProto>]
        attr_accessor :regional_polygon_composing_claims
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @conveys_attribution_to = args[:conveys_attribution_to] if args.key?(:conveys_attribution_to)
          @region_specific_name = args[:region_specific_name] if args.key?(:region_specific_name)
          @regional_polygon_adjustment = args[:regional_polygon_adjustment] if args.key?(:regional_polygon_adjustment)
          @regional_polygon_composing_claims = args[:regional_polygon_composing_claims] if args.key?(:regional_polygon_composing_claims)
        end
      end
      
      # The grade level of a segment represents the relative altitude of the segment
      # at a particular point along the segment. This level is in relation to other
      # segments at the same point. For example, you might have a freeway at level = 0
      # and an overpass at level = 2. Vertical segments are represented by a polyline
      # containing only 1 vertex and exactly two grade_level in segment.proto whose
      # indices are 0. grade_level(0) represents the relative height at the start
      # point of the segments, and grade_level(1) represents the one at the end point.
      class GeostoreGradeLevelProto
        include Google::Apis::Core::Hashable
      
        # The index of the point along the segment, where 0 is the starting point. This
        # means that the index of a point along a segment and its sibling will be
        # different.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        # The grade level of the indexed point. The grade level can be thought of as a
        # relative vertical ordering with respect to other segments at the same point,
        # where larger/more positive numbers are "higher". Negative grade level values
        # are allowed and are typically used for points below grade level (0 is a common
        # choice to represent the level of points at the ground level). For vertical
        # segments, the height, i.e. the vertical length, is represented by difference
        # of levels in millimeters. For example, feature.segment().grade_level(0).level()
        # == 0 and feature.segment().grade_level(1).level() == 5000, then the length of
        # the vertical segment feature is 5000 millimeters (5 meters).
        # Corresponds to the JSON property `level`
        # @return [Fixnum]
        attr_accessor :level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @index = args[:index] if args.key?(:index)
          @level = args[:level] if args.key?(:level)
        end
      end
      
      # Represents HTML text associated with a feature.
      class GeostoreHtmlTextProto
        include Google::Apis::Core::Hashable
      
        # Zero or more texts of the specified type, in various languages. If this is a
        # HTML_DESCRIPTION blob then these texts would hold the description in English,
        # German, and so forth. The text is an HTML fragment, not a full page. The
        # fragment should be suitable for including in a DIV. It must have balanced HTML
        # tags. It may use HTML's "class" attributes to assign classes to HTML elements.
        # This allows the HTML to be formatted by an (external) style sheet. The HTML
        # should not have embedded style sheet definitions, nor should it have embedded
        # JavaScript.
        # Corresponds to the JSON property `text`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto>]
        attr_accessor :text
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @text = args[:text] if args.key?(:text)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # 
      class GeostoreIndexedComponentProto
        include Google::Apis::Core::Hashable
      
        # Portion of the segment referenced above that should be used to construct this
        # median's polygon loop, in the following order: 1. begin_fraction, converted to
        # a vertex along the segment's polyline (either an existing vertex or a newly
        # calculated one) 2. each of the segment's vertices that corresponds to a
        # fraction > begin_fraction and < end_fraction. 3. end_fraction, if different
        # from begin_fraction, converted to a vertex along the segment's polyline (
        # either an existing vertex or a newly calculated one). To add a single point
        # from the segment, set begin_fraction and end_fraction to the same value. To
        # add all of the segment's vertices, set the fractions to [0, 1].
        # Corresponds to the JSON property `beginFraction`
        # @return [Float]
        attr_accessor :begin_fraction
      
        # 
        # Corresponds to the JSON property `endFraction`
        # @return [Float]
        attr_accessor :end_fraction
      
        # The order of this segment's vertices in the median's polygon loop.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `segment`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :segment
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @begin_fraction = args[:begin_fraction] if args.key?(:begin_fraction)
          @end_fraction = args[:end_fraction] if args.key?(:end_fraction)
          @index = args[:index] if args.key?(:index)
          @segment = args[:segment] if args.key?(:segment)
        end
      end
      
      # A /geo/type/toll_cluster and its position along a toll path.
      class GeostoreIndexedTollCluster
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `cluster`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :cluster
      
        # The position along the path where this cluster appears.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster = args[:cluster] if args.key?(:cluster)
          @index = args[:index] if args.key?(:index)
        end
      end
      
      # Inferred geometry defines the geometry of a feature as the union or exclusion
      # of the geometry of other features. For instance, the geometry of a timezone
      # can be specified as the union of all the countries it applies to. In this
      # scenario, the timezone will can be considered a "composite feature", while the
      # countries are its "composing features". A composite feature must have a
      # bidirectional reference between itself and all its composing features. A
      # composite feature refers to its composing features via `geometry_composition`,
      # while the composing features must refer back to the composing feature via `
      # defines_geometry_for`. See: go/inferred-geometry and go/geo-schema:composite-
      # geometry-editor for more details.
      class GeostoreInferredGeometryProto
        include Google::Apis::Core::Hashable
      
        # Features whose geometry depends on this feature's geometry.
        # Corresponds to the JSON property `definesGeometryFor`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :defines_geometry_for
      
        # Encapsulates all the features which, together, define the geometry of a
        # feature. This happens by: 1. taking the union of all polygons of features
        # referenced in includes_geometry_of 2. subtracting the polygons of all the
        # features referenced in excludes_geometry_of
        # Corresponds to the JSON property `geometryComposition`
        # @return [Google::Apis::CivicinfoV2::GeostoreGeometryComposition]
        attr_accessor :geometry_composition
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @defines_geometry_for = args[:defines_geometry_for] if args.key?(:defines_geometry_for)
          @geometry_composition = args[:geometry_composition] if args.key?(:geometry_composition)
        end
      end
      
      # This message denotes an ingredient information of a food dish.
      class GeostoreIngredient
        include Google::Apis::Core::Hashable
      
        # The repeated name_info field is for the ingredient in multiple languages.
        # Corresponds to the JSON property `nameInfo`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto>]
        attr_accessor :name_info
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name_info = args[:name_info] if args.key?(:name_info)
        end
      end
      
      # InternalFeatureProto represents fields for data that are more about other data
      # within the FeatureProto than about the feature itself. This could be data that'
      # s set by editors directly(ish) (e.g. trust or rights data), or data set
      # internally by MapFacts based on other data (e.g. polygon shape IDs).
      class GeostoreInternalFeatureProto
        include Google::Apis::Core::Hashable
      
        # A unique identifier for this feature's polygon data which is being held
        # externally in Shapestore (see go/shapestore).
        # Corresponds to the JSON property `polygonShapeId`
        # @return [String]
        attr_accessor :polygon_shape_id
      
        # Handles for protected fields stored in MapFacts external feature data table.
        # Must be sorted to ensure stable representation.
        # Corresponds to the JSON property `protectedFieldHandles`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreProtectedFieldHandleProto>]
        attr_accessor :protected_field_handles
      
        # A unique identifier for this feature's rest-of-world view polygon data which
        # is being held externally in Shapestore (see go/shapestore). This is part of
        # the feature's geopolitical geometry.
        # Corresponds to the JSON property `restOfWorldPolygonShapeId`
        # @return [String]
        attr_accessor :rest_of_world_polygon_shape_id
      
        # Proto used to represent rights for FeatureProto. See go/geo-rights for more
        # details. NOTE: Use google3/geostore/provenance/public/rights.h or google3/java/
        # com/google/geostore/provenance/rights/Rights.java instead of accessing this
        # proto directly.
        # Corresponds to the JSON property `rightsStatus`
        # @return [Google::Apis::CivicinfoV2::GeostoreRightsStatusProto]
        attr_accessor :rights_status
      
        # A unique identifier for this feature's self view polygon data which is being
        # held externally in Shapestore (see go/shapestore). This is part of the feature'
        # s geopolitical geometry.
        # Corresponds to the JSON property `selfPolygonShapeId`
        # @return [String]
        attr_accessor :self_polygon_shape_id
      
        # A unique identifier for this feature's water-removed polygon data which is
        # being held externally in Shapestore (see go/shapestore).
        # Corresponds to the JSON property `waterRemovedPolygonShapeId`
        # @return [String]
        attr_accessor :water_removed_polygon_shape_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @polygon_shape_id = args[:polygon_shape_id] if args.key?(:polygon_shape_id)
          @protected_field_handles = args[:protected_field_handles] if args.key?(:protected_field_handles)
          @rest_of_world_polygon_shape_id = args[:rest_of_world_polygon_shape_id] if args.key?(:rest_of_world_polygon_shape_id)
          @rights_status = args[:rights_status] if args.key?(:rights_status)
          @self_polygon_shape_id = args[:self_polygon_shape_id] if args.key?(:self_polygon_shape_id)
          @water_removed_polygon_shape_id = args[:water_removed_polygon_shape_id] if args.key?(:water_removed_polygon_shape_id)
        end
      end
      
      # 
      class GeostoreInternalFieldMetadataProto
        include Google::Apis::Core::Hashable
      
        # Whether or not the piece of data has been generated automatically (i.e., by a
        # bot/automated process based on heuristics/algorithms rather than coming as a
        # fact set by some human user or data provider based on their knowledge). Note
        # that this does NOT imply that the value was set as a result of a bot operation
        # on the repository, since it is conceivable to use a bot/automated process
        # simply as a way of convenience to ingest large amount of canonical/ground
        # truth data.
        # Corresponds to the JSON property `isAuto`
        # @return [Boolean]
        attr_accessor :is_auto
        alias_method :is_auto?, :is_auto
      
        # Information about the source providing the piece of data this metadata is
        # attached to.
        # Corresponds to the JSON property `sourceSummary`
        # @return [Google::Apis::CivicinfoV2::GeostoreInternalSourceSummaryProto]
        attr_accessor :source_summary
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_auto = args[:is_auto] if args.key?(:is_auto)
          @source_summary = args[:source_summary] if args.key?(:source_summary)
        end
      end
      
      # Internal-only proto used to express additional information about segments.
      # This is intended for communicating extra information between editing clients
      # and the repository, and should not be used by or visible to clients. WARNING -
      # if you add new fields to InternalSegmentProto, make sure that java/com/google/
      # geostore/base/SegmentMerger.java is aware of them.
      class GeostoreInternalSegmentProto
        include Google::Apis::Core::Hashable
      
        # The set of restrictions that apply to this segment; these are actually *
        # POSITIVE* restrictions, i.e. they are known to be allowed.
        # Corresponds to the JSON property `travelAllowance`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRestrictionProto>]
        attr_accessor :travel_allowance
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @travel_allowance = args[:travel_allowance] if args.key?(:travel_allowance)
        end
      end
      
      # 
      class GeostoreInternalSourceSummaryProto
        include Google::Apis::Core::Hashable
      
        # Within the above provider, the dataset from which this piece of data was
        # generated. For fields that are auto-generated the "dataset" is likely to be
        # some algorithm's or program's name. Similar to SourceInfoProto.dataset but
        # with the difference that it is required to always be set. Providers that don't
        # have a concept of dataset may use "default".
        # Corresponds to the JSON property `dataset`
        # @return [String]
        attr_accessor :dataset
      
        # The data provider from which this piece of data was generated. Equivalent to
        # SourceInfoProto.provider in the public schema.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataset = args[:dataset] if args.key?(:dataset)
          @provider = args[:provider] if args.key?(:provider)
        end
      end
      
      # A group of intersections that a user is likely to perceive as a single
      # intersection. The user's concept of a real-world intersection includes turn
      # lanes or a whole roundabout (a logical intersection). For the purposes of
      # modeling turn restrictions and lane connections, a smaller grouping is needed
      # to model the "core" part of the intersection where there are no lane markings.
      # This is called a core or artifact group. An intersection group must contain at
      # least two intersections or add some information (e.g. a name or a polygon)
      # compared to the intersection itself, or else must not exist. The standard
      # feature properties are interpreted as follows: name - Can be used to specify
      # any "special" names associated with this intersection (e.g. Reads Corner
      # intersection, PEI, Canada). Intersections that are named according to their
      # cross streets do not need to specify this field, since this can be determined
      # by looking at the routes associated with each segment. address - This should
      # always be empty. point - Specifies the center of the intersection. This is
      # basically the point where the intersection name should be rendered. Can be
      # omitted in favor of a polygon. polyline - This should always be empty. polygon
      # - Specifies the two-dimensional extent of the intersection. This may
      # substitute to the point field, though having a center set is desirable in this
      # case. child - This should always be empty. For more, see go/geo-schema-
      # reference:intersection-groups.
      class GeostoreIntersectionGroupProto
        include Google::Apis::Core::Hashable
      
        # All artifact intersection groups that are in this logical group.
        # Corresponds to the JSON property `childGroup`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :child_group
      
        # 
        # Corresponds to the JSON property `groupType`
        # @return [String]
        attr_accessor :group_type
      
        # The list of TYPE_INTERSECTION features that form this intersection group, but
        # are NOT in any of this group's child groups. This could be an empty list,
        # though that is sub-optimal. Even an empty list would allow the paint team to
        # draw a label for a named intersection, but a non-empty list would, for example,
        # enable PathFinder to generate better directions. Each of the
        # TYPE_INTERSECTION feature referred here must refer back to this feature in its
        # IntersectionProto.
        # Corresponds to the JSON property `intersection`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :intersection
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `parentGroup`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :parent_group
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @child_group = args[:child_group] if args.key?(:child_group)
          @group_type = args[:group_type] if args.key?(:group_type)
          @intersection = args[:intersection] if args.key?(:intersection)
          @parent_group = args[:parent_group] if args.key?(:parent_group)
        end
      end
      
      # A TYPE_INTERSECTION feature represents a common endpoint of one or more
      # segments in a transportation network at which the segments are connected. An
      # intersection in the real world may be more complicated than that (e.g.,
      # comprise multiple segment endpoints or have extra attributes), which can be
      # modeled with an additional TYPE_INTERSECTION_GROUP feature, if needed (see
      # intersectiongroup.proto). The standard feature properties are interpreted as
      # follows: name - This should always be empty. Intersections that have a "
      # special" name (e.g. Reads Corner intersection, PEI, Canada) should point to a
      # separate TYPE_INTERSECTION_GROUP feature that captures it. Intersections which
      # are named according to their cross streets do not need this requirement, since
      # their name can be determined by looking at the routes associated with each
      # segment. address - This should always be empty. point - Specifies the center
      # of the intersection. This should be the last vertex of all the segments which
      # terminate at this intersection. polyline - This should always be empty.
      # polygon - This should always be empty. child - This should always be empty.
      class GeostoreIntersectionProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `intersectionGroup`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :intersection_group
      
        # RESERVED
        # Corresponds to the JSON property `outSegment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :out_segment
      
        # The list of segments that terminate at this intersection, in any order. Note
        # that all segments are directed towards the intersection, i.e. their endpoints
        # indicate what sort of intersection this is. This should not be empty because
        # an intersection with no associated segment is meaningless.
        # Corresponds to the JSON property `segment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :segment
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `tollCluster`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :toll_cluster
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @intersection_group = args[:intersection_group] if args.key?(:intersection_group)
          @out_segment = args[:out_segment] if args.key?(:out_segment)
          @segment = args[:segment] if args.key?(:segment)
          @toll_cluster = args[:toll_cluster] if args.key?(:toll_cluster)
        end
      end
      
      # An intersection traversal represents any number of segment transitions across
      # a single intersection or intersection group. In the former case, each '
      # from_segment' must terminate at the same intersection and each 'to_segment'
      # must start from that same intersection. In the latter case, the intersection
      # group must be specified and each 'from_segment' must enter the same
      # intersection group and each 'to_segment' must exit the same intersection group.
      # These FeatureId fields are repeated so that in cases where there are heavily
      # overlapping sets for forbidden transitions we can express them as succinctly
      # as possible. For example, if one can't transition from segment A or B to
      # segment C or D (in any combination), then this would have from_segment=`A,B`
      # and to_segment=`C,D`.
      class GeostoreIntersectionTraversalProto
        include Google::Apis::Core::Hashable
      
        # The segment(s) from which the traveler would be traveling. Must have at least
        # one value.
        # Corresponds to the JSON property `fromSegment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :from_segment
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `intersectionGroup`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :intersection_group
      
        # The segment(s) to which the traveler can't travel from *any* of the given
        # from_segment segments. Must have at least one value.
        # Corresponds to the JSON property `toSegment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :to_segment
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @from_segment = args[:from_segment] if args.key?(:from_segment)
          @intersection_group = args[:intersection_group] if args.key?(:intersection_group)
          @to_segment = args[:to_segment] if args.key?(:to_segment)
        end
      end
      
      # 
      class GeostoreJobMetadata
        include Google::Apis::Core::Hashable
      
        # Describes how much time the service is going to take, e.g. how long it takes
        # to do a haircut. Value of seconds must be from +60 (1 min) to +31,536,000 (365
        # days) inclusive. Value of nanos must be zero.
        # Corresponds to the JSON property `duration`
        # @return [String]
        attr_accessor :duration
      
        # Represents the name of a potential grouping of items. For TYPE_JOB, this is
        # the category names of the categories that a user picked this job type from at
        # the time of input.
        # Corresponds to the JSON property `jobRelatedCategories`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreJobRelatedCategory>]
        attr_accessor :job_related_categories
      
        # Unique identifier for a job. This is required for standard jobs and blank for
        # free-form jobs. Job type ids are prefixed with "job_type_id:". Notice this is
        # a unique string representation of a job across languages. E.g., “job_type_id:
        # air_duct_repair”. The existence of a job_type_id means the job type is a
        # standard one, and has a corresponding entry in the Standard Jobs Taxonomy.
        # Corresponds to the JSON property `jobTypeId`
        # @return [String]
        attr_accessor :job_type_id
      
        # Represents the MID corresponding to the job_category entity in the Knowledge
        # Graph. For example, job_type_id="job_type_id:install_faucet", job_type_mid="/g/
        # 11hzzxjv3f".
        # Corresponds to the JSON property `jobTypeMid`
        # @return [String]
        attr_accessor :job_type_mid
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration = args[:duration] if args.key?(:duration)
          @job_related_categories = args[:job_related_categories] if args.key?(:job_related_categories)
          @job_type_id = args[:job_type_id] if args.key?(:job_type_id)
          @job_type_mid = args[:job_type_mid] if args.key?(:job_type_mid)
        end
      end
      
      # This is the category that a user picked this job type from at the time of
      # input. The field serves two purposes: 1) The name is used in consumer surface
      # similar to the heading name today (i.e., grouping jobs under the category. 2)
      # The gcid is needed mainly for free-formed entries, for which GMB needs to map
      # them to corresponding categories in the frontend, if applicable. Notice that
      # the name and the id are both not expected to be in sync with gcid deprecation
      # or location category change per product decision. In other words, they are not
      # guaranteed to stay in sync, only guaranteed true at time of creation.
      class GeostoreJobRelatedCategory
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `gcid`
        # @return [String]
        attr_accessor :gcid
      
        # 
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Category name in the primary language of the feature. Generally intended to be
        # used as a fallback when we are unable to fetch the name in the user's language.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcid = args[:gcid] if args.key?(:gcid)
          @language = args[:language] if args.key?(:language)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # The reference to an entity in the KnowledgeGraph. For details on the
      # KnowledgeGraph see http://goto/kg.
      class GeostoreKnowledgeGraphReferenceProto
        include Google::Apis::Core::Hashable
      
        # KG Identifier (MID). For details, see http://go/ke-bg-knowledge-graph#mids.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
        end
      end
      
      # Holds information about the broad category of land use applicable to a feature:
      # residential, commercial, or mixed. For more info, view go/
      # building_usage_one_pager.
      class GeostoreLandUseProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `landUseCategory`
        # @return [String]
        attr_accessor :land_use_category
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @land_use_category = args[:land_use_category] if args.key?(:land_use_category)
        end
      end
      
      # This protocol buffer represents the association between a segment and a
      # landmark feature. Notes: - References to TYPE_SEGMENT features should always
      # point to the even sibling. - Self-references are allowed but the referencing
      # segment's sibling is required to have a self-reference as well (the above
      # requirement to always reference the even sibling still applies).
      class GeostoreLandmarkReferenceProto
        include Google::Apis::Core::Hashable
      
        # The type of the landmark feature. Allowed types: - TYPE_CARTOGRAPHIC e.g. a
        # putting green or water hazard - TYPE_COMPOUND e.g. - the Empire state building
        # (TYPE_COMPOUND_BUILDING) - a park (TYPE_COMPOUND_GROUNDS) - a section of a
        # retail store (TYPE_COMPOUND_SECTION) - TYPE_ESTABLISHMENT e.g. - the Eiffel
        # Tower (TYPE_ESTABLISHMENT_BUILDING) - a sports field (
        # TYPE_ESTABLISHMENT_GROUNDS) - Starbucks (TYPE_ESTABLISHMENT_POI) -
        # TYPE_INTERSECTION_GROUP e.g. a major intersection - TYPE_NATURAL_FEATURE e.g.
        # a river - TYPE_SEGMENT e.g. a bike trail or train tracks
        # Corresponds to the JSON property `featureType`
        # @return [Fixnum]
        attr_accessor :feature_type
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `landmark`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :landmark
      
        # The mode(s) of travel for which this landmark is useful.
        # Corresponds to the JSON property `travelMode`
        # @return [Array<String>]
        attr_accessor :travel_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_type = args[:feature_type] if args.key?(:feature_type)
          @landmark = args[:landmark] if args.key?(:landmark)
          @travel_mode = args[:travel_mode] if args.key?(:travel_mode)
        end
      end
      
      # 
      class GeostoreLaneConnection
        include Google::Apis::Core::Hashable
      
        # Information about lane markers that bound this lane connection.
        # Corresponds to the JSON property `boundingMarker`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreBoundingMarkerProto>]
        attr_accessor :bounding_marker
      
        # A token that can be used to identify the version of the data about this lane
        # connection.
        # Corresponds to the JSON property `connectionToken`
        # @return [String]
        attr_accessor :connection_token
      
        # Protocol buffer describing a curve that connects two externally specified
        # endpoints.
        # Corresponds to the JSON property `curve`
        # @return [Google::Apis::CivicinfoV2::GeostoreCurveConnectionProto]
        attr_accessor :curve
      
        # Wrapper to hold data related to a lane’s track, extendable for future data.
        # Corresponds to the JSON property `flow`
        # @return [Google::Apis::CivicinfoV2::GeostoreFlowLineProto]
        attr_accessor :flow
      
        # The identification for this lane connection. This ID is only unique within a
        # lane. Use `geostore::GenerateLaneConnectionId()` to generate a new lane
        # connection ID. See go/geo-vi:subfield-stable-id for more details.
        # Corresponds to the JSON property `laneConnectionId`
        # @return [Fixnum]
        attr_accessor :lane_connection_id
      
        # This is the lane ID on the target segment. This field is not set if the target
        # segment doesn't have lanes, or we don't know the exact connectivity. This
        # field will replace lane_number.
        # Corresponds to the JSON property `laneId`
        # @return [Fixnum]
        attr_accessor :lane_id
      
        # This is the lane number on the target segment. This field is not set if the
        # target segment doesn't have lanes, or we don't know the exact connectivity.
        # DEPRECATED: Use lane_id instead.
        # Corresponds to the JSON property `laneNumber`
        # @return [Fixnum]
        attr_accessor :lane_number
      
        # True if this connects to the unique, natural continuation of the current lane.
        # At most one LaneConnection per lane can have this field set true. This
        # attribute is of interest to ADAS providers as a hint to which lane a vehicle
        # is likely to follow, in the absence of other information about the vehicle's
        # planned path.
        # Corresponds to the JSON property `primaryConnection`
        # @return [Boolean]
        attr_accessor :primary_connection
        alias_method :primary_connection?, :primary_connection
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `segment`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :segment
      
        # The inverse of the primary connection bit that provides a hint that this
        # connection is part of a merge and a vehicle following this connection should
        # yield to vehicles following other incoming connections.
        # Corresponds to the JSON property `yieldToOtherConnections`
        # @return [Boolean]
        attr_accessor :yield_to_other_connections
        alias_method :yield_to_other_connections?, :yield_to_other_connections
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bounding_marker = args[:bounding_marker] if args.key?(:bounding_marker)
          @connection_token = args[:connection_token] if args.key?(:connection_token)
          @curve = args[:curve] if args.key?(:curve)
          @flow = args[:flow] if args.key?(:flow)
          @lane_connection_id = args[:lane_connection_id] if args.key?(:lane_connection_id)
          @lane_id = args[:lane_id] if args.key?(:lane_id)
          @lane_number = args[:lane_number] if args.key?(:lane_number)
          @primary_connection = args[:primary_connection] if args.key?(:primary_connection)
          @segment = args[:segment] if args.key?(:segment)
          @yield_to_other_connections = args[:yield_to_other_connections] if args.key?(:yield_to_other_connections)
        end
      end
      
      # This proto contains attributes relevant to physical lane markers.
      class GeostoreLaneMarkerProto
        include Google::Apis::Core::Hashable
      
        # If this is a physical barrier marker, represent materials found on the marker.
        # Corresponds to the JSON property `barrierMaterials`
        # @return [Google::Apis::CivicinfoV2::GeostoreBarrierLogicalMaterialProto]
        attr_accessor :barrier_materials
      
        # Possible patterns of a crossing stripe (any element that denotes a point on a
        # segment or lane at which the vehicle must stop or yield). These include
        # crosswalks, stop, and yield lines.
        # Corresponds to the JSON property `crossingPattern`
        # @return [Google::Apis::CivicinfoV2::GeostoreCrossingStripePatternProto]
        attr_accessor :crossing_pattern
      
        # Stripe pattern, spacing, and color for longitudinal markers.
        # Corresponds to the JSON property `linearPattern`
        # @return [Google::Apis::CivicinfoV2::GeostoreLinearStripePatternProto]
        attr_accessor :linear_pattern
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @barrier_materials = args[:barrier_materials] if args.key?(:barrier_materials)
          @crossing_pattern = args[:crossing_pattern] if args.key?(:crossing_pattern)
          @linear_pattern = args[:linear_pattern] if args.key?(:linear_pattern)
        end
      end
      
      # Describes an individual road lane. Not only driving lanes, but also parking
      # and biking lanes are covered by this. Note that we may eventually add curbs
      # and walking to this schema. MOTIVATION/DESIGN DISCUSSION The intent of this
      # schema is to model a schematic representation of the road for a bunch of use
      # cases within GMM, navigation, map tiles. For rendering, we do not want to
      # represent the geometry of each lane exactly, but do want to model types/width/
      # gaps/lane markings so that a schematic rendering can be made. For navigation,
      # we model lane connectivity and restrictions per lane, so that Pathfinder can
      # potentially pick routes based on lanes, and definitely use the lanes to better
      # describe the path to the driver. This schema is driven by the GT team, which
      # is likely to be the only provider of this data. It is based on compromises
      # that we are working out with other teams, based on what our operators can
      # reasonably collect and what is useful. See docs here: https://docs.google.com/
      # a/google.com/document/d/11XJ1WvqS5Sm7MxWXzzc3tnsk49VhrR3BYFjiRMAzYm0/edit?hl=
      # en_US https://docs.google.com/a/google.com/document/d/1nzdupynTUKE8xY8JcfvQbU-
      # KWtCJ6IwHiTaCxuq40EM/edit?hl=en_US Note: Some lane information (width, surface
      # type, etc) may duplicate or contradict information stored at the segment level.
      class GeostoreLaneProto
        include Google::Apis::Core::Hashable
      
        # Information about lane markers that bound this lane.
        # Corresponds to the JSON property `boundingMarker`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreBoundingMarkerProto>]
        attr_accessor :bounding_marker
      
        # If the current lane is part of a merge/split area, indicates the type (split
        # or merge) and whether the current lane is on the left or right or in the
        # middle of the merge/split area, as seen in the direction of traffic. See go/
        # lane-split-merge-schema
        # Corresponds to the JSON property `conjoinedCategory`
        # @return [String]
        attr_accessor :conjoined_category
      
        # Gap between this lane and the next in meters. This is relevant when the
        # divider is physical, or a wide painted area. For regular painted single or
        # double lines, there is no gap. This distance is duplicated between the
        # innermost lanes for each side. Note that this is not used to describe smallish
        # islands - this is only for long-running gaps. In particular, this models the
        # median width, the gap between HOV lanes/regular lanes on freeways, and the
        # road verge between a curb and sidewalk. Note on split roads: We can model any
        # split road with a median as a single sibling pair with this distance set to
        # the width of the median, or as two one-way sibling pairs.
        # Corresponds to the JSON property `distanceToNextLane`
        # @return [Float]
        attr_accessor :distance_to_next_lane
      
        # Wrapper to hold data related to a lane’s track, extendable for future data.
        # Corresponds to the JSON property `flow`
        # @return [Google::Apis::CivicinfoV2::GeostoreFlowLineProto]
        attr_accessor :flow
      
        # Connections to lanes of other segments at the end of this segment. These
        # connections model the connectivity where you don't have to do a lane change
        # maneuver. If any lane connection is present, assume that all others are
        # forbidden. Also note that segment level restrictions do apply if present, and
        # can disallow some turn even if the lanes are connected. For instance, this can
        # happen with timed or vehicle type based restrictions on the segment. If lane
        # connectivity implies a segment-level restriction (can't transition to some
        # target segment), that restriction will also exist as a segment level
        # restriction. In effect - PathFinder does not have to look at lane connectivity
        # to figure out segment connectivity. Example: Typically, lanes are just
        # connected to one other lane. Example: A splitting lane is connected to the two
        # resulting lanes. Example: At an intersection, a lane is connected to crossing
        # lanes according to how lanes are painted across the intersection. In the
        # common case, the target segment will be connected to the same intersection as
        # this segment. That will however NOT be true for complex intersections where
        # there is an intersection group. The connections will be across the whole group,
        # connecting to one of the outgoing segments from the group. This is analogous
        # to how we do turn restrictions around intersection groups.
        # Corresponds to the JSON property `laneConnection`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreLaneConnection>]
        attr_accessor :lane_connection
      
        # clang-format on Whether a vehicle is allowed to cross the inner edge of this
        # lane into the next most inner lane (lower lane_number). Inner crossing is
        # assumed to be symmetrical if the next inner lane has no
        # outer_lane_divider_crossing set, i.e. then this field also describes whether
        # someone in the next inner lane can cross into this lane. Note on varying
        # legality along segment: ALLOWED takes precedence - even if some small portion
        # has a restriction (such as right before an intersection), the lane change will
        # be ALLOWED.
        # Corresponds to the JSON property `laneDividerCrossing`
        # @return [String]
        attr_accessor :lane_divider_crossing
      
        # These indicate for what portion of the segment the lane's flowline exactly
        # follows the segment, and the lane is of constant width. This will be set to
        # not include the whole segment where there is a split/turn/merge at either end
        # of the lane. The painting of the lane should completely synthesize the lane
        # geometry outside of this portion, connecting it to neighboring lanes to make
        # graphical nice.
        # Corresponds to the JSON property `laneFollowsSegmentBeginFraction`
        # @return [Float]
        attr_accessor :lane_follows_segment_begin_fraction
      
        # 
        # Corresponds to the JSON property `laneFollowsSegmentEndFraction`
        # @return [Float]
        attr_accessor :lane_follows_segment_end_fraction
      
        # The identification for this lane. This ID is only unique within a segment. Use
        # `geostore::GenerateLaneId()` to generate a new lane ID. See go/geo-vi:subfield-
        # stable-id for more details.
        # Corresponds to the JSON property `laneId`
        # @return [Fixnum]
        attr_accessor :lane_id
      
        # Lanes are numbered from inside of the road outward, i.e. the lane next to the
        # center line is lane 0. The lanes then stack outwards, towards the side that
        # one drives on this segment (right or left). NOTE: do NOT use the lane_number
        # as index for lookup. Lane_number is not guaranteed to match the segment.lane
        # repeated field index.
        # Corresponds to the JSON property `laneNumber`
        # @return [Fixnum]
        attr_accessor :lane_number
      
        # A token that can be used to identify the version of the data about this lane.
        # Corresponds to the JSON property `laneToken`
        # @return [String]
        attr_accessor :lane_token
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # Whether a vehicle is allowed to cross the outer edge of this lane into the
        # next most outer lane (higher lane_number). If this field is not set, the next
        # outer lane's lane_divider_crossing is assumed to be symmetrical, and so also
        # describes whether someone in this lane can cross into the next outer lane.
        # Corresponds to the JSON property `outerLaneDividerCrossing`
        # @return [String]
        attr_accessor :outer_lane_divider_crossing
      
        # Pavement legend markings present on this lane. A legend painted across
        # multiple lanes should be present on each lane it applies to.
        # Corresponds to the JSON property `pavementLegends`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePavementLegendProto>]
        attr_accessor :pavement_legends
      
        # Restrictions that apply to this lane only. Examples include HOV lanes. If a
        # lane restriction implies a segment-level restriction (can't route on the
        # segment at all), that restriction will also exist as a segment level
        # restriction. In effect - PathFinder does not have to look at lane restrictions
        # to figure out segment restrictions.
        # Corresponds to the JSON property `restriction`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRestrictionProto>]
        attr_accessor :restriction
      
        # True if this lane is usable in both directions (left-turn lane, reversing lane,
        # one-lane road, etc). To get the total number of lanes for a road, add up the
        # lanes in each direction counting 0.5 for each shared lane.
        # Corresponds to the JSON property `shared`
        # @return [Boolean]
        attr_accessor :shared
        alias_method :shared?, :shared
      
        # True if this shoulder lane is sometimes drivable. (This field means nothing
        # and should not be set for non-TYPE_VEHICLE_SHOULDER lanes.)
        # Corresponds to the JSON property `sometimesDrivableShoulder`
        # @return [Boolean]
        attr_accessor :sometimes_drivable_shoulder
        alias_method :sometimes_drivable_shoulder?, :sometimes_drivable_shoulder
      
        # References to any gcid:physical_lane_marker features that intersect this lane,
        # with the implication that a moving vehicle should stop there.
        # Corresponds to the JSON property `stopLine`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :stop_line
      
        # clang-format on LINT.ThenChange(//depot/google3/geostore/base/proto/segment.
        # proto) Unlike the surface in SegmentProto, this field does not have a default
        # value. This is because the lane-level surface overrides the segment-level
        # surface. The lane's surface should be unset unless explicitly overriding the
        # segment's surface.
        # Corresponds to the JSON property `surface`
        # @return [String]
        attr_accessor :surface
      
        # All toll payments accepted at this lane. A driver can pay through any of these
        # methods to pass through a toll. There may be only one toll payment per method.
        # Corresponds to the JSON property `tollPayments`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTollPayment>]
        attr_accessor :toll_payments
      
        # Describes how a driver must adjust their vehicle's travel speed when
        # approaching the end of this lane. There may be multiple traffic flow
        # adjustments for a single lane. This may occur when the adjustment depends on
        # other factors. For instance, drivers may need to stop or slow down at a tolled
        # lane depending on whether they're paying with cash or a toll pass. To
        # correctly determine which traffic flow adjustment applies, use
        # DetermineTrafficFlowAdjustment() in google3/geostore/base//public/lane.h
        # Corresponds to the JSON property `trafficFlowAdjustments`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTrafficFlowAdjustment>]
        attr_accessor :traffic_flow_adjustments
      
        # clang-format on LINT.ThenChange(//depot/google3/geostore/base/internal/lane.cc,
        # //depot/google3/java/com/google/geostore/base/Lane.java)
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # Width of this lane in meters. In many cases, we will collect this data by
        # dividing the total road width by the number of lanes. On accuracy: This is a
        # rough average width along this segment. If and when we wanted to be more
        # accurate, we'd extend this schema to have full polygons for segments/lanes
        # rather than just this average width.
        # Corresponds to the JSON property `width`
        # @return [Float]
        attr_accessor :width
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bounding_marker = args[:bounding_marker] if args.key?(:bounding_marker)
          @conjoined_category = args[:conjoined_category] if args.key?(:conjoined_category)
          @distance_to_next_lane = args[:distance_to_next_lane] if args.key?(:distance_to_next_lane)
          @flow = args[:flow] if args.key?(:flow)
          @lane_connection = args[:lane_connection] if args.key?(:lane_connection)
          @lane_divider_crossing = args[:lane_divider_crossing] if args.key?(:lane_divider_crossing)
          @lane_follows_segment_begin_fraction = args[:lane_follows_segment_begin_fraction] if args.key?(:lane_follows_segment_begin_fraction)
          @lane_follows_segment_end_fraction = args[:lane_follows_segment_end_fraction] if args.key?(:lane_follows_segment_end_fraction)
          @lane_id = args[:lane_id] if args.key?(:lane_id)
          @lane_number = args[:lane_number] if args.key?(:lane_number)
          @lane_token = args[:lane_token] if args.key?(:lane_token)
          @metadata = args[:metadata] if args.key?(:metadata)
          @outer_lane_divider_crossing = args[:outer_lane_divider_crossing] if args.key?(:outer_lane_divider_crossing)
          @pavement_legends = args[:pavement_legends] if args.key?(:pavement_legends)
          @restriction = args[:restriction] if args.key?(:restriction)
          @shared = args[:shared] if args.key?(:shared)
          @sometimes_drivable_shoulder = args[:sometimes_drivable_shoulder] if args.key?(:sometimes_drivable_shoulder)
          @stop_line = args[:stop_line] if args.key?(:stop_line)
          @surface = args[:surface] if args.key?(:surface)
          @toll_payments = args[:toll_payments] if args.key?(:toll_payments)
          @traffic_flow_adjustments = args[:traffic_flow_adjustments] if args.key?(:traffic_flow_adjustments)
          @type = args[:type] if args.key?(:type)
          @width = args[:width] if args.key?(:width)
        end
      end
      
      # Represents a piece of text with an associated language.
      class GeostoreLanguageTaggedTextProto
        include Google::Apis::Core::Hashable
      
        # The external form of a Google International Identifiers Initiative (III)
        # LanguageCode object. See google3/i18n/identifiers/languagecode.h for details.
        # We place extra restrictions on languages in addition to what the III library
        # requires. See http://go/geo-schema-reference/feature-properties/languages.md
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # The text (UTF-8 encoding).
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
      
      # A feature used to represent a logical level, e.g. floor. A feature belonging
      # to a given level should point to the level feature using relation
      # RELATION_ON_LEVEL. The standard feature properties are interpreted as follows:
      # name - Levels should have names according to the following: * Short, elevator-
      # style names, such as "L" for "Lobby" and "2" for "Second floor", must be
      # included and must be tagged with FLAG_ABBREVIATED. There must be an
      # unambiguous "best" abbreviated name. * Longer names such as "Ticketing" or "
      # Upper Level" may be present when the level has a specific name. * Non-
      # abbreviated names should only be added if they are known to meaningfully
      # expand upon the abbreviated name. For example, the long name "Observation Deck
      # 2" for the abbreviated name "OD2" is a good additional name. In contrast, the
      # name "Level 2" for the abbreviated name "2" is not desired. address - This
      # should always be empty. point, polyline, polygon, center - These should never
      # be set (since we are representing a logical entity). preferred_viewport - This
      # should be the approximate extent of the level. child - This should always be
      # empty.
      class GeostoreLevelProto
        include Google::Apis::Core::Hashable
      
        # The building(s) to which this level belongs. A level will typically belong to
        # a single building, but it is valid for a single level to be shared by multiple
        # buildings (for example, a large underground parking lot). These buildings
        # refer back to the level via another strong reference (the BuildingProto.level
        # field).
        # Corresponds to the JSON property `building`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :building
      
        # The elevation of this level relative to the ground level, in levels. 0 =
        # ground floor (even in locales that call the ground floor "1st floor"); 0.5 =
        # between ground and first floor, eg mezzanine; 1 = first floor (one level above
        # ground floor); -3 = three levels below ground floor.
        # Corresponds to the JSON property `number`
        # @return [Float]
        attr_accessor :number
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @building = args[:building] if args.key?(:building)
          @number = args[:number] if args.key?(:number)
        end
      end
      
      # 
      class GeostoreLinearStripePatternProto
        include Google::Apis::Core::Hashable
      
        # A linear marker may consist of one or more parallel physical lines. These are
        # ordered left to right along the direction of the marker core polyline.
        # Corresponds to the JSON property `line`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePhysicalLineProto>]
        attr_accessor :line
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @line = args[:line] if args.key?(:line)
        end
      end
      
      # This message describes the details of a single language within a locale.
      class GeostoreLocaleLanguageProto
        include Google::Apis::Core::Hashable
      
        # The language associated with this preference. The external form of a Google
        # International Identifiers Initiative (III) LanguageCode object. See google3/
        # i18n/identifiers/languagecode.h for details. We place extra restrictions on
        # languages in addition to what the III library requires. See http://go/geo-
        # schema-reference/feature-properties/languages.md
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Flag to indicate if the associated language is "official" within a locale.
        # Corresponds to the JSON property `official`
        # @return [Boolean]
        attr_accessor :official
        alias_method :official?, :official
      
        # This value represents the preference of the associated language within a
        # locale. It must be between 0.0 and 1.0.
        # Corresponds to the JSON property `preference`
        # @return [Float]
        attr_accessor :preference
      
        # Percentage of population that can speak the associated language within a
        # locale. It must be between 0 and 100.
        # Corresponds to the JSON property `speakingPercent`
        # @return [Float]
        attr_accessor :speaking_percent
      
        # Percentage of population that can write the associated language within a
        # locale. It must be between 0 and 100.
        # Corresponds to the JSON property `writingPercent`
        # @return [Float]
        attr_accessor :writing_percent
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @official = args[:official] if args.key?(:official)
          @preference = args[:preference] if args.key?(:preference)
          @speaking_percent = args[:speaking_percent] if args.key?(:speaking_percent)
          @writing_percent = args[:writing_percent] if args.key?(:writing_percent)
        end
      end
      
      # A locale is a meta-feature that describes the geographic extent of
      # localization preferences such as the local language, and formatting
      # conventions for numbers, dates and monetary values. Multilingual areas may be
      # contained by multiple locales. We try to model locales fine-grained enough for
      # deciding which languages are typically used within a city. For example, while
      # French is an official language for all of Switzerland, we would prefer to have
      # Zurich contained by a separate (more fine-grained) Swiss-German locale
      # indicating that German, not French, is the predominantly spoken language in
      # this city. Note that language borders are frequently considered a political
      # question and often don't have clearly defined extents. For example, California
      # has a significant Spanish-speaking population, but Spanish is not an official
      # language of California.
      class GeostoreLocaleProto
        include Google::Apis::Core::Hashable
      
        # This holds the list of languages spoken within a locale.
        # Corresponds to the JSON property `language`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreLocaleLanguageProto>]
        attr_accessor :language
      
        # The ID of the localization policy (from googledata/geostore/localization/
        # localization_policies.textpb) to apply to features that have this locale as
        # their best match locale. Localization policy IDs are arbitrary identifiers
        # that uniquely distinguish a set of language-selection rules.
        # Corresponds to the JSON property `localizationPolicyId`
        # @return [String]
        attr_accessor :localization_policy_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @localization_policy_id = args[:localization_policy_id] if args.key?(:localization_policy_id)
        end
      end
      
      # A logical border is a grouping of border features, which together model a
      # divide between two regions. The borders within this grouping share common
      # attributes, such as the regions they divide, and may represent a conceptual
      # group of borders, of which may be wholly disputed, wholly undisputed, or a
      # mixture of disputed and undisputed. Note that any borders within this group
      # may be part of multiple logical borders. A logical border is required to have
      # a name describing what the grouping represents (e.g. "US - Mexico Border", "
      # Kosovo - Serbia Border (Disputed)").
      class GeostoreLogicalBorderProto
        include Google::Apis::Core::Hashable
      
        # All the border segments which make up this logical border. Border segments
        # must be TYPE_BORDER features which have the same left/right features. This is
        # a many-to-many bidirectional relationship, so any border segment within this
        # list might be part of another logical border.
        # Corresponds to the JSON property `borderSegment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :border_segment
      
        # The logical border status identifies its legal status. This is similar to the
        # BorderStatus present within border segments, but applies to the group as a
        # whole.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # The regions (as 2-letter ISO 3166-1 country codes) for which this logical
        # border represents the geopolitical reality. If empty, this logical border
        # represents the Rest of World (RoW) view. Multiple codes can be specified if
        # several regions share the exact same view (e.g., CN, HK, MO).
        # Corresponds to the JSON property `viewerRegionCode`
        # @return [Array<String>]
        attr_accessor :viewer_region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @border_segment = args[:border_segment] if args.key?(:border_segment)
          @status = args[:status] if args.key?(:status)
          @viewer_region_code = args[:viewer_region_code] if args.key?(:viewer_region_code)
        end
      end
      
      # Representation of a single material that can describe a geometry surface. See
      # technical definitions of these fields via the description and link at https://
      # www.cityjson.org/specs/2.0.0/#material-object.
      class GeostoreMaterial
        include Google::Apis::Core::Hashable
      
        # RGB 0-1, where the range of each value is [0,1] instead of [0,255]. Values may
        # be linear RGB or sRGB; RGB values are frequently stored as sRGB (https://
        # stackoverflow.com/a/12894053 explains the difference).
        # Corresponds to the JSON property `diffuseColor`
        # @return [Google::Apis::CivicinfoV2::GeostoreRgbColor]
        attr_accessor :diffuse_color
      
        # Whether this material has an even, regular surface or consistency.
        # Corresponds to the JSON property `isSmooth`
        # @return [Boolean]
        attr_accessor :is_smooth
        alias_method :is_smooth?, :is_smooth
      
        # The name of this material.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The degree to which this material reflects light; value is [0,1].
        # Corresponds to the JSON property `shininess`
        # @return [Float]
        attr_accessor :shininess
      
        # The degree to which this material allows light through; value is [0,1], with 1.
        # 0 being completely transparent.
        # Corresponds to the JSON property `transparency`
        # @return [Float]
        attr_accessor :transparency
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @diffuse_color = args[:diffuse_color] if args.key?(:diffuse_color)
          @is_smooth = args[:is_smooth] if args.key?(:is_smooth)
          @name = args[:name] if args.key?(:name)
          @shininess = args[:shininess] if args.key?(:shininess)
          @transparency = args[:transparency] if args.key?(:transparency)
        end
      end
      
      # Used to reference a predefined material from a geometric primitive.
      class GeostoreMaterialSpec
        include Google::Apis::Core::Hashable
      
        # Index into CityJsonProto.appearance.materials.
        # Corresponds to the JSON property `materialsIndex`
        # @return [Fixnum]
        attr_accessor :materials_index
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @materials_index = args[:materials_index] if args.key?(:materials_index)
        end
      end
      
      # Media item attached to an element of price list.
      class GeostoreMediaItemProto
        include Google::Apis::Core::Hashable
      
        # The FIFE url associated with the media. NOTE: This FIFE URL must be PII-free,
        # see go/product-catalogue-photo-storage
        # Corresponds to the JSON property `googleUrl`
        # @return [String]
        attr_accessor :google_url
      
        # 
        # Corresponds to the JSON property `mediaFormat`
        # @return [String]
        attr_accessor :media_format
      
        # The mediaKey associated with the media. NOTE: This media key must be PII-free,
        # see go/product-catalogue-photo-storage
        # Corresponds to the JSON property `mediaKey`
        # @return [String]
        attr_accessor :media_key
      
        # Width and height of the original photo in pixels.
        # Corresponds to the JSON property `mediaSize`
        # @return [Google::Apis::CivicinfoV2::GeostoreMediaSize]
        attr_accessor :media_size
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @google_url = args[:google_url] if args.key?(:google_url)
          @media_format = args[:media_format] if args.key?(:media_format)
          @media_key = args[:media_key] if args.key?(:media_key)
          @media_size = args[:media_size] if args.key?(:media_size)
        end
      end
      
      # Width and height of the original photo in pixels.
      class GeostoreMediaSize
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `originalHeightPx`
        # @return [Fixnum]
        attr_accessor :original_height_px
      
        # 
        # Corresponds to the JSON property `originalWidthPx`
        # @return [Fixnum]
        attr_accessor :original_width_px
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @original_height_px = args[:original_height_px] if args.key?(:original_height_px)
          @original_width_px = args[:original_width_px] if args.key?(:original_width_px)
        end
      end
      
      # Defines the fields associated with a median feature (a feature representing a
      # road median).
      class GeostoreMedianProto
        include Google::Apis::Core::Hashable
      
        # Defines a loop of segments that define the geometry of a median.
        # Corresponds to the JSON property `geometrySegmentLoop`
        # @return [Google::Apis::CivicinfoV2::GeostoreSegmentLoopProto]
        attr_accessor :geometry_segment_loop
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @geometry_segment_loop = args[:geometry_segment_loop] if args.key?(:geometry_segment_loop)
        end
      end
      
      # A single line, loop, or set of points.
      class GeostoreMultiPoint
        include Google::Apis::Core::Hashable
      
        # A collection of references to vertices in `CityJsonProto.flattened_vertices`. `
        # CityJsonProto.flattened_vertices` is a flattened list of vertex coordinates. A
        # value in `x_indices` should be the index of the x-coordinate of the desired
        # vertex V; the full coordinates of vertex V can then be found at indices [V,V+1,
        # V+2]. For example, an `x_indices` containing 3, 0, and 12 references three
        # vertices, whose complete x,y,z coordinates can respectively be found at `
        # CityJsonProto.flattened_vertices` indices [3,4,5], [0,1,2], and [12,13,14].
        # Corresponds to the JSON property `xIndices`
        # @return [Array<Fixnum>]
        attr_accessor :x_indices
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @x_indices = args[:x_indices] if args.key?(:x_indices)
        end
      end
      
      # A collection of arbitrary surfaces that have no prescribed topological
      # relationship.
      class GeostoreMultiSurface
        include Google::Apis::Core::Hashable
      
        # All surfaces are standalone entities with no relationship to each other.
        # Corresponds to the JSON property `surfaces`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreSurface>]
        attr_accessor :surfaces
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @surfaces = args[:surfaces] if args.key?(:surfaces)
        end
      end
      
      # A name for a Feature (street name, point of interest, city, building, etc). We
      # currently use NameProto for two essentially disjoint purposes: 1. Common names,
      # which can be language-specific, or have other kinds of variations. 2. Opaque
      # IDs, such as postal codes, which only have the `text` field set, and
      # potentially some flags. This includes internal-only features like template ids.
      # Each NameProto representing a common name corresponds to an assertion that a
      # fluent speaker or writer of a language would recognize NameProto.text to name
      # the given feature in that language. As such, NameProtos are stored in a
      # repeated field, often having: 1. multiple names with the same text and varying
      # languages, and 2. multiple names with the same language and varying texts.
      class GeostoreNameProto
        include Google::Apis::Core::Hashable
      
        # The set of flags that apply to this name.
        # Corresponds to the JSON property `flag`
        # @return [Array<String>]
        attr_accessor :flag
      
        # The language field asserts that a fluent speaker or writer of a language would
        # recognize NameProto.text to name the given feature in that language. In other
        # words, the name is appropriate to show to a speaker of the language.
        # Importantly, the language field does **not** assert that the name is "in a
        # given language". In this way, "Jeep"/"hi" is appropriate: "Jeep" is not in
        # Hindi, but it is the appropriate name to show to Hindi speakers. The external
        # form of a Google International Identifiers Initiative (III) LanguageCode
        # object. See google3/i18n/identifiers/languagecode.h for details. These strings
        # should be treated as opaque blobs. You can use LanguageCodeConverter::
        # FromOther to convert the string to a LanguageCode reference. You can then call
        # methods on the LanguageCode class to extract language/script/region subtags (
        # if any). See also http://g3doc/i18n/identifiers/g3doc/using-iii. We place
        # extra restrictions on languages in addition to what the III library requires.
        # See go/geo-schema-reference/feature-properties/languages. This field may be
        # missing if the name does not have a concept of language but should be set if
        # the language is unknown.
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # ** DEPRECATED ** The name text provided in the original source data (UTF-8
        # encoding). This is the text provided in the source data unmodified with the
        # exception of being converted to UTF-8 and stripping extra leading, trailing
        # and duplicate whitespaces (if necessary).
        # Corresponds to the JSON property `rawText`
        # @return [String]
        attr_accessor :raw_text
      
        # The short name text (UTF-8 encoding). Acronyms/abbreviations should be
        # consistently used, for example "NE 57th St" rather than "Northeast 57th Street"
        # , "N.E 57th St." or some other variant. This field should be populated with
        # the chosen canonical version of the shortened name, based on per-term
        # transformations. For feature specific abbreviations (such as 'CA' for '
        # California'), one should define a separate name with FLAG_ABBREVIATED set. For
        # other variants of the shortened name that are not the canonical one, devise
        # client based logic (ex: query rewriting rules).
        # Corresponds to the JSON property `shortText`
        # @return [String]
        attr_accessor :short_text
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        # The name text (UTF-8 encoding). Acronyms/abbreviations should be fully
        # expanded, for example "Northeast 57th Street" rather than "NE 57th St". If it
        # exists, `short_text` can be used for the shortened name; otherwise, `text` can
        # be shortened at display or geocode time. This decision prevents ambiguity over
        # such issues as whether "St" represents "Street" or "Saint". However, it pushes
        # language-specific knowledge into code. We will have libraries and data files
        # to contract acronyms/abbreviations at run-time.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flag = args[:flag] if args.key?(:flag)
          @language = args[:language] if args.key?(:language)
          @metadata = args[:metadata] if args.key?(:metadata)
          @raw_text = args[:raw_text] if args.key?(:raw_text)
          @short_text = args[:short_text] if args.key?(:short_text)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # This message denotes nutrition information with an upper bound and lower bound
      # range and can be represented by mass unit.
      class GeostoreNutritionFact
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `lowerAmount`
        # @return [Float]
        attr_accessor :lower_amount
      
        # Unit of the given nutrition information.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        # 
        # Corresponds to the JSON property `upperAmount`
        # @return [Float]
        attr_accessor :upper_amount
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @lower_amount = args[:lower_amount] if args.key?(:lower_amount)
          @unit = args[:unit] if args.key?(:unit)
          @upper_amount = args[:upper_amount] if args.key?(:upper_amount)
        end
      end
      
      # The container for all GConceptInstances associated with a feature.
      class GeostoreOntologyRawGConceptInstanceContainerProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `instance`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreOntologyRawGConceptInstanceProto>]
        attr_accessor :instance
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @instance = args[:instance] if args.key?(:instance)
        end
      end
      
      # A RawGConceptInstanceProto contains all data required by both internal and
      # external clients. We store the 'public' data in a GConceptInstanceProto and
      # the 'private' data inside of RawGConceptInstanceProto. NOTE: this doesn't
      # really match the design we want anymore. Please talk to the Geo Schema team if
      # you are planning to make use of the "private" fields below.
      class GeostoreOntologyRawGConceptInstanceProto
        include Google::Apis::Core::Hashable
      
        # A GConceptInstanceProto contains a GConceptID (which is the unique identifier
        # of a GConcept, a category in the Geo Ontology).
        # Corresponds to the JSON property `instance`
        # @return [Google::Apis::CivicinfoV2::GeostoreGConceptInstanceProto]
        attr_accessor :instance
      
        # ** DEPRECATED ** Was this GConcept explicitly added by an edit? Examples of
        # gconcepts not added by edits include those inferred through geo ontology and
        # those mapped from legacy category forms by the feature updater. Note that it
        # is possible for both is_added_by_edit and is_inferred to be true - it means
        # this gconcept is added by an edit and there is also another more fine-grained
        # gconcept added by an edit.
        # Corresponds to the JSON property `isAddedByEdit`
        # @return [Boolean]
        attr_accessor :is_added_by_edit
        alias_method :is_added_by_edit?, :is_added_by_edit
      
        # RESERVED
        # Corresponds to the JSON property `isInferred`
        # @return [Boolean]
        attr_accessor :is_inferred
        alias_method :is_inferred?, :is_inferred
      
        # ** DEPRECATED ** These two fields combined describe the source of a
        # GConceptInstance. They are based on geostore/base/proto/datasourceprovider.
        # proto. Their use has been deprecated. Use the FieldMetadataProto inside
        # instance instead.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        # 
        # Corresponds to the JSON property `sourceDataset`
        # @return [String]
        attr_accessor :source_dataset
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @instance = args[:instance] if args.key?(:instance)
          @is_added_by_edit = args[:is_added_by_edit] if args.key?(:is_added_by_edit)
          @is_inferred = args[:is_inferred] if args.key?(:is_inferred)
          @provider = args[:provider] if args.key?(:provider)
          @source_dataset = args[:source_dataset] if args.key?(:source_dataset)
        end
      end
      
      # Message to represent opening hours including regular weekly hours and a set of
      # exceptions.
      class GeostoreOpeningHoursProto
        include Google::Apis::Core::Hashable
      
        # Date delimited exceptions to the typical recurring opening hours. May only be
        # present if regular weekly hours are also specified.
        # Corresponds to the JSON property `exception`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreExceptionalHoursProto>]
        attr_accessor :exception
      
        # A BusinessHoursProto stores a weekly schedule of opening hours for a business (
        # represented as a BusinessHours message) together with other closely related
        # information that is Geo-specific.
        # Corresponds to the JSON property `regularHours`
        # @return [Google::Apis::CivicinfoV2::GeostoreBusinessHoursProto]
        attr_accessor :regular_hours
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @exception = args[:exception] if args.key?(:exception)
          @regular_hours = args[:regular_hours] if args.key?(:regular_hours)
        end
      end
      
      # Information about a feature's operations, e.g. when the feature is temporarily
      # closed.
      class GeostoreOperationsProto
        include Google::Apis::Core::Hashable
      
        # Records temporary status changes of the feature, such as remodel, vacation,
        # etc.: the feature is temporarily (but not permanently) unavailable. See go/geo-
        # schema-reference:operational-lifecycle#temporary-closure for guidance on
        # interpreting this data and constraints on writing it. NOTE: Order of the
        # TemporaryClosureProtos is *not* guaranteed to be chronological.
        # Corresponds to the JSON property `temporaryClosure`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTemporaryClosureProto>]
        attr_accessor :temporary_closure
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @temporary_closure = args[:temporary_closure] if args.key?(:temporary_closure)
        end
      end
      
      # A unique operator-based identifier for a particular EV Charger. Uniquely
      # identifies a particular operator (organization) within a particular country.
      # Should be of the form "CC*ZZZ", where "CC" is a two-character country code and
      # "ZZZ" is the operator's unique ID within that country. E.g. DE*NOM or GB*123.
      class GeostoreOperatorUidProto
        include Google::Apis::Core::Hashable
      
        # required
        # Corresponds to the JSON property `operatorId`
        # @return [String]
        attr_accessor :operator_id
      
        # required
        # Corresponds to the JSON property `uid`
        # @return [String]
        attr_accessor :uid
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operator_id = args[:operator_id] if args.key?(:operator_id)
          @uid = args[:uid] if args.key?(:uid)
        end
      end
      
      # This message captures a border status override. For instance, if the
      # TYPE_BORDER feature between China and Hong Kong must be hidden on ditu.google.
      # cn (the Chinese domain for Google Maps) but may be displayed on other domains,
      # we will have a country override border status for "CN" set to
      # STATUS_NEVER_DISPLAY. At least one override restriction must be defined.
      # Currently the only supported restriction is by country code.
      class GeostoreOverrideBorderStatusProto
        include Google::Apis::Core::Hashable
      
        # The two-letter ISO 3166-1 country code corresponding to the domain this status
        # override applies to, when rendering the border polyline.
        # Corresponds to the JSON property `countryCode`
        # @return [String]
        attr_accessor :country_code
      
        # The override status, from the BorderStatus enumeration. The value here must be
        # different from the main status (otherwise there's no point in providing the
        # override).
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_code = args[:country_code] if args.key?(:country_code)
          @status = args[:status] if args.key?(:status)
        end
      end
      
      # Painted element logical color. Most legal definitions only specify a color
      # category (like "yellow") and don't specify an exact hue, rather stating that
      # the colors must be distinguishable from each other. We refer to this as the "
      # logical" color.
      class GeostorePaintedElementLogicalColorProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `color`
        # @return [String]
        attr_accessor :color
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @color = args[:color] if args.key?(:color)
        end
      end
      
      # Describes the parking allowances for a feature, or the situations and
      # requirements under which one may be permitted to park, such as certain vehicle
      # types, valet parking, and permit parking. Also describes the cost of parking,
      # which may vary based on the time and duration parked. Includes vehicle type,
      # any other conditions for eligibility, and the cost of parking, which may vary
      # based on the time and duration parked. If is_discount is set to true on a
      # given allowance, that allowance represents a discount that can be applied to
      # lower the cost of non-discount allowances specified on feature via
      # parking_provider_feature. In this way, allowances can be 'layered,' i.e.
      # appended, onto each other when denormalizing references via
      # parking_provider_feature.
      class GeostoreParkingAllowanceProto
        include Google::Apis::Core::Hashable
      
        # The type of parking for this allowance. Allowance details only apply to the
        # type of parking specified.
        # Corresponds to the JSON property `allowanceType`
        # @return [String]
        attr_accessor :allowance_type
      
        # If true, this allowance represents a discount rather than an individual rate;
        # any rate values specified in this allowance describe a discount to be applied
        # to the non-discount allowances in the ParkingProto.
        # Corresponds to the JSON property `isDiscount`
        # @return [Boolean]
        attr_accessor :is_discount
        alias_method :is_discount?, :is_discount
      
        # If this rate requires validation, this expresses the minimum purchase required
        # for validation in each applicable currency. Should have an ID of /
        # measurement_unit/money_value and consist of two properties: one with an ID of /
        # measurement_unit/money_value/amount and a float value with the amount, and
        # another with the ID /measurement_unit/money_value/currency and an ID value
        # with the MID of the proper currency (from the /finance/currency type). A value
        # of 0 suggests that no purchase is required. If empty, this suggests that no
        # validation is required for this rate.
        # Corresponds to the JSON property `minPurchaseForValidation`
        # @return [Array<Google::Apis::CivicinfoV2::FreebaseTopic>]
        attr_accessor :min_purchase_for_validation
      
        # Any additional details about the permit type; e.g. “Zone A”. In any local
        # languages. Should only be set if allowance_type is PERMIT.
        # Corresponds to the JSON property `permitType`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreLanguageTaggedTextProto>]
        attr_accessor :permit_type
      
        # The types of services that this parking allowance applies to. For instance,
        # some cities have streets that only allow traditional taxis to pick up
        # passengers.
        # Corresponds to the JSON property `serviceType`
        # @return [Array<String>]
        attr_accessor :service_type
      
        # Describes the rate structures. Each TimeBasedRateProto defines a rate which
        # may apply based on a particular arrival, departure or utilization time; for
        # example, one rate might apply if arriving before 9am, and another might apply
        # regardless of arrival or departure time.
        # Corresponds to the JSON property `timeBasedRate`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTimeBasedRateProto>]
        attr_accessor :time_based_rate
      
        # Restrictions on which vehicle type(s) the allowance applies to. By default,
        # the allowance applies to any vehicle types.
        # Corresponds to the JSON property `vehicleType`
        # @return [String]
        attr_accessor :vehicle_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allowance_type = args[:allowance_type] if args.key?(:allowance_type)
          @is_discount = args[:is_discount] if args.key?(:is_discount)
          @min_purchase_for_validation = args[:min_purchase_for_validation] if args.key?(:min_purchase_for_validation)
          @permit_type = args[:permit_type] if args.key?(:permit_type)
          @service_type = args[:service_type] if args.key?(:service_type)
          @time_based_rate = args[:time_based_rate] if args.key?(:time_based_rate)
          @vehicle_type = args[:vehicle_type] if args.key?(:vehicle_type)
        end
      end
      
      # A reference to a parking feature, along with some information about the nature
      # of the parking.
      class GeostoreParkingAssociationProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `associatedParkingFeature`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :associated_parking_feature
      
        # Whether the associated parking feature is onsite or offsite with respect to
        # the feature that refers to it via this association.
        # Corresponds to the JSON property `isOnsite`
        # @return [Boolean]
        attr_accessor :is_onsite
        alias_method :is_onsite?, :is_onsite
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @associated_parking_feature = args[:associated_parking_feature] if args.key?(:associated_parking_feature)
          @is_onsite = args[:is_onsite] if args.key?(:is_onsite)
        end
      end
      
      # Used to describe the parking facilities provided by or available to a feature.
      # Features of TYPE_ROAD or TYPE_COMPOUND can have a ParkingProto (with
      # parking_provider_feature unset) that describes the parking facilities provided
      # by that feature. Features of TYPE_COMPOUND or TYPE_ESTABLISHMENT_POI can have
      # a ParkingProto (with parking_provider_feature set) to indicate that the
      # feature has dedicated parking and provide details about it, and defer some
      # details of the parking facilities to the referent feature(s). Detailed
      # information at go/mapfacts-parking and go/parking-schema.
      class GeostoreParkingProto
        include Google::Apis::Core::Hashable
      
        # Describes the parking allowances for the feature, which are the situations and
        # requirements under which one is permitted to park at the feature’s parking
        # facilities, or discounts that a user may be eligible for.
        # Corresponds to the JSON property `allowance`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreParkingAllowanceProto>]
        attr_accessor :allowance
      
        # Message to represent opening hours including regular weekly hours and a set of
        # exceptions.
        # Corresponds to the JSON property `openingHours`
        # @return [Google::Apis::CivicinfoV2::GeostoreOpeningHoursProto]
        attr_accessor :opening_hours
      
        # A list of parking features that are associated with this feature. Note: may
        # not include offsite, Google-recommended parking; for those, readers should
        # also check parking_provider_feature.
        # Corresponds to the JSON property `parkingAssociation`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreParkingAssociationProto>]
        attr_accessor :parking_association
      
        # Indicates whether long-term parking is available at the feature; if true, long-
        # term parking is available at the feature and parking allowances may be present
        # on this feature, or parking_provider_feature may indicate deferred parking
        # feature(s). If false, this is an explicit statement that there is no long-term
        # parking associated with this feature. If unset, we don't know whether there is
        # long-term parking associated with this feature. If false or unset, only
        # additional restrictions or short-term allowances will be populated.
        # Corresponds to the JSON property `parkingAvailable`
        # @return [Boolean]
        attr_accessor :parking_available
        alias_method :parking_available?, :parking_available
      
        # A list of features that provide parking for visitors of this feature, as
        # determined by Google algorithms. If set, the options present are non-
        # exhaustive, but offer the best known parking options for the feature,
        # excluding possible onsite parking. Note: this data should be migrated to
        # parking_association, which is meant to be flexible enough to represent all
        # parking options.
        # Corresponds to the JSON property `parkingProviderFeature`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :parking_provider_feature
      
        # Describes any parking restrictions that apply to this feature. Should only be
        # set on road segments for which parking is explicitly prohibited for some or
        # all times; for roads which do not prohibit parking and for all other
        # facilities, the ability to park should be expressed using allowances. In the
        # instance that both a restriction and an allowance applies at a given time,
        # restrictions always have precedence over the same parking allowances. However,
        # explicit short-term allowances (PICKUP_GOODS, PICKUP_PASSENGERS) take
        # precedence over general NO_PARKING, NO_STANDING, or NO_STOPPING restrictions.
        # Corresponds to the JSON property `restriction`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreParkingRestrictionProto>]
        attr_accessor :restriction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allowance = args[:allowance] if args.key?(:allowance)
          @opening_hours = args[:opening_hours] if args.key?(:opening_hours)
          @parking_association = args[:parking_association] if args.key?(:parking_association)
          @parking_available = args[:parking_available] if args.key?(:parking_available)
          @parking_provider_feature = args[:parking_provider_feature] if args.key?(:parking_provider_feature)
          @restriction = args[:restriction] if args.key?(:restriction)
        end
      end
      
      # Expresses a parking restriction on a road; i.e. times at which parking on the
      # road is prohibited.
      class GeostoreParkingRestrictionProto
        include Google::Apis::Core::Hashable
      
        # Times at which parking is prohibited.
        # Corresponds to the JSON property `restrictedHours`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :restricted_hours
      
        # The type of restriction that applies at this time.
        # Corresponds to the JSON property `restrictionType`
        # @return [String]
        attr_accessor :restriction_type
      
        # The types of services that this parking restriction applies to. We expect most
        # parking restrictions to apply to all services, but some airports have specific
        # rideshare parking or taxi parking zones.
        # Corresponds to the JSON property `serviceType`
        # @return [Array<String>]
        attr_accessor :service_type
      
        # The types of vehicles that this parking restriction applies to. For instance,
        # some streets may allow motorcycles to park but not automobiles or trucks.
        # Corresponds to the JSON property `vehicleType`
        # @return [Array<String>]
        attr_accessor :vehicle_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @restricted_hours = args[:restricted_hours] if args.key?(:restricted_hours)
          @restriction_type = args[:restriction_type] if args.key?(:restriction_type)
          @service_type = args[:service_type] if args.key?(:service_type)
          @vehicle_type = args[:vehicle_type] if args.key?(:vehicle_type)
        end
      end
      
      # A pavement legend is a discrete marking painted on the road surface that
      # conveys the same kind of information as a sign, e.g. a painted speed limit, "
      # BUS LANE", an HOV diamond, or a bicycle graphic. Continuous markings are not
      # pavement legends; for those see gcid:physical_lane_marker (striping),
      # CrossingStripPatternProto (crosswalks), LaneProto::TYPE_PAINTED_MEDIAN and
      # MedianProto (medians).
      class GeostorePavementLegendProto
        include Google::Apis::Core::Hashable
      
        # The unique identifier of this pavement legend. This ID is only unique within a
        # lane. Use `geostore::GeneratePavementLegendId()` to generate a new ID. See go/
        # geo-vi:subfield-stable-id for more details.
        # Corresponds to the JSON property `pavementLegendId`
        # @return [Fixnum]
        attr_accessor :pavement_legend_id
      
        # Location in the lane where the pavement legend starts, represented by a
        # fraction along the segment's polyline.
        # Corresponds to the JSON property `startFraction`
        # @return [Float]
        attr_accessor :start_fraction
      
        # Raw text of this pavement legend, if there is any.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        # The signage function this pavement legend serves (see go/sign.proto), out of
        # the types allowed for pavement legends (see
        # ID_SEGMENT_LANE_INVALID_PAVEMENT_LEGEND).
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @pavement_legend_id = args[:pavement_legend_id] if args.key?(:pavement_legend_id)
          @start_fraction = args[:start_fraction] if args.key?(:start_fraction)
          @text = args[:text] if args.key?(:text)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # This protocol buffer holds related data for features of type TYPE_PEAK and
      # TYPE_VOLCANO.
      class GeostorePeakProto
        include Google::Apis::Core::Hashable
      
        # Topographic prominence in meters: the height of the peak’s summit above the
        # lowest contour line encircling it and no higher summit.
        # Corresponds to the JSON property `prominenceMeters`
        # @return [Float]
        attr_accessor :prominence_meters
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @prominence_meters = args[:prominence_meters] if args.key?(:prominence_meters)
        end
      end
      
      # A crossing describes a path from the end point of a segment to the start point
      # of its sibling. Each individual crossing should uniquely represent a
      # physically distinct crossing in the real world. Pedestrian crossings are
      # bidirectional. This proto represents "simple" crossings. More complicated
      # crossings (such as the diagonal crosswalk at Shibuya Station in Tokyo) will be
      # represented using a separate pedestrian network. Example 1: Standard four way
      # crossing. Assume each road (A/B/C) has a crosswalk (denoted by a '-') right
      # before intersection X. Assume crossing at D is prohibited (denoted by a '%').
      # Assume "prime" roads (A',B',...) are OUT segments relative to X. A\\A' B//B' \\
      # // \\ // - - X - % // \\ // \\ C'//C D'\\D * A CROSSABLE PedestrianCrossing
      # should be added to A, B and C. * An UNCROSSABLE PedestrianCrossing should be
      # added to D. Example 2: Simple intersection with one crossing. Assume
      # intersection X was added to accommodate the crosswalk (through X, denoted by '-
      # '). Assume "prime" roads (A',B',...) are OUT segments relative to X. A\\A' \\ \
      # \ -X- \\ \\ B'\\B * A CROSSABLE PedestrianCrossing must be added to either A
      # or B, but not both because each real-world crossing should be represented
      # exactly once. Duplicative crossings may be arbitrarily removed.
      class GeostorePedestrianCrossingProto
        include Google::Apis::Core::Hashable
      
        # This value specifies the angle of the crosswalk. Zero degrees represents a
        # crosswalk perpendicular to the direction of travel, towards the right side of
        # the segment. The crosswalk angle, winds clockwise. Range [-90, 90]. The
        # following crosswalk would have a 15 degree angle: / / <--/---------------------
        # ----------- / /
        # Corresponds to the JSON property `angleDegrees`
        # @return [Float]
        attr_accessor :angle_degrees
      
        # This value enables crossing anywhere (not just at the segment’s endpoint),
        # typically used on long, low-traffic residential streets. This attribute is
        # only respected for trivial segment -> sibling routes. All other routes can
        # cross at a MapFacts intersection.
        # Corresponds to the JSON property `crossAnywhere`
        # @return [Boolean]
        attr_accessor :cross_anywhere
        alias_method :cross_anywhere?, :cross_anywhere
      
        # Crossing type is used as a restriction and can also be used for rendering.
        # Corresponds to the JSON property `crossingType`
        # @return [String]
        attr_accessor :crossing_type
      
        # The crossing offset defines a fraction between the distance from the segment
        # endpoint to the centerline of the crosswalk and the length of the segment. For
        # example, the segment length is 20 meters and the distance from segment end to
        # center of crosswalk is 2 meters, the value of offset will be 0.1.
        # Corresponds to the JSON property `offset`
        # @return [Float]
        attr_accessor :offset
      
        # Restrictions for this crossing (such as constructions on the crosswalk). They
        # must not have subpath or travel_mode.
        # Corresponds to the JSON property `restriction`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRestrictionProto>]
        attr_accessor :restriction
      
        # This value defines the full width of the crossing in the direction
        # perpendicular to the direction which pedestrians walk on the crossing (in
        # meters). The crossing is allowed to "spill" into the next segment (0.5 * width
        # can be greater than the offset). Cannot be a negative value.
        # Corresponds to the JSON property `width`
        # @return [Float]
        attr_accessor :width
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @angle_degrees = args[:angle_degrees] if args.key?(:angle_degrees)
          @cross_anywhere = args[:cross_anywhere] if args.key?(:cross_anywhere)
          @crossing_type = args[:crossing_type] if args.key?(:crossing_type)
          @offset = args[:offset] if args.key?(:offset)
          @restriction = args[:restriction] if args.key?(:restriction)
          @width = args[:width] if args.key?(:width)
        end
      end
      
      # Describes a single physical marker line. NOTE: PhysicalLineProto could be
      # compared against one another by making them comparable via
      # GetComparablePhysicalLine() in google3/geostore/base/internal/lane_marker.cc.
      # Any fields that don't contribute to the definition of a physical line in the
      # real world should be bundled with the annotative fields near the bottom and
      # excluded in GetComparablePhysicalLine(). LINT.IfChange
      class GeostorePhysicalLineProto
        include Google::Apis::Core::Hashable
      
        # Applicable for DASHED and DOTTED_DASHED lines.
        # Corresponds to the JSON property `dashLengthMeters`
        # @return [Float]
        attr_accessor :dash_length_meters
      
        # Painted element logical color. Most legal definitions only specify a color
        # category (like "yellow") and don't specify an exact hue, rather stating that
        # the colors must be distinguishable from each other. We refer to this as the "
        # logical" color.
        # Corresponds to the JSON property `gapColor`
        # @return [Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto]
        attr_accessor :gap_color
      
        # Applicable for DASHED, DOTTED, and DOTTED_DASHED lines.
        # Corresponds to the JSON property `gapLengthMeters`
        # @return [Float]
        attr_accessor :gap_length_meters
      
        # 
        # Corresponds to the JSON property `material`
        # @return [Array<String>]
        attr_accessor :material
      
        # Painted element logical color. Most legal definitions only specify a color
        # category (like "yellow") and don't specify an exact hue, rather stating that
        # the colors must be distinguishable from each other. We refer to this as the "
        # logical" color.
        # Corresponds to the JSON property `paintColor`
        # @return [Google::Apis::CivicinfoV2::GeostorePaintedElementLogicalColorProto]
        attr_accessor :paint_color
      
        # 
        # Corresponds to the JSON property `pattern`
        # @return [String]
        attr_accessor :pattern
      
        # A token that can be used to identify the version of the data about this marker
        # line.
        # Corresponds to the JSON property `physicalLineToken`
        # @return [String]
        attr_accessor :physical_line_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dash_length_meters = args[:dash_length_meters] if args.key?(:dash_length_meters)
          @gap_color = args[:gap_color] if args.key?(:gap_color)
          @gap_length_meters = args[:gap_length_meters] if args.key?(:gap_length_meters)
          @material = args[:material] if args.key?(:material)
          @paint_color = args[:paint_color] if args.key?(:paint_color)
          @pattern = args[:pattern] if args.key?(:pattern)
          @physical_line_token = args[:physical_line_token] if args.key?(:physical_line_token)
        end
      end
      
      # 
      class GeostorePointCurvatureProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `curvatureStatus`
        # @return [String]
        attr_accessor :curvature_status
      
        # Curvature in radians per meter. Negative is a curve to the left and positive
        # is a curve to the right.
        # Corresponds to the JSON property `radiansPerMeter`
        # @return [Float]
        attr_accessor :radians_per_meter
      
        # How far along the line this curvature value starts to apply, in the format of
        # decimal between 0 and 1.
        # Corresponds to the JSON property `startPointFraction`
        # @return [Float]
        attr_accessor :start_point_fraction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @curvature_status = args[:curvature_status] if args.key?(:curvature_status)
          @radians_per_meter = args[:radians_per_meter] if args.key?(:radians_per_meter)
          @start_point_fraction = args[:start_point_fraction] if args.key?(:start_point_fraction)
        end
      end
      
      # 
      class GeostorePointProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `latE7`
        # @return [Fixnum]
        attr_accessor :lat_e7
      
        # 
        # Corresponds to the JSON property `lngE7`
        # @return [Fixnum]
        attr_accessor :lng_e7
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @lat_e7 = args[:lat_e7] if args.key?(:lat_e7)
          @lng_e7 = args[:lng_e7] if args.key?(:lng_e7)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
        end
      end
      
      # PointWithHeightProto encodes lat/lng through PointProto and contains altitude
      # information.
      class GeostorePointWithHeightProto
        include Google::Apis::Core::Hashable
      
        # Altitude of this point is assumed to be relative to the ground level.
        # Corresponds to the JSON property `altitudeMeters`
        # @return [Float]
        attr_accessor :altitude_meters
      
        # 
        # Corresponds to the JSON property `point`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :point
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @altitude_meters = args[:altitude_meters] if args.key?(:altitude_meters)
          @point = args[:point] if args.key?(:point)
        end
      end
      
      # This protocol buffer is included from feature.proto as an optional message.
      # Political features represent the different ways that people are divided into
      # geographical regions. This protocol buffer is applicable only to
      # TYPE_POLITICAL features and is used to store political information from the
      # feature's point of view.
      class GeostorePoliticalProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `capital`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :capital
      
        # Feature IDs of the features claimed by this feature's government that are not
        # necessarily included in the feature's geometry.
        # Corresponds to the JSON property `claim`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :claim
      
        # The Gross Domestic Product of the political region measured in millions of
        # current United States dollars. It must not be negative.
        # Corresponds to the JSON property `grossDomesticProductUsdMillions`
        # @return [Float]
        attr_accessor :gross_domestic_product_usd_millions
      
        # Percentage of population that are literate within a political region. It must
        # be between 0 and 100.
        # Corresponds to the JSON property `literacyPercent`
        # @return [Float]
        attr_accessor :literacy_percent
      
        # The number of people in this political region. This field is intended to store
        # accurate population, not an estimation such as representative value for
        # population range. It must not be negative.
        # Corresponds to the JSON property `population`
        # @return [Fixnum]
        attr_accessor :population
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @capital = args[:capital] if args.key?(:capital)
          @claim = args[:claim] if args.key?(:claim)
          @gross_domestic_product_usd_millions = args[:gross_domestic_product_usd_millions] if args.key?(:gross_domestic_product_usd_millions)
          @literacy_percent = args[:literacy_percent] if args.key?(:literacy_percent)
          @population = args[:population] if args.key?(:population)
        end
      end
      
      # 
      class GeostorePolyLineProto
        include Google::Apis::Core::Hashable
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        # A sequence of vertices connected by geodesics (the equivalent of straight
        # lines on the sphere). Adjacent vertices are connected by the shorter of the
        # two geodesics that connect them, i.e. all edges are 180 degrees or less. Note
        # that the edge definition becomes numerically unstable as the arc length
        # approaches 180 degrees. Polylines are generally expected to be non-self-
        # intersecting, but any such restriction is imposed by the user of the polyline
        # rather than the polyline itself.
        # Corresponds to the JSON property `vertex`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePointProto>]
        attr_accessor :vertex
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @metadata = args[:metadata] if args.key?(:metadata)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
          @vertex = args[:vertex] if args.key?(:vertex)
        end
      end
      
      # A general non-self-intersecting spherical polygon, consisting of one or more
      # loops defining multiple disconnected regions possibly with holes. All loops
      # should be oriented CCW around the region they define. This applies to the
      # exterior loop(s) as well as any holes. Within MapFacts (and underlying
      # infrastructure) the data fields may be replaced by a single shape_id stored in
      # internal_feature. Any such PolygonProtos shouldn't be expected to work with
      # public functions in //geostore/base/public/polygon.h.
      class GeostorePolygonProto
        include Google::Apis::Core::Hashable
      
        # The polygon loops above are basically flat: each point has a latitude and a
        # longitude but no altitude. We don't want to build real 3D models here, but we
        # do want to be able to generate 2.5D models. A 2.5D model is built by
        # translating the flat polygon upward some distance (base) then extruding it
        # upward some additional distance (height). The elevation of the bottom of the
        # extruded polygon (above ground level).
        # Corresponds to the JSON property `baseMeters`
        # @return [Float]
        attr_accessor :base_meters
      
        # ** DEPRECATED ** This is part of a splitting strategy for large polygons,
        # which was never fully launched and we decided not to pursue. For features with
        # very complex polygonal geometry, we break up the polygon into pieces that
        # align with S2 cells at various levels. We do this for performance reasons as
        # some geometry operations have quadratic complexity with regards to the total
        # number of vertices. In these cases, we store the S2 cell ID corresponding to
        # the piece of the overall polygon that is described by this specific
        # PolygonProto message. Each polygon piece is expected to be fully contained by
        # the S2 cell corresponding to this cell ID. However, note that the S2 cell ID
        # is not required to correspond to the smallest S2 cell that fully contains the
        # polygon (and often won't be). In addition, polygon pieces are required to not
        # have any overlap (which translates to having entirely disjoint S2 cell IDs, i.
        # e. one can not be parent (or grand parent, etc.) of another).
        # Corresponds to the JSON property `cellId`
        # @return [Fixnum]
        attr_accessor :cell_id
      
        # Encoding of the polygon using S2Polygon::Encode()'s compressed representation.
        # Corresponds to the JSON property `encoded`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :encoded
      
        # The distance from the bottom of the extruded polygon to the top.
        # Corresponds to the JSON property `heightMeters`
        # @return [Float]
        attr_accessor :height_meters
      
        # ** DEPRECATED ** We have switched to using exclusively the encoded form in the
        # wire format to and from MapFacts, so this field should never be populated
        # there. See go/encoded-polygons for more info. "Classic" polygon representation,
        # defined by one or more loops. The last vertex of each polyline is implicitly
        # connected to the first vertex. All loops should be specified in CCW order.
        # Corresponds to the JSON property `loop`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePolyLineProto>]
        attr_accessor :loop
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        # Some polygons are known to be rough proxies for a feature's "real" polygonal
        # representation. Such polygons are generally unsuitable for display. Rendering
        # clients should not show these in most cases. Polygons unsuitable for display
        # do have other uses, such as user location or containment analysis, or as an
        # input to learning algorithms. For features that have multiple polygons, this
        # bit should be consistently set to the same value on all polygons.
        # Corresponds to the JSON property `unsuitableForDisplay`
        # @return [Boolean]
        attr_accessor :unsuitable_for_display
        alias_method :unsuitable_for_display?, :unsuitable_for_display
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_meters = args[:base_meters] if args.key?(:base_meters)
          @cell_id = args[:cell_id] if args.key?(:cell_id)
          @encoded = args[:encoded] if args.key?(:encoded)
          @height_meters = args[:height_meters] if args.key?(:height_meters)
          @loop = args[:loop] if args.key?(:loop)
          @metadata = args[:metadata] if args.key?(:metadata)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
          @unsuitable_for_display = args[:unsuitable_for_display] if args.key?(:unsuitable_for_display)
        end
      end
      
      # This message denotes the serving portion size of a food dish.
      class GeostorePortionSize
        include Google::Apis::Core::Hashable
      
        # Required.
        # Corresponds to the JSON property `quantity`
        # @return [Fixnum]
        attr_accessor :quantity
      
        # Required. The repeated name_info field is for the unit in multiple languages.
        # Corresponds to the JSON property `unit`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto>]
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
      
      # A pose is an object's position in space, as well as its orientation. All
      # fields except lat and lng are optional. All fields are in the WGS-84 ellipsoid,
      # and rotations are right-hand rule (i.e. if the right hand thumb points along
      # a vector, curled fingers indicate positive rotation direction). An un-rotated
      # pose would be pointing due North, along the surface of the ellipsoid.
      # Rotations are applied in the order: yaw, pitch, roll. Note that the rotation
      # axes are rotated along with the model for each rotation step. Example:
      # Consider a car (w/ driver seat on the left side of the car) sitting perfectly
      # flat on the ground with: * Front (Windshield) facing due North. * Right Side (
      # Passenger door) facing due East. * Top (Roof) pointing up to the Sky. Yaw:
      # rotation around axis coming out of floor of car (i.e. compass heading), i.e.,
      # 0° = Facing North, 90° = Facing East, -90° = Facing West, 180° = Facing South
      # Pitch: rotation around axis coming out of passenger door, i.e., tilting front
      # of car (nose) up == positive pitch, tilting nose down == negative pitch Roll:
      # rotation around axis coming out of windshield of car, i.e. car leaning to the
      # right (passenger side door closer to ground) == positive roll, car leaning to
      # the left (driver side door closer to ground) == negative roll WARNING: This
      # proto is not meant to be used directly. Please use the provided libraries: //
      # geostore/base/public/pose.h //java/com/google/geostore/base/Pose.java
      class GeostorePoseProto
        include Google::Apis::Core::Hashable
      
        # The height of the pose. A positive height is above the WGS-84 ellipsoid in
        # meters; negative is below.
        # Corresponds to the JSON property `altitude`
        # @return [Float]
        attr_accessor :altitude
      
        # The index of the PoseProto in a list of PoseProtos.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        # The latitude of the pose in degrees [-90, 90].
        # Corresponds to the JSON property `lat`
        # @return [Float]
        attr_accessor :lat
      
        # The longitude of the pose in degrees (-180,180].
        # Corresponds to the JSON property `lng`
        # @return [Float]
        attr_accessor :lng
      
        # The rotation around the longitude line East tangent in degrees [-90, 90].
        # Corresponds to the JSON property `pitch`
        # @return [Float]
        attr_accessor :pitch
      
        # The rotation around the latitude line North tangent in degrees (-180, 180].
        # Corresponds to the JSON property `roll`
        # @return [Float]
        attr_accessor :roll
      
        # The rotation around the Down vector, in degrees (-180, 180], where 0 points N,
        # 90 points E, 180 points S, and -90 points W.
        # Corresponds to the JSON property `yaw`
        # @return [Float]
        attr_accessor :yaw
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @altitude = args[:altitude] if args.key?(:altitude)
          @index = args[:index] if args.key?(:index)
          @lat = args[:lat] if args.key?(:lat)
          @lng = args[:lng] if args.key?(:lng)
          @pitch = args[:pitch] if args.key?(:pitch)
          @roll = args[:roll] if args.key?(:roll)
          @yaw = args[:yaw] if args.key?(:yaw)
        end
      end
      
      # 
      class GeostorePositionProto
        include Google::Apis::Core::Hashable
      
        # For sign posts with multiple signs, this is the "column" on the sign post
        # where this specific sign is located. Indexes start at 0 and go from left to
        # right.
        # Corresponds to the JSON property `column`
        # @return [Fixnum]
        attr_accessor :column
      
        # For sign posts with multiple signs, this is the "row" on the sign post where
        # this specific sign is located. Indexes start at 0 and go from top to bottom.
        # Corresponds to the JSON property `row`
        # @return [Fixnum]
        attr_accessor :row
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
          @row = args[:row] if args.key?(:row)
        end
      end
      
      # This message represents nutrition facts for a food dish.
      class GeostorePriceInfoFoodNutritionFacts
        include Google::Apis::Core::Hashable
      
        # This message denotes calories information with an upper bound and lower bound
        # range.
        # Corresponds to the JSON property `calories`
        # @return [Google::Apis::CivicinfoV2::GeostoreCaloriesFact]
        attr_accessor :calories
      
        # This message denotes nutrition information with an upper bound and lower bound
        # range and can be represented by mass unit.
        # Corresponds to the JSON property `cholesterol`
        # @return [Google::Apis::CivicinfoV2::GeostoreNutritionFact]
        attr_accessor :cholesterol
      
        # This message denotes nutrition information with an upper bound and lower bound
        # range and can be represented by mass unit.
        # Corresponds to the JSON property `protein`
        # @return [Google::Apis::CivicinfoV2::GeostoreNutritionFact]
        attr_accessor :protein
      
        # This message denotes nutrition information with an upper bound and lower bound
        # range and can be represented by mass unit.
        # Corresponds to the JSON property `sodium`
        # @return [Google::Apis::CivicinfoV2::GeostoreNutritionFact]
        attr_accessor :sodium
      
        # This message denotes nutrition information with an upper bound and lower bound
        # range and can be represented by mass unit.
        # Corresponds to the JSON property `totalCarbohydrate`
        # @return [Google::Apis::CivicinfoV2::GeostoreNutritionFact]
        attr_accessor :total_carbohydrate
      
        # This message denotes nutrition information with an upper bound and lower bound
        # range and can be represented by mass unit.
        # Corresponds to the JSON property `totalFat`
        # @return [Google::Apis::CivicinfoV2::GeostoreNutritionFact]
        attr_accessor :total_fat
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @calories = args[:calories] if args.key?(:calories)
          @cholesterol = args[:cholesterol] if args.key?(:cholesterol)
          @protein = args[:protein] if args.key?(:protein)
          @sodium = args[:sodium] if args.key?(:sodium)
          @total_carbohydrate = args[:total_carbohydrate] if args.key?(:total_carbohydrate)
          @total_fat = args[:total_fat] if args.key?(:total_fat)
        end
      end
      
      # 
      class GeostorePriceInfoProto
        include Google::Apis::Core::Hashable
      
        # The actual food menus. This is a repeated field because a restaurant may offer
        # multiple menus, e.g. for different language or for different available time,
        # such as holidays vs non-holidays.
        # Corresponds to the JSON property `priceList`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListProto>]
        attr_accessor :price_list
      
        # All URLs that give price list information for this establishment. For food
        # menus, this would represent menu_urls. Note that this field is a repeated list
        # of UrlListProtos. Each UrlListProto instance in the list is intended to hold
        # lists of URLs that are translations of the same URL.
        # Corresponds to the JSON property `priceListUrl`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreUrlListProto>]
        attr_accessor :price_list_url
      
        # Providers of PriceInfo (e.g. SinglePlatform, YEXT) send verified and
        # unverified listings. PriceInfoStatus is used to encapsulate this information.
        # Corresponds to the JSON property `status`
        # @return [Google::Apis::CivicinfoV2::GeostorePriceInfoStatus]
        attr_accessor :status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @price_list = args[:price_list] if args.key?(:price_list)
          @price_list_url = args[:price_list_url] if args.key?(:price_list_url)
          @status = args[:status] if args.key?(:status)
        end
      end
      
      # Providers of PriceInfo (e.g. SinglePlatform, YEXT) send verified and
      # unverified listings. PriceInfoStatus is used to encapsulate this information.
      class GeostorePriceInfoStatus
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `isVerified`
        # @return [Boolean]
        attr_accessor :is_verified
        alias_method :is_verified?, :is_verified
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_verified = args[:is_verified] if args.key?(:is_verified)
        end
      end
      
      # A PriceListNameInfoProto is used by PriceListProto and fields and messages
      # contained in it for storing names, descriptions, languages, and IDs. The name
      # field and the description field must be in the same language, as specified by
      # the language field. None of the fields in this proto is required, although it
      # is not expected to have the language field set unless there is a name or
      # description. When the language field is not set, it is understood to be the
      # preferred language of the locale where the establishment is located. An empty
      # string for any of the fields is not allowed (as enforced by lints).
      class GeostorePriceListNameInfoProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # IDs are intended to be unique identifiers of PriceInfoLists, Sections, and
        # Menu items. This is enforced by the ID_DUPLICATE_PRICE_LIST_ID lint.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # The external form of a Google International Identifiers Initiative (III)
        # LanguageCode object. See google3/i18n/identifiers/languagecode.h for details.
        # We place extra restrictions on languages in addition to what the III library
        # requires. See go/geo-schema-reference/feature-properties/languages.
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # 
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @id = args[:id] if args.key?(:id)
          @language = args[:language] if args.key?(:language)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # A PriceListProto can be used to represent any type of price lists, one of
      # which is a menu of food and drinks. It contains names and descriptions,
      # together with its source URL list if it is extracted or attributed to that URL.
      # The names and descriptions are represented using repeated PriceListNameInfo
      # fields to allow versions in different languages. A PriceListProto may contain
      # multiple sections; in the context of a food menu, this would be multiple menu
      # sections, e.g. for breakfast, lunch, dinner, prix fixe, or dinner for two, etc.
      # At least one menu section must be present. Each section contains a number of
      # items; for food menus, it may be FoodMenuItems defined below. At least one
      # item must be present in each section.
      class GeostorePriceListProto
        include Google::Apis::Core::Hashable
      
        # For third party lists, represents the ID of the aggregator which provided this
        # data. Optional.
        # Corresponds to the JSON property `aggregatorId`
        # @return [Fixnum]
        attr_accessor :aggregator_id
      
        # The time period when this price list is available. Establishments are not
        # required to give available_time for any given price list, however, when this
        # field is not set, the price list is understood as available any time the
        # establishment is open.
        # Corresponds to the JSON property `availableTime`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :available_time
      
        # Cuisine information if the location the price lists attached to is an eligible
        # feature for a food menu price list. Cuisine information should also only show
        # up in a food price list.
        # Corresponds to the JSON property `cuisines`
        # @return [Array<String>]
        attr_accessor :cuisines
      
        # The repeated name_info field is for price lists listed in multiple languages.
        # When a price list has no names or descriptions, the size of the repeated field
        # name_info may be 0. There should be at most one name_info for any given
        # language.
        # Corresponds to the JSON property `nameInfo`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto>]
        attr_accessor :name_info
      
        # Each price list may have multiple sections. Note that these sections within
        # the same price list should most times contain only the same type of items for
        # sale, e.g. all sections should usually contain only food items if the
        # enclosing price list is representing food menu. However, sometimes such a
        # requirement may be wrong, for example, McDonald's may sell burgers as well as
        # toys, and the toys may be in its own section. Thus we don't enforce any
        # requirement that all sections contain only the same type of items.
        # Corresponds to the JSON property `section`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListSectionProto>]
        attr_accessor :section
      
        # Hold a list of URLs, usually to contain translations of a single URL.
        # Corresponds to the JSON property `sourceUrl`
        # @return [Google::Apis::CivicinfoV2::GeostoreUrlListProto]
        attr_accessor :source_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @aggregator_id = args[:aggregator_id] if args.key?(:aggregator_id)
          @available_time = args[:available_time] if args.key?(:available_time)
          @cuisines = args[:cuisines] if args.key?(:cuisines)
          @name_info = args[:name_info] if args.key?(:name_info)
          @section = args[:section] if args.key?(:section)
          @source_url = args[:source_url] if args.key?(:source_url)
        end
      end
      
      # A PriceListSectionProto is used to store a section of a PriceListProto. For
      # example, for a PriceListProto representing a food menu, a
      # PriceListSectionProto represents a menu section. Each PriceListSectionProto
      # contains a repeated list of items for sale; these items can be products or
      # services. Right now every section should contain items of one type.
      class GeostorePriceListSectionProto
        include Google::Apis::Core::Hashable
      
        # Message containing calls to action specified by the business owner.
        # Corresponds to the JSON property `callToAction`
        # @return [Google::Apis::CivicinfoV2::GeostoreCallToActionProto]
        attr_accessor :call_to_action
      
        # To store food and drink items when the containing PriceListSectionProto is a
        # food menu section.
        # Corresponds to the JSON property `foodItem`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFoodMenuItemProto>]
        attr_accessor :food_item
      
        # To store any items when the containing PriceListSectionProto is not food /
        # legacy services.
        # Corresponds to the JSON property `item`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreComposableItemProto>]
        attr_accessor :item
      
        # This has to have at most one value.
        # Corresponds to the JSON property `itemType`
        # @return [Array<String>]
        attr_accessor :item_type
      
        # The external form of a Google International Identifiers Initiative (III)
        # LanguageCode object. See google3/i18n/identifiers/languagecode.h for details.
        # We place extra restrictions on languages in addition to what the III library
        # requires. See go/geo-schema-reference/feature-properties/languages. When set,
        # represents the language of the section and its items. Any section and item
        # level name infos must match this language. Optional.
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # One or more media items (photos, videos, etc.) describing this section /
        # category.
        # Corresponds to the JSON property `media`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreMediaItemProto>]
        attr_accessor :media
      
        # The repeated name_info field is for price list sections listed in multiple
        # languages. When a price list section has no names or descriptions, the size of
        # the repeated field name_info may be 0. There should be at most one name_info
        # for any given language.
        # Corresponds to the JSON property `nameInfo`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceListNameInfoProto>]
        attr_accessor :name_info
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @call_to_action = args[:call_to_action] if args.key?(:call_to_action)
          @food_item = args[:food_item] if args.key?(:food_item)
          @item = args[:item] if args.key?(:item)
          @item_type = args[:item_type] if args.key?(:item_type)
          @language = args[:language] if args.key?(:language)
          @media = args[:media] if args.key?(:media)
          @name_info = args[:name_info] if args.key?(:name_info)
        end
      end
      
      # This message represents a price range of an attribute. The meaning of the
      # price bounds is domain specific. But mainly they are soft bounds for a normal
      # usage. E.g. "restaurant prices" are subject to a higher level of "soft" bounds
      # than "museum admission price" NOTE: In the future, it could be useful to have
      # a 'factor' field. For example, if you get billed per 2 hours or per 30 minutes.
      class GeostorePriceRangeProto
        include Google::Apis::Core::Hashable
      
        # Currency code for the price range: a valid currency code from i18n/identifiers/
        # currencycode.h. Lower and upper price are both assumed to use the same
        # currency.
        # Corresponds to the JSON property `currency`
        # @return [String]
        attr_accessor :currency
      
        # This message allows unbounded price ranges. e.g. Lower_price is undefined. At
        # least one of the two prices must be set for the price range to be meaningful.
        # Corresponds to the JSON property `lowerPrice`
        # @return [Float]
        attr_accessor :lower_price
      
        # 
        # Corresponds to the JSON property `units`
        # @return [String]
        attr_accessor :units
      
        # 
        # Corresponds to the JSON property `upperPrice`
        # @return [Float]
        attr_accessor :upper_price
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @currency = args[:currency] if args.key?(:currency)
          @lower_price = args[:lower_price] if args.key?(:lower_price)
          @units = args[:units] if args.key?(:units)
          @upper_price = args[:upper_price] if args.key?(:upper_price)
        end
      end
      
      # PropertyValueStatusProto specifies what we know about a field corresponding to
      # FeaturePropertyId's value in the absence of any specific value. For now, it
      # just indicates when we know that there is no value. Eventually it might also
      # indicate that we know it has value, just not what it is, etc.
      class GeostorePropertyValueStatusProto
        include Google::Apis::Core::Hashable
      
        # Message to represent a "feature property" as an abstract construct. Most
        # feature properties are mapped one to one with the EditProto field types.
        # However in some cases the EditProto field type granularity is too coarse to
        # support use-cases that rely on feature properties (such as per-value rights
        # tracking). When that is the case, the feature property is augmented with a
        # secondary field.
        # Corresponds to the JSON property `propertyId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto]
        attr_accessor :property_id
      
        # `value_status` specifies whether the feature has a value for the property.
        # This should always be set to something other than the default value (`
        # PROPERTY_VALUE_STATUS_UNSPECIFIED`).
        # Corresponds to the JSON property `valueStatus`
        # @return [String]
        attr_accessor :value_status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @property_id = args[:property_id] if args.key?(:property_id)
          @value_status = args[:value_status] if args.key?(:value_status)
        end
      end
      
      # A container for a set of protected fields associated with a single FPID.
      class GeostoreProtectedFieldContainerProto
        include Google::Apis::Core::Hashable
      
        # Message to represent a "feature property" as an abstract construct. Most
        # feature properties are mapped one to one with the EditProto field types.
        # However in some cases the EditProto field type granularity is too coarse to
        # support use-cases that rely on feature properties (such as per-value rights
        # tracking). When that is the case, the feature property is augmented with a
        # secondary field.
        # Corresponds to the JSON property `featurePropertyId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto]
        attr_accessor :feature_property_id
      
        # A set of values associated with the above FPID. Must be non-empty.
        # Corresponds to the JSON property `values`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreProtectedFieldValueProto>]
        attr_accessor :values
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_property_id = args[:feature_property_id] if args.key?(:feature_property_id)
          @values = args[:values] if args.key?(:values)
        end
      end
      
      # A handle referencing a MapFacts protected field payload.
      class GeostoreProtectedFieldHandleProto
        include Google::Apis::Core::Hashable
      
        # Message to represent a "feature property" as an abstract construct. Most
        # feature properties are mapped one to one with the EditProto field types.
        # However in some cases the EditProto field type granularity is too coarse to
        # support use-cases that rely on feature properties (such as per-value rights
        # tracking). When that is the case, the feature property is augmented with a
        # secondary field.
        # Corresponds to the JSON property `featurePropertyId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeaturePropertyIdProto]
        attr_accessor :feature_property_id
      
        # The globally unique ID of the protected field payload.
        # Corresponds to the JSON property `payloadId`
        # @return [Fixnum]
        attr_accessor :payload_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_property_id = args[:feature_property_id] if args.key?(:feature_property_id)
          @payload_id = args[:payload_id] if args.key?(:payload_id)
        end
      end
      
      # The contents associated with a single value of a protected field.
      class GeostoreProtectedFieldValueProto
        include Google::Apis::Core::Hashable
      
        # Serialized FieldProto encrypted with the Keystore service_key for
        # feature_property_id.
        # Corresponds to the JSON property `encryptedFieldproto`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :encrypted_fieldproto
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @encrypted_fieldproto = args[:encrypted_fieldproto] if args.key?(:encrypted_fieldproto)
        end
      end
      
      # This is a minimal version of SourceInfoProto.
      class GeostoreProvenanceProto
        include Google::Apis::Core::Hashable
      
        # The dataset from which this the referenced data was created. The content of
        # this string will be determined by the data provider, and may encode extra
        # information, such as data confidence.
        # Corresponds to the JSON property `dataset`
        # @return [String]
        attr_accessor :dataset
      
        # The data provider from which the referenced data was generated.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataset = args[:dataset] if args.key?(:dataset)
          @provider = args[:provider] if args.key?(:provider)
        end
      end
      
      # Encapsulates ramp-specific properties.
      class GeostoreRampProto
        include Google::Apis::Core::Hashable
      
        # The highest priority of any TYPE_ROAD endpoint segment which is transitively
        # connected to this ramp via other ramp segments. For instance, if we have two
        # roads connected through a series of ramps (omitting intersections): Road(P=96)-
        # > Ramp 1 -> Ramp 2 -> Ramp 3 -> Road(P=122) -> Road(P=144) The `
        # max_connected_priority` of all three intermediary ramps is 122. It's not 144,
        # since Road(P=144) is connected through another road, not a ramp. This differs
        # from the usual `SegmentProto.priority` field, which contains the lowest
        # priority across any connected road segment.
        # Corresponds to the JSON property `maxConnectedPriority`
        # @return [String]
        attr_accessor :max_connected_priority
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_connected_priority = args[:max_connected_priority] if args.key?(:max_connected_priority)
        end
      end
      
      # This message is embedded within a FeatureProto. It has rank calculation
      # details such as available rank signals and rank signal mixer used to compute
      # final rank. For more details, see go/oyster-rank.
      class GeostoreRankDetailsProto
        include Google::Apis::Core::Hashable
      
        # A list of signals. Each one is extracted separately by a SignalExtractor.
        # Corresponds to the JSON property `signal`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRankSignalProto>]
        attr_accessor :signal
      
        # The signal mixer that was used to calculate the rank.
        # Corresponds to the JSON property `signalMixerType`
        # @return [String]
        attr_accessor :signal_mixer_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @signal = args[:signal] if args.key?(:signal)
          @signal_mixer_type = args[:signal_mixer_type] if args.key?(:signal_mixer_type)
        end
      end
      
      # This message is embedded in the RankDetailsProto. It represents one rank
      # signal, which is a floating point value estimating the Oyster Rank of the
      # feature.
      class GeostoreRankSignalProto
        include Google::Apis::Core::Hashable
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # A value in the range [0, 1] estimating Oyster Rank according to this signal.
        # Non-provider specific signals (e.g. SIGNAL_POPULATION) are interpreted by some
        # common code in the ranking pipeline. Because of that, data providers should
        # leave this field empty when setting such signals (so that the rank assignment
        # can be uniform across all features regardless of contributing data providers).
        # On the other hand, provider-specific signals (e.g. SIGNAL_ZENRIN_CITY_CATEGORY)
        # are required to specify the rank field (it is not optional for them). That is
        # because no code other than that of the provider itself will be able to fill in
        # a meaningful value later on. We don't want clients to be reading from the
        # raw_scalar / raw_string fields to interpret the data.
        # Corresponds to the JSON property `rank`
        # @return [Float]
        attr_accessor :rank
      
        # The raw scalar value that was used to compute 'rank' above. The meaning of
        # this attribute changes depending on the signal type.
        # Corresponds to the JSON property `rawScalar`
        # @return [Float]
        attr_accessor :raw_scalar
      
        # The raw string value that was used to compute 'rank' above. The meaning of
        # this attribute changes depending on the signal type.
        # Corresponds to the JSON property `rawString`
        # @return [String]
        attr_accessor :raw_string
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @metadata = args[:metadata] if args.key?(:metadata)
          @rank = args[:rank] if args.key?(:rank)
          @raw_scalar = args[:raw_scalar] if args.key?(:raw_scalar)
          @raw_string = args[:raw_string] if args.key?(:raw_string)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # A RawDataProto is a key-value pair that represents arbitrary source data from
      # a particular provider. Raw data can be attached to features using their
      # source_info field.
      class GeostoreRawDataProto
        include Google::Apis::Core::Hashable
      
        # The key associated with this data item. For source data in shape file format,
        # this will typically be a column name. Keys need to be unique with respect to a
        # particular data source (see DataSourceProto), but they do not need to be
        # globally unique. You can look up the documentation for a key (e.g. a longer
        # label and description) by following the source_id link of the parent
        # SourceInfoProto, which takes you to a TYPE_DATA_SOURCE feature, and then
        # looking up the corresponding RawMetadataProto object for this key in that
        # feature's optional data_source field.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # All data items are represented as strings, the logic being that it is easy to
        # convert other data types to strings, and there is no need to access this data
        # efficiently.
        # Corresponds to the JSON property `valueString`
        # @return [String]
        attr_accessor :value_string
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @key = args[:key] if args.key?(:key)
          @value_string = args[:value_string] if args.key?(:value_string)
        end
      end
      
      # 
      class GeostoreRawMetadataProto
        include Google::Apis::Core::Hashable
      
        # Method to use when conflating together RawDataProto values at the same key NB:
        # If you add a new ConflationMethod, then you must add the corresponding logic
        # to MergeRawData to conflate the RawDataProto values using this method.
        # Corresponds to the JSON property `conflationMethod`
        # @return [String]
        attr_accessor :conflation_method
      
        # Self-contained documentation about what this field represents and how its
        # values are encoded.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # The key being described.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # A longer, human-readable name associated with this key. The label might be
        # used in a data explorer tool, for example.
        # Corresponds to the JSON property `label`
        # @return [String]
        attr_accessor :label
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @conflation_method = args[:conflation_method] if args.key?(:conflation_method)
          @description = args[:description] if args.key?(:description)
          @key = args[:key] if args.key?(:key)
          @label = args[:label] if args.key?(:label)
        end
      end
      
      # A latitude-longitude rectangle, represented as two diagonally opposite points "
      # lo" and "hi". The rectangle is considered to be a closed region, i.e. it
      # includes its boundary. The latitude bounds must be in the range -90 to 90
      # degrees inclusive, and the longitude bounds must be in the range -180 to 180
      # degrees inclusive. Various cases include: - If lo == hi, the rectangle
      # consists of a single point. - If lo.longitude > hi.longitude, the longitude
      # range is "inverted" (the rectangle crosses the 180 degree longitude line). -
      # If lo.longitude == -180 degrees and hi.longitude = 180 degrees, the rectangle
      # includes all longitudes. - If lo.longitude = 180 degrees and hi.longitude = -
      # 180 degrees, the longitude range is empty. - If lo.latitude > hi.latitude, the
      # latitude range is empty.
      class GeostoreRectProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `hi`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :hi
      
        # 
        # Corresponds to the JSON property `lo`
        # @return [Google::Apis::CivicinfoV2::GeostorePointProto]
        attr_accessor :lo
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hi = args[:hi] if args.key?(:hi)
          @lo = args[:lo] if args.key?(:lo)
        end
      end
      
      # This protocol buffer supports a name per region per language, allowing it to
      # represent the name of a given feature in different regions and languages. For
      # example, the Persian Gulf has different English names in UAE versus Lebanon;
      # each would need to be represented as distinct RegionSpecificNameProtos.
      class GeostoreRegionSpecificNameProto
        include Google::Apis::Core::Hashable
      
        # If true, this region specific name should be appended, in parentheses, to the
        # appropriate name from FeatureProto.name, for the default rest of world
        # behavior.
        # Corresponds to the JSON property `displayableAsAlternativeName`
        # @return [Boolean]
        attr_accessor :displayable_as_alternative_name
        alias_method :displayable_as_alternative_name?, :displayable_as_alternative_name
      
        # A name for a Feature (street name, point of interest, city, building, etc). We
        # currently use NameProto for two essentially disjoint purposes: 1. Common names,
        # which can be language-specific, or have other kinds of variations. 2. Opaque
        # IDs, such as postal codes, which only have the `text` field set, and
        # potentially some flags. This includes internal-only features like template ids.
        # Each NameProto representing a common name corresponds to an assertion that a
        # fluent speaker or writer of a language would recognize NameProto.text to name
        # the given feature in that language. As such, NameProtos are stored in a
        # repeated field, often having: 1. multiple names with the same text and varying
        # languages, and 2. multiple names with the same language and varying texts.
        # Corresponds to the JSON property `name`
        # @return [Google::Apis::CivicinfoV2::GeostoreNameProto]
        attr_accessor :name
      
        # Region code (or other identifier) for the region.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @displayable_as_alternative_name = args[:displayable_as_alternative_name] if args.key?(:displayable_as_alternative_name)
          @name = args[:name] if args.key?(:name)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # Raw polygon adjustments to apply to this feature's base polygon to construct a
      # specific region's view of this feature's polygon.
      class GeostoreRegionalPolygonAdjustmentProto
        include Google::Apis::Core::Hashable
      
        # A general non-self-intersecting spherical polygon, consisting of one or more
        # loops defining multiple disconnected regions possibly with holes. All loops
        # should be oriented CCW around the region they define. This applies to the
        # exterior loop(s) as well as any holes. Within MapFacts (and underlying
        # infrastructure) the data fields may be replaced by a single shape_id stored in
        # internal_feature. Any such PolygonProtos shouldn't be expected to work with
        # public functions in //geostore/base/public/polygon.h.
        # Corresponds to the JSON property `polygonToAdd`
        # @return [Google::Apis::CivicinfoV2::GeostorePolygonProto]
        attr_accessor :polygon_to_add
      
        # A general non-self-intersecting spherical polygon, consisting of one or more
        # loops defining multiple disconnected regions possibly with holes. All loops
        # should be oriented CCW around the region they define. This applies to the
        # exterior loop(s) as well as any holes. Within MapFacts (and underlying
        # infrastructure) the data fields may be replaced by a single shape_id stored in
        # internal_feature. Any such PolygonProtos shouldn't be expected to work with
        # public functions in //geostore/base/public/polygon.h.
        # Corresponds to the JSON property `polygonToSubtract`
        # @return [Google::Apis::CivicinfoV2::GeostorePolygonProto]
        attr_accessor :polygon_to_subtract
      
        # Region code (or other identifier) for the region.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @polygon_to_add = args[:polygon_to_add] if args.key?(:polygon_to_add)
          @polygon_to_subtract = args[:polygon_to_subtract] if args.key?(:polygon_to_subtract)
          @region_code = args[:region_code] if args.key?(:region_code)
        end
      end
      
      # The polygon composition recipe for a specific region's view of this feature's
      # geometry, based on disputed area claims asserted by this country. Note that
      # the included / excluded claims listed for a given region's view of this
      # feature may not match up exactly with which claims the region recognizes /
      # does not recognize for this feature. Claims may only be included or excluded
      # for regions that themselves are a party to the dispute, i.e. a region's view
      # of itself will include its own claims, and a region's view of another feature
      # will exclude its own claims. See current Geopolitical policy at go/
      # geopolitical-policy-primer.
      class GeostoreRegionalPolygonComposingClaimsProto
        include Google::Apis::Core::Hashable
      
        # Region code (or other identifier) for the region.
        # Corresponds to the JSON property `regionCode`
        # @return [String]
        attr_accessor :region_code
      
        # TYPE_DISPUTED_AREAs claimed by this feature excluded from this region's view
        # of the feature's geometry. (The TDAs must have polygonal geometry and be
        # referenced in this feature's political.claim field.) The polygons of these
        # claims will be subtracted to this feature's base polygon when this feature is
        # viewed from the specified region.
        # Corresponds to the JSON property `regionExcludedClaims`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :region_excluded_claims
      
        # TYPE_DISPUTED_AREAs claimed by this feature and included in this region's view
        # of the feature's geometry. (The TDAs must have polygonal geometry and be
        # referenced in this feature's political.claim field.) The polygons of these
        # claims will be added to this feature's base polygon when this feature is
        # viewed from the specified region.
        # Corresponds to the JSON property `regionIncludedClaims`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :region_included_claims
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @region_code = args[:region_code] if args.key?(:region_code)
          @region_excluded_claims = args[:region_excluded_claims] if args.key?(:region_excluded_claims)
          @region_included_claims = args[:region_included_claims] if args.key?(:region_included_claims)
        end
      end
      
      # A collection of information that applies to a polygonal area.
      class GeostoreRegulatedAreaProto
        include Google::Apis::Core::Hashable
      
        # The emissions stickers a vehicle must have to enter or operate within this
        # regulated area. The values are implicitly OR'd—a vehicle only needs one of the
        # stickers to be allowed.
        # Corresponds to the JSON property `requiredEmissionsSticker`
        # @return [Array<String>]
        attr_accessor :required_emissions_sticker
      
        # The set of restrictions that apply to a zone. These restrictions may limit the
        # routability of every segment contained within the defined feature.polygon.
        # Repeated restrictions are treated collectively as an OR meaning that segments
        # in the zone are only routable if none of the restrictions apply. If any
        # segments within the defined polygon should not have these restrictions applied,
        # they must list this regulated area's feature id in their feature.
        # exempt_regulated_area field.
        # Corresponds to the JSON property `restriction`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRestrictionProto>]
        attr_accessor :restriction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @required_emissions_sticker = args[:required_emissions_sticker] if args.key?(:required_emissions_sticker)
          @restriction = args[:restriction] if args.key?(:restriction)
        end
      end
      
      # This message is embedded within a FeatureProto, and represents a geographic or
      # logical relationship of that feature to some other feature. Note that some
      # relation types are there purely for the purpose of grouping together other
      # relation types. They are noted as ABSTRACT in comments. Other relation types
      # are no longer supported / in use. They are noted as DEPRECATED in comments (
      # and marked with the standard deprecated option, too). Other relation types are
      # reserved for future use or just not intended for use at all, for various
      # internal reasons. They are noted as RESERVED in comments. WARNING: Updates to
      # this proto within a FeatureProto's related_feature field handled by standalone
      # pipelines and are NOT atomic with regard to updates to the features being
      # referenced; we do not guarantee that a given MapFacts snapshot will be
      # consistent between this field and the related features.
      class GeostoreRelationProto
        include Google::Apis::Core::Hashable
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # If and only if the other feature is of TYPE_COUNTRY, the 2-letter country code.
        # This is the FLAG_COUNTRY_CODE_2 name of the country component.
        # Corresponds to the JSON property `otherFeatureCountryCode`
        # @return [String]
        attr_accessor :other_feature_country_code
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `otherFeatureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :other_feature_id
      
        # RESERVED
        # Corresponds to the JSON property `otherFeatureName`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreNameProto>]
        attr_accessor :other_feature_name
      
        # If and only if the other feature is of TYPE_DISPUTED_AREA, the territorial
        # administrator found in its GeopoliticalAttachmentProto.administered_by field,
        # if any. Since this string is copied exactly, it may be a 2-letter country code
        # or another type of descriptive string.
        # Corresponds to the JSON property `otherFeatureTerritorialAdministrator`
        # @return [String]
        attr_accessor :other_feature_territorial_administrator
      
        # The type of the feature to which we're relating.
        # Corresponds to the JSON property `otherFeatureType`
        # @return [Fixnum]
        attr_accessor :other_feature_type
      
        # ** DEPRECATED ** If relation is exactly RELATION_OVERLAPS but not any of its
        # subcategories, overlap_fraction contains an estimate of the fraction of the
        # geometry of this feature that intersects with the other feature, ranging from
        # 0.0 to 1.0. Note that this is a rough estimate based on cell coverings, and
        # may not be very accurate. In particular, values of 0.0 and 1.0 are possible,
        # even though in principle they should not be.
        # Corresponds to the JSON property `overlapFraction`
        # @return [Float]
        attr_accessor :overlap_fraction
      
        # The relationship of the feature that contains this RelationProto to the
        # feature other_feature_id. Note the relation_is_reversed field below. Some
        # relations imply weak references, other strong ones. Strong references are
        # annotated above but you can also refer to IsRelationStrong() in geostore/base/
        # public/relation.h.
        # Corresponds to the JSON property `relation`
        # @return [String]
        attr_accessor :relation
      
        # RESERVED
        # Corresponds to the JSON property `relationIsReversed`
        # @return [Boolean]
        attr_accessor :relation_is_reversed
        alias_method :relation_is_reversed?, :relation_is_reversed
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @metadata = args[:metadata] if args.key?(:metadata)
          @other_feature_country_code = args[:other_feature_country_code] if args.key?(:other_feature_country_code)
          @other_feature_id = args[:other_feature_id] if args.key?(:other_feature_id)
          @other_feature_name = args[:other_feature_name] if args.key?(:other_feature_name)
          @other_feature_territorial_administrator = args[:other_feature_territorial_administrator] if args.key?(:other_feature_territorial_administrator)
          @other_feature_type = args[:other_feature_type] if args.key?(:other_feature_type)
          @overlap_fraction = args[:overlap_fraction] if args.key?(:overlap_fraction)
          @relation = args[:relation] if args.key?(:relation)
          @relation_is_reversed = args[:relation_is_reversed] if args.key?(:relation_is_reversed)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
        end
      end
      
      # A restriction group represents common properties of a set of restrictions on
      # segments that are associated with the same underlying cause across a
      # geographic region. Every segment referenced by this restriction group should
      # have at least one restriction that refers backs to this restriction group. The
      # standard feature properties have the following interpretations: name - A name
      # that represents the name for this restriction group. kg_property - A reference
      # back to a KG event in case this restriction group belongs to an event in KG. /
      # geo/type/restriction_group/associated_event contains a mid to the associated
      # event.
      class GeostoreRestrictionGroupProto
        include Google::Apis::Core::Hashable
      
        # Whether this restriction group's travel_pattern_restrictions are controlled or
        # modified by an electronic sign that can dynamically affect the exact nature of
        # the restriction or eligibility criteria.
        # Corresponds to the JSON property `isVariable`
        # @return [Boolean]
        attr_accessor :is_variable
        alias_method :is_variable?, :is_variable
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # Signpost features relevant to the travel_pattern_restrictions of this
        # restriction group. This is a weak reference, and optionally set; there is also
        # no guarantee that the travel_pattern_restrictions match the contents of signs
        # on referenced signposts.
        # Corresponds to the JSON property `relatedSignposts`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :related_signposts
      
        # FeatureId of all segments that have a RestrictionProto referring back to this
        # RestrictionGroup.
        # Corresponds to the JSON property `segment`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :segment
      
        # The restrictions applicable to all segments and lanes referencing this
        # restriction group, with traveler criteria modeled using TravelPatternProto.
        # The restriction is normalized on this group, but may also be asynchronously
        # denormalized onto segments and/or lanes by a MapFacts trigger. This field must
        # be set IFF this restriction group is gcid:travel_pattern_restriction_group.
        # Corresponds to the JSON property `travelPatternRestrictions`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTravelPatternRestrictionProto>]
        attr_accessor :travel_pattern_restrictions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_variable = args[:is_variable] if args.key?(:is_variable)
          @metadata = args[:metadata] if args.key?(:metadata)
          @related_signposts = args[:related_signposts] if args.key?(:related_signposts)
          @segment = args[:segment] if args.key?(:segment)
          @travel_pattern_restrictions = args[:travel_pattern_restrictions] if args.key?(:travel_pattern_restrictions)
        end
      end
      
      # A restriction is an expression that limits when an action can be taken. Each
      # restriction has a set of conditions. If all of the conditions are true, then
      # the restriction applies and the action cannot be taken. For example, the
      # restriction "no turns 3-5pm except buses" would have two conditions: "time is
      # 3-5pm" and "vehicle is not a bus". If both of these conditions apply, the
      # restriction is true, and the turn is prohibited. Multiple restrictions may
      # apply to the same action. Clients handle this by always declaring
      # RestrictionProto as a "repeated" element. The semantics of having multiple
      # restrictions are that if any restriction applies, then the action cannot be
      # taken. In other words, restrictions are OR-ed together. Putting all of this
      # together, a set of RestrictionProtos can be interpreted as a bool expression
      # in disjunctive normal form: (A and B) or (D and E and F) or (G and H) The
      # action is prohibited if this expression is true. Note that a restriction with
      # no conditions is always true, i.e. its action is always prohibited. NOTE:
      # RestrictionProtos are often compared against one another (e.g. to check for
      # duplicate/redundant restrictions) by making them comparable via
      # GetComparableRestriction() in google3/geostore/base/internal/restriction.cc.
      # Any fields that don't contribute to the definition of a restriction in the
      # real world should be bundled with the annotative fields near the bottom and
      # excluded in GetComparableRestriction(). LINT.IfChange
      class GeostoreRestrictionProto
        include Google::Apis::Core::Hashable
      
        # The restriction only applies in these specific autonomous driving product
        # scenarios. NOTE: This should only be set on restrictions with
        # TRAVEL_AUTONOMOUS_VEHICLE travel mode.
        # Corresponds to the JSON property `autonomousDrivingProducts`
        # @return [Array<String>]
        attr_accessor :autonomous_driving_products
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `intersectionGroup`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :intersection_group
      
        # Whether local indicators (e.g. an electronic road sign) is thought to affect
        # the conditions or timing of this restriction, making the real-world
        # restriction more specific or potentially different than is defined in this
        # restriction. WARNING: For certain restriction types, this field is populated
        # by a MapFacts trigger, which propagates the is_variable bool from the
        # referenced restriction group. Edits by other editors will be overwritten.
        # Corresponds to the JSON property `isVariable`
        # @return [Boolean]
        attr_accessor :is_variable
        alias_method :is_variable?, :is_variable
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `restrictionGroup`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :restriction_group
      
        # The identification for this restriction. This ID is only populated for
        # LaneProto.restriction. This ID is locally and historically unique within a
        # LaneProto.
        # Corresponds to the JSON property `restrictionId`
        # @return [Fixnum]
        attr_accessor :restriction_id
      
        # A token that can be used to identify the version of the data about this
        # restriction.
        # Corresponds to the JSON property `restrictionToken`
        # @return [String]
        attr_accessor :restriction_token
      
        # The known schedule of when this restriction applies, in terms of time
        # intervals or periods of the year, e.g. 3-5pm Mon-Fri except holidays.
        # Corresponds to the JSON property `schedule`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :schedule
      
        # The scope that the restriction applies to. - SCOPE_DIRECTION means the segment/
        # sibling pair is restricted in the direction of the segment that contains this
        # RestrictionProto. For segment/sibling pairs with pedestrian facilities (and
        # thus side-of-road routing) the RestrictionProto restricts both facilities in
        # the direction of the segment (assuming that the restriction applies to travel
        # mode TRAVEL_PEDESTRIAN). - SCOPE_SIDE means the RestrictionProto applies only
        # to the side of road that the containing segment represents. That sibling's
        # pedestrian facility is restricted in both directions. Schema constraints: -
        # SCOPE_SIDE must be set if and only if travel_mode == [TRAVEL_PEDESTRIAN] and
        # the segment containing the restriction has the pedestrian_facility field set
        # and is not set to PEDESTRIAN_FACILITY_UNKNOWN. Such restrictions must have no
        # subpath. - All other restrictions must have this field set to SCOPE_DIRECTION (
        # whether explicitly or implicitly). This distinction is necessary for cases
        # such as pedestrian facility on one-way segment/sibling roads. NOTE: This field
        # only makes sense in the context of segment restrictions, not lane restrictions.
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        # Restriction Style defines the semantics of the subpath field, as defined above
        # in the documentation of subpath.
        # Corresponds to the JSON property `style`
        # @return [String]
        attr_accessor :style
      
        # "subpath" specifies the GeoStore segments that this restriction applies to,
        # according to the restriction_style field below. Segments that are referenced
        # by this subpath field also refer to this feature back via the same subpath
        # field. For all styles of restriction, all segments in the subpath must have
        # identical copies of the restriction. In other words, restrictions are
        # duplicated along every segment in the subpath. Note that subpaths of length 1
        # do not have any purpose and are disallowed. Note that it is possible to
        # represent restrictions either using STYLE_CONTIGUOUS, or depending on the
        # length of the subpath, one of the more specific STYLE_SINGLE, STYLE_TURN, or
        # STYLE_IN_OUT. New code should use the more specific alternatives if possible,
        # as they support instant updates. For restriction_style == STYLE_CONTIGUOUS (
        # the default): "subpath" can either be empty, for a single-segment restriction,
        # or it specifies exactly the sequence of segments which this restriction
        # applies to. The subpath may be used to specify a turn restriction (a subpath
        # of length 2) or to prohibit more complex maneuvers. For example, when merging
        # onto a road from the right-hand side it may not be possible to make an
        # immediate left turn due to insufficient time to cross the intervening lanes or
        # the presence of a physical barrier. This would be indicated by a subpath
        # restriction of length 3 or more. For restriction_style == STYLE_SINGLE: The
        # subpath field of the Restriction must be empty. The restriction applies only
        # to the segment it is attached to. There must not be an intersection group
        # specified. For restriction_style == STYLE_TURN: The subpath field of the
        # Restriction must contain exactly two segments. The first is called the "
        # in_segment", the second is the "out_segment". They must be contiguous, i.e.
        # the end intersection of the in_segment is the start intersection of the
        # out_segment. The restriction applies only to a direct maneuver from the
        # in_segment to the out_segment. Other paths from the in_segment to the
        # out_segment are not restricted. There must not be an intersection group
        # specified. For restriction_style == STYLE_IN_OUT: The subpath field of the
        # Restriction must contain exactly two segments. The first is called the "
        # in_segment", the second is the "out_segment". Note that the two segments
        # define paths, but may not actually be one. The end intersection of the
        # in_segment must be in an intersection group which also contains the start
        # intersection of the out_segment. The in- and out-segments are not required to
        # be adjacent, but may be. Either way, the restriction applies to any path from
        # the in_segment to the out_segment through the intersection group, not just
        # direct turns. The intersection_group must be specified. Note that clients
        # which read restrictions and need to know which paths are restricted by a given
        # IN_OUT restriction must expand the IN_OUT restriction by finding all paths
        # through the intersection group from the in_segment to the out_segment.
        # Corresponds to the JSON property `subpath`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :subpath
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        # Non-schedule options for when this restriction applies.
        # Corresponds to the JSON property `timeApplicability`
        # @return [String]
        attr_accessor :time_applicability
      
        # Restriction applies only to the given travel modes. This field is always set (
        # ID_SEGMENT_RESTRICTION_MISSING_TRAVEL_MODE), but may be missing in historical
        # feature reads. Historically, no travel modes has meant "all travel modes",
        # except they didn't really even mean that, because Pathfinder would use a
        # complex set of heuristics to interpret the "correct" travel modes. Pathfinder
        # currently (last updated August 2013) has heuristics to cope with incomplete
        # data that reduce or extend application of the specified restrictions to
        # pedestrians or bicycles. We are actively working to remove these heuristics
        # and replace them with explicit, correct travel modes in the data. See b/
        # 8746491.
        # Corresponds to the JSON property `travelMode`
        # @return [Array<String>]
        attr_accessor :travel_mode
      
        # Describes the travel patterns which must be met for a travel-related attribute
        # to apply. TravelPatternProto makes a positive assertion about the travel-
        # related attribute: If the TravelPatternProto is met, then the attribute
        # applies. TravelPatternProto itself matches patterns against positive or
        # negative criteria. For example, a TravelPatternProto may describe a pattern
        # composed of "not within X time schedule" and "driving X vehicle type". Each
        # criterion specifies a way of matching against a given instance of travel. For
        # instance: - A time schedule matches if a specific point in travel time falls
        # within the time schedule. - An occupancy matches if the vehicle's occupancy
        # falls within the range specified. A TravelPatternProto contains one or more
        # criteria. To model multiple criteria, a TravelPatternProto must specify the
        # boolean operation to combine the multiple criteria terms with (e.g. "A and B"
        # or "A or B"). The TravelPatternProto as whole may be negated ("not (A or B))",
        # regardless of whether it's a singular criterion or multiple criteria (via
        # terms). This allows us to express complex criteria without denormalizing the
        # negation. For instance: "(A && !(B || C || D))" vs "(A && !B) || (A && !C) || (
        # A && !D)". Use the geostore::TravelPattern library to validate and
        # canonicalize TravelPatternProtos. LINT.IfChange
        # Corresponds to the JSON property `travelPattern`
        # @return [Google::Apis::CivicinfoV2::GeostoreTravelPatternProto]
        attr_accessor :travel_pattern
      
        # The type of restriction. This is not a condition, but rather tells you what
        # kind of restriction it is. This field should always be set.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # A set of vehicle attribute conditionals (ex: weight >= 20T && num_trailers = 2)
        # used to define a slice of all possible vehicles. This can be useful for
        # filtering one or more vehicles by a predicate. LINT.IfChange
        # Corresponds to the JSON property `vehicleAttributeFilter`
        # @return [Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto]
        attr_accessor :vehicle_attribute_filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @autonomous_driving_products = args[:autonomous_driving_products] if args.key?(:autonomous_driving_products)
          @intersection_group = args[:intersection_group] if args.key?(:intersection_group)
          @is_variable = args[:is_variable] if args.key?(:is_variable)
          @metadata = args[:metadata] if args.key?(:metadata)
          @restriction_group = args[:restriction_group] if args.key?(:restriction_group)
          @restriction_id = args[:restriction_id] if args.key?(:restriction_id)
          @restriction_token = args[:restriction_token] if args.key?(:restriction_token)
          @schedule = args[:schedule] if args.key?(:schedule)
          @scope = args[:scope] if args.key?(:scope)
          @style = args[:style] if args.key?(:style)
          @subpath = args[:subpath] if args.key?(:subpath)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
          @time_applicability = args[:time_applicability] if args.key?(:time_applicability)
          @travel_mode = args[:travel_mode] if args.key?(:travel_mode)
          @travel_pattern = args[:travel_pattern] if args.key?(:travel_pattern)
          @type = args[:type] if args.key?(:type)
          @vehicle_attribute_filter = args[:vehicle_attribute_filter] if args.key?(:vehicle_attribute_filter)
        end
      end
      
      # RGB 0-1, where the range of each value is [0,1] instead of [0,255]. Values may
      # be linear RGB or sRGB; RGB values are frequently stored as sRGB (https://
      # stackoverflow.com/a/12894053 explains the difference).
      class GeostoreRgbColor
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `blue`
        # @return [Float]
        attr_accessor :blue
      
        # 
        # Corresponds to the JSON property `green`
        # @return [Float]
        attr_accessor :green
      
        # 
        # Corresponds to the JSON property `red`
        # @return [Float]
        attr_accessor :red
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @blue = args[:blue] if args.key?(:blue)
          @green = args[:green] if args.key?(:green)
          @red = args[:red] if args.key?(:red)
        end
      end
      
      # Proto used to represent rights for FeatureProto. See go/geo-rights for more
      # details. NOTE: Use google3/geostore/provenance/public/rights.h or google3/java/
      # com/google/geostore/provenance/rights/Rights.java instead of accessing this
      # proto directly.
      class GeostoreRightsStatusProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `fieldWithRights`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFieldWithRightsProto>]
        attr_accessor :field_with_rights
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @field_with_rights = args[:field_with_rights] if args.key?(:field_with_rights)
        end
      end
      
      # 
      class GeostoreRoadBarrierProto
        include Google::Apis::Core::Hashable
      
        # clang-format on The type of road barrier this is.
        # Corresponds to the JSON property `barrierType`
        # @return [String]
        attr_accessor :barrier_type
      
        # 
        # Corresponds to the JSON property `endFraction`
        # @return [Float]
        attr_accessor :end_fraction
      
        # Whether the barrier is regularly moved in order to add or remove lanes, for
        # example to control reversible lanes, like the movable concrete barriers on the
        # Golden Gate Bridge (https://www.goldengate.org/bridge/bridge-operations/
        # moveable-median-barrier/). Some barriers may be physically movable (e.g.
        # barrels) but in practice are never moved. The intent of this field is to
        # identify barriers that are regularly moved.
        # Corresponds to the JSON property `isRegularlyMoved`
        # @return [Boolean]
        attr_accessor :is_regularly_moved
        alias_method :is_regularly_moved?, :is_regularly_moved
      
        # The identification for this road barrier. This ID is only unique within a
        # segment. Use geostore::GenerateRoadBarrierId() to generate a new ID. See go/
        # geo-vi:subfield-stable-id for more details.
        # Corresponds to the JSON property `roadBarrierId`
        # @return [Fixnum]
        attr_accessor :road_barrier_id
      
        # The fraction along the segment where this barrier starts and ends.
        # Corresponds to the JSON property `startFraction`
        # @return [Float]
        attr_accessor :start_fraction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @barrier_type = args[:barrier_type] if args.key?(:barrier_type)
          @end_fraction = args[:end_fraction] if args.key?(:end_fraction)
          @is_regularly_moved = args[:is_regularly_moved] if args.key?(:is_regularly_moved)
          @road_barrier_id = args[:road_barrier_id] if args.key?(:road_barrier_id)
          @start_fraction = args[:start_fraction] if args.key?(:start_fraction)
        end
      end
      
      # A RoadConditionalProto defines conditions that affect when the road traversal
      # information is applicable.
      class GeostoreRoadConditionalProto
        include Google::Apis::Core::Hashable
      
        # Specifies what times the information is applicable. This can be specific times
        # (3-5 PM) or days of the week (Mon - Fri), as well as more general times like
        # school hours, dusk to dawn, etc. If no value is set, the restriction is
        # applicable at all times.
        # Corresponds to the JSON property `timeSchedule`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :time_schedule
      
        # A set of vehicle attribute conditionals (ex: weight >= 20T && num_trailers = 2)
        # used to define a slice of all possible vehicles. This can be useful for
        # filtering one or more vehicles by a predicate. LINT.IfChange
        # Corresponds to the JSON property `vehicleAttribute`
        # @return [Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto]
        attr_accessor :vehicle_attribute
      
        # Restrictions applying to specific types of vehicles.
        # Corresponds to the JSON property `vehicleType`
        # @return [Array<String>]
        attr_accessor :vehicle_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @time_schedule = args[:time_schedule] if args.key?(:time_schedule)
          @vehicle_attribute = args[:vehicle_attribute] if args.key?(:vehicle_attribute)
          @vehicle_type = args[:vehicle_type] if args.key?(:vehicle_type)
        end
      end
      
      # A road disruption is any temporary deviation from the 'normal' state of the
      # road network that impacts users' travel experience. The normal state means
      # roads follow their specified sets of restrictions and allow safe driving at a
      # relatively normal speed for the road. Disruptions may not always be negative,
      # e.g. a road that is normally closed has been opened as an emergency evacuation
      # route.
      class GeostoreRoadDisruptionProto
        include Google::Apis::Core::Hashable
      
        # The set of intersection traversals that are affected by this disruption. There
        # must not be more than 750 total values among the 'effects' fields (
        # affected_segment_portions and affected_intersection_traversals) to avoid
        # making FeatureProtos inordinately expensive to read. At least one of
        # affected_segment_portions or affected_intersection_traversals must be set.
        # Corresponds to the JSON property `affectedIntersectionTraversals`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreIntersectionTraversalProto>]
        attr_accessor :affected_intersection_traversals
      
        # The set of segments that are affected by this disruption and the portions of
        # those segments that are affected. There must not be more than 750 total values
        # among the 'effects' fields (affected_segment_portions and
        # affected_intersection_traversals) to avoid making FeatureProtos inordinately
        # expensive to read. At least one of affected_segment_portions or
        # affected_intersection_traversals must be set.
        # Corresponds to the JSON property `affectedSegmentPortions`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreSegmentPortionProto>]
        attr_accessor :affected_segment_portions
      
        # The set of travel modes that are affected by this disruption. If empty, all
        # travel modes are affected.
        # Corresponds to the JSON property `affectedTravelModes`
        # @return [Array<String>]
        attr_accessor :affected_travel_modes
      
        # A set of vehicle attribute conditionals (ex: weight >= 20T && num_trailers = 2)
        # used to define a slice of all possible vehicles. This can be useful for
        # filtering one or more vehicles by a predicate. LINT.IfChange
        # Corresponds to the JSON property `affectedVehicleFilter`
        # @return [Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto]
        attr_accessor :affected_vehicle_filter
      
        # This represents a particular cause of a Road Disruption.
        # Corresponds to the JSON property `cause`
        # @return [Google::Apis::CivicinfoV2::GeostoreCauseProto]
        attr_accessor :cause
      
        # The most recently reached conclusion about the state of the disruption and the
        # timestamp at which it was reached. If future_state (below) exists and its
        # datetime is in the past, future_state supersedes this. If this is set and
        # planned_schedule is set, schedule_resumption_time must also be set. - state
        # can't be UNSPECIFIED; clear the field in that case. - datetime must be in the
        # past. At least one of current_state or planned_schedule must be set.
        # Corresponds to the JSON property `currentState`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimestampedStateProto]
        attr_accessor :current_state
      
        # A forward-looking statement about when the state will change and to what. When
        # set this should generally have a datetime in the future (relative to current
        # time) but once future_state's datetime is in the past this supersedes
        # current_state. Can only be set if current_state is set. - state cannot be
        # UNSPECIFIED or the same as current_state's. - datetime must be > current_state.
        # datetime.
        # Corresponds to the JSON property `futureState`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimestampedStateProto]
        attr_accessor :future_state
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `lastActiveStartDatetime`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :last_active_start_datetime
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `lastInactiveStartDatetime`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :last_inactive_start_datetime
      
        # The planned schedule of the disruption. If set, this is a schedule describing
        # when the disruption is expected to be active. This could be just a single
        # interval with begin/end, or it could be a complex schedule with multiple
        # intervals (e.g. construction done only M-F 9-5). If this is set, the feature
        # must also have related_timezone populated, as the schedule is in "Civil Time" (
        # see go/time-fundamentals). At least one of current_state or planned_schedule
        # must be set.
        # Corresponds to the JSON property `plannedSchedule`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :planned_schedule
      
        # gcid:safety_alert_disruption only.
        # Corresponds to the JSON property `safetyAlertDetails`
        # @return [Google::Apis::CivicinfoV2::GeostoreSafetyAlertDetails]
        attr_accessor :safety_alert_details
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `scheduleResumptionTime`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :schedule_resumption_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @affected_intersection_traversals = args[:affected_intersection_traversals] if args.key?(:affected_intersection_traversals)
          @affected_segment_portions = args[:affected_segment_portions] if args.key?(:affected_segment_portions)
          @affected_travel_modes = args[:affected_travel_modes] if args.key?(:affected_travel_modes)
          @affected_vehicle_filter = args[:affected_vehicle_filter] if args.key?(:affected_vehicle_filter)
          @cause = args[:cause] if args.key?(:cause)
          @current_state = args[:current_state] if args.key?(:current_state)
          @future_state = args[:future_state] if args.key?(:future_state)
          @last_active_start_datetime = args[:last_active_start_datetime] if args.key?(:last_active_start_datetime)
          @last_inactive_start_datetime = args[:last_inactive_start_datetime] if args.key?(:last_inactive_start_datetime)
          @planned_schedule = args[:planned_schedule] if args.key?(:planned_schedule)
          @safety_alert_details = args[:safety_alert_details] if args.key?(:safety_alert_details)
          @schedule_resumption_time = args[:schedule_resumption_time] if args.key?(:schedule_resumption_time)
        end
      end
      
      # Describes a section of the segment that is enclosed, e.g. by a building or
      # tube.
      class GeostoreRoadEnclosureProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `enclosureType`
        # @return [String]
        attr_accessor :enclosure_type
      
        # 
        # Corresponds to the JSON property `endFraction`
        # @return [Float]
        attr_accessor :end_fraction
      
        # The fraction along the segment where the enclosure starts and ends.
        # Corresponds to the JSON property `startFraction`
        # @return [Float]
        attr_accessor :start_fraction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enclosure_type = args[:enclosure_type] if args.key?(:enclosure_type)
          @end_fraction = args[:end_fraction] if args.key?(:end_fraction)
          @start_fraction = args[:start_fraction] if args.key?(:start_fraction)
        end
      end
      
      # A road monitor is a device that observes traffic for road violations like
      # speeding or running a red light. These are modeled within MapFacts so that
      # navigation services can warn users when they drive along road segments that
      # are monitored.
      class GeostoreRoadMonitorProto
        include Google::Apis::Core::Hashable
      
        # The TYPE_ROAD segment features that this road monitor may observe.
        # Corresponds to the JSON property `monitoredRoad`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :monitored_road
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @monitored_road = args[:monitored_road] if args.key?(:monitored_road)
        end
      end
      
      # Below is some horrible ASCII art and a description of the components of a road
      # sign. +-------------------+ | A11 E50 Paris | | Chartres | +-------------------
      # + This sign would be composed of four components (all of them text components,
      # the only option we support for now). The three in the first row would all have
      # a "major_position" of zero. Their "minor_position" values would be zero for "
      # A11", one for "E50", and two for "Paris". The component in the second row
      # would have "major_position" value of one. This message provides the details of
      # a single component of a road sign. A component defines its position within a
      # sign, its type, and its content.
      class GeostoreRoadSignComponentProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `featureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :feature_id
      
        # The type of the feature referred to by this component. If feature_id is
        # specified type of that feature should be the same as this field.
        # Corresponds to the JSON property `featureType`
        # @return [Fixnum]
        attr_accessor :feature_type
      
        # This is the "major" position of this component within the set of components
        # that make up a sign. This number can be thought of as the "row" of the sign on
        # which the component appears, but no guarantees are made that there is a one-to-
        # one mapping between "major_position" and the rows of information on the actual
        # sign being modeled. A "major_position" value of zero would indicate that the
        # component is near the top of the sign.
        # Corresponds to the JSON property `majorPosition`
        # @return [Fixnum]
        attr_accessor :major_position
      
        # This is the position of a component within the components of a sign that share
        # a common "major_position". It can be though of as the "column" of the
        # component, but like "major_position", no guarantees are made regarding its
        # mapping to reality. For data sources that don't provide enough information to
        # determine a component's major and minor positions, major position should be
        # populated and minor position should not be present. A "minor_position" value
        # of zero would indicate that the component is near the "beginning" of the sign.
        # In countries where signs are read from left to right, "minor_position" zero
        # would be near the left side of the sign.
        # Corresponds to the JSON property `minorPosition`
        # @return [Fixnum]
        attr_accessor :minor_position
      
        # The direction of traffic for the referenced TYPE_ROUTE feature.
        # Corresponds to the JSON property `routeDirection`
        # @return [String]
        attr_accessor :route_direction
      
        # The semantic type of sign.
        # Corresponds to the JSON property `semanticType`
        # @return [String]
        attr_accessor :semantic_type
      
        # A name for a Feature (street name, point of interest, city, building, etc). We
        # currently use NameProto for two essentially disjoint purposes: 1. Common names,
        # which can be language-specific, or have other kinds of variations. 2. Opaque
        # IDs, such as postal codes, which only have the `text` field set, and
        # potentially some flags. This includes internal-only features like template ids.
        # Each NameProto representing a common name corresponds to an assertion that a
        # fluent speaker or writer of a language would recognize NameProto.text to name
        # the given feature in that language. As such, NameProtos are stored in a
        # repeated field, often having: 1. multiple names with the same text and varying
        # languages, and 2. multiple names with the same language and varying texts.
        # Corresponds to the JSON property `text`
        # @return [Google::Apis::CivicinfoV2::GeostoreNameProto]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature_id = args[:feature_id] if args.key?(:feature_id)
          @feature_type = args[:feature_type] if args.key?(:feature_type)
          @major_position = args[:major_position] if args.key?(:major_position)
          @minor_position = args[:minor_position] if args.key?(:minor_position)
          @route_direction = args[:route_direction] if args.key?(:route_direction)
          @semantic_type = args[:semantic_type] if args.key?(:semantic_type)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # A RoadSignProto holds the details of a road sign. Currently this is simply a
      # list of the items that appear on the sign and their relative position.
      class GeostoreRoadSignProto
        include Google::Apis::Core::Hashable
      
        # The list of components for a single road sign. A sign may be composed of
        # multiple components, each with its own position and content.
        # Corresponds to the JSON property `component`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRoadSignComponentProto>]
        attr_accessor :component
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @component = args[:component] if args.key?(:component)
        end
      end
      
      # This protocol buffer holds metadata about the association between a segment
      # and a route.
      class GeostoreRouteAssociationProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `displayPreference`
        # @return [String]
        attr_accessor :display_preference
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `route`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :route
      
        # The direction of the TYPE_ROUTE feature in this route association. A small
        # number of countries (mostly just the United States, Mexico, and Canada) use
        # directional routes. For example, in the United States highway US-1 is referred
        # to as US-1 North or US-1 South on the sides where flow of traffic moves in
        # those directions.
        # Corresponds to the JSON property `routeDirection`
        # @return [String]
        attr_accessor :route_direction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @display_preference = args[:display_preference] if args.key?(:display_preference)
          @metadata = args[:metadata] if args.key?(:metadata)
          @route = args[:route] if args.key?(:route)
          @route_direction = args[:route_direction] if args.key?(:route_direction)
        end
      end
      
      # A route is a collection of segments that forms a logical group - usually a
      # named road or highway. Segments can belong to more than one route, and the
      # segments of one route may be a subset of the segments of another route (e.g. I-
      # 5 N is a subset of I-5). Segments in the collection that define the route do
      # not need to constitute a single uninterrupted line, there can be disconnects.
      # The standard feature properties are interpreted as follows: name - Routes
      # should have one or more names. (While unnamed roads certainly exist in the
      # real world, we choose not to create route features for such roads. Instead,
      # the unnamed segments are merely not part of any route.) address - This should
      # always be empty. type - Specifies a particular route subtype, see feature.
      # proto. point - This should always be empty. polyline - This should always be
      # empty. polygon - This should always be empty. child - The pairs of segments
      # that belong to this route (a given route should always reference segments in
      # both travel directions).
      class GeostoreRouteProto
        include Google::Apis::Core::Hashable
      
        # The feature type of the route children. Should be set if and only if all
        # children are of the same feature type.
        # Corresponds to the JSON property `childType`
        # @return [Fixnum]
        attr_accessor :child_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @child_type = args[:child_type] if args.key?(:child_type)
        end
      end
      
      # gcid:safety_alert_disruption only.
      class GeostoreSafetyAlertDetails
        include Google::Apis::Core::Hashable
      
        # The subject for which this alert has been issued. A Safety Alert must specify
        # a subject for the alert if there isn't an associated cause.
        # Corresponds to the JSON property `subject`
        # @return [String]
        attr_accessor :subject
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subject = args[:subject] if args.key?(:subject)
        end
      end
      
      # How the object will be scaled along the x, y, and z axes, respectively.
      class GeostoreScale
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `x`
        # @return [Float]
        attr_accessor :x
      
        # 
        # Corresponds to the JSON property `y`
        # @return [Float]
        attr_accessor :y
      
        # 
        # Corresponds to the JSON property `z`
        # @return [Float]
        attr_accessor :z
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @x = args[:x] if args.key?(:x)
          @y = args[:y] if args.key?(:y)
          @z = args[:z] if args.key?(:z)
        end
      end
      
      # This protocol buffer holds school district specific attributes for features of
      # TYPE_SCHOOL_DISTRICT.
      class GeostoreSchoolDistrictProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Defines a loop of segments that define the geometry of a median.
      class GeostoreSegmentLoopProto
        include Google::Apis::Core::Hashable
      
        # A list of indexed segment references. To calculate a median's (approximate)
        # geometry, construct a loop by taking each segment in order of its index and
        # adding the vertices in its polyline in order. Must be defined in a counter-
        # clockwise direction, since interior area is conventionally on the left side of
        # a loop's vertices. If a loop in the opposite order is required, use the
        # segment's sibling, which is guaranteed to have the same vertices in the
        # opposite order.
        # Corresponds to the JSON property `component`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreIndexedComponentProto>]
        attr_accessor :component
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @component = args[:component] if args.key?(:component)
        end
      end
      
      # A segment path describes a path through a short set of segments. The segment
      # path can be used for any purpose. At the moment, only TYPE_ROAD_SIGN features
      # can have associated segment paths: The segment path lists the segments that
      # refer to the sign. These are the segments for which the sign is applicable.
      # The sign's physical location is independent of the segments in the path.
      class GeostoreSegmentPathProto
        include Google::Apis::Core::Hashable
      
        # Specifies a sequence of feature ids of GeoStore segments. The feature ids are
        # ordered. The path "AB" is not the same as the path "BA". The segments along
        # the path are assumed to be connected via the appropriate intersections. The
        # segment features that are referenced by this subpath refer to this feature
        # back via the road_sign field in segment proto extension.
        # Corresponds to the JSON property `subpath`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :subpath
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subpath = args[:subpath] if args.key?(:subpath)
        end
      end
      
      # Identifies a particular segment and possibly a relevant subset of it.
      class GeostoreSegmentPortionProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `endFraction`
        # @return [Float]
        attr_accessor :end_fraction
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `segmentId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :segment_id
      
        # The portion of the segment referred to, as the half-open interval [
        # start_fraction, end_fraction). Both values are in the range [0.0, 1.0], and
        # start_fraction must be strictly less than end_fraction. A zero-length portion
        # such as [1.0, 1.0) is not valid. Because the interval is half-open, portions
        # such as [0.0, 0.5) and [0.5, 1.0) do not overlap. Either both fields should be
        # set, or neither. If neither is set, the portion covers the whole segment, [0.0,
        # 1.0).
        # Corresponds to the JSON property `startFraction`
        # @return [Float]
        attr_accessor :start_fraction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_fraction = args[:end_fraction] if args.key?(:end_fraction)
          @segment_id = args[:segment_id] if args.key?(:segment_id)
          @start_fraction = args[:start_fraction] if args.key?(:start_fraction)
        end
      end
      
      # WARNING!! If you add new fields to SegmentProto (or submessages), you must: *
      # Maybe update the SegmentSplitter, if there is special logic when a segment is
      # split, e.g. to adjust fractional attributes; most straightforward attributes *
      # should* be copied over automatically: java/com/google/geostore/base/
      # SegmentSplitter.java * Update the SegmentMerger to correctly copy, update, or
      # delete the fields upon a segment merge: java/com/google/geostore/base/
      # SegmentMerger.java * Determine whether the fields are irrelevant for rendering
      # high priority roads at far-out zoom levels, and if not clear them:
      # ClearFeature() in maps/render/process-high-priority-roads.cc * Determine
      # whether the fields are required for rendering, and if not clear them:
      # StripFeature() in maps/render/bucketing-util.cc * Update the tests that ensure
      # the above packages are aware of all SegmentProto fields, or the new fields
      # will a) break the Versatile build and/or b) cause performance regressions due
      # to segment merge failures: - process-high-priority-roads_test.cc - bucketing-
      # util_test.cc LINT.IfChange
      class GeostoreSegmentProto
        include Google::Apis::Core::Hashable
      
        # Sections of this segment that local authorities designate as accident-prone.
        # Corresponds to the JSON property `accidentProneSpot`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAccidentProneSpotProto>]
        attr_accessor :accident_prone_spot
      
        # 
        # Corresponds to the JSON property `advisoryMaximumSpeed`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto>]
        attr_accessor :advisory_maximum_speed
      
        # The average speed that should be expected along this route under normal
        # conditions, in kilometers per hour. (Hopefully we'll replace this with
        # something a lot more sophisticated.)
        # Corresponds to the JSON property `avgSpeedKph`
        # @return [Float]
        attr_accessor :avg_speed_kph
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `avgSpeedKphMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :avg_speed_kph_metadata
      
        # 
        # Corresponds to the JSON property `barrier`
        # @return [String]
        attr_accessor :barrier
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `barrierMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :barrier_metadata
      
        # 
        # Corresponds to the JSON property `bicycleFacility`
        # @return [String]
        attr_accessor :bicycle_facility
      
        # 
        # Corresponds to the JSON property `bicycleSafety`
        # @return [String]
        attr_accessor :bicycle_safety
      
        # 
        # Corresponds to the JSON property `condition`
        # @return [String]
        attr_accessor :condition
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `conditionMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :condition_metadata
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `constructionBeginDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :construction_begin_date
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `constructionEndDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :construction_end_date
      
        # 
        # Corresponds to the JSON property `constructionStatus`
        # @return [String]
        attr_accessor :construction_status
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `constructionStatusMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :construction_status_metadata
      
        # Whether the segment is covered by a roof etc. If this field is missing, the
        # status is unknown. Deprecated. go/geo-schema-road-enclosures should be used
        # instead.
        # Corresponds to the JSON property `covered`
        # @return [Boolean]
        attr_accessor :covered
        alias_method :covered?, :covered
      
        # Average distance between the segment's polyline and edge of the road on this
        # side in meters. It need not be equal to the sum of width of all lanes in this
        # direction. This width includes on-street bicycle lanes but excludes off-street
        # lanes such as sidewalks. The edge of the road is the rightmost edge for
        # segments in right side driving countries and leftmost edge for left side
        # driving countries. Width of the road is sum of this and sibling's
        # distance_to_edge.
        # Corresponds to the JSON property `distanceToEdge`
        # @return [Float]
        attr_accessor :distance_to_edge
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `distanceToEdgeMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :distance_to_edge_metadata
      
        # These indicate for what portion of the segment does the outer curb of the
        # segment follow the segment polyline - i.e., where do the sweep curves connect
        # along the outer curb. If unspecified, may be assumed to be equal to lane
        # retraction, preferring outermost lane.
        # Corresponds to the JSON property `edgeFollowsSegmentBeginFraction`
        # @return [Float]
        attr_accessor :edge_follows_segment_begin_fraction
      
        # 
        # Corresponds to the JSON property `edgeFollowsSegmentEndFraction`
        # @return [Float]
        attr_accessor :edge_follows_segment_end_fraction
      
        # clang-format on
        # Corresponds to the JSON property `elevation`
        # @return [String]
        attr_accessor :elevation
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `elevationMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :elevation_metadata
      
        # 
        # Corresponds to the JSON property `endpoint`
        # @return [String]
        attr_accessor :endpoint
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `endpointMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :endpoint_metadata
      
        # Detailed information about grade levels along the segment. If a
        # GradeLevelProto is not present for any point (index) along the segment, the
        # default grade level is zero. In between two points (indexes), the grade level
        # of the segment is taken to be the max of the grade levels on either side of it,
        # where the max is taken on the absolute values of the grade level.
        # Mathematically, for a pair of grade levels g_a and g_b, the grade level for
        # the range in-between is the value farther from 0, i.e.: g_ab = |g_a| > |g_b| ?
        # g_a : g_b. See gradelevel.proto for semantics of repeated indexes.
        # Corresponds to the JSON property `gradeLevel`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreGradeLevelProto>]
        attr_accessor :grade_level
      
        # Road barriers adjacent to this segment. Segments may have multiple types of
        # barriers on each side, as well as multiple ranges of barriers of the same type.
        # inner_barrier is for barriers between this segment and its sibling. If either
        # sibling has RESTRICTION_WRONG_WAY, then neither sibling should have
        # inner_barrier set. Otherwise, the siblings should have the same barriers (with
        # fraction values inversed).
        # Corresponds to the JSON property `innerBarrier`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRoadBarrierProto>]
        attr_accessor :inner_barrier
      
        # Internal-only proto used to express additional information about segments.
        # This is intended for communicating extra information between editing clients
        # and the repository, and should not be used by or visible to clients. WARNING -
        # if you add new fields to InternalSegmentProto, make sure that java/com/google/
        # geostore/base/SegmentMerger.java is aware of them.
        # Corresponds to the JSON property `internal`
        # @return [Google::Apis::CivicinfoV2::GeostoreInternalSegmentProto]
        attr_accessor :internal
      
        # If specified, the perpendicular offset in meters from a road segment to an
        # interpolated address along that road segment. See go/synthetic-address-
        # positions.
        # Corresponds to the JSON property `interpolationOffsetMeters`
        # @return [Float]
        attr_accessor :interpolation_offset_meters
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `intersection`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :intersection
      
        # Specifies whether the max_permitted_speed_kph was derived from a heuristic as
        # opposed to coming from an authoritative source.
        # Corresponds to the JSON property `isMaxPermittedSpeedDerived`
        # @return [Boolean]
        attr_accessor :is_max_permitted_speed_derived
        alias_method :is_max_permitted_speed_derived?, :is_max_permitted_speed_derived
      
        # Detailed information about each lane in this direction, if available. Lanes
        # are numbered from inside of the road outward, i.e. the lane next to the center
        # line has lane_number 0. Note that lanes that are valid for travel in both
        # directions appear in both segments of a segment pair (left turn lanes, one-
        # lane roads, some passing lanes, reversing lanes). Some lanes may not be usable
        # by cars, such as bike lanes. Also, some lanes may not exist along the entire
        # segment, e.g. left- or right-turn lanes that appear just before the
        # intersection.
        # Corresponds to the JSON property `lane`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreLaneProto>]
        attr_accessor :lane
      
        # The legal maximum, legal minimum, and advisory (recommended but non-legally
        # binding) maximum speed limits that are permitted on this segment. These should
        # be the segment's legal limits; however, note that it may contain estimated
        # values based on country-wide defaults and other heuristics (see '
        # AppliedSpeedLimitProto.trust_level'). Before exposing these fields to users as
        # the legal speed limit please consult with Google lawyers.
        # Corresponds to the JSON property `legalMaximumSpeed`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto>]
        attr_accessor :legal_maximum_speed
      
        # LINT.ThenChange( //depot/google3/geostore/base/internal/segment.cc:
        # has_speed_limit )
        # Corresponds to the JSON property `legalMinimumSpeed`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreAppliedSpeedLimitProto>]
        attr_accessor :legal_minimum_speed
      
        # LINT.IfChange(speed_limits) The maximum speed that is permitted on this
        # segment, in kilometers per hour. This should be the segment's legal speed
        # limit; however, note that it may contain estimated values based on country-
        # wide defaults and other heuristics (see 'is_max_permitted_speed_derived' below)
        # . Before exposing this field to users as the legal speed limit please consult
        # with Google lawyers.
        # Corresponds to the JSON property `maxPermittedSpeedKph`
        # @return [Float]
        attr_accessor :max_permitted_speed_kph
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `maxPermittedSpeedKphMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :max_permitted_speed_kph_metadata
      
        # Specifies whether this segment carries right-hand traffic (cars keep to the
        # right side of the road) instead of left-hand traffic (cars keep to the left
        # side). This is true for US roads and false for UK roads, for example. See go/
        # wikip/Left-_and_right-hand_traffic.
        # Corresponds to the JSON property `onRight`
        # @return [Boolean]
        attr_accessor :on_right
        alias_method :on_right?, :on_right
      
        # outer_barrier is for barriers to the outside of this segment's outermost (
        # farthest from sibling) drivable lane. If this segment has separate bicycle or
        # pedestrian facilities, outer_barrier is expected to represent any barrier *
        # between* lanes of traffic and bicycle/pedestrian lanes.
        # Corresponds to the JSON property `outerBarrier`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRoadBarrierProto>]
        attr_accessor :outer_barrier
      
        # A crossing describes a path from the end point of a segment to the start point
        # of its sibling. Each individual crossing should uniquely represent a
        # physically distinct crossing in the real world. Pedestrian crossings are
        # bidirectional. This proto represents "simple" crossings. More complicated
        # crossings (such as the diagonal crosswalk at Shibuya Station in Tokyo) will be
        # represented using a separate pedestrian network. Example 1: Standard four way
        # crossing. Assume each road (A/B/C) has a crosswalk (denoted by a '-') right
        # before intersection X. Assume crossing at D is prohibited (denoted by a '%').
        # Assume "prime" roads (A',B',...) are OUT segments relative to X. A\\A' B//B' \\
        # // \\ // - - X - % // \\ // \\ C'//C D'\\D * A CROSSABLE PedestrianCrossing
        # should be added to A, B and C. * An UNCROSSABLE PedestrianCrossing should be
        # added to D. Example 2: Simple intersection with one crossing. Assume
        # intersection X was added to accommodate the crosswalk (through X, denoted by '-
        # '). Assume "prime" roads (A',B',...) are OUT segments relative to X. A\\A' \\ \
        # \ -X- \\ \\ B'\\B * A CROSSABLE PedestrianCrossing must be added to either A
        # or B, but not both because each real-world crossing should be represented
        # exactly once. Duplicative crossings may be arbitrarily removed.
        # Corresponds to the JSON property `pedestrianCrossing`
        # @return [Google::Apis::CivicinfoV2::GeostorePedestrianCrossingProto]
        attr_accessor :pedestrian_crossing
      
        # 
        # Corresponds to the JSON property `pedestrianFacility`
        # @return [String]
        attr_accessor :pedestrian_facility
      
        # 
        # Corresponds to the JSON property `pedestrianGrade`
        # @return [String]
        attr_accessor :pedestrian_grade
      
        # 
        # Corresponds to the JSON property `priority`
        # @return [String]
        attr_accessor :priority
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `priorityMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :priority_metadata
      
        # Encapsulates ramp-specific properties.
        # Corresponds to the JSON property `ramp`
        # @return [Google::Apis::CivicinfoV2::GeostoreRampProto]
        attr_accessor :ramp
      
        # gcid:median features whose geometry is (partially) constructed from this
        # segment's polyline.
        # Corresponds to the JSON property `relatedMedian`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :related_median
      
        # The set of restrictions that apply to this segment. Restrictions may make a
        # single segment, turn, or more complex maneuver along a set of segments
        # unroutable for the specified travel modes, or may only add penalties or
        # warnings, depending on the restriction type. Turn restrictions are one example
        # of a restriction. By default, turns are allowed onto all outgoing segments
        # from this segment's intersection (including the sibling of this segment, i.e.
        # U-turns are allowed by default). If any of these turns are disallowed they
        # will be listed as "subpath restrictions". A subpath restriction disallows
        # travel on given sequence of segments. In the case of a disallowed turn, the
        # subpath simply consists of the source and destination feature ids. There may
        # also be restrictions that apply to all travel on this segment (e.g. chains
        # required, or closed in winter), or restrictions that just apply to certain
        # lanes (e.g. high occupancy vehicle lanes).
        # Corresponds to the JSON property `restriction`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRestrictionProto>]
        attr_accessor :restriction
      
        # The road disruptions that affect this segment, whether as a directly affected
        # segment or via an affected intersection traversal. All referenced features
        # should be a subtype of type gcid:road_disruption. This field is not guaranteed
        # to be perfectly in sync with road_disruption's fields because they are not
        # updated together transactionally.
        # Corresponds to the JSON property `roadDisruption`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :road_disruption
      
        # Road enclosure(s) along this segment. Segments may have multiple types of
        # enclosures, but they can't overlap. If unset, there is no enclosing structure,
        # other than what is implied if the road is ELEVATION_TUNNEL (see
        # ElevationCategory).
        # Corresponds to the JSON property `roadEnclosure`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRoadEnclosureProto>]
        attr_accessor :road_enclosure
      
        # The road monitors that monitor this segment for traffic violations.
        # Corresponds to the JSON property `roadMonitor`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :road_monitor
      
        # The road sign(s) which this segment refers to. These are features of
        # TYPE_ROAD_SIGN that are applicable to this segment. For example, a sign that
        # says "TO KIRKLAND" might apply to several segments on a freeway off-ramp (
        # until the end of the ramp). Note that this field makes it easy to find the
        # signs for a given road segment. The feature for the sign lists the segments
        # that refer to it.
        # Corresponds to the JSON property `roadSign`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :road_sign
      
        # The route(s) to which this segment belongs.
        # Corresponds to the JSON property `route`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :route
      
        # Holds metadata about the associations between this segment and the route
        # features listed in the route field. This metadata need not be present; the
        # only consistency requirement is that every feature ID that appears inside '
        # route_association' must also appear in the repeated 'route' field. If a route
        # does not appear in route_association, consumers should assume that it has a
        # default initialized RouteAssociationProto.
        # Corresponds to the JSON property `routeAssociation`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRouteAssociationProto>]
        attr_accessor :route_association
      
        # Indicates whether the segment's opposing lanes of traffic are separated from
        # this segment, and hence have been represented in a separate feature. This
        # means that there are two pairs of siblings instead of one.
        # Corresponds to the JSON property `separatedRoadways`
        # @return [Boolean]
        attr_accessor :separated_roadways
        alias_method :separated_roadways?, :separated_roadways
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `sibling`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :sibling
      
        # The signposts that are on this segment. All referenced features should be of
        # type gcid:signpost.
        # Corresponds to the JSON property `signpost`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :signpost
      
        # Each slope instance is tied to a point along the segment polyline (unrelated
        # to the vertices in the segment's polyline) and represents the slope of the
        # segment between that point and the point tied to the next slope instance, or
        # the end of the segment if it's the last slope instance. A segment should have
        # at least one slope.
        # Corresponds to the JSON property `slope`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreSlopeProto>]
        attr_accessor :slope
      
        # Specific lanes may override this segment-level surface type.
        # Corresponds to the JSON property `surface`
        # @return [String]
        attr_accessor :surface
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `surfaceMetadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :surface_metadata
      
        # The geometric sweeps between this segment and nearby segments, used for real
        # road width rendering. A sweep describes the surface that connects to segments.
        # Corresponds to the JSON property `sweep`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreSweepProto>]
        attr_accessor :sweep
      
        # If this segment is part of a toll road. It would be nice to have data about
        # the toll cost, locations of toll booths, and so forth. Sadly, we don't have
        # this data at this time.
        # Corresponds to the JSON property `tollRoad`
        # @return [Boolean]
        attr_accessor :toll_road
        alias_method :toll_road?, :toll_road
      
        # The traffic controls present at the end of this segment. These are in no
        # particular order; use geostore::GetMostProminentEndpoint() (to be implemented)
        # if you're only interested in the "most important" endpoint as defined by
        # mapskb policy.
        # Corresponds to the JSON property `trafficControls`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTrafficControlProto>]
        attr_accessor :traffic_controls
      
        # 
        # Corresponds to the JSON property `usage`
        # @return [String]
        attr_accessor :usage
      
        # A collection of landmarks that are visible when traveling along this segment
        # and useful for wayfinding to users following routes using this segment. The
        # landmark need not be on the segment. Each segment in a pair of siblings
        # specifies its landmarks independently. A landmark applicable to both appears
        # in both.
        # Corresponds to the JSON property `visibleLandmark`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreLandmarkReferenceProto>]
        attr_accessor :visible_landmark
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accident_prone_spot = args[:accident_prone_spot] if args.key?(:accident_prone_spot)
          @advisory_maximum_speed = args[:advisory_maximum_speed] if args.key?(:advisory_maximum_speed)
          @avg_speed_kph = args[:avg_speed_kph] if args.key?(:avg_speed_kph)
          @avg_speed_kph_metadata = args[:avg_speed_kph_metadata] if args.key?(:avg_speed_kph_metadata)
          @barrier = args[:barrier] if args.key?(:barrier)
          @barrier_metadata = args[:barrier_metadata] if args.key?(:barrier_metadata)
          @bicycle_facility = args[:bicycle_facility] if args.key?(:bicycle_facility)
          @bicycle_safety = args[:bicycle_safety] if args.key?(:bicycle_safety)
          @condition = args[:condition] if args.key?(:condition)
          @condition_metadata = args[:condition_metadata] if args.key?(:condition_metadata)
          @construction_begin_date = args[:construction_begin_date] if args.key?(:construction_begin_date)
          @construction_end_date = args[:construction_end_date] if args.key?(:construction_end_date)
          @construction_status = args[:construction_status] if args.key?(:construction_status)
          @construction_status_metadata = args[:construction_status_metadata] if args.key?(:construction_status_metadata)
          @covered = args[:covered] if args.key?(:covered)
          @distance_to_edge = args[:distance_to_edge] if args.key?(:distance_to_edge)
          @distance_to_edge_metadata = args[:distance_to_edge_metadata] if args.key?(:distance_to_edge_metadata)
          @edge_follows_segment_begin_fraction = args[:edge_follows_segment_begin_fraction] if args.key?(:edge_follows_segment_begin_fraction)
          @edge_follows_segment_end_fraction = args[:edge_follows_segment_end_fraction] if args.key?(:edge_follows_segment_end_fraction)
          @elevation = args[:elevation] if args.key?(:elevation)
          @elevation_metadata = args[:elevation_metadata] if args.key?(:elevation_metadata)
          @endpoint = args[:endpoint] if args.key?(:endpoint)
          @endpoint_metadata = args[:endpoint_metadata] if args.key?(:endpoint_metadata)
          @grade_level = args[:grade_level] if args.key?(:grade_level)
          @inner_barrier = args[:inner_barrier] if args.key?(:inner_barrier)
          @internal = args[:internal] if args.key?(:internal)
          @interpolation_offset_meters = args[:interpolation_offset_meters] if args.key?(:interpolation_offset_meters)
          @intersection = args[:intersection] if args.key?(:intersection)
          @is_max_permitted_speed_derived = args[:is_max_permitted_speed_derived] if args.key?(:is_max_permitted_speed_derived)
          @lane = args[:lane] if args.key?(:lane)
          @legal_maximum_speed = args[:legal_maximum_speed] if args.key?(:legal_maximum_speed)
          @legal_minimum_speed = args[:legal_minimum_speed] if args.key?(:legal_minimum_speed)
          @max_permitted_speed_kph = args[:max_permitted_speed_kph] if args.key?(:max_permitted_speed_kph)
          @max_permitted_speed_kph_metadata = args[:max_permitted_speed_kph_metadata] if args.key?(:max_permitted_speed_kph_metadata)
          @on_right = args[:on_right] if args.key?(:on_right)
          @outer_barrier = args[:outer_barrier] if args.key?(:outer_barrier)
          @pedestrian_crossing = args[:pedestrian_crossing] if args.key?(:pedestrian_crossing)
          @pedestrian_facility = args[:pedestrian_facility] if args.key?(:pedestrian_facility)
          @pedestrian_grade = args[:pedestrian_grade] if args.key?(:pedestrian_grade)
          @priority = args[:priority] if args.key?(:priority)
          @priority_metadata = args[:priority_metadata] if args.key?(:priority_metadata)
          @ramp = args[:ramp] if args.key?(:ramp)
          @related_median = args[:related_median] if args.key?(:related_median)
          @restriction = args[:restriction] if args.key?(:restriction)
          @road_disruption = args[:road_disruption] if args.key?(:road_disruption)
          @road_enclosure = args[:road_enclosure] if args.key?(:road_enclosure)
          @road_monitor = args[:road_monitor] if args.key?(:road_monitor)
          @road_sign = args[:road_sign] if args.key?(:road_sign)
          @route = args[:route] if args.key?(:route)
          @route_association = args[:route_association] if args.key?(:route_association)
          @separated_roadways = args[:separated_roadways] if args.key?(:separated_roadways)
          @sibling = args[:sibling] if args.key?(:sibling)
          @signpost = args[:signpost] if args.key?(:signpost)
          @slope = args[:slope] if args.key?(:slope)
          @surface = args[:surface] if args.key?(:surface)
          @surface_metadata = args[:surface_metadata] if args.key?(:surface_metadata)
          @sweep = args[:sweep] if args.key?(:sweep)
          @toll_road = args[:toll_road] if args.key?(:toll_road)
          @traffic_controls = args[:traffic_controls] if args.key?(:traffic_controls)
          @usage = args[:usage] if args.key?(:usage)
          @visible_landmark = args[:visible_landmark] if args.key?(:visible_landmark)
        end
      end
      
      # Representation of semantic information that can be used for reasoning about
      # geometric primitives.
      class GeostoreSemantic
        include Google::Apis::Core::Hashable
      
        # The type of semantic entity this geometric primitive is.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # This proto represents the geographic area served by an establishment. WARNING:
      # This proto is not meant to be used directly. Please use the provided libraries.
      # http://google3/geostore/base/public/service_area.h http://google3/java/com/
      # google/geostore/base/ServiceArea.java
      class GeostoreServiceAreaProto
        include Google::Apis::Core::Hashable
      
        # The features that make up the service area for this establishment. These
        # features are subject to the following constraints applied by editing
        # middleware (notably, not strictly enforced by lints in storage): 1. The
        # following feature types (and their subtypes) may be used: + TYPE_ISLAND +
        # TYPE_POLITICAL, except the following prohibited subtypes: - TYPE_CONSTITUENCY -
        # TYPE_LAND_PARCEL + TYPE_POSTAL 2. There is a maximum limit (currently 20) to
        # the number of areas which may be provided. This is due to serving efficiency
        # limitations. 3. There are no additional geometry requirements for these
        # features beyond the requirements based on the feature types above. In practice
        # this means that these features will either have polygonal or point-based
        # geometries. 4. These referenced features are generally required to have names,
        # though this is not strictly enforced.
        # Corresponds to the JSON property `servedFeature`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :served_feature
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @served_feature = args[:served_feature] if args.key?(:served_feature)
        end
      end
      
      # Defines an ordered reference to a line variant’s stop.
      class GeostoreServicedStopProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `id`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :id
      
        # An index representing the order in which the above station is serviced by the
        # line variant.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @index = args[:index] if args.key?(:index)
        end
      end
      
      # This message provides the details of a single sign of a signpost. For more
      # details, see go/geo-schema:modeling-signs-2025.
      class GeostoreSignProto
        include Google::Apis::Core::Hashable
      
        # Invalidated signs are signs that no longer apply to traffic, often indicated
        # by an 'X' over the sign.
        # Corresponds to the JSON property `isInvalidated`
        # @return [Boolean]
        attr_accessor :is_invalidated
        alias_method :is_invalidated?, :is_invalidated
      
        # 
        # Corresponds to the JSON property `position`
        # @return [Google::Apis::CivicinfoV2::GeostorePositionProto]
        attr_accessor :position
      
        # The identification for this sign. This ID is only unique within a signpost.
        # This is needed to support subfield provenance. Use `geostore::GenerateSignId()`
        # to generate a new sign ID. See go/geo-vi:subfield-stable-id for more details.
        # Corresponds to the JSON property `signId`
        # @return [Fixnum]
        attr_accessor :sign_id
      
        # The raw text displayed on this sign. Note: There is no plan/feasible way to
        # derive the language of this text yet and it is not a requirement. However, it
        # can be added in the future if needed.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        # The type of sign.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_invalidated = args[:is_invalidated] if args.key?(:is_invalidated)
          @position = args[:position] if args.key?(:position)
          @sign_id = args[:sign_id] if args.key?(:sign_id)
          @text = args[:text] if args.key?(:text)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Signposts are features representing a physical pole that has one or more signs
      # attached that inform drivers about the road itself, e.g. stops and yields,
      # speed limits, lane merges. SignpostProto does NOT model signposts with signs
      # providing navigational guidance; see go/geo-schema:modeling-signs-2025.
      class GeostoreSignpostProto
        include Google::Apis::Core::Hashable
      
        # Signposts that are movable or temporary, e.g. by being attached to a movable
        # base or to construction infrastructure. This field is orthogonal to whether
        # any signs on the signpost are electronic (with changeable contents).
        # Corresponds to the JSON property `isMovablePost`
        # @return [Boolean]
        attr_accessor :is_movable_post
        alias_method :is_movable_post?, :is_movable_post
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `segment`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :segment
      
        # 
        # Corresponds to the JSON property `sign`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreSignProto>]
        attr_accessor :sign
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_movable_post = args[:is_movable_post] if args.key?(:is_movable_post)
          @segment = args[:segment] if args.key?(:segment)
          @sign = args[:sign] if args.key?(:sign)
        end
      end
      
      # This protocol buffer holds attributes for features of TYPE_SKI_BOUNDARY.
      class GeostoreSkiBoundaryProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # This protocol buffer holds attributes for features of TYPE_SKI_LIFT.
      class GeostoreSkiLiftProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # This protocol buffer holds attributes for features of TYPE_SKI_TRAIL.
      class GeostoreSkiTrailProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `difficulty`
        # @return [String]
        attr_accessor :difficulty
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @difficulty = args[:difficulty] if args.key?(:difficulty)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # 
      class GeostoreSlopeProto
        include Google::Apis::Core::Hashable
      
        # Slope value as elevation change divided by horizontal distance, in the format
        # of decimal, e.g., ‘0.1234’ means a 12.34% slope. If a slope_value is unset, it
        # indicates we don’t have enough information to compute slope at this location.
        # Corresponds to the JSON property `slopeValue`
        # @return [Float]
        attr_accessor :slope_value
      
        # Indicates how far along the segment this slope value starts to apply, in the
        # format of decimal between 0 and 1.
        # Corresponds to the JSON property `startPointFraction`
        # @return [Float]
        attr_accessor :start_point_fraction
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @slope_value = args[:slope_value] if args.key?(:slope_value)
          @start_point_fraction = args[:start_point_fraction] if args.key?(:start_point_fraction)
        end
      end
      
      # A driver needs to reduce their driving speed.
      class GeostoreSlowDown
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # MapFacts GAIA ID assigned to this feature. These values are virtual GAIA IDs
      # from MapFacts, and as such are not stored in Focus.
      class GeostoreSocialReferenceProto
        include Google::Apis::Core::Hashable
      
        # WARNING: Please do NOT introduce new uses; treat this field as if it were
        # deprecated.
        # Corresponds to the JSON property `baseGaiaId`
        # @return [Fixnum]
        attr_accessor :base_gaia_id
      
        # GAIA ID used when a business has been claimed. This value is a robot GAIA ID.
        # Robots are a special type of GAIA account used to denote identity for a user
        # or a group of users, but are not logged-in directly by a user.
        # Corresponds to the JSON property `claimedGaiaId`
        # @return [Fixnum]
        attr_accessor :claimed_gaia_id
      
        # WARNING: Please do NOT introduce new uses; treat this field as if it were
        # deprecated.
        # Corresponds to the JSON property `gaiaIdForDisplay`
        # @return [Fixnum]
        attr_accessor :gaia_id_for_display
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_gaia_id = args[:base_gaia_id] if args.key?(:base_gaia_id)
          @claimed_gaia_id = args[:claimed_gaia_id] if args.key?(:claimed_gaia_id)
          @gaia_id_for_display = args[:gaia_id_for_display] if args.key?(:gaia_id_for_display)
        end
      end
      
      # A 3D shape, composed of a watertight exterior shell with optional interior
      # watertight shells.
      class GeostoreSolid
        include Google::Apis::Core::Hashable
      
        # The first shell is exterior; any additional are interior.
        # Corresponds to the JSON property `shells`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreMultiSurface>]
        attr_accessor :shells
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @shells = args[:shells] if args.key?(:shells)
        end
      end
      
      # Source infos are the canonical way to establish data provenance. They can
      # currently be set on features, edits, and issues. Every feature has a repeated
      # list of SourceInfoProto messages to describe the source data that was used in
      # building this feature. The data includes a feature id that points to
      # additional data about the data source (version, copyright notice, etc), and
      # optional "raw data" that is taken directly from the provider's format and has
      # not been converted to a canonical form. WARNING! New uses of SourceInfoProto
      # are strongly discouraged!
      class GeostoreSourceInfoProto
        include Google::Apis::Core::Hashable
      
        # This is the URL of a page representing all the data from this source in this
        # feature. It may have be the ultimate source of the data (in case of scraping)
        # or merely the same data styled according the provider's taste. There is a
        # similar field in DataSourceProto which is NOT cached in this field, since it
        # has a different meaning.
        # Corresponds to the JSON property `attributionUrl`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreUrlProto>]
        attr_accessor :attribution_url
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `collectionDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :collection_date
      
        # A source info may have a magic cookie whose content and semantics are defined
        # by the specific import process or third-party feed. For feeds that are
        # processed by Distillery, the cookie, when set, should contain the unique
        # identifier for the feature as provided by the feed.
        # Corresponds to the JSON property `cookie`
        # @return [String]
        attr_accessor :cookie
      
        # The dataset from which this SourceInfoProto was created. The content of this
        # string will be determined by the data provider (e.g. for MultiNet data, "fra"
        # would indicate the dataset for France). This field is unnecessary for
        # providers that deliver a single dataset per release (e.g. Basarsoft).
        # Corresponds to the JSON property `dataset`
        # @return [String]
        attr_accessor :dataset
      
        # The Gaia ID of the user who provided us with this data. This field should
        # never be set on source infos present on features, but may be set on source
        # infos present on edits. DEPRECATED: Most clients should use the "user" field
        # instead where Gaia IDs are encrypted.
        # Corresponds to the JSON property `gaiaId`
        # @return [Fixnum]
        attr_accessor :gaia_id
      
        # UserProto identifies a (human) user of Geo Data. Its primary use is in
        # describing the source of pieces of data (e.g. edits). It could be a simple
        # identifier, but isn't so that we can store it in the clear while still
        # preventing correlation between a user's contribution.
        # Corresponds to the JSON property `impersonationUser`
        # @return [Google::Apis::CivicinfoV2::GeostoreUserProto]
        attr_accessor :impersonation_user
      
        # The name of the layer from which this SourceInfoProto was created.
        # Corresponds to the JSON property `layer`
        # @return [String]
        attr_accessor :layer
      
        # The OGR feature identifier from which this SourceInfoProto was created. This
        # is an internal OGR record identifier and has nothing to do with any of the
        # feature's fields or the FeatureIdProto for the FeatureProto containing this
        # SourceInfoProto. This field is present only for debugging purposes and
        # possible use in the match pattern of a FeatureChangeProto designed to fix bad
        # source data very early in the importing process.
        # Corresponds to the JSON property `ogrFid`
        # @return [Fixnum]
        attr_accessor :ogr_fid
      
        # The data provider from which this source info was generated. The value must be
        # equal to the one on the TYPE_DATA_SOURCE feature referenced by this source
        # info via the source_id reference (see above).
        # Corresponds to the JSON property `provider`
        # @return [Fixnum]
        attr_accessor :provider
      
        # A source info may optionally have a set of key-value pairs that provide "raw
        # data" specific to that source. The types of raw data available will vary from
        # one provider to another and should not be used in production code. Instead,
        # new fields and/or protocol buffers should be defined to represent this
        # information in a canonical form, and the relevant importers should be modified
        # to populate these new fields.
        # Corresponds to the JSON property `rawData`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRawDataProto>]
        attr_accessor :raw_data
      
        # The data release from which this SourceInfoProto was created. The format for
        # this string is provider-dependent (e.g. a MultiNet release would look like "
        # 2008.01").
        # Corresponds to the JSON property `release`
        # @return [String]
        attr_accessor :release
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `sourceId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :source_id
      
        # The Geo Streams Registry(GSR) ID used for submitting the EditProto. Client
        # should not set this field, this will be automatically populated by the Geo
        # Data Conformance API(GDCA) service.
        # Corresponds to the JSON property `streamId`
        # @return [String]
        attr_accessor :stream_id
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `temporaryData`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :temporary_data
      
        # UserProto identifies a (human) user of Geo Data. Its primary use is in
        # describing the source of pieces of data (e.g. edits). It could be a simple
        # identifier, but isn't so that we can store it in the clear while still
        # preventing correlation between a user's contribution.
        # Corresponds to the JSON property `user`
        # @return [Google::Apis::CivicinfoV2::GeostoreUserProto]
        attr_accessor :user
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attribution_url = args[:attribution_url] if args.key?(:attribution_url)
          @collection_date = args[:collection_date] if args.key?(:collection_date)
          @cookie = args[:cookie] if args.key?(:cookie)
          @dataset = args[:dataset] if args.key?(:dataset)
          @gaia_id = args[:gaia_id] if args.key?(:gaia_id)
          @impersonation_user = args[:impersonation_user] if args.key?(:impersonation_user)
          @layer = args[:layer] if args.key?(:layer)
          @ogr_fid = args[:ogr_fid] if args.key?(:ogr_fid)
          @provider = args[:provider] if args.key?(:provider)
          @raw_data = args[:raw_data] if args.key?(:raw_data)
          @release = args[:release] if args.key?(:release)
          @source_id = args[:source_id] if args.key?(:source_id)
          @stream_id = args[:stream_id] if args.key?(:stream_id)
          @temporary_data = args[:temporary_data] if args.key?(:temporary_data)
          @user = args[:user] if args.key?(:user)
        end
      end
      
      # A speed limit, containing both the limit and the conditions in which it
      # applies.
      class GeostoreSpeedLimitProto
        include Google::Apis::Core::Hashable
      
        # The type of speed limit.
        # Corresponds to the JSON property `category`
        # @return [String]
        attr_accessor :category
      
        # The conditions under which this speed limit is applicable. If multiple
        # conditions are set, at least one of them must be true.
        # Corresponds to the JSON property `condition`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreRoadConditionalProto>]
        attr_accessor :condition
      
        # clang-format on The source of the speed limit.
        # Corresponds to the JSON property `sourceType`
        # @return [String]
        attr_accessor :source_type
      
        # A speed value and unit.
        # Corresponds to the JSON property `speedWithUnit`
        # @return [Google::Apis::CivicinfoV2::GeostoreSpeedProto]
        attr_accessor :speed_with_unit
      
        # A speed limit without a limit value. Used to indicate the absence of a speed
        # limit.
        # Corresponds to the JSON property `unlimitedSpeed`
        # @return [Google::Apis::CivicinfoV2::GeostoreUnlimitedSpeedProto]
        attr_accessor :unlimited_speed
      
        # A speed limit whose value can change based on road, traffic, and weather
        # conditions.
        # Corresponds to the JSON property `variableSpeed`
        # @return [Google::Apis::CivicinfoV2::GeostoreVariableSpeedProto]
        attr_accessor :variable_speed
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @category = args[:category] if args.key?(:category)
          @condition = args[:condition] if args.key?(:condition)
          @source_type = args[:source_type] if args.key?(:source_type)
          @speed_with_unit = args[:speed_with_unit] if args.key?(:speed_with_unit)
          @unlimited_speed = args[:unlimited_speed] if args.key?(:unlimited_speed)
          @variable_speed = args[:variable_speed] if args.key?(:variable_speed)
        end
      end
      
      # A speed value and unit.
      class GeostoreSpeedProto
        include Google::Apis::Core::Hashable
      
        # All speed values are stored in kilometers per hour.
        # Corresponds to the JSON property `speed`
        # @return [Float]
        attr_accessor :speed
      
        # Mapfacts only allows unit to be KILOMETERS_PER_HOUR.
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @speed = args[:speed] if args.key?(:speed)
          @unit = args[:unit] if args.key?(:unit)
        end
      end
      
      # Represents a way to traverse nested fields by referencing their token fields.
      # Everything starts relative to a known root message, specified externally. E.g.,
      # suppose we have a feature proto that has a lane with token 0x123 which in
      # turn has a lane connection with token 0x456 for which we want to assert
      # something about flowline altitudes. The field path in that case will look like:
      # field_path: ` field_num: 31 # segment ` field_path: ` field_num: 6 # lane
      # version_token: "0x123" ` field_path: ` field_num: 8 # lane_connection
      # version_token: "0x456" ` field_path: ` field_num: 3 # flow ` field_path: `
      # field_num: 1 # track ` field_path: ` # Note: pose is repeated. By not
      # specifying a token we refer to all poses # in a track. field_num: 2 # pose `
      # field_path: ` field_num: 4 # altitude ` This path could also be represented
      # succinctly in a more human-friendly form as something like: segment.lane[@
      # 0x123].lane_connection[@0x456].flow.track.pose[*].altitude
      class GeostoreStableFieldPathProto
        include Google::Apis::Core::Hashable
      
        # A sequence of field selectors to be traversed starting from the root message.
        # Corresponds to the JSON property `fieldPath`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreStableFieldSelector>]
        attr_accessor :field_path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @field_path = args[:field_path] if args.key?(:field_path)
        end
      end
      
      # 
      class GeostoreStableFieldSelector
        include Google::Apis::Core::Hashable
      
        # Field number to select.
        # Corresponds to the JSON property `fieldNum`
        # @return [Fixnum]
        attr_accessor :field_num
      
        # Select repeated field entry by its version token. If this is used, then the
        # message referenced by field_num must have a token field annotated with the (
        # version_token) field option. Must be omitted for leaf non-repeated fields. If
        # unset for a repeated field, we consider this selector to apply equally to all
        # descendants.
        # Corresponds to the JSON property `versionToken`
        # @return [String]
        attr_accessor :version_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @field_num = args[:field_num] if args.key?(:field_num)
          @version_token = args[:version_token] if args.key?(:version_token)
        end
      end
      
      # A driver must make a complete stop before continuing. For instance, a driver
      # may need to wait for traffic, a gate, or some other impediment requiring a
      # stop.
      class GeostoreStop
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # A polygonal surface, composed of a closed exterior loop with optional closed
      # interior loops.
      class GeostoreSurface
        include Google::Apis::Core::Hashable
      
        # The first loop is exterior; any additional are interior.
        # Corresponds to the JSON property `loops`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreMultiPoint>]
        attr_accessor :loops
      
        # The materials this surface is made of. May be left blank if materials are
        # unspecified for this surface. IMPORTANT: This field must not contain more than
        # one MaterialSpec unless CityJSON's material "theme" is incorporated into
        # CityJsonProto (see discussion in go/cityjson-for-hand-modeled-landmarks).
        # Corresponds to the JSON property `materialSpecs`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreMaterialSpec>]
        attr_accessor :material_specs
      
        # The semantics of this surface (e.g. what part of a building it is) represented
        # as an index into the containing Geometry's `semantics` field. May be left
        # blank if semantics are unspecified for this surface.
        # Corresponds to the JSON property `semanticsIndex`
        # @return [Fixnum]
        attr_accessor :semantics_index
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @loops = args[:loops] if args.key?(:loops)
          @material_specs = args[:material_specs] if args.key?(:material_specs)
          @semantics_index = args[:semantics_index] if args.key?(:semantics_index)
        end
      end
      
      # This protocol buffer represents the 2D polygon connecting two segments at an
      # intersection. Collectively, sweep polygons represent intersections for real
      # road width rendering. Notes: - Sweeps represent geometry between the *end* of
      # one segment and the *end* of the other segment (modulo retraction values). -
      # Sweeps are strongly referenced, meaning geometry is stored on both segments
      # involved in the sweep. For example, in the diagram below, the sweep between A
      # and B would be stored on both segment A and segment B. | B | v --A--> - Sweeps
      # are not strictly stored on adjacent segments. Disconnected segments (e.g.,
      # segments separated by an intersection group) may also contain sweeps.
      class GeostoreSweepProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `otherSegmentFeatureId`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :other_segment_feature_id
      
        # A general non-self-intersecting spherical polygon, consisting of one or more
        # loops defining multiple disconnected regions possibly with holes. All loops
        # should be oriented CCW around the region they define. This applies to the
        # exterior loop(s) as well as any holes. Within MapFacts (and underlying
        # infrastructure) the data fields may be replaced by a single shape_id stored in
        # internal_feature. Any such PolygonProtos shouldn't be expected to work with
        # public functions in //geostore/base/public/polygon.h.
        # Corresponds to the JSON property `polygon`
        # @return [Google::Apis::CivicinfoV2::GeostorePolygonProto]
        attr_accessor :polygon
      
        # Protocol buffer describing a curve that connects two externally specified
        # endpoints.
        # Corresponds to the JSON property `sweepCurve`
        # @return [Google::Apis::CivicinfoV2::GeostoreCurveConnectionProto]
        attr_accessor :sweep_curve
      
        # A token that can be used to identify the version of the data about this sweep.
        # Corresponds to the JSON property `sweepToken`
        # @return [String]
        attr_accessor :sweep_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @other_segment_feature_id = args[:other_segment_feature_id] if args.key?(:other_segment_feature_id)
          @polygon = args[:polygon] if args.key?(:polygon)
          @sweep_curve = args[:sweep_curve] if args.key?(:sweep_curve)
          @sweep_token = args[:sweep_token] if args.key?(:sweep_token)
        end
      end
      
      # This protocol buffer is used to represent telephone numbers and related
      # information.
      class GeostoreTelephoneProto
        include Google::Apis::Core::Hashable
      
        # RESERVED
        # Corresponds to the JSON property `callRate`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePriceRangeProto>]
        attr_accessor :call_rate
      
        # Disambiguates between the types of information or service a caller might seek
        # when contacting this phone number.
        # Corresponds to the JSON property `contactCategory`
        # @return [String]
        attr_accessor :contact_category
      
        # 
        # Corresponds to the JSON property `flag`
        # @return [Array<String>]
        attr_accessor :flag
      
        # True if this phone number is not unique to this establishment and might be
        # shared with other features. In case an establishment shares a phone number
        # with a business chain of which it is a member, and the number canonically
        # belongs to that chain, it should be marked as shared for the establishment but
        # not shared for the chain.
        # Corresponds to the JSON property `isSharedNumber`
        # @return [Boolean]
        attr_accessor :is_shared_number
        alias_method :is_shared_number?, :is_shared_number
      
        # RESERVED
        # Corresponds to the JSON property `label`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreNameProto>]
        attr_accessor :label
      
        # RESERVED
        # Corresponds to the JSON property `language`
        # @return [Array<String>]
        attr_accessor :language
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # ** DEPRECATED ** This is deprecated in favor of phone_number below. An
        # internationalized representation of a phone number. See //location/country/
        # telephonenumber.proto
        # Corresponds to the JSON property `number`
        # @return [Google::Apis::CivicinfoV2::TelephoneNumber]
        attr_accessor :number
      
        # The PhoneNumber object that is used by all LibPhoneNumber API's to fully
        # represent a phone number.
        # Corresponds to the JSON property `phoneNumber`
        # @return [Google::Apis::CivicinfoV2::I18nPhonenumbersPhoneNumber]
        attr_accessor :phone_number
      
        # The features from which this phone number can be called from. For instance, if
        # a phone number can only be called from Europe, this field will contain a
        # reference to the TYPE_CONTINENT feature of Europe. This field is analogous to
        # http://kg/schema/common/phone_number/service_location. The only valid
        # destination feature types are TYPE_CONTINENT and TYPE_POLITICAL. If empty,
        # this phone number can be called from anywhere in Earth (this is the case for
        # the majority of phones).
        # Corresponds to the JSON property `serviceLocationFeature`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :service_location_feature
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @call_rate = args[:call_rate] if args.key?(:call_rate)
          @contact_category = args[:contact_category] if args.key?(:contact_category)
          @flag = args[:flag] if args.key?(:flag)
          @is_shared_number = args[:is_shared_number] if args.key?(:is_shared_number)
          @label = args[:label] if args.key?(:label)
          @language = args[:language] if args.key?(:language)
          @metadata = args[:metadata] if args.key?(:metadata)
          @number = args[:number] if args.key?(:number)
          @phone_number = args[:phone_number] if args.key?(:phone_number)
          @service_location_feature = args[:service_location_feature] if args.key?(:service_location_feature)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # This protocol buffer stores information related to temporary closure of a
      # feature.
      class GeostoreTemporaryClosureProto
        include Google::Apis::Core::Hashable
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `endAsOfDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :end_as_of_date
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `endDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :end_date
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `startAsOfDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :start_as_of_date
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `startDate`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :start_date
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_as_of_date = args[:end_as_of_date] if args.key?(:end_as_of_date)
          @end_date = args[:end_date] if args.key?(:end_date)
          @start_as_of_date = args[:start_as_of_date] if args.key?(:start_as_of_date)
          @start_date = args[:start_date] if args.key?(:start_date)
        end
      end
      
      # Represents text (with an associated language) that is affixed to the beginning
      # and/or end of a primary text.
      class GeostoreTextAffixProto
        include Google::Apis::Core::Hashable
      
        # The external form of a Google International Identifiers Initiative (III)
        # LanguageCode object. See google3/i18n/identifiers/languagecode.h for details.
        # These strings should be treated as opaque blobs. You can use
        # LanguageCodeConverter::FromOther to convert the string to a LanguageCode
        # reference. You can then call methods on the LanguageCode class to extract
        # language/script/region subtags (if any). See also http://g3doc/i18n/
        # identifiers/g3doc/using-iii. We place extra restrictions on languages in
        # addition to what the III library requires. See http://go/geo-schema-reference/
        # feature-properties/languages.md
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Text to prepend to the primary text, including any necessary trailing
        # whitespace. At least one of prefix or suffix is required.
        # Corresponds to the JSON property `prefix`
        # @return [String]
        attr_accessor :prefix
      
        # Text to append to the end of the primary text, including any necessary leading
        # whitespace. At least one of prefix or suffix is required.
        # Corresponds to the JSON property `suffix`
        # @return [String]
        attr_accessor :suffix
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @prefix = args[:prefix] if args.key?(:prefix)
          @suffix = args[:suffix] if args.key?(:suffix)
        end
      end
      
      # 
      class GeostoreThreeDimensionalModelProto
        include Google::Apis::Core::Hashable
      
        # Triangle vertex indices, each triple defines a triangle.
        # Corresponds to the JSON property `pointIndices`
        # @return [Array<Fixnum>]
        attr_accessor :point_indices
      
        # We store a triangular mesh in indexed format. Points array.
        # Corresponds to the JSON property `points`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePointWithHeightProto>]
        attr_accessor :points
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @point_indices = args[:point_indices] if args.key?(:point_indices)
          @points = args[:points] if args.key?(:points)
        end
      end
      
      # A rate which applies based on the precise times of utilization. Defines a rate,
      # as well as restrictions on the start and end times which must be satisfied in
      # order to be eligible for the rate. See go/rate-schema for more details.
      class GeostoreTimeBasedRateProto
        include Google::Apis::Core::Hashable
      
        # The rates for this rule. Each duration_based_rate defines the costs associated
        # with a particular duration of a stay. There must be at least one rate with
        # range_start_seconds set to 0 and there cannot be gaps between durations (i.e.
        # there should be no interval uncovered between 0 and the largest
        # range_end_seconds of any duration-based rate).
        # Corresponds to the JSON property `durationBasedRate`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreDurationBasedRateProto>]
        attr_accessor :duration_based_rate
      
        # If true, tax is included in the prices in this rate. If false, additional
        # taxes may apply.
        # Corresponds to the JSON property `taxIncluded`
        # @return [Boolean]
        attr_accessor :tax_included
        alias_method :tax_included?, :tax_included
      
        # 
        # Corresponds to the JSON property `validEndWithin`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :valid_end_within
      
        # Time period during which utilization of this rate must start in order to be
        # eligible for the rate. If not set, there is no restriction on the time when
        # the utilization starts.
        # Corresponds to the JSON property `validStartWithin`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :valid_start_within
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration_based_rate = args[:duration_based_rate] if args.key?(:duration_based_rate)
          @tax_included = args[:tax_included] if args.key?(:tax_included)
          @valid_end_within = args[:valid_end_within] if args.key?(:valid_end_within)
          @valid_start_within = args[:valid_start_within] if args.key?(:valid_start_within)
        end
      end
      
      # 
      class GeostoreTimeComponentProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `componentType`
        # @return [String]
        attr_accessor :component_type
      
        # The time component is the intersection of these intervals
        # Corresponds to the JSON property `interval`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTimeIntervalProto>]
        attr_accessor :interval
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @component_type = args[:component_type] if args.key?(:component_type)
          @interval = args[:interval] if args.key?(:interval)
        end
      end
      
      # Not all combinations of optional fields in TimeEndpointProto are allowed. The
      # granularity of time is a path along the directed graph with these edges:
      # second -> minute minute -> hour hour -> day of week hour -> day of month hour -
      # > day of year day of week -> week of month day of week -> week of year day of
      # month -> month day of year -> year week of month -> month week of year -> year
      # month -> year A TimeEndpointProto may not specify two fields that are
      # unordered with respect to each other ("day of year" and "day of week", for
      # instance). The absence of fields larger than any specified field indicates
      # repetition (e.g. no year indicates that the interval occurs every year). The
      # absence of units that are "smaller" than the largest specified unit indicates
      # a default lowest value (no hour means midnight (0)). When intersecting time
      # intervals, "smaller" units repeat within the "larger" unit as many times as
      # necessary. For example, the intersection of the interval from hour 0 to hour
      # 24 with the interval from second 0 to second 1 is equivalent to the union of
      # the set of intervals which represents the first second of every minute of
      # every hour of every day. ------------------------------------------------------
      # ----------------------- WARNING - if you add new fields to TimeEndpointProto
      # you need to: - ensure AreTimeEndpointsEquivalent considers the new fields (and
      # update the corresponding tests) -----------------------------------------------
      # ------------------------------
      class GeostoreTimeEndpointProto
        include Google::Apis::Core::Hashable
      
        # Valid ranges are 0-7, 1-31, and 1-366 (see day_type below)
        # Corresponds to the JSON property `day`
        # @return [Fixnum]
        attr_accessor :day
      
        # 
        # Corresponds to the JSON property `dayType`
        # @return [String]
        attr_accessor :day_type
      
        # Valid range is 0-24. Because it could be unclear what wrapping hours mean in
        # relation to days, 24 is used to denote midnight at the end of a day.
        # Corresponds to the JSON property `hour`
        # @return [Fixnum]
        attr_accessor :hour
      
        # Valid range is 0-59, except when a repetitive minute interval ends at the end
        # of an hour, in which case 60 is a legal end value.
        # Corresponds to the JSON property `minute`
        # @return [Fixnum]
        attr_accessor :minute
      
        # 
        # Corresponds to the JSON property `month`
        # @return [String]
        attr_accessor :month
      
        # Valid range is 0-59, except when a repetitive second interval ends at the end
        # of a minute, in which case 60 is a legal end value.
        # Corresponds to the JSON property `second`
        # @return [Fixnum]
        attr_accessor :second
      
        # Valid ranges are 0-5 and 1-53 (depending on the value of week_type, see below).
        # Corresponds to the JSON property `week`
        # @return [Fixnum]
        attr_accessor :week
      
        # 
        # Corresponds to the JSON property `weekType`
        # @return [String]
        attr_accessor :week_type
      
        # 
        # Corresponds to the JSON property `year`
        # @return [Fixnum]
        attr_accessor :year
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @day = args[:day] if args.key?(:day)
          @day_type = args[:day_type] if args.key?(:day_type)
          @hour = args[:hour] if args.key?(:hour)
          @minute = args[:minute] if args.key?(:minute)
          @month = args[:month] if args.key?(:month)
          @second = args[:second] if args.key?(:second)
          @week = args[:week] if args.key?(:week)
          @week_type = args[:week_type] if args.key?(:week_type)
          @year = args[:year] if args.key?(:year)
        end
      end
      
      # 
      class GeostoreTimeIntervalProto
        include Google::Apis::Core::Hashable
      
        # Not all combinations of optional fields in TimeEndpointProto are allowed. The
        # granularity of time is a path along the directed graph with these edges:
        # second -> minute minute -> hour hour -> day of week hour -> day of month hour -
        # > day of year day of week -> week of month day of week -> week of year day of
        # month -> month day of year -> year week of month -> month week of year -> year
        # month -> year A TimeEndpointProto may not specify two fields that are
        # unordered with respect to each other ("day of year" and "day of week", for
        # instance). The absence of fields larger than any specified field indicates
        # repetition (e.g. no year indicates that the interval occurs every year). The
        # absence of units that are "smaller" than the largest specified unit indicates
        # a default lowest value (no hour means midnight (0)). When intersecting time
        # intervals, "smaller" units repeat within the "larger" unit as many times as
        # necessary. For example, the intersection of the interval from hour 0 to hour
        # 24 with the interval from second 0 to second 1 is equivalent to the union of
        # the set of intervals which represents the first second of every minute of
        # every hour of every day. ------------------------------------------------------
        # ----------------------- WARNING - if you add new fields to TimeEndpointProto
        # you need to: - ensure AreTimeEndpointsEquivalent considers the new fields (and
        # update the corresponding tests) -----------------------------------------------
        # ------------------------------
        # Corresponds to the JSON property `begin`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeEndpointProto]
        attr_accessor :begin
      
        # Not all combinations of optional fields in TimeEndpointProto are allowed. The
        # granularity of time is a path along the directed graph with these edges:
        # second -> minute minute -> hour hour -> day of week hour -> day of month hour -
        # > day of year day of week -> week of month day of week -> week of year day of
        # month -> month day of year -> year week of month -> month week of year -> year
        # month -> year A TimeEndpointProto may not specify two fields that are
        # unordered with respect to each other ("day of year" and "day of week", for
        # instance). The absence of fields larger than any specified field indicates
        # repetition (e.g. no year indicates that the interval occurs every year). The
        # absence of units that are "smaller" than the largest specified unit indicates
        # a default lowest value (no hour means midnight (0)). When intersecting time
        # intervals, "smaller" units repeat within the "larger" unit as many times as
        # necessary. For example, the intersection of the interval from hour 0 to hour
        # 24 with the interval from second 0 to second 1 is equivalent to the union of
        # the set of intervals which represents the first second of every minute of
        # every hour of every day. ------------------------------------------------------
        # ----------------------- WARNING - if you add new fields to TimeEndpointProto
        # you need to: - ensure AreTimeEndpointsEquivalent considers the new fields (and
        # update the corresponding tests) -----------------------------------------------
        # ------------------------------
        # Corresponds to the JSON property `end`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeEndpointProto]
        attr_accessor :end
      
        # If true, then this interval actually encodes the complement of the specified
        # occasion or range. For example, the following TimeIntervalProto encodes all
        # times other than the month of May. TimeIntervalProto[ type = TYPE_RANGE
        # inverted = true begin = TimeEndpointProto[ month = MAY ] end =
        # TimeEndpointProto[ month = JUNE ] ]
        # Corresponds to the JSON property `inverted`
        # @return [Boolean]
        attr_accessor :inverted
        alias_method :inverted?, :inverted
      
        # clang-format on
        # Corresponds to the JSON property `occasion`
        # @return [String]
        attr_accessor :occasion
      
        # 
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @begin = args[:begin] if args.key?(:begin)
          @end = args[:end] if args.key?(:end)
          @inverted = args[:inverted] if args.key?(:inverted)
          @occasion = args[:occasion] if args.key?(:occasion)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # 
      class GeostoreTimeScheduleProto
        include Google::Apis::Core::Hashable
      
        # The schedule is the union of these components.
        # Corresponds to the JSON property `component`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTimeComponentProto>]
        attr_accessor :component
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @component = args[:component] if args.key?(:component)
        end
      end
      
      # 
      class GeostoreTimestampedStateProto
        include Google::Apis::Core::Hashable
      
        # The activeness state of the disruption.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # WARNING: Outside of FeatureProto, please avoid in favor of a standard civil
        # time type. Direct usage is error-prone due to the conflation of physical time
        # and civil time (go/httat). In a protocol buffer, please use google.type.Date,
        # with an additional google.type.TimeOfDay for precision finer-grained than a
        # day. (For google.type.DateTime, go/prototime#types cites go/httat#
        # zoned_datetime as a caveat). In a programming language, see go/time-devguide/
        # languages. Additionally in C++, google3/geostore/base/public/datetime.h has
        # conversion functions between DateTimeProto and Abseil's civil time types.
        # Corresponds to the JSON property `utcDatetime`
        # @return [Google::Apis::CivicinfoV2::GeostoreDateTimeProto]
        attr_accessor :utc_datetime
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @state = args[:state] if args.key?(:state)
          @utc_datetime = args[:utc_datetime] if args.key?(:utc_datetime)
        end
      end
      
      # A TimezoneProto holds information about a feature's related time zone.
      class GeostoreTimezoneProto
        include Google::Apis::Core::Hashable
      
        # i18n recognized time zone identifier. For the full list of identifiers, see
        # google3/i18n/identifiers/data/timezones.txt.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @metadata = args[:metadata] if args.key?(:metadata)
        end
      end
      
      # A collection of information that applies to a toll cluster.
      class GeostoreTollClusterProto
        include Google::Apis::Core::Hashable
      
        # The list of gcid:toll_intersection features that this toll cluster. A toll
        # cluster can consist of either a single or a group of intersection points
        # called toll intersections at the end of various road segments in MapFacts that
        # represent one or more lanes passing through a toll fixture that all go to the
        # same routing destination. This relationship is reciprocal, as a toll
        # intersection also stores a reference to the toll cluster it belongs to. A toll
        # cluster must have a reference to one or more toll intersections (i.e.
        # toll_cluster.intersection should always be populated).
        # Corresponds to the JSON property `intersection`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :intersection
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @intersection = args[:intersection] if args.key?(:intersection)
        end
      end
      
      # The set of toll clusters in a toll path, along with their position in the path.
      class GeostoreTollClusterSequence
        include Google::Apis::Core::Hashable
      
        # There must be at least one toll cluster in a toll path, and there may not be
        # duplicates. For ordering, one should rely on `IndexedTollClusterProto.index`,
        # rather than the repeated field ordering (elements may be shuffled). This is a
        # unidirectional reference - toll clusters do not reference the toll paths they'
        # re a part of. The toll clusters themselves may be part of multiple toll paths.
        # Corresponds to the JSON property `indexedTollClusters`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreIndexedTollCluster>]
        attr_accessor :indexed_toll_clusters
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @indexed_toll_clusters = args[:indexed_toll_clusters] if args.key?(:indexed_toll_clusters)
        end
      end
      
      # A TollPathProto describes the sequential travel across one or more /geo/type/
      # toll_cluster features. Traveling across a toll path may entail paying a fee,
      # buying a toll pass, etc (although we don't model this in FeatureProto). To
      # travel across a toll path, one must travel between toll clusters in the exact
      # order specified. See go/geo-schema:toll-paths for more information.
      class GeostoreTollPathProto
        include Google::Apis::Core::Hashable
      
        # The set of toll clusters in a toll path, along with their position in the path.
        # Corresponds to the JSON property `tollClusterSequence`
        # @return [Google::Apis::CivicinfoV2::GeostoreTollClusterSequence]
        attr_accessor :toll_cluster_sequence
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @toll_cluster_sequence = args[:toll_cluster_sequence] if args.key?(:toll_cluster_sequence)
        end
      end
      
      # A TollPayment describes how a toll can be paid at a lane.
      class GeostoreTollPayment
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `method`
        # @return [String]
        attr_accessor :method_prop
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @method_prop = args[:method_prop] if args.key?(:method_prop)
        end
      end
      
      # 
      class GeostoreTrackProto
        include Google::Apis::Core::Hashable
      
        # The index of this TrackProto in a list of TrackProtos.
        # Corresponds to the JSON property `index`
        # @return [Fixnum]
        attr_accessor :index
      
        # The instantaneous pose of points along this track. The fields set inside each
        # pose must be set consistently along the track.
        # Corresponds to the JSON property `pose`
        # @return [Array<Google::Apis::CivicinfoV2::GeostorePoseProto>]
        attr_accessor :pose
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @index = args[:index] if args.key?(:index)
          @pose = args[:pose] if args.key?(:pose)
        end
      end
      
      # Information about what traffic control exists at the end of a segment.
      class GeostoreTrafficControlProto
        include Google::Apis::Core::Hashable
      
        # For a toll endpoint, indicates whether the vehicle may continue through the
        # toll unimpeded. If set to false, then the vehicle must adjust its speed or use
        # increased caution. If set to true, then toll collection is irrelevant to the
        # operation of the vehicle (and does not really count as a traffic control,
        # except that legacy systems rely on toll endpoints being set for segments where
        # a toll is collected). If unset, we don't know whether the vehicle may continue
        # through the toll unimpeded. Can only be set when type is ENDPOINT_TOLL_BOOTH.
        # Corresponds to the JSON property `freeflowAtToll`
        # @return [Boolean]
        attr_accessor :freeflow_at_toll
        alias_method :freeflow_at_toll?, :freeflow_at_toll
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # Type of endpoint.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @freeflow_at_toll = args[:freeflow_at_toll] if args.key?(:freeflow_at_toll)
          @metadata = args[:metadata] if args.key?(:metadata)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # A TrafficFlowAdjustment describes how drivers must adjust their vehicle's
      # speed. Drivers may need to adjust their speed for a variety of reasons, such
      # as waiting for incoming traffic, paying for a toll, or as required by local
      # laws. A TrafficFlowAdjustment has presence over the typical driving speed (e.g.
      # as indicated by the speed limit). See go/geo-schema:traffic-flow for details.
      class GeostoreTrafficFlowAdjustment
        include Google::Apis::Core::Hashable
      
        # A driver needs to reduce their driving speed.
        # Corresponds to the JSON property `slowDown`
        # @return [Google::Apis::CivicinfoV2::GeostoreSlowDown]
        attr_accessor :slow_down
      
        # A driver must make a complete stop before continuing. For instance, a driver
        # may need to wait for traffic, a gate, or some other impediment requiring a
        # stop.
        # Corresponds to the JSON property `stop`
        # @return [Google::Apis::CivicinfoV2::GeostoreStop]
        attr_accessor :stop
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @slow_down = args[:slow_down] if args.key?(:slow_down)
          @stop = args[:stop] if args.key?(:stop)
        end
      end
      
      # Information for transforming a point from an "old" to "new" coordinate frame.
      # Applied as follows: vertex_new = scale * vertex_old + translate
      class GeostoreTransform
        include Google::Apis::Core::Hashable
      
        # Relative scale of the vertices in the new coordinate system relative to the
        # old coordinate system. Applies to all three x,y,z coordinates. WARNING: Prefer
        # the new `scale` field over this field.
        # Corresponds to the JSON property `DEPRECATEDScale`
        # @return [Float]
        attr_accessor :deprecated_scale
      
        # How the object will be scaled along the x, y, and z axes, respectively.
        # Corresponds to the JSON property `scale`
        # @return [Google::Apis::CivicinfoV2::GeostoreScale]
        attr_accessor :scale
      
        # How the object will be moved along the x, y, and z axes, respectively.
        # Corresponds to the JSON property `translate`
        # @return [Google::Apis::CivicinfoV2::GeostoreTranslate]
        attr_accessor :translate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deprecated_scale = args[:deprecated_scale] if args.key?(:deprecated_scale)
          @scale = args[:scale] if args.key?(:scale)
          @translate = args[:translate] if args.key?(:translate)
        end
      end
      
      # The association between this station and the agency which services this
      # station.
      class GeostoreTransitAgencyAssociationProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `agency`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :agency
      
        # A station code uniquely identifies a transit station within the transit agency'
        # s network.
        # Corresponds to the JSON property `stationCode`
        # @return [String]
        attr_accessor :station_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @agency = args[:agency] if args.key?(:agency)
          @station_code = args[:station_code] if args.key?(:station_code)
        end
      end
      
      # A transit line is a named set of transit trips that are advertised to
      # passengers under a common name, and a number of attributes that are true for
      # all those trips. There is no requirement for each trip to travel through the
      # same list of stops or use the same legs, so a line can contain trips in
      # opposite directions or with variations in the sequence of stops. See go/
      # oysterpedia for an overview of the transit feature types. The standard feature
      # properties are interpreted as follows: name - The names of this line,
      # including both long and short names, if available. Short names like "10" or "
      # Blue" should carry the FLAG_ABBREVIATED, long names like "Dublin/Pleasanton
      # line" should not. The preferred name (one per language) for displaying the
      # line on its own (e.g., as a search result for the line) should carry the
      # FLAG_PREFERRED. website - The official web page describing this line. Repeated
      # if multilingual. Line features have no geometry (neither points nor polylines
      # nor polygons). Within Transit Oyster, geometry can be found in legs.
      # Additional data only in Transit Oyster: child - The legs of this line, in no
      # particular order. source_info - Specifies the GTFS routes that match this
      # feature. Each is given as a PROVIDER_GOOGLE_TRANSIT source_info where dataset
      # is the feed name and cookie is the route_id.
      class GeostoreTransitLineProto
        include Google::Apis::Core::Hashable
      
        # The transit agencies responsible for operating this line. All lines should
        # have at least one agency, and most will have exactly one. The following cases
        # are reasons for multiple agencies: - Code share: Two or more agencies share
        # trips - Alternations: Each trip is run by one of multiple agencies -
        # Additional: All trips run by one agency, but a second one sells tickets In all
        # cases the order has no meaning. Clarification comes from the trips.
        # Corresponds to the JSON property `agency`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :agency
      
        # The background color of labels for that transit line. The encoding is like in
        # HTML or CSS, eg. 0x11ff00 means a bit of red, full green, no blue, in sRGB
        # color space. The most significant byte must be zero, i.e. no transparency.
        # Corresponds to the JSON property `labelBackgroundColor`
        # @return [Fixnum]
        attr_accessor :label_background_color
      
        # The text color of labels for that transit line. Encoding like
        # label_background_color.
        # Corresponds to the JSON property `labelTextColor`
        # @return [Fixnum]
        attr_accessor :label_text_color
      
        # The transit stations (establishment POIs with gcid:transit_station) which this
        # transit line can go through, in no particular order. Usage note: The source of
        # truth are the transit leg features in Transit Oyster. In MapFacts, that
        # information is cached in two locations: in this field, and in transit station
        # attachments on POIs. Do not assume these locations are always up to date and/
        # or synchronized with each other.
        # Corresponds to the JSON property `stations`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreFeatureIdProto>]
        attr_accessor :stations
      
        # The type of vehicle that applies to all trips that use this line.
        # Corresponds to the JSON property `vehicleType`
        # @return [String]
        attr_accessor :vehicle_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @agency = args[:agency] if args.key?(:agency)
          @label_background_color = args[:label_background_color] if args.key?(:label_background_color)
          @label_text_color = args[:label_text_color] if args.key?(:label_text_color)
          @stations = args[:stations] if args.key?(:stations)
          @vehicle_type = args[:vehicle_type] if args.key?(:vehicle_type)
        end
      end
      
      # A line variant is a specific instantiation of a line concept, denoted by the
      # ordered set of stops and collection of segments that it traverses. Line
      # variants are modeled as TYPE_ROUTE features with gcid:transit_line_variant.
      # This proto stores line-variant-specific information that is not generally
      # applicable to all routes. Schema Design Doc: go/transit-line-concepts-and-
      # variants
      class GeostoreTransitLineVariantProto
        include Google::Apis::Core::Hashable
      
        # A globally unique identifier associated with each feature. We use 128-bit
        # identifiers so that we have lots of bits available to distinguish between
        # features. The feature id currently consists of a 64-bit "cell id" that **
        # sometimes** corresponds to the approximate centroid of the feature, plus a 64-
        # bit fingerprint of other identifying information. See more on each respective
        # field in its comments. Feature ids are first assigned when the data is created
        # in MapFacts. After initial creation of the feature, they are immutable. This
        # means that the only properties that you should rely on are that they are
        # unique, and that cell_ids often - but not always - preserve spatial locality.
        # The degree of locality varies as the feature undergoes geometry changes, and
        # should not in general be considered a firm guarantee of the location of any
        # particular feature. In fact, some locationless features have randomized cell
        # IDs! Consumers of FeatureProtos from Mapfacts are guaranteed that fprints in
        # the id field of features will be globally unique. Using the fprint allows
        # consumers who don't need the spatial benefit of cell ids to uniquely identify
        # features in a 64-bit address space. This property is not guaranteed for other
        # sources of FeatureProtos.
        # Corresponds to the JSON property `lineConcept`
        # @return [Google::Apis::CivicinfoV2::GeostoreFeatureIdProto]
        attr_accessor :line_concept
      
        # Ordered list of stations or platforms serviced by this line variant. The order
        # is captured by the ServicedStopProto.index field.
        # Corresponds to the JSON property `stops`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreServicedStopProto>]
        attr_accessor :stops
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @line_concept = args[:line_concept] if args.key?(:line_concept)
          @stops = args[:stops] if args.key?(:stops)
        end
      end
      
      # Encapsulates information related to an individual transit station.
      class GeostoreTransitStationProto
        include Google::Apis::Core::Hashable
      
        # All the transit agencies which service this station. A station can be serviced
        # by multiple stations. There may only be one agency association per transit
        # agency. See go/transit-agency-relation-migration for more details.
        # Corresponds to the JSON property `agencyAssociations`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTransitAgencyAssociationProto>]
        attr_accessor :agency_associations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @agency_associations = args[:agency_associations] if args.key?(:agency_associations)
        end
      end
      
      # How the object will be moved along the x, y, and z axes, respectively.
      class GeostoreTranslate
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `x`
        # @return [Float]
        attr_accessor :x
      
        # 
        # Corresponds to the JSON property `y`
        # @return [Float]
        attr_accessor :y
      
        # 
        # Corresponds to the JSON property `z`
        # @return [Float]
        attr_accessor :z
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @x = args[:x] if args.key?(:x)
          @y = args[:y] if args.key?(:y)
          @z = args[:z] if args.key?(:z)
        end
      end
      
      # Describes the travel patterns which must be met for a travel-related attribute
      # to apply. TravelPatternProto makes a positive assertion about the travel-
      # related attribute: If the TravelPatternProto is met, then the attribute
      # applies. TravelPatternProto itself matches patterns against positive or
      # negative criteria. For example, a TravelPatternProto may describe a pattern
      # composed of "not within X time schedule" and "driving X vehicle type". Each
      # criterion specifies a way of matching against a given instance of travel. For
      # instance: - A time schedule matches if a specific point in travel time falls
      # within the time schedule. - An occupancy matches if the vehicle's occupancy
      # falls within the range specified. A TravelPatternProto contains one or more
      # criteria. To model multiple criteria, a TravelPatternProto must specify the
      # boolean operation to combine the multiple criteria terms with (e.g. "A and B"
      # or "A or B"). The TravelPatternProto as whole may be negated ("not (A or B))",
      # regardless of whether it's a singular criterion or multiple criteria (via
      # terms). This allows us to express complex criteria without denormalizing the
      # negation. For instance: "(A && !(B || C || D))" vs "(A && !B) || (A && !C) || (
      # A && !D)". Use the geostore::TravelPattern library to validate and
      # canonicalize TravelPatternProtos. LINT.IfChange
      class GeostoreTravelPatternProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `direction`
        # @return [String]
        attr_accessor :direction
      
        # required
        # Corresponds to the JSON property `operation`
        # @return [String]
        attr_accessor :operation
      
        # Two or more terms to match. This should only be set when multiple criterions
        # need to be considered (since a singular criterion should be specified through
        # one of the criterion fields above). Must be combined with ANY_OF or ALL_OF
        # operators. Must not be set if a criterion is set.
        # Corresponds to the JSON property `terms`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreTravelPatternProto>]
        attr_accessor :terms
      
        # The current time falls within the time schedule.
        # Corresponds to the JSON property `timeSchedule`
        # @return [Google::Apis::CivicinfoV2::GeostoreTimeScheduleProto]
        attr_accessor :time_schedule
      
        # The travel mode of the traveler.
        # Corresponds to the JSON property `travelMode`
        # @return [String]
        attr_accessor :travel_mode
      
        # A set of vehicle attribute conditionals (ex: weight >= 20T && num_trailers = 2)
        # used to define a slice of all possible vehicles. This can be useful for
        # filtering one or more vehicles by a predicate. LINT.IfChange
        # Corresponds to the JSON property `vehicleAttributeFilter`
        # @return [Google::Apis::CivicinfoV2::GeostoreVehicleAttributeFilterProto]
        attr_accessor :vehicle_attribute_filter
      
        # Describes the range of occupants in a vehicle.
        # Corresponds to the JSON property `vehicleOccupancyRange`
        # @return [Google::Apis::CivicinfoV2::GeostoreVehicleOccupancyRangeProto]
        attr_accessor :vehicle_occupancy_range
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @direction = args[:direction] if args.key?(:direction)
          @operation = args[:operation] if args.key?(:operation)
          @terms = args[:terms] if args.key?(:terms)
          @time_schedule = args[:time_schedule] if args.key?(:time_schedule)
          @travel_mode = args[:travel_mode] if args.key?(:travel_mode)
          @vehicle_attribute_filter = args[:vehicle_attribute_filter] if args.key?(:vehicle_attribute_filter)
          @vehicle_occupancy_range = args[:vehicle_occupancy_range] if args.key?(:vehicle_occupancy_range)
        end
      end
      
      # A travel restriction modeled as a TravelPatternProto (criteria) and a
      # restriction type. Note that the field numbers in this proto match the field
      # numbers in RestrictionProto to support any migrations to read normalized
      # restriction data.
      class GeostoreTravelPatternRestrictionProto
        include Google::Apis::Core::Hashable
      
        # The type of restriction that eligible travelers are subject to.
        # Corresponds to the JSON property `restrictionType`
        # @return [String]
        attr_accessor :restriction_type
      
        # Describes the travel patterns which must be met for a travel-related attribute
        # to apply. TravelPatternProto makes a positive assertion about the travel-
        # related attribute: If the TravelPatternProto is met, then the attribute
        # applies. TravelPatternProto itself matches patterns against positive or
        # negative criteria. For example, a TravelPatternProto may describe a pattern
        # composed of "not within X time schedule" and "driving X vehicle type". Each
        # criterion specifies a way of matching against a given instance of travel. For
        # instance: - A time schedule matches if a specific point in travel time falls
        # within the time schedule. - An occupancy matches if the vehicle's occupancy
        # falls within the range specified. A TravelPatternProto contains one or more
        # criteria. To model multiple criteria, a TravelPatternProto must specify the
        # boolean operation to combine the multiple criteria terms with (e.g. "A and B"
        # or "A or B"). The TravelPatternProto as whole may be negated ("not (A or B))",
        # regardless of whether it's a singular criterion or multiple criteria (via
        # terms). This allows us to express complex criteria without denormalizing the
        # negation. For instance: "(A && !(B || C || D))" vs "(A && !B) || (A && !C) || (
        # A && !D)". Use the geostore::TravelPattern library to validate and
        # canonicalize TravelPatternProtos. LINT.IfChange
        # Corresponds to the JSON property `travelPattern`
        # @return [Google::Apis::CivicinfoV2::GeostoreTravelPatternProto]
        attr_accessor :travel_pattern
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @restriction_type = args[:restriction_type] if args.key?(:restriction_type)
          @travel_pattern = args[:travel_pattern] if args.key?(:travel_pattern)
        end
      end
      
      # Internal model for an affine transformation that should be set with one of: *
      # Builder library: google3/geostore/base/cityjson/cityjsonproto_builder.h *
      # Converter functions: google3/geostore/base/cityjson/affine/
      # trs_affine_transform_converter.h This is an internal data model for an affine
      # transformation made up of translation, rotation, and scaling components (TRS)
      # and clients should rely on the public data model exposed through the read and
      # write client converters in the code path above. The affine transformation is
      # specific to a CityObject and is separate from the CityJson transform used to
      # store coordinates (http://shortn/_KfZkBDA3ar). A local-to-world affine
      # transform. In the local frame, +X/+Y/+Z corresponds to left/up/forward. The
      # world frame is ECEF, see http://shortn/_ganDgJ43vt for more on ECEF
      # coordinates. The affine transform is stored in a decomposed form including a
      # scale, rotation, and translation component (commonly known as the TRS
      # properties). This allows for efficient storage of the affine transform. To
      # convert a point from local coordinates to ECEF, perform a scale followed by a
      # rotation and finally a translation. To convert a point from ECEF to local
      # coordinates, perform the inverse transform. This representation does not
      # support shearing. NOTE: Clients are explicitly discouraged from relying on any
      # assumptions about the local frame axes besides left/up/forward.
      class GeostoreTrsAffineTransform
        include Google::Apis::Core::Hashable
      
        # A 3D rotation stored as a rotation vector. For a given rotation vector v, the
        # rotation is applied counter-clockwise by |v| radians around the normalized
        # axis denoted by v / |v|. For more an a rotation vector from axis-angle
        # representation see: http://shortn/_Kx6eojZjDe.
        # Corresponds to the JSON property `rotate`
        # @return [Google::Apis::CivicinfoV2::GeostoreTrsRotate]
        attr_accessor :rotate
      
        # The x, y, and z scaling factors for the local coordinates.
        # Corresponds to the JSON property `scale`
        # @return [Google::Apis::CivicinfoV2::GeostoreTrsScale]
        attr_accessor :scale
      
        # Translation added to each scaled-and-rotated vertex to get the final ECEF
        # vertex.
        # Corresponds to the JSON property `translate`
        # @return [Google::Apis::CivicinfoV2::GeostoreTrsTranslate]
        attr_accessor :translate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @rotate = args[:rotate] if args.key?(:rotate)
          @scale = args[:scale] if args.key?(:scale)
          @translate = args[:translate] if args.key?(:translate)
        end
      end
      
      # A 3D rotation stored as a rotation vector. For a given rotation vector v, the
      # rotation is applied counter-clockwise by |v| radians around the normalized
      # axis denoted by v / |v|. For more an a rotation vector from axis-angle
      # representation see: http://shortn/_Kx6eojZjDe.
      class GeostoreTrsRotate
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `x`
        # @return [Float]
        attr_accessor :x
      
        # 
        # Corresponds to the JSON property `y`
        # @return [Float]
        attr_accessor :y
      
        # 
        # Corresponds to the JSON property `z`
        # @return [Float]
        attr_accessor :z
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @x = args[:x] if args.key?(:x)
          @y = args[:y] if args.key?(:y)
          @z = args[:z] if args.key?(:z)
        end
      end
      
      # The x, y, and z scaling factors for the local coordinates.
      class GeostoreTrsScale
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `x`
        # @return [Float]
        attr_accessor :x
      
        # 
        # Corresponds to the JSON property `y`
        # @return [Float]
        attr_accessor :y
      
        # 
        # Corresponds to the JSON property `z`
        # @return [Float]
        attr_accessor :z
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @x = args[:x] if args.key?(:x)
          @y = args[:y] if args.key?(:y)
          @z = args[:z] if args.key?(:z)
        end
      end
      
      # Translation added to each scaled-and-rotated vertex to get the final ECEF
      # vertex.
      class GeostoreTrsTranslate
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `x`
        # @return [Float]
        attr_accessor :x
      
        # 
        # Corresponds to the JSON property `y`
        # @return [Float]
        attr_accessor :y
      
        # 
        # Corresponds to the JSON property `z`
        # @return [Float]
        attr_accessor :z
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @x = args[:x] if args.key?(:x)
          @y = args[:y] if args.key?(:y)
          @z = args[:z] if args.key?(:z)
        end
      end
      
      # A speed limit without a limit value. Used to indicate the absence of a speed
      # limit.
      class GeostoreUnlimitedSpeedProto
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Hold a list of URLs, usually to contain translations of a single URL.
      class GeostoreUrlListProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `url`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreUrlProto>]
        attr_accessor :url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @url = args[:url] if args.key?(:url)
        end
      end
      
      # A web location for a Feature. URLs should always be stored in repeated fields
      # because some objects (eg. transit schedules in Brussels) have different URLs
      # for different languages.
      class GeostoreUrlProto
        include Google::Apis::Core::Hashable
      
        # The external form of a Google International Identifiers Initiative (III)
        # LanguageCode object. See google3/i18n/identifiers/languagecode.h for details.
        # We place extra restrictions on languages in addition to what the III library
        # requires. See http://go/geo-schema-reference/feature-properties/languages.md
        # This field represents the language of the content of the web site. It may be
        # missing if the web site is language-independent or if the language is unknown.
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Internal field metadata. This part is not exposed to downstream consumers of
        # the repository (read-only clients) but is available to upstream providers to
        # the repository (read-write clients).
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::CivicinfoV2::GeostoreFieldMetadataProto]
        attr_accessor :metadata
      
        # ** DEPRECATED ** The pagerank of this URL. Valid values [0, 65535] See http://
        # wiki/Main/NearestSeeds for more information.
        # Corresponds to the JSON property `pagerank`
        # @return [Fixnum]
        attr_accessor :pagerank
      
        # The URL.
        # Corresponds to the JSON property `url`
        # @return [String]
        attr_accessor :url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @metadata = args[:metadata] if args.key?(:metadata)
          @pagerank = args[:pagerank] if args.key?(:pagerank)
          @url = args[:url] if args.key?(:url)
        end
      end
      
      # UserProto identifies a (human) user of Geo Data. Its primary use is in
      # describing the source of pieces of data (e.g. edits). It could be a simple
      # identifier, but isn't so that we can store it in the clear while still
      # preventing correlation between a user's contribution.
      class GeostoreUserProto
        include Google::Apis::Core::Hashable
      
        # The user Gaia ID in encrypted form. Wipeout ids take value of "" in bytes.
        # Corresponds to the JSON property `encryptedGaiaId`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :encrypted_gaia_id
      
        # Required. The name of the key used to encrypt the Gaia ID.
        # Corresponds to the JSON property `encryptionKeyName`
        # @return [String]
        attr_accessor :encryption_key_name
      
        # Required (valid default provided). The config ID of the owner of the above
        # encryption_key_name. This field must be set if the encryption key name is *not*
        # "mapfacts_gaia_id_encryption_key".
        # Corresponds to the JSON property `keystoreConfigId`
        # @return [Fixnum]
        attr_accessor :keystore_config_id
      
        # If possible, writers should set this to a full user email, including the
        # domain. Readers should not assume that this is a well-formed email address.
        # This field may only be set by Atlas, Pushpin and OneRing because they are
        # internal tools which have a PWG exception to store textual usernames in the
        # clear.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @encrypted_gaia_id = args[:encrypted_gaia_id] if args.key?(:encrypted_gaia_id)
          @encryption_key_name = args[:encryption_key_name] if args.key?(:encryption_key_name)
          @keystore_config_id = args[:keystore_config_id] if args.key?(:keystore_config_id)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # A speed limit whose value can change based on road, traffic, and weather
      # conditions.
      class GeostoreVariableSpeedProto
        include Google::Apis::Core::Hashable
      
        # A speed value and unit.
        # Corresponds to the JSON property `fallbackSpeed`
        # @return [Google::Apis::CivicinfoV2::GeostoreSpeedProto]
        attr_accessor :fallback_speed
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @fallback_speed = args[:fallback_speed] if args.key?(:fallback_speed)
        end
      end
      
      # A set of vehicle attribute conditionals (ex: weight >= 20T && num_trailers = 2)
      # used to define a slice of all possible vehicles. This can be useful for
      # filtering one or more vehicles by a predicate. LINT.IfChange
      class GeostoreVehicleAttributeFilterProto
        include Google::Apis::Core::Hashable
      
        # A repeated value here is treated as an AND operation. This allows for ranges
        # to be represented by two values (ex: "count < 4" AND "count >= 2" means "2 <=
        # count < 4").
        # Corresponds to the JSON property `axleCount`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreCountComparisonProto>]
        attr_accessor :axle_count
      
        # Whether the applied vehicle types have a trailer attached to them.
        # Corresponds to the JSON property `hasTrailer`
        # @return [Boolean]
        attr_accessor :has_trailer
        alias_method :has_trailer?, :has_trailer
      
        # List of prohibited hazardous goods for a vehicle to carry. A repeated value
        # here is treated as an OR operation, meaning that they may not carry ANY of the
        # goods listed.
        # Corresponds to the JSON property `hazardousGoods`
        # @return [Array<String>]
        attr_accessor :hazardous_goods
      
        # A repeated value here is treated as an AND operation. This allows for ranges
        # to be represented by two values (ex: "count <= 4" AND "count > 2" means "2 <
        # count <= 4").
        # Corresponds to the JSON property `numTrailers`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreCountComparisonProto>]
        attr_accessor :num_trailers
      
        # The toll passes the vehicle has, e.g. via an electronic device attached to the
        # windshield or as software embedded into the vehicle. A repeated value here is
        # treated as an OR operation.
        # Corresponds to the JSON property `tollPass`
        # @return [Array<String>]
        attr_accessor :toll_pass
      
        # A repeated value here is treated as an AND operation. This allows for ranges
        # to be represented by two values (ex: "length <= 53ft" AND "length > 48ft"
        # means "48ft < length <= 53ft").
        # Corresponds to the JSON property `trailerLength`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto>]
        attr_accessor :trailer_length
      
        # List of acceptable vehicle emissions categories. A repeated value here is
        # treated as an OR operation, meaning that the vehicle may fall into ANY of the
        # categories listed.
        # Corresponds to the JSON property `vehicleEmissionsCategory`
        # @return [Array<String>]
        attr_accessor :vehicle_emissions_category
      
        # A repeated value here is treated as an AND operation. This allows for ranges
        # to be represented by two values (ex: "height > 3m" AND "height <= 5m" means "
        # 3m < height <= 5m").
        # Corresponds to the JSON property `vehicleHeight`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto>]
        attr_accessor :vehicle_height
      
        # A repeated value here is treated as an AND operation. This allows for ranges
        # to be represented by two values (ex: "length <= 40m" AND "length > 35m" means "
        # 35m < length <= 40m").
        # Corresponds to the JSON property `vehicleLength`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto>]
        attr_accessor :vehicle_length
      
        # A repeated value here is treated as an OR operation (e.g. "bus OR truck").
        # Corresponds to the JSON property `vehicleType`
        # @return [Array<String>]
        attr_accessor :vehicle_type
      
        # A repeated value here is treated as an AND operation. This allows for ranges
        # to be represented by two values (ex: "weight < 8T" AND "weight >= 3T" means "
        # 3T <= weight < 8T").
        # Corresponds to the JSON property `vehicleWeight`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreWeightComparisonProto>]
        attr_accessor :vehicle_weight
      
        # A repeated value here is treated as an AND operation. This allows for ranges
        # to be represented by two values (ex: "width < 4m" AND "width >= 2m" means "2m <
        # = width < 4m").
        # Corresponds to the JSON property `vehicleWidth`
        # @return [Array<Google::Apis::CivicinfoV2::GeostoreDimensionComparisonProto>]
        attr_accessor :vehicle_width
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @axle_count = args[:axle_count] if args.key?(:axle_count)
          @has_trailer = args[:has_trailer] if args.key?(:has_trailer)
          @hazardous_goods = args[:hazardous_goods] if args.key?(:hazardous_goods)
          @num_trailers = args[:num_trailers] if args.key?(:num_trailers)
          @toll_pass = args[:toll_pass] if args.key?(:toll_pass)
          @trailer_length = args[:trailer_length] if args.key?(:trailer_length)
          @vehicle_emissions_category = args[:vehicle_emissions_category] if args.key?(:vehicle_emissions_category)
          @vehicle_height = args[:vehicle_height] if args.key?(:vehicle_height)
          @vehicle_length = args[:vehicle_length] if args.key?(:vehicle_length)
          @vehicle_type = args[:vehicle_type] if args.key?(:vehicle_type)
          @vehicle_weight = args[:vehicle_weight] if args.key?(:vehicle_weight)
          @vehicle_width = args[:vehicle_width] if args.key?(:vehicle_width)
        end
      end
      
      # Describes the range of occupants in a vehicle.
      class GeostoreVehicleOccupancyRangeProto
        include Google::Apis::Core::Hashable
      
        # The maximum number of occupants allowed in the vehicle, including the driver.
        # If set, must be >= min. If unset, there is no upper bound.
        # Corresponds to the JSON property `maxOccupancy`
        # @return [Fixnum]
        attr_accessor :max_occupancy
      
        # actually required
        # Corresponds to the JSON property `minOccupancy`
        # @return [Fixnum]
        attr_accessor :min_occupancy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_occupancy = args[:max_occupancy] if args.key?(:max_occupancy)
          @min_occupancy = args[:min_occupancy] if args.key?(:min_occupancy)
        end
      end
      
      # A proto representing a vertical ordering of a feature. NOTE: This shouldn’t be
      # used if a more specific field can be used instead. E.g., for TYPE_SEGMENT
      # features grade_level field should be preferred. For indoor features
      # RELATION_ON_LEVEL should be preferred. See go/aboutgrades for comparison of
      # various types of levels available.
      class GeostoreVerticalOrderingProto
        include Google::Apis::Core::Hashable
      
        # The level represents the relative vertical ordering of a feature among all
        # overlapping features. For example, we may have features along freeway surface
        # have level = 0, and features on an overpass have level = 1. NOTE: It’s assumed
        # that all features have level 0 by default, so that it’s not necessary for all
        # overlapping features to have this set.
        # Corresponds to the JSON property `level`
        # @return [Float]
        attr_accessor :level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @level = args[:level] if args.key?(:level)
        end
      end
      
      # A weight value tagged with a comparison operator.
      class GeostoreWeightComparisonProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `comparison`
        # @return [String]
        attr_accessor :comparison
      
        # 
        # Corresponds to the JSON property `comparisonOperator`
        # @return [String]
        attr_accessor :comparison_operator
      
        # A weight with a numerical value and unit.
        # Corresponds to the JSON property `weightWithUnit`
        # @return [Google::Apis::CivicinfoV2::GeostoreWeightProto]
        attr_accessor :weight_with_unit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @comparison = args[:comparison] if args.key?(:comparison)
          @comparison_operator = args[:comparison_operator] if args.key?(:comparison_operator)
          @weight_with_unit = args[:weight_with_unit] if args.key?(:weight_with_unit)
        end
      end
      
      # A weight with a numerical value and unit.
      class GeostoreWeightProto
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `unit`
        # @return [String]
        attr_accessor :unit
      
        # 
        # Corresponds to the JSON property `weight`
        # @return [Float]
        attr_accessor :weight
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @unit = args[:unit] if args.key?(:unit)
          @weight = args[:weight] if args.key?(:weight)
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
      class GoogleTypeDateTime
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
        # @return [Google::Apis::CivicinfoV2::GoogleTypeTimeZone]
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
      
      # Represents a time zone from the [IANA Time Zone Database](https://www.iana.org/
      # time-zones).
      class GoogleTypeTimeZone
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
      
      # The PhoneNumber object that is used by all LibPhoneNumber API's to fully
      # represent a phone number.
      class I18nPhonenumbersPhoneNumber
        include Google::Apis::Core::Hashable
      
        # The country calling code for this number, as defined by the International
        # Telecommunication Union (ITU). For example, this would be 1 for NANPA
        # countries, and 33 for France.
        # Corresponds to the JSON property `countryCode`
        # @return [Fixnum]
        attr_accessor :country_code
      
        # The source from which the country_code is derived.
        # Corresponds to the JSON property `countryCodeSource`
        # @return [String]
        attr_accessor :country_code_source
      
        # Extension is not standardized in ITU recommendations, except for being defined
        # as a series of numbers with a maximum length of 40 digits. It is defined as a
        # string here to accommodate for the possible use of a leading zero in the
        # extension (organizations have complete freedom to do so, as there is no
        # standard defined). Other than digits, some other dialling characters such as ",
        # " (indicating a wait) may be stored here.
        # Corresponds to the JSON property `extension`
        # @return [String]
        attr_accessor :extension
      
        # In some countries, the national (significant) number starts with one or more "
        # 0"s without this being a national prefix or trunk code of some kind. For
        # example, the leading zero in the national (significant) number of an Italian
        # phone number indicates the number is a fixed-line number. There have been
        # plans to migrate fixed-line numbers to start with the digit two since December
        # 2000, but it has not happened yet. See http://en.wikipedia.org/wiki/%2B39 for
        # more details. These fields can be safely ignored (there is no need to set them)
        # for most countries. Some limited number of countries behave like Italy - for
        # these cases, if the leading zero(s) of a number would be retained even when
        # dialling internationally, set this flag to true, and also set the number of
        # leading zeros. Clients who use the parsing or conversion functionality of the
        # i18n phone number libraries (go/phonenumbers) will have these fields set if
        # necessary automatically.
        # Corresponds to the JSON property `italianLeadingZero`
        # @return [Boolean]
        attr_accessor :italian_leading_zero
        alias_method :italian_leading_zero?, :italian_leading_zero
      
        # The National (significant) Number, as defined in International
        # Telecommunication Union (ITU) Recommendation E.164, without any leading zero.
        # The leading-zero is stored separately if required, since this is an uint64 and
        # hence cannot store such information. Do not use this field directly: if you
        # want the national significant number, call the getNationalSignificantNumber
        # method of PhoneNumberUtil. For countries which have the concept of an "area
        # code" or "national destination code", this is included in the National (
        # significant) Number. Although the ITU says the maximum length should be 15, we
        # have found longer numbers in some countries e.g. Germany. Note that the
        # National (significant) Number does not contain the National (trunk) prefix.
        # Obviously, as a uint64, it will never contain any formatting (hyphens, spaces,
        # parentheses), nor any alphanumeric spellings.
        # Corresponds to the JSON property `nationalNumber`
        # @return [Fixnum]
        attr_accessor :national_number
      
        # Full description of this field in the comment for italian_leading_zero since
        # this field will only be set when italian_leading_zero is true.
        # Corresponds to the JSON property `numberOfLeadingZeros`
        # @return [Fixnum]
        attr_accessor :number_of_leading_zeros
      
        # The carrier selection code that is preferred when calling this phone number
        # domestically. This also includes codes that need to be dialed in some
        # countries when calling from landlines to mobiles or vice versa. For example,
        # in Columbia, a "3" needs to be dialed before the phone number itself when
        # calling from a mobile phone to a domestic landline phone and vice versa. Note
        # this is the "preferred" code, which means other codes may work as well.
        # Corresponds to the JSON property `preferredDomesticCarrierCode`
        # @return [String]
        attr_accessor :preferred_domestic_carrier_code
      
        # This field is used to store the raw input string containing phone numbers
        # before it was canonicalized by the library. For example, it could be used to
        # store alphanumerical numbers such as "1-800-GOOG-411".
        # Corresponds to the JSON property `rawInput`
        # @return [String]
        attr_accessor :raw_input
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @country_code = args[:country_code] if args.key?(:country_code)
          @country_code_source = args[:country_code_source] if args.key?(:country_code_source)
          @extension = args[:extension] if args.key?(:extension)
          @italian_leading_zero = args[:italian_leading_zero] if args.key?(:italian_leading_zero)
          @national_number = args[:national_number] if args.key?(:national_number)
          @number_of_leading_zeros = args[:number_of_leading_zeros] if args.key?(:number_of_leading_zeros)
          @preferred_domestic_carrier_code = args[:preferred_domestic_carrier_code] if args.key?(:preferred_domestic_carrier_code)
          @raw_input = args[:raw_input] if args.key?(:raw_input)
        end
      end
      
      # 
      class Interval
        include Google::Apis::Core::Hashable
      
        # The interval ends at the start of this second
        # Corresponds to the JSON property `end`
        # @return [Fixnum]
        attr_accessor :end
      
        # Time in seconds since Midnight-Monday-Morn
        # Corresponds to the JSON property `start`
        # @return [Fixnum]
        attr_accessor :start
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end = args[:end] if args.key?(:end)
          @start = args[:start] if args.key?(:start)
        end
      end
      
      # Wrapper message containing list of regions and their corresponding type of
      # region signal to use in data governance.
      class KeGovernanceTypedRegions
        include Google::Apis::Core::Hashable
      
        # The particular type of region should be explicitly set to disambiguate.
        # Corresponds to the JSON property `regionType`
        # @return [String]
        attr_accessor :region_type
      
        # Values are go/iii RegionCode in capital case. It is a good practice to keep
        # elements in this list unique, although not enforced. In case of duplicated
        # entries, they'll be treated as if there were only one entry of the same value.
        # Corresponds to the JSON property `regions`
        # @return [Array<String>]
        attr_accessor :regions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @region_type = args[:region_type] if args.key?(:region_type)
          @regions = args[:regions] if args.key?(:regions)
        end
      end
      
      # /////////// DATE //////////
      class KnowledgeGraphDateTimeProto
        include Google::Apis::Core::Hashable
      
        # A day of month, 1-31. If present, year and month must be present as well, and
        # must form a valid date.
        # Corresponds to the JSON property `days`
        # @return [Fixnum]
        attr_accessor :days
      
        # Hour of the day, 0-23
        # Corresponds to the JSON property `hours`
        # @return [Fixnum]
        attr_accessor :hours
      
        # Microsecond, in the interval [0, 999999]. If present, seconds have to be
        # present as well.
        # Corresponds to the JSON property `microseconds`
        # @return [Fixnum]
        attr_accessor :microseconds
      
        # Minute, 0-59. If present, hours have to be present as well.
        # Corresponds to the JSON property `minutes`
        # @return [Fixnum]
        attr_accessor :minutes
      
        # A month, 1-12. If present, year must be present as well.
        # Corresponds to the JSON property `months`
        # @return [Fixnum]
        attr_accessor :months
      
        # Second, in the interval [0, 60], where 60 is an exceptional value reserved for
        # leap seconds. If present, minutes have to be present as well.
        # Corresponds to the JSON property `seconds`
        # @return [Fixnum]
        attr_accessor :seconds
      
        # Timezone offset in seconds (can be positive/negative). If present, hours have
        # to be present as well If absent, we expect the time above to be in local time (
        # a.k.a. civil time, go/httat#civil_time).
        # Corresponds to the JSON property `tzOffset`
        # @return [Fixnum]
        attr_accessor :tz_offset
      
        # A year.
        # Corresponds to the JSON property `years`
        # @return [Fixnum]
        attr_accessor :years
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @days = args[:days] if args.key?(:days)
          @hours = args[:hours] if args.key?(:hours)
          @microseconds = args[:microseconds] if args.key?(:microseconds)
          @minutes = args[:minutes] if args.key?(:minutes)
          @months = args[:months] if args.key?(:months)
          @seconds = args[:seconds] if args.key?(:seconds)
          @tz_offset = args[:tz_offset] if args.key?(:tz_offset)
          @years = args[:years] if args.key?(:years)
        end
      end
      
      # A nested struct is a recursive tree structure for storing a set of triples.
      # more info can be found at go/nested-struct-primer
      class KnowledgeGraphNestedStruct
        include Google::Apis::Core::Hashable
      
        # predicate_objs.pred should be unique within the list.
        # Corresponds to the JSON property `predicateObjs`
        # @return [Array<Google::Apis::CivicinfoV2::KnowledgeGraphPredicateObjs>]
        attr_accessor :predicate_objs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @predicate_objs = args[:predicate_objs] if args.key?(:predicate_objs)
        end
      end
      
      # 
      class KnowledgeGraphPredicateObjs
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `objs`
        # @return [Array<Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj>]
        attr_accessor :objs
      
        # 
        # Corresponds to the JSON property `pred`
        # @return [String]
        attr_accessor :pred
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @objs = args[:objs] if args.key?(:objs)
          @pred = args[:pred] if args.key?(:pred)
        end
      end
      
      # 
      class KnowledgeGraphProto
        include Google::Apis::Core::Hashable
      
        # The encoded proto data.
        # Corresponds to the JSON property `data`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :data
      
        # The full name of the proto descriptor, such as 'music.AlbumSummary'.
        # Corresponds to the JSON property `descriptorFullName`
        # @return [String]
        attr_accessor :descriptor_full_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data = args[:data] if args.key?(:data)
          @descriptor_full_name = args[:descriptor_full_name] if args.key?(:descriptor_full_name)
        end
      end
      
      # Message containing information about the source of this triple. See go/kg-
      # provenance for an explanation of the fields.
      class KnowledgeGraphProvenance
        include Google::Apis::Core::Hashable
      
        # Specifies the contract or legal visibility required to see the Triple. See go/
        # kg-triple-level-access-controls for details and background. Note that we use
        # an int32 here so that we won't lose values when decoding on a stale binary.
        # The int32 references to the enum storage_graph_bfg.Triple.Provenance.
        # AccessRequirement.
        # Corresponds to the JSON property `accessRequired`
        # @return [Fixnum]
        attr_accessor :access_required
      
        # Historically, this field was used to encode the Freebase User ID, Google
        # username, or Google MDB group that was responsible for the pipeline that is
        # producing this data. However, there is currently no horizontal validation in
        # place, and as of Q3 2018, this field is used essentially as a free-form string
        # by multiple data providers. NOTE: Do not use this field in new pipelines
        # without first consulting with the OWNERS of this proto.
        # Corresponds to the JSON property `creator`
        # @return [String]
        attr_accessor :creator
      
        # The dataset which asserted this data. Must be a valid mid. See go/kg-
        # provenance
        # Corresponds to the JSON property `datasetMid`
        # @return [Fixnum]
        attr_accessor :dataset_mid
      
        # Indicates that the corresponding data is supporting evidence for
        # reconciliation only, and is *not* an assertion that should be visible to other
        # systems or to external users. Note that this also means that no provenances
        # indicating supporting data will be visible in the composed graph. Please see
        # go/supporting-kg-triples-design-doc for additional details and background.
        # Corresponds to the JSON property `isSupportingData`
        # @return [Boolean]
        attr_accessor :is_supporting_data
        alias_method :is_supporting_data?, :is_supporting_data
      
        # Metadata on source assertions that isn't part of the user-visible Triple
        # payload, and that doesn't really represent data provenance, but that's used to
        # affect the way Livegraph and possibly other horizontal KG infra systems *
        # process* the triple. Read: fields below really shouldn't be part of the cross-
        # system Triple proto at all. But because Triple is used both as an internal and
        # an external KG API, we at least want to "hide" those fields that ought to be
        # purely part of the internal source <-> LG contract. Next id: 6
        # Corresponds to the JSON property `lgMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgLivegraphProvenanceMetadata]
        attr_accessor :lg_metadata
      
        # Metadata about data governance policies. For more context, see go/ke-triple-dg-
        # policy-and-metadata. If any attribute is not set, then there's no specific
        # restrictions associated with the missing attribute. For example, if `
        # availability_start_timestamp` is not set, the data won't be embargoed
        # automatically; if `availability_end_timestamp` is not set, they won't expire
        # automatically. LINT.IfChange
        # Corresponds to the JSON property `policyMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgPolicyMetadata]
        attr_accessor :policy_metadata
      
        # An identifier for the process that asserted this triple.
        # Corresponds to the JSON property `process`
        # @return [String]
        attr_accessor :process
      
        # 
        # Corresponds to the JSON property `restrictions`
        # @return [Array<String>]
        attr_accessor :restrictions
      
        # Used to measure impact of 3P contributions. See go/ke-metrics.
        # Corresponds to the JSON property `sourceCategory`
        # @return [String]
        attr_accessor :source_category
      
        # External Reference keys for use in tracing data back to its source. It is
        # intended to provide generic data linage support between client source data and
        # triples in SCP. See go/takedown-reporting-in-scp:reference for more details.
        # Corresponds to the JSON property `sourceContentReference`
        # @return [Google::Apis::CivicinfoV2::KnowledgeGraphSourceContentReference]
        attr_accessor :source_content_reference
      
        # The websearch doc_id of the source_url. Used in conjunction with
        # source_category for measuring 3P contributions.
        # Corresponds to the JSON property `sourceDocId`
        # @return [Fixnum]
        attr_accessor :source_doc_id
      
        # If the triple was extracted from the web, the source URL where the assertion
        # was found. Used for citation if needed (see restrictions field below).
        # Corresponds to the JSON property `sourceUrl`
        # @return [String]
        attr_accessor :source_url
      
        # A fact about potentially sensitive personal info (http://what/SPII) can be "
        # certified" iff it meets specific requirements. See go/kg-spii-certification
        # for details.
        # Corresponds to the JSON property `spiiCertification`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgSpiiCertification]
        attr_accessor :spii_certification
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @access_required = args[:access_required] if args.key?(:access_required)
          @creator = args[:creator] if args.key?(:creator)
          @dataset_mid = args[:dataset_mid] if args.key?(:dataset_mid)
          @is_supporting_data = args[:is_supporting_data] if args.key?(:is_supporting_data)
          @lg_metadata = args[:lg_metadata] if args.key?(:lg_metadata)
          @policy_metadata = args[:policy_metadata] if args.key?(:policy_metadata)
          @process = args[:process] if args.key?(:process)
          @restrictions = args[:restrictions] if args.key?(:restrictions)
          @source_category = args[:source_category] if args.key?(:source_category)
          @source_content_reference = args[:source_content_reference] if args.key?(:source_content_reference)
          @source_doc_id = args[:source_doc_id] if args.key?(:source_doc_id)
          @source_url = args[:source_url] if args.key?(:source_url)
          @spii_certification = args[:spii_certification] if args.key?(:spii_certification)
        end
      end
      
      # A qualifier represents an extra piece of context about an assertion/fact. See
      # go/qualifiers-in-kg for more details.
      class KnowledgeGraphQualifier
        include Google::Apis::Core::Hashable
      
        # The qualifier pred must be a qualifier property defined in KG schema as
        # applying to the predicate of the triple this qualifier is attached to.
        # Corresponds to the JSON property `pred`
        # @return [String]
        attr_accessor :pred
      
        # 
        # Corresponds to the JSON property `value`
        # @return [Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @pred = args[:pred] if args.key?(:pred)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # A QualifierSet represents a grouping of qualifiers that together with an SPO
      # make up a logical assertion or fact. One triple can contain multiple qualifier
      # sets and thus represent several different assertions about the same SPO.
      class KnowledgeGraphQualifierSet
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `qualifiers`
        # @return [Array<Google::Apis::CivicinfoV2::KnowledgeGraphQualifier>]
        attr_accessor :qualifiers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @qualifiers = args[:qualifiers] if args.key?(:qualifiers)
        end
      end
      
      # External Reference keys for use in tracing data back to its source. It is
      # intended to provide generic data linage support between client source data and
      # triples in SCP. See go/takedown-reporting-in-scp:reference for more details.
      class KnowledgeGraphSourceContentReference
        include Google::Apis::Core::Hashable
      
        # An identifier which uniquely identifies the piece of content in source data
        # within the namespace provided. To clients who ingest source data to SCP:
        # Clients should rely on this ID to link SCP triples back to their source data.
        # To SCP systems: This id is an opaque large string. SCP systems should not try
        # to interpret it. Required.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # 
        # Corresponds to the JSON property `idNamespace`
        # @return [String]
        attr_accessor :id_namespace
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @id_namespace = args[:id_namespace] if args.key?(:id_namespace)
        end
      end
      
      # A Triple is a representation of data with a Subject, a Predicate, and an
      # Object, For example: (Triple, IS-A, "data representation"). Triples are a very
      # good representation of data where the relationship between data points is
      # significant, because the Object of a Triple can be the Subject of another
      # Triple: (Triple, HAS-A, Subject) (Subject, IS-A, "Term of a proposition") The
      # ease with which Triples can represent relationships makes them an excellent
      # candidate for representing graphs. Next id: 21
      class KnowledgeGraphTriple
        include Google::Apis::Core::Hashable
      
        # If is_negation is set to true then this triple is considered a statement that
        # the fact is false. This allows for the storage of both what we know to be true
        # and what we know to be false.
        # Corresponds to the JSON property `isNegation`
        # @return [Boolean]
        attr_accessor :is_negation
        alias_method :is_negation?, :is_negation
      
        # obj is the value of a relationship.
        # Corresponds to the JSON property `obj`
        # @return [Google::Apis::CivicinfoV2::KnowledgeGraphTripleObj]
        attr_accessor :obj
      
        # pred is an arbitrary node id representing the predicate (name) of a graph
        # relationship.
        # Corresponds to the JSON property `pred`
        # @return [String]
        attr_accessor :pred
      
        # 
        # Corresponds to the JSON property `provenance`
        # @return [Array<Google::Apis::CivicinfoV2::KnowledgeGraphProvenance>]
        attr_accessor :provenance
      
        # WARNING: This is currently defined for experimentation purposes only. Please
        # do not set. Data set in this field will not be published to any systems
        # downstream of Livegraph. Together with the SPO of this triple, each qualifier
        # set here represents a different logical assertion/fact.
        # Corresponds to the JSON property `qualifierSets`
        # @return [Array<Google::Apis::CivicinfoV2::KnowledgeGraphQualifierSet>]
        attr_accessor :qualifier_sets
      
        # sub is an arbitrary node id representing the source entity of a graph
        # relationship.
        # Corresponds to the JSON property `sub`
        # @return [String]
        attr_accessor :sub
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_negation = args[:is_negation] if args.key?(:is_negation)
          @obj = args[:obj] if args.key?(:obj)
          @pred = args[:pred] if args.key?(:pred)
          @provenance = args[:provenance] if args.key?(:provenance)
          @qualifier_sets = args[:qualifier_sets] if args.key?(:qualifier_sets)
          @sub = args[:sub] if args.key?(:sub)
        end
      end
      
      # 
      class KnowledgeGraphTripleObj
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `boolValue`
        # @return [Boolean]
        attr_accessor :bool_value
        alias_method :bool_value?, :bool_value
      
        # /////////// DATE //////////
        # Corresponds to the JSON property `datetimeValue`
        # @return [Google::Apis::CivicinfoV2::KnowledgeGraphDateTimeProto]
        attr_accessor :datetime_value
      
        # 
        # Corresponds to the JSON property `doubleValue`
        # @return [Float]
        attr_accessor :double_value
      
        # seconds
        # Corresponds to the JSON property `durationValue`
        # @return [Fixnum]
        attr_accessor :duration_value
      
        # An id representing an entity (mid or hrid)
        # Corresponds to the JSON property `idValue`
        # @return [String]
        attr_accessor :id_value
      
        # 
        # Corresponds to the JSON property `int64Value`
        # @return [Fixnum]
        attr_accessor :int64_value
      
        # The language code for the object value. It must be a BCP 47-compliant language
        # tag (b/10005172). See also go/kg-data-l10n.
        # Corresponds to the JSON property `locale`
        # @return [String]
        attr_accessor :locale
      
        # A nested struct is a recursive tree structure for storing a set of triples.
        # more info can be found at go/nested-struct-primer
        # Corresponds to the JSON property `nestedStructValue`
        # @return [Google::Apis::CivicinfoV2::KnowledgeGraphNestedStruct]
        attr_accessor :nested_struct_value
      
        # 
        # Corresponds to the JSON property `protoValue`
        # @return [Google::Apis::CivicinfoV2::KnowledgeGraphProto]
        attr_accessor :proto_value
      
        # 
        # Corresponds to the JSON property `s2cellId`
        # @return [Fixnum]
        attr_accessor :s2cell_id
      
        # A UTF-8 string value to be used for the following expected schema types: - /
        # type/rawstring - /type/text - /type/key
        # Corresponds to the JSON property `stringValue`
        # @return [String]
        attr_accessor :string_value
      
        # 
        # Corresponds to the JSON property `uint64Value`
        # @return [Fixnum]
        attr_accessor :uint64_value
      
        # A UTF-8 string value to be used for expected type /type/uri - b/68760994.
        # Corresponds to the JSON property `uriValue`
        # @return [String]
        attr_accessor :uri_value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bool_value = args[:bool_value] if args.key?(:bool_value)
          @datetime_value = args[:datetime_value] if args.key?(:datetime_value)
          @double_value = args[:double_value] if args.key?(:double_value)
          @duration_value = args[:duration_value] if args.key?(:duration_value)
          @id_value = args[:id_value] if args.key?(:id_value)
          @int64_value = args[:int64_value] if args.key?(:int64_value)
          @locale = args[:locale] if args.key?(:locale)
          @nested_struct_value = args[:nested_struct_value] if args.key?(:nested_struct_value)
          @proto_value = args[:proto_value] if args.key?(:proto_value)
          @s2cell_id = args[:s2cell_id] if args.key?(:s2cell_id)
          @string_value = args[:string_value] if args.key?(:string_value)
          @uint64_value = args[:uint64_value] if args.key?(:uint64_value)
          @uri_value = args[:uri_value] if args.key?(:uri_value)
        end
      end
      
      # 
      class KnowledgeGraphTripleSet
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `triple`
        # @return [Array<Google::Apis::CivicinfoV2::KnowledgeGraphTriple>]
        attr_accessor :triple
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @triple = args[:triple] if args.key?(:triple)
        end
      end
      
      # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
      # If you are using editions or proto2, please make your own extendable messages
      # for your use case. If you are using proto3, please use `Any` instead.
      # MessageSet was the implementation of extensions for proto1. When proto2 was
      # introduced, extensions were implemented as a first-class feature. This schema
      # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
      # bearing messages from proto1 to proto2. This schema has been open-sourced only
      # to facilitate the migration of Google products with MessageSet-bearing
      # messages to open-source environments.
      class Proto2BridgeMessageSet
        include Google::Apis::Core::Hashable
      
        # Metadata fields for Knowledge Panel syndication restrictions.
        # Corresponds to the JSON property `messageSetExtension`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata]
        attr_accessor :message_set_extension
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @message_set_extension = args[:message_set_extension] if args.key?(:message_set_extension)
        end
      end
      
      # go/entity-authority NB: currently all facts associated with Authority Feedback
      # are externally traceable to the requests from which they originate.
      class StorageGraphBfgAuthorityFeedbackMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Metadata fields for Knowledge Panel syndication restrictions.
      class StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `isTripleInScope`
        # @return [Boolean]
        attr_accessor :is_triple_in_scope
        alias_method :is_triple_in_scope?, :is_triple_in_scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_triple_in_scope = args[:is_triple_in_scope] if args.key?(:is_triple_in_scope)
        end
      end
      
      # 
      class StorageGraphBfgLegalRequestMetadata
        include Google::Apis::Core::Hashable
      
        # The buganizer ID associated with this legal request. This is required.
        # Corresponds to the JSON property `bugId`
        # @return [Fixnum]
        attr_accessor :bug_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bug_id = args[:bug_id] if args.key?(:bug_id)
        end
      end
      
      # Metadata on source assertions that isn't part of the user-visible Triple
      # payload, and that doesn't really represent data provenance, but that's used to
      # affect the way Livegraph and possibly other horizontal KG infra systems *
      # process* the triple. Read: fields below really shouldn't be part of the cross-
      # system Triple proto at all. But because Triple is used both as an internal and
      # an external KG API, we at least want to "hide" those fields that ought to be
      # purely part of the internal source <-> LG contract. Next id: 6
      class StorageGraphBfgLivegraphProvenanceMetadata
        include Google::Apis::Core::Hashable
      
        # If one triple is directly-written after recon by LG without going through
        # Composer, we add the record id it's from. Otherwise, it's empty. Note: 1) LG
        # will dedup record ids before updating it. So this field shouldn't see
        # duplicated record ids. 2) This is used internally by LG only. So if set by
        # clients, they will be dropped by LG.
        # Corresponds to the JSON property `directWriteRecordIds`
        # @return [Array<String>]
        attr_accessor :direct_write_record_ids
      
        # Identifies the LG internal writers that asserted the triple. This is the same
        # as 'origin_id' in LG. This will only be populated by the LG writers to
        # FactStore
        # Corresponds to the JSON property `lgInternalWriterId`
        # @return [Fixnum]
        attr_accessor :lg_internal_writer_id
      
        # Whether this provenance is a provenance only addition or not. A provenance is
        # considered an "addition" if it belongs to a triple that we expect FactStore to
        # contain on its own (i.e through some inference), and thus we will *not*
        # attempt to write it explicitly. This is a composer only populated field.
        # Clients are not expected to populate this field.
        # Corresponds to the JSON property `provenanceOnlyAddition`
        # @return [Boolean]
        attr_accessor :provenance_only_addition
        alias_method :provenance_only_addition?, :provenance_only_addition
      
        # Triples typically have a single triangulation key. This field supports > 1
        # keys to allow staged transition to a different key scheme. To successfully
        # triangulate in the Livegraph Composer, the triple must have >=3 instances and
        # each triple instance having a pairwise disjoint set of triangulation keys. The
        # triangulation keys supplied for a single input triple are treated part of the
        # same set, so a single triple cannot self-triangulate, regardless of how many
        # triangulation keys it has. Note2: If a triple has multiple provenances, each
        # one is expected to set the same triangulation_keys.
        # Corresponds to the JSON property `triangulationKey`
        # @return [Array<String>]
        attr_accessor :triangulation_key
      
        # WARNING! The feature is still under active development and the exact semantics
        # may be subject to change pending KE Design Review. Data marked as weak will be
        # less preferred to regular data which does not have the marker. This allows
        # ingesting data with a lower chance of negatively affecting existing features
        # and products, at the cost of potentially not showing the data when competing
        # data is available. Specifically, weak data is less preferred by conflict
        # resolution inside of Livegraph composition. Additionally, RefX triggering will
        # prefer to trigger based on signals computed from regular data. Aside from data
        # providers choosing to mark their data as weak, Livegraph and RefX are the only
        # horizontal systems expected to use this information. Please contact livegraph-
        # team@ if you see a need for this to change. See go/weak-data for more
        # information.
        # Corresponds to the JSON property `weakData`
        # @return [Boolean]
        attr_accessor :weak_data
        alias_method :weak_data?, :weak_data
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @direct_write_record_ids = args[:direct_write_record_ids] if args.key?(:direct_write_record_ids)
          @lg_internal_writer_id = args[:lg_internal_writer_id] if args.key?(:lg_internal_writer_id)
          @provenance_only_addition = args[:provenance_only_addition] if args.key?(:provenance_only_addition)
          @triangulation_key = args[:triangulation_key] if args.key?(:triangulation_key)
          @weak_data = args[:weak_data] if args.key?(:weak_data)
        end
      end
      
      # Metadata fields for LLM related data usage restrictions. See go/bard-kg-data-
      # acl for more details.
      class StorageGraphBfgLlmPolicyMetadata
        include Google::Apis::Core::Hashable
      
        # Bitmap of LlmDataAccessRestriction.
        # Corresponds to the JSON property `dataAccessRestrictions`
        # @return [Fixnum]
        attr_accessor :data_access_restrictions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_access_restrictions = args[:data_access_restrictions] if args.key?(:data_access_restrictions)
        end
      end
      
      # Metadata fields for LMS. See go/lms-online-restrictions for details.
      class StorageGraphBfgLmsPolicyMetadata
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `clientIdsAllowed`
        # @return [Array<String>]
        attr_accessor :client_ids_allowed
      
        # 
        # Corresponds to the JSON property `isEditorial`
        # @return [Boolean]
        attr_accessor :is_editorial
        alias_method :is_editorial?, :is_editorial
      
        # Int values corresponds to the values of image_repository.licensed.api.
        # restrictions.Modification enum.
        # Corresponds to the JSON property `modificationsAllowed`
        # @return [Array<Fixnum>]
        attr_accessor :modifications_allowed
      
        # Wrapper message containing list of regions and their corresponding type of
        # region signal to use in data governance.
        # Corresponds to the JSON property `regionsAllowed`
        # @return [Google::Apis::CivicinfoV2::KeGovernanceTypedRegions]
        attr_accessor :regions_allowed
      
        # Wrapper message containing list of regions and their corresponding type of
        # region signal to use in data governance.
        # Corresponds to the JSON property `regionsDisallowed`
        # @return [Google::Apis::CivicinfoV2::KeGovernanceTypedRegions]
        attr_accessor :regions_disallowed
      
        # 
        # Corresponds to the JSON property `requiresAttribution`
        # @return [Boolean]
        attr_accessor :requires_attribution
        alias_method :requires_attribution?, :requires_attribution
      
        # 
        # Corresponds to the JSON property `requiresFirstPartyOnly`
        # @return [Boolean]
        attr_accessor :requires_first_party_only
        alias_method :requires_first_party_only?, :requires_first_party_only
      
        # 
        # Corresponds to the JSON property `requiresLinkback`
        # @return [Boolean]
        attr_accessor :requires_linkback
        alias_method :requires_linkback?, :requires_linkback
      
        # 
        # Corresponds to the JSON property `requiresShareAlike`
        # @return [Boolean]
        attr_accessor :requires_share_alike
        alias_method :requires_share_alike?, :requires_share_alike
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @client_ids_allowed = args[:client_ids_allowed] if args.key?(:client_ids_allowed)
          @is_editorial = args[:is_editorial] if args.key?(:is_editorial)
          @modifications_allowed = args[:modifications_allowed] if args.key?(:modifications_allowed)
          @regions_allowed = args[:regions_allowed] if args.key?(:regions_allowed)
          @regions_disallowed = args[:regions_disallowed] if args.key?(:regions_disallowed)
          @requires_attribution = args[:requires_attribution] if args.key?(:requires_attribution)
          @requires_first_party_only = args[:requires_first_party_only] if args.key?(:requires_first_party_only)
          @requires_linkback = args[:requires_linkback] if args.key?(:requires_linkback)
          @requires_share_alike = args[:requires_share_alike] if args.key?(:requires_share_alike)
        end
      end
      
      # Metadata about data governance policies. For more context, see go/ke-triple-dg-
      # policy-and-metadata. If any attribute is not set, then there's no specific
      # restrictions associated with the missing attribute. For example, if `
      # availability_start_timestamp` is not set, the data won't be embargoed
      # automatically; if `availability_end_timestamp` is not set, they won't expire
      # automatically. LINT.IfChange
      class StorageGraphBfgPolicyMetadata
        include Google::Apis::Core::Hashable
      
        # Timestamp after which data with this policy cannot be used. This value must be
        # strictly larger/later than availability_start_time, if both are set.
        # Corresponds to the JSON property `availabilityEndTimestamp`
        # @return [String]
        attr_accessor :availability_end_timestamp
      
        # Timestamp before which data with this policy cannot be used. This value must
        # be strictly smaller/earlier than availability_end_time, if both are set.
        # Corresponds to the JSON property `availabilityStartTimestamp`
        # @return [String]
        attr_accessor :availability_start_timestamp
      
        # Metadata fields for Knowledge Panel syndication restrictions.
        # Corresponds to the JSON property `knowledgePanelSyndicationPolicyMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgKnowledgePanelSyndicationPolicyMetadata]
        attr_accessor :knowledge_panel_syndication_policy_metadata
      
        # List of regions in which the data with this policy is allowed to be used,
        # while the data need to be removed in all regions outside this list according
        # to legal request. This field should be used when the data is only allowed in a
        # few regions and it is inconvenient to enumerate all of the regions in `
        # legal_removal_regions` field. `legal_allowed_regions` and `
        # legal_removal_region` together should include all possible regions, setting
        # one field implies the other. Please set only one of them so the other field's
        # values are implied. See details: http://go/ke-allowed-countries-policy-1p
        # WARNING: This field is for legal purposes only. Please do not populate it
        # without consulting ke-data-governance@.
        # Corresponds to the JSON property `legalAllowedRegions`
        # @return [Array<Google::Apis::CivicinfoV2::KeGovernanceTypedRegions>]
        attr_accessor :legal_allowed_regions
      
        # List of regions in which the data with this policy need to be removed
        # according to legal request. WARNING: This field is for legal purposes only.
        # Please do not populate it without consulting ke-data-governance@.
        # Corresponds to the JSON property `legalRemovalRegions`
        # @return [Array<Google::Apis::CivicinfoV2::KeGovernanceTypedRegions>]
        attr_accessor :legal_removal_regions
      
        # Metadata fields for LLM related data usage restrictions. See go/bard-kg-data-
        # acl for more details.
        # Corresponds to the JSON property `llmPolicyMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgLlmPolicyMetadata]
        attr_accessor :llm_policy_metadata
      
        # Metadata fields for LMS. See go/lms-online-restrictions for details.
        # Corresponds to the JSON property `lmsPolicyMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgLmsPolicyMetadata]
        attr_accessor :lms_policy_metadata
      
        # This triple is protected by the policies with PolicyDataScope identified by
        # these global unique ids.
        # Corresponds to the JSON property `policyDataScopeKeys`
        # @return [Array<Fixnum>]
        attr_accessor :policy_data_scope_keys
      
        # Policy metadata are VERTICAL by default. Vertical policy makers / providers
        # does not need to set this field explicitly.
        # Corresponds to the JSON property `policySourceType`
        # @return [String]
        attr_accessor :policy_source_type
      
        # Metadata fields for Real World Journey. See go/rwj-kg-dg for details.
        # Corresponds to the JSON property `rwjPolicyMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgRwjPolicyMetadata]
        attr_accessor :rwj_policy_metadata
      
        # Metadata fields for UMP. A piece of data satisfies UMP policy if: (data access
        # region is in the `regions_allowed` list) AND (data access time >=
        # availability_start_timestamp) AND (data access time <
        # availability_end_timestamp)
        # Corresponds to the JSON property `umpPolicyMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgUmpPolicyMetadata]
        attr_accessor :ump_policy_metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @availability_end_timestamp = args[:availability_end_timestamp] if args.key?(:availability_end_timestamp)
          @availability_start_timestamp = args[:availability_start_timestamp] if args.key?(:availability_start_timestamp)
          @knowledge_panel_syndication_policy_metadata = args[:knowledge_panel_syndication_policy_metadata] if args.key?(:knowledge_panel_syndication_policy_metadata)
          @legal_allowed_regions = args[:legal_allowed_regions] if args.key?(:legal_allowed_regions)
          @legal_removal_regions = args[:legal_removal_regions] if args.key?(:legal_removal_regions)
          @llm_policy_metadata = args[:llm_policy_metadata] if args.key?(:llm_policy_metadata)
          @lms_policy_metadata = args[:lms_policy_metadata] if args.key?(:lms_policy_metadata)
          @policy_data_scope_keys = args[:policy_data_scope_keys] if args.key?(:policy_data_scope_keys)
          @policy_source_type = args[:policy_source_type] if args.key?(:policy_source_type)
          @rwj_policy_metadata = args[:rwj_policy_metadata] if args.key?(:rwj_policy_metadata)
          @ump_policy_metadata = args[:ump_policy_metadata] if args.key?(:ump_policy_metadata)
        end
      end
      
      # a message containing information about the source of this triple. Note for
      # freebase data: that this is an unpacking of the creator/attribution chain. The
      # creator below is the actual creator of the attribution node, and the rest of
      # the attribution data sits along side. Next id: 23
      class StorageGraphBfgProvenance
        include Google::Apis::Core::Hashable
      
        # Data providers shall use this to specify access requirement.
        # Corresponds to the JSON property `accessRequired`
        # @return [String]
        attr_accessor :access_required
      
        # For KE internal use only. Data providers shall *not* set this. At ingress, LG
        # Record service will read access_required and properly translate it to
        # access_required_int. KE horizontal systems shall use this field instead of
        # access_required; so that binaries would not depend on the release of a newly
        # introduced AccessRequirement enum. (go/easy-ar-onboarding)
        # Corresponds to the JSON property `accessRequiredInt`
        # @return [Fixnum]
        attr_accessor :access_required_int
      
        # 
        # Corresponds to the JSON property `authoringTimestamp`
        # @return [Fixnum]
        attr_accessor :authoring_timestamp
      
        # Freebase: the freebase user id in the form '/user/userid' KG: the Google LDAP
        # of the developer or MDB group that set up the triplification and import
        # pipeline for this data source.
        # Corresponds to the JSON property `creator`
        # @return [String]
        attr_accessor :creator
      
        # Freebase & KG: the dataset the assertion was loaded from
        # Corresponds to the JSON property `dataset`
        # @return [String]
        attr_accessor :dataset
      
        # 
        # Corresponds to the JSON property `extractionPattern`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :extraction_pattern
      
        # 
        # Corresponds to the JSON property `extractionTimestamp`
        # @return [Fixnum]
        attr_accessor :extraction_timestamp
      
        # Below are deprecated Provenance fields. They are not indexed or served in KE
        # infrastructure (they are stripped at ingress in Livegraph).
        # Corresponds to the JSON property `freebaseAttribution`
        # @return [String]
        attr_accessor :freebase_attribution
      
        # Indicates that the corresponding data is supporting evidence for
        # reconciliation only, and is *not* an assertion that should be visible to other
        # systems or to external users. Note that this also means that no provenances
        # indicating supporting data will be visible in the composed graph. Please see
        # go/supporting-kg-triples-design-doc for additional details and background. If
        # a triple is sent to Livegraph with multiple provenances each of them must have
        # is_supporting_data bit set for it to be considered valid supporting evidence
        # triple.
        # Corresponds to the JSON property `isSupportingData`
        # @return [Boolean]
        attr_accessor :is_supporting_data
        alias_method :is_supporting_data?, :is_supporting_data
      
        # Metadata on source assertions that isn't part of the user-visible Triple
        # payload, and that doesn't really represent data provenance, but that's used to
        # affect the way Livegraph and possibly other horizontal KG infra systems *
        # process* the triple. Read: fields below really shouldn't be part of the cross-
        # system Triple proto at all. But because Triple is used both as an internal and
        # an external KG API, we at least want to "hide" those fields that ought to be
        # purely part of the internal source <-> LG contract. Next id: 6
        # Corresponds to the JSON property `lgMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgLivegraphProvenanceMetadata]
        attr_accessor :lg_metadata
      
        # Metadata about data governance policies. For more context, see go/ke-triple-dg-
        # policy-and-metadata. If any attribute is not set, then there's no specific
        # restrictions associated with the missing attribute. For example, if `
        # availability_start_timestamp` is not set, the data won't be embargoed
        # automatically; if `availability_end_timestamp` is not set, they won't expire
        # automatically. LINT.IfChange
        # Corresponds to the JSON property `policyMetadata`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgPolicyMetadata]
        attr_accessor :policy_metadata
      
        # Used to uniquely identify data sources. Freebase: the OAuth application KG:
        # the name of the source directory the triple was loaded from (eg, "amg", "tms ",
        # "collections"). KV: identifier of an extraction system, e.g., SAFT or
        # Tractzor.
        # Corresponds to the JSON property `process`
        # @return [String]
        attr_accessor :process
      
        # This is proto2's version of MessageSet. DEPRECATED: DO NOT USE FOR NEW FIELDS.
        # If you are using editions or proto2, please make your own extendable messages
        # for your use case. If you are using proto3, please use `Any` instead.
        # MessageSet was the implementation of extensions for proto1. When proto2 was
        # introduced, extensions were implemented as a first-class feature. This schema
        # for MessageSet was meant to be a "bridge" solution to migrate MessageSet-
        # bearing messages from proto1 to proto2. This schema has been open-sourced only
        # to facilitate the migration of Google products with MessageSet-bearing
        # messages to open-source environments.
        # Corresponds to the JSON property `provenanceExtension`
        # @return [Google::Apis::CivicinfoV2::Proto2BridgeMessageSet]
        attr_accessor :provenance_extension
      
        # 'ranking_token' (which must be accompanied by the 'process' field above or
        # will be ignored) is used to distinguish subsets of data within a single
        # process, solely for the purposes of composition in Livegraph. This field is
        # useful when partitioning of data is needed, but using a separate process is
        # intractable due to organizational or infrastructure limitations. For example,
        # if a process such as "geo" wishes to distinguish some of their /type/object/
        # name triples as higher priority in Composer's conflict resolution rules, then
        # they can add a config entry with a dedicated ranking_token and tag the
        # relevant triples with that ranking_token. This field should only be used in
        # conjunction with a Composer-side configuration to use it for value selection.
        # It is not appropriate to use this field as free-form metadata. This value must
        # match [[:alnum:]][[:alnum:]_-]`0,127` (i.e., [a-zA-Z0-9]+[a-zA-Z0-9_-]* and
        # must be less than 128 characters in length) , or else its containing triple
        # will be considered malformed and will be rejected by Livegraph at ingress. As
        # of 2018-02-14, this field is used within Livegraph's Composer and is exposed
        # in Livegraph's Lookup APIs to aid debugging, but it is not indexed or served
        # by TopicServer.
        # Corresponds to the JSON property `rankingToken`
        # @return [String]
        attr_accessor :ranking_token
      
        # When specified as part of triples input to Livegraph (go/livegraph), this
        # indicates that the triple needs to be triangulated by 3 different sources
        # before it can be served in production. A triple's source is identified by its
        # URL(provenance.source).host(). Please see go/baike-triangulation for more
        # background on this. WARNING: If you're a new client trying to enable
        # triangulation for your feed, please contact lg-composition@/kashk@ before
        # using this feature.
        # Corresponds to the JSON property `requiresTriangulation`
        # @return [Boolean]
        attr_accessor :requires_triangulation
        alias_method :requires_triangulation?, :requires_triangulation
      
        # 
        # Corresponds to the JSON property `restrictions`
        # @return [Array<String>]
        attr_accessor :restrictions
      
        # Freebase & KG: if the triples were extracted from the web, the source URL
        # where the assertion was found. (generally empty in freebase-sourced triples)
        # TopicServer will serve/populate/retain if REQUIRES_CITATION is also set, or if
        # the process is explicitly allowed. http://g/topic-server/vn9PBWtVKqI/
        # arQEDqKTAgAJ
        # Corresponds to the JSON property `source`
        # @return [String]
        attr_accessor :source
      
        # 
        # Corresponds to the JSON property `sourceCategory`
        # @return [Array<String>]
        attr_accessor :source_category
      
        # External Reference keys for use in tracing data back to its source. It is
        # intended to provide generic data linage support between client source data and
        # triples in SCP. See go/takedown-reporting-in-scp:reference for more details.
        # Corresponds to the JSON property `sourceContentReference`
        # @return [Google::Apis::CivicinfoV2::KnowledgeGraphSourceContentReference]
        attr_accessor :source_content_reference
      
        # 
        # Corresponds to the JSON property `sourceDocId`
        # @return [Array<Fixnum>]
        attr_accessor :source_doc_id
      
        # A fact about potentially sensitive personal info (http://what/SPII) can be "
        # certified" iff it meets specific requirements. See go/kg-spii-certification
        # for details.
        # Corresponds to the JSON property `spiiCertification`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgSpiiCertification]
        attr_accessor :spii_certification
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @access_required = args[:access_required] if args.key?(:access_required)
          @access_required_int = args[:access_required_int] if args.key?(:access_required_int)
          @authoring_timestamp = args[:authoring_timestamp] if args.key?(:authoring_timestamp)
          @creator = args[:creator] if args.key?(:creator)
          @dataset = args[:dataset] if args.key?(:dataset)
          @extraction_pattern = args[:extraction_pattern] if args.key?(:extraction_pattern)
          @extraction_timestamp = args[:extraction_timestamp] if args.key?(:extraction_timestamp)
          @freebase_attribution = args[:freebase_attribution] if args.key?(:freebase_attribution)
          @is_supporting_data = args[:is_supporting_data] if args.key?(:is_supporting_data)
          @lg_metadata = args[:lg_metadata] if args.key?(:lg_metadata)
          @policy_metadata = args[:policy_metadata] if args.key?(:policy_metadata)
          @process = args[:process] if args.key?(:process)
          @provenance_extension = args[:provenance_extension] if args.key?(:provenance_extension)
          @ranking_token = args[:ranking_token] if args.key?(:ranking_token)
          @requires_triangulation = args[:requires_triangulation] if args.key?(:requires_triangulation)
          @restrictions = args[:restrictions] if args.key?(:restrictions)
          @source = args[:source] if args.key?(:source)
          @source_category = args[:source_category] if args.key?(:source_category)
          @source_content_reference = args[:source_content_reference] if args.key?(:source_content_reference)
          @source_doc_id = args[:source_doc_id] if args.key?(:source_doc_id)
          @spii_certification = args[:spii_certification] if args.key?(:spii_certification)
        end
      end
      
      # 
      class StorageGraphBfgPublicInformationMetadata
        include Google::Apis::Core::Hashable
      
        # Publicly-visible URLs claiming this fact. Can not be empty -- at least one URL
        # must be provided.
        # Corresponds to the JSON property `attributionUrl`
        # @return [Array<String>]
        attr_accessor :attribution_url
      
        # Most recent date at which 'attribution_url's were verified, as UNIX epoch time
        # in milliseconds. This is required.
        # Corresponds to the JSON property `lastVerifiedDate`
        # @return [Fixnum]
        attr_accessor :last_verified_date
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attribution_url = args[:attribution_url] if args.key?(:attribution_url)
          @last_verified_date = args[:last_verified_date] if args.key?(:last_verified_date)
        end
      end
      
      # Metadata fields for Real World Journey. See go/rwj-kg-dg for details.
      class StorageGraphBfgRwjPolicyMetadata
        include Google::Apis::Core::Hashable
      
        # Int values correspond to the usecases used in CDS. See: google3/googlebase/
        # verticals/model/usecase_id.proto.
        # Corresponds to the JSON property `eligibleSurfaces`
        # @return [Array<Fixnum>]
        attr_accessor :eligible_surfaces
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @eligible_surfaces = args[:eligible_surfaces] if args.key?(:eligible_surfaces)
        end
      end
      
      # A fact about potentially sensitive personal info (http://what/SPII) can be "
      # certified" iff it meets specific requirements. See go/kg-spii-certification
      # for details.
      class StorageGraphBfgSpiiCertification
        include Google::Apis::Core::Hashable
      
        # go/entity-authority NB: currently all facts associated with Authority Feedback
        # are externally traceable to the requests from which they originate.
        # Corresponds to the JSON property `authorityFeedback`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgAuthorityFeedbackMetadata]
        attr_accessor :authority_feedback
      
        # This fact was provided via a legal request.
        # Corresponds to the JSON property `legalRequest`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgLegalRequestMetadata]
        attr_accessor :legal_request
      
        # This fact is public information. (See go/kg-spii-certification for a
        # description of what qualifies as public information -- simply finding a fact
        # online is not sufficient to certify a fact as public.)
        # Corresponds to the JSON property `publicInformation`
        # @return [Google::Apis::CivicinfoV2::StorageGraphBfgPublicInformationMetadata]
        attr_accessor :public_information
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @authority_feedback = args[:authority_feedback] if args.key?(:authority_feedback)
          @legal_request = args[:legal_request] if args.key?(:legal_request)
          @public_information = args[:public_information] if args.key?(:public_information)
        end
      end
      
      # A Triple is a representation of data with a Subject, an Object, and a
      # Predicate. For example: Triple, IS-A, "data representation". Triples are a
      # very good representation of data where the relationship between data points is
      # significant, because the Object of a Triple can be the Subject of another
      # Triple: Triple, HAS-A, Subject Subject, IS-A, "Term of a proposition" The ease
      # with which Triples can represent relationships makes them an excellent
      # candidate for serializing graphs. Next id: 19
      class StorageGraphBfgTriple
        include Google::Apis::Core::Hashable
      
        # If present, this is the UNIX epoch time in milliseconds this triple was
        # negated. Note that the triple should have a deletion_provenance for this to
        # take effect. Please see http://cs/symbol:storage_graph_bfg::IsNegationTriple
        # for more info about the contract of negation triples.
        # Corresponds to the JSON property `deletedOn`
        # @return [Fixnum]
        attr_accessor :deleted_on
      
        # This field should be set for negation triples that intend to assert that a
        # given S-P cannot have value O. Please see http://cs/symbol:storage_graph_bfg::
        # IsNegationTriple for more info about the contract of negation triples.
        # Corresponds to the JSON property `deletionProvenance`
        # @return [Array<Google::Apis::CivicinfoV2::StorageGraphBfgProvenance>]
        attr_accessor :deletion_provenance
      
        # The weight of the triple, when it is used in a weighted graph. See go/ts-gm-
        # integration as the first use case.
        # Corresponds to the JSON property `edgeWeight`
        # @return [Float]
        attr_accessor :edge_weight
      
        # for obj_type == PROTO, this is the name of the proto, such as 'music.
        # AlbumSummary'. If there is no value here, there should be a schema table
        # available which maps the 'pred' to a SchemaProperty instance with its
        # expected_proto field filled in.
        # Corresponds to the JSON property `expectedProto`
        # @return [String]
        attr_accessor :expected_proto
      
        # These are only for backwards compatibility with Freebase's MQL, and represent
        # the forward and reverse ordering from /boot/has_left_order and /boot/
        # has_right_order
        # Corresponds to the JSON property `forwardOrder`
        # @return [Fixnum]
        attr_accessor :forward_order
      
        # obj is a string-serialized value with type specified by obj_type. Note: this
        # fields stores non-utf-8 data for ObjType == PROTO. This works in C++ and Java
        # because their utf-8 checks are disabled (see above). To make this work in
        # Python, use the C++ v2 implementation (see go/python-proto-implementations),
        # and `-c opt` to avoid the warnings. The field can't be changed to "bytes"
        # because that has the undesired side-effect that for ObjType != PROTO the field
        # is deserialized as an array of bytes containing the utf-8 encoding of the
        # string, rather than as a unicode string. For more context on the issue, see
        # https://b.corp.google.com/issues/21612931#comment41.
        # Corresponds to the JSON property `obj`
        # @return [String]
        attr_accessor :obj
      
        # obj_type specifies the type and format of the obj field
        # Corresponds to the JSON property `objType`
        # @return [String]
        attr_accessor :obj_type
      
        # pred is the name of the relation between sub and obj For KG, this is usually
        # the human-readable ID of a property, e.g. /people/person/place_of_birth . For
        # schema.org predicates, it is the full URL of the predicate, e.g. http://schema.
        # org/birthPlace . In general, triples have no requirement for schema, and for
        # non-standard cases it may contain any relation name that makes sense to the
        # application.
        # Corresponds to the JSON property `pred`
        # @return [String]
        attr_accessor :pred
      
        # 
        # Corresponds to the JSON property `provenance`
        # @return [Array<Google::Apis::CivicinfoV2::StorageGraphBfgProvenance>]
        attr_accessor :provenance
      
        # WARNING: This is currently defined for experimentation purposes only. Please
        # do not set. Data set in this field will not be published to any systems
        # downstream of Livegraph. Together with the SPO of this triple, each qualifier
        # set here represents a different logical assertion/fact.
        # Corresponds to the JSON property `qualifierSets`
        # @return [Array<Google::Apis::CivicinfoV2::KnowledgeGraphQualifierSet>]
        attr_accessor :qualifier_sets
      
        # 
        # Corresponds to the JSON property `reverseOrder`
        # @return [Fixnum]
        attr_accessor :reverse_order
      
        # sub is the id of an entity (vertex) in the graph For KG, this is usually a mid.
        # For schema.org it might be URLs, or unique IDs derived from a URL. In general,
        # triples have no requirement for schema, and for non-standard cases it may
        # contain any unique ID.
        # Corresponds to the JSON property `sub`
        # @return [String]
        attr_accessor :sub
      
        # The subgraphs that this Triple belongs to, identified by a uint64 id. See go/
        # graphview for design.
        # Corresponds to the JSON property `subgraphId`
        # @return [Array<Fixnum>]
        attr_accessor :subgraph_id
      
        # The language code for the object value. It must be a BCP 47-compliant language
        # tag (b/10005172). See also go/kg-data-l10n. All Livegraph clients should set
        # an explicit value here for triples that have a language.
        # Corresponds to the JSON property `textLang`
        # @return [String]
        attr_accessor :text_lang
      
        # a timestamp representing UNIX epoch time in milliseconds
        # Corresponds to the JSON property `timestamp`
        # @return [Fixnum]
        attr_accessor :timestamp
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deleted_on = args[:deleted_on] if args.key?(:deleted_on)
          @deletion_provenance = args[:deletion_provenance] if args.key?(:deletion_provenance)
          @edge_weight = args[:edge_weight] if args.key?(:edge_weight)
          @expected_proto = args[:expected_proto] if args.key?(:expected_proto)
          @forward_order = args[:forward_order] if args.key?(:forward_order)
          @obj = args[:obj] if args.key?(:obj)
          @obj_type = args[:obj_type] if args.key?(:obj_type)
          @pred = args[:pred] if args.key?(:pred)
          @provenance = args[:provenance] if args.key?(:provenance)
          @qualifier_sets = args[:qualifier_sets] if args.key?(:qualifier_sets)
          @reverse_order = args[:reverse_order] if args.key?(:reverse_order)
          @sub = args[:sub] if args.key?(:sub)
          @subgraph_id = args[:subgraph_id] if args.key?(:subgraph_id)
          @text_lang = args[:text_lang] if args.key?(:text_lang)
          @timestamp = args[:timestamp] if args.key?(:timestamp)
        end
      end
      
      # 
      class StorageGraphBfgTripleSet
        include Google::Apis::Core::Hashable
      
        # 
        # Corresponds to the JSON property `triple`
        # @return [Array<Google::Apis::CivicinfoV2::StorageGraphBfgTriple>]
        attr_accessor :triple
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @triple = args[:triple] if args.key?(:triple)
        end
      end
      
      # Metadata fields for UMP. A piece of data satisfies UMP policy if: (data access
      # region is in the `regions_allowed` list) AND (data access time >=
      # availability_start_timestamp) AND (data access time <
      # availability_end_timestamp)
      class StorageGraphBfgUmpPolicyMetadata
        include Google::Apis::Core::Hashable
      
        # Timestamp after which data with this policy cannot be used.
        # Corresponds to the JSON property `availabilityEnds`
        # @return [String]
        attr_accessor :availability_ends
      
        # Timestamp before which data with this policy cannot be used.
        # Corresponds to the JSON property `availabilityStarts`
        # @return [String]
        attr_accessor :availability_starts
      
        # Wrapper message containing list of regions and their corresponding type of
        # region signal to use in data governance.
        # Corresponds to the JSON property `regionsAllowed`
        # @return [Google::Apis::CivicinfoV2::KeGovernanceTypedRegions]
        attr_accessor :regions_allowed
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @availability_ends = args[:availability_ends] if args.key?(:availability_ends)
          @availability_starts = args[:availability_starts] if args.key?(:availability_starts)
          @regions_allowed = args[:regions_allowed] if args.key?(:regions_allowed)
        end
      end
      
      # 
      class TelephoneNumber
        include Google::Apis::Core::Hashable
      
        # The local "area code", if there is such a concept.
        # Corresponds to the JSON property `areaCode`
        # @return [String]
        attr_accessor :area_code
      
        # The international direct dialing code for the country, as per ITU E.164: http:/
        # /www.itu.int/itudoc/itu-t/ob-lists/icc/e164_763.html
        # Corresponds to the JSON property `countryCode`
        # @return [Fixnum]
        attr_accessor :country_code
      
        # Extension (to be dialed after connection).
        # Corresponds to the JSON property `extension`
        # @return [String]
        attr_accessor :extension
      
        # To call this number from within the same country, the national call prefix may
        # be necessary. This is 1 in the US, 0 in the UK, etc. In the US, it's
        # reasonable to omit the leading 1 when writing the number, but in other
        # countries it is less optional.
        # Corresponds to the JSON property `nationalPrefix`
        # @return [String]
        attr_accessor :national_prefix
      
        # The actual number, broken down into sections as per local convention. Note
        # that the actual formatting of these sections (hyphen vs space, usage of
        # parentheses) will vary according to local custom.
        # Corresponds to the JSON property `number`
        # @return [Array<String>]
        attr_accessor :number
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @area_code = args[:area_code] if args.key?(:area_code)
          @country_code = args[:country_code] if args.key?(:country_code)
          @extension = args[:extension] if args.key?(:extension)
          @national_prefix = args[:national_prefix] if args.key?(:national_prefix)
          @number = args[:number] if args.key?(:number)
        end
      end
    end
  end
end
