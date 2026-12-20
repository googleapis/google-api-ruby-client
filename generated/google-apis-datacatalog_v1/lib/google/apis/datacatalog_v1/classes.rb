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
    module DatacatalogV1
      
      # Associates `members`, or principals, with a `role`.
      class Binding
        include Google::Apis::Core::Hashable
      
        # Represents a textual expression in the Common Expression Language (CEL) syntax.
        # CEL is a C-like expression language. The syntax and semantics of CEL are
        # documented at https://github.com/google/cel-spec. Example (Comparison): title:
        # "Summary size limit" description: "Determines if a summary is less than 100
        # chars" expression: "document.summary.size() < 100" Example (Equality): title: "
        # Requestor is owner" description: "Determines if requestor is the document
        # owner" expression: "document.owner == request.auth.claims.email" Example (
        # Logic): title: "Public documents" description: "Determine whether the document
        # should be publicly visible" expression: "document.type != 'private' &&
        # document.type != 'internal'" Example (Data Manipulation): title: "Notification
        # string" description: "Create a notification string with a timestamp."
        # expression: "'New message received at ' + string(document.create_time)" The
        # exact variables and functions that may be referenced within an expression are
        # determined by the service that evaluates it. See the service documentation for
        # additional information.
        # Corresponds to the JSON property `condition`
        # @return [Google::Apis::DatacatalogV1::Expr]
        attr_accessor :condition
      
        # Specifies the principals requesting access for a Google Cloud resource. `
        # members` can have the following values: * `allUsers`: A special identifier
        # that represents anyone who is on the internet; with or without a Google
        # account. * `allAuthenticatedUsers`: A special identifier that represents
        # anyone who is authenticated with a Google account or a service account. Does
        # not include identities that come from external identity providers (IdPs)
        # through identity federation. * `user:`emailid``: An email address that
        # represents a specific Google account. For example, `alice@example.com` . * `
        # serviceAccount:`emailid``: An email address that represents a Google service
        # account. For example, `my-other-app@appspot.gserviceaccount.com`. * `
        # serviceAccount:`projectid`.svc.id.goog[`namespace`/`kubernetes-sa`]`: An
        # identifier for a [Kubernetes service account](https://cloud.google.com/
        # kubernetes-engine/docs/how-to/kubernetes-service-accounts). For example, `my-
        # project.svc.id.goog[my-namespace/my-kubernetes-sa]`. * `group:`emailid``: An
        # email address that represents a Google group. For example, `admins@example.com`
        # . * `domain:`domain``: The G Suite domain (primary) that represents all the
        # users of that domain. For example, `google.com` or `example.com`. * `principal:
        # //iam.googleapis.com/locations/global/workforcePools/`pool_id`/subject/`
        # subject_attribute_value``: A single identity in a workforce identity pool. * `
        # principalSet://iam.googleapis.com/locations/global/workforcePools/`pool_id`/
        # group/`group_id``: All workforce identities in a group. * `principalSet://iam.
        # googleapis.com/locations/global/workforcePools/`pool_id`/attribute.`
        # attribute_name`/`attribute_value``: All workforce identities with a specific
        # attribute value. * `principalSet://iam.googleapis.com/locations/global/
        # workforcePools/`pool_id`/*`: All identities in a workforce identity pool. * `
        # principal://iam.googleapis.com/projects/`project_number`/locations/global/
        # workloadIdentityPools/`pool_id`/subject/`subject_attribute_value``: A single
        # identity in a workload identity pool. * `principalSet://iam.googleapis.com/
        # projects/`project_number`/locations/global/workloadIdentityPools/`pool_id`/
        # group/`group_id``: A workload identity pool group. * `principalSet://iam.
        # googleapis.com/projects/`project_number`/locations/global/
        # workloadIdentityPools/`pool_id`/attribute.`attribute_name`/`attribute_value``:
        # All identities in a workload identity pool with a certain attribute. * `
        # principalSet://iam.googleapis.com/projects/`project_number`/locations/global/
        # workloadIdentityPools/`pool_id`/*`: All identities in a workload identity pool.
        # * `deleted:user:`emailid`?uid=`uniqueid``: An email address (plus unique
        # identifier) representing a user that has been recently deleted. For example, `
        # alice@example.com?uid=123456789012345678901`. If the user is recovered, this
        # value reverts to `user:`emailid`` and the recovered user retains the role in
        # the binding. * `deleted:serviceAccount:`emailid`?uid=`uniqueid``: An email
        # address (plus unique identifier) representing a service account that has been
        # recently deleted. For example, `my-other-app@appspot.gserviceaccount.com?uid=
        # 123456789012345678901`. If the service account is undeleted, this value
        # reverts to `serviceAccount:`emailid`` and the undeleted service account
        # retains the role in the binding. * `deleted:group:`emailid`?uid=`uniqueid``:
        # An email address (plus unique identifier) representing a Google group that has
        # been recently deleted. For example, `admins@example.com?uid=
        # 123456789012345678901`. If the group is recovered, this value reverts to `
        # group:`emailid`` and the recovered group retains the role in the binding. * `
        # deleted:principal://iam.googleapis.com/locations/global/workforcePools/`
        # pool_id`/subject/`subject_attribute_value``: Deleted single identity in a
        # workforce identity pool. For example, `deleted:principal://iam.googleapis.com/
        # locations/global/workforcePools/my-pool-id/subject/my-subject-attribute-value`.
        # Corresponds to the JSON property `members`
        # @return [Array<String>]
        attr_accessor :members
      
        # Role that is assigned to the list of `members`, or principals. For example, `
        # roles/viewer`, `roles/editor`, or `roles/owner`. For an overview of the IAM
        # roles and permissions, see the [IAM documentation](https://cloud.google.com/
        # iam/docs/roles-overview). For a list of the available pre-defined roles, see [
        # here](https://cloud.google.com/iam/docs/understanding-roles).
        # Corresponds to the JSON property `role`
        # @return [String]
        attr_accessor :role
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @condition = args[:condition] if args.key?(:condition)
          @members = args[:members] if args.key?(:members)
          @role = args[:role] if args.key?(:role)
        end
      end
      
      # A generic empty message that you can re-use to avoid defining duplicated empty
      # messages in your APIs. A typical example is to use it as the request or the
      # response type of an API method. For instance: service Foo ` rpc Bar(google.
      # protobuf.Empty) returns (google.protobuf.Empty); `
      class Empty
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents a textual expression in the Common Expression Language (CEL) syntax.
      # CEL is a C-like expression language. The syntax and semantics of CEL are
      # documented at https://github.com/google/cel-spec. Example (Comparison): title:
      # "Summary size limit" description: "Determines if a summary is less than 100
      # chars" expression: "document.summary.size() < 100" Example (Equality): title: "
      # Requestor is owner" description: "Determines if requestor is the document
      # owner" expression: "document.owner == request.auth.claims.email" Example (
      # Logic): title: "Public documents" description: "Determine whether the document
      # should be publicly visible" expression: "document.type != 'private' &&
      # document.type != 'internal'" Example (Data Manipulation): title: "Notification
      # string" description: "Create a notification string with a timestamp."
      # expression: "'New message received at ' + string(document.create_time)" The
      # exact variables and functions that may be referenced within an expression are
      # determined by the service that evaluates it. See the service documentation for
      # additional information.
      class Expr
        include Google::Apis::Core::Hashable
      
        # Optional. Description of the expression. This is a longer text which describes
        # the expression, e.g. when hovered over it in a UI.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Textual representation of an expression in Common Expression Language syntax.
        # Corresponds to the JSON property `expression`
        # @return [String]
        attr_accessor :expression
      
        # Optional. String indicating the location of the expression for error reporting,
        # e.g. a file name and a position in the file.
        # Corresponds to the JSON property `location`
        # @return [String]
        attr_accessor :location
      
        # Optional. Title for the expression, i.e. a short string describing its purpose.
        # This can be used e.g. in UIs which allow to enter the expression.
        # Corresponds to the JSON property `title`
        # @return [String]
        attr_accessor :title
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @expression = args[:expression] if args.key?(:expression)
          @location = args[:location] if args.key?(:location)
          @title = args[:title] if args.key?(:title)
        end
      end
      
      # Request message for `GetIamPolicy` method.
      class GetIamPolicyRequest
        include Google::Apis::Core::Hashable
      
        # Encapsulates settings provided to GetIamPolicy.
        # Corresponds to the JSON property `options`
        # @return [Google::Apis::DatacatalogV1::GetPolicyOptions]
        attr_accessor :options
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @options = args[:options] if args.key?(:options)
        end
      end
      
      # Encapsulates settings provided to GetIamPolicy.
      class GetPolicyOptions
        include Google::Apis::Core::Hashable
      
        # Optional. The maximum policy version that will be used to format the policy.
        # Valid values are 0, 1, and 3. Requests specifying an invalid value will be
        # rejected. Requests for policies with any conditional role bindings must
        # specify version 3. Policies with no conditional role bindings may specify any
        # valid value or leave the field unset. The policy in the response might use the
        # policy version that you specified, or it might use a lower policy version. For
        # example, if you specify version 3, but the policy has no conditional role
        # bindings, the response uses version 1. To learn which resources support
        # conditions in their IAM policies, see the [IAM documentation](https://cloud.
        # google.com/iam/help/conditions/resource-policies).
        # Corresponds to the JSON property `requestedPolicyVersion`
        # @return [Fixnum]
        attr_accessor :requested_policy_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @requested_policy_version = args[:requested_policy_version] if args.key?(:requested_policy_version)
        end
      end
      
      # Specification for the BigQuery connection.
      class GoogleCloudDatacatalogV1BigQueryConnectionSpec
        include Google::Apis::Core::Hashable
      
        # Specification for the BigQuery connection to a Cloud SQL instance.
        # Corresponds to the JSON property `cloudSql`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1CloudSqlBigQueryConnectionSpec]
        attr_accessor :cloud_sql
      
        # The type of the BigQuery connection.
        # Corresponds to the JSON property `connectionType`
        # @return [String]
        attr_accessor :connection_type
      
        # True if there are credentials attached to the BigQuery connection; false
        # otherwise.
        # Corresponds to the JSON property `hasCredential`
        # @return [Boolean]
        attr_accessor :has_credential
        alias_method :has_credential?, :has_credential
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_sql = args[:cloud_sql] if args.key?(:cloud_sql)
          @connection_type = args[:connection_type] if args.key?(:connection_type)
          @has_credential = args[:has_credential] if args.key?(:has_credential)
        end
      end
      
      # Specification for a group of BigQuery tables with the `[prefix]YYYYMMDD` name
      # pattern. For more information, see [Introduction to partitioned tables] (https:
      # //cloud.google.com/bigquery/docs/partitioned-tables#
      # partitioning_versus_sharding).
      class GoogleCloudDatacatalogV1BigQueryDateShardedSpec
        include Google::Apis::Core::Hashable
      
        # Output only. The Data Catalog resource name of the dataset entry the current
        # table belongs to. For example: `projects/`PROJECT_ID`/locations/`LOCATION`/
        # entrygroups/`ENTRY_GROUP_ID`/entries/`ENTRY_ID``.
        # Corresponds to the JSON property `dataset`
        # @return [String]
        attr_accessor :dataset
      
        # Output only. BigQuery resource name of the latest shard.
        # Corresponds to the JSON property `latestShardResource`
        # @return [String]
        attr_accessor :latest_shard_resource
      
        # Output only. Total number of shards.
        # Corresponds to the JSON property `shardCount`
        # @return [Fixnum]
        attr_accessor :shard_count
      
        # Output only. The table name prefix of the shards. The name of any given shard
        # is `[table_prefix]YYYYMMDD`. For example, for the `MyTable20180101` shard, the
        # `table_prefix` is `MyTable`.
        # Corresponds to the JSON property `tablePrefix`
        # @return [String]
        attr_accessor :table_prefix
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataset = args[:dataset] if args.key?(:dataset)
          @latest_shard_resource = args[:latest_shard_resource] if args.key?(:latest_shard_resource)
          @shard_count = args[:shard_count] if args.key?(:shard_count)
          @table_prefix = args[:table_prefix] if args.key?(:table_prefix)
        end
      end
      
      # Fields specific for BigQuery routines.
      class GoogleCloudDatacatalogV1BigQueryRoutineSpec
        include Google::Apis::Core::Hashable
      
        # Paths of the imported libraries.
        # Corresponds to the JSON property `importedLibraries`
        # @return [Array<String>]
        attr_accessor :imported_libraries
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @imported_libraries = args[:imported_libraries] if args.key?(:imported_libraries)
        end
      end
      
      # Describes a BigQuery table.
      class GoogleCloudDatacatalogV1BigQueryTableSpec
        include Google::Apis::Core::Hashable
      
        # Output only. The table source type.
        # Corresponds to the JSON property `tableSourceType`
        # @return [String]
        attr_accessor :table_source_type
      
        # Normal BigQuery table specification.
        # Corresponds to the JSON property `tableSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1TableSpec]
        attr_accessor :table_spec
      
        # Table view specification.
        # Corresponds to the JSON property `viewSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ViewSpec]
        attr_accessor :view_spec
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @table_source_type = args[:table_source_type] if args.key?(:table_source_type)
          @table_spec = args[:table_spec] if args.key?(:table_spec)
          @view_spec = args[:view_spec] if args.key?(:view_spec)
        end
      end
      
      # Business Context of the entry.
      class GoogleCloudDatacatalogV1BusinessContext
        include Google::Apis::Core::Hashable
      
        # Contact people for the entry.
        # Corresponds to the JSON property `contacts`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1Contacts]
        attr_accessor :contacts
      
        # Entry overview fields for rich text descriptions of entries.
        # Corresponds to the JSON property `entryOverview`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1EntryOverview]
        attr_accessor :entry_overview
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contacts = args[:contacts] if args.key?(:contacts)
          @entry_overview = args[:entry_overview] if args.key?(:entry_overview)
        end
      end
      
      # Specification that applies to Instance entries that are part of `
      # CLOUD_BIGTABLE` system. (user_specified_type)
      class GoogleCloudDatacatalogV1CloudBigtableInstanceSpec
        include Google::Apis::Core::Hashable
      
        # The list of clusters for the Instance.
        # Corresponds to the JSON property `cloudBigtableClusterSpecs`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1CloudBigtableInstanceSpecCloudBigtableClusterSpec>]
        attr_accessor :cloud_bigtable_cluster_specs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_bigtable_cluster_specs = args[:cloud_bigtable_cluster_specs] if args.key?(:cloud_bigtable_cluster_specs)
        end
      end
      
      # Spec that applies to clusters of an Instance of Cloud Bigtable.
      class GoogleCloudDatacatalogV1CloudBigtableInstanceSpecCloudBigtableClusterSpec
        include Google::Apis::Core::Hashable
      
        # Name of the cluster.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # A link back to the parent resource, in this case Instance.
        # Corresponds to the JSON property `linkedResource`
        # @return [String]
        attr_accessor :linked_resource
      
        # Location of the cluster, typically a Cloud zone.
        # Corresponds to the JSON property `location`
        # @return [String]
        attr_accessor :location
      
        # Type of the resource. For a cluster this would be "CLUSTER".
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @display_name = args[:display_name] if args.key?(:display_name)
          @linked_resource = args[:linked_resource] if args.key?(:linked_resource)
          @location = args[:location] if args.key?(:location)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Specification that applies to all entries that are part of `CLOUD_BIGTABLE`
      # system (user_specified_type)
      class GoogleCloudDatacatalogV1CloudBigtableSystemSpec
        include Google::Apis::Core::Hashable
      
        # Display name of the Instance. This is user specified and different from the
        # resource name.
        # Corresponds to the JSON property `instanceDisplayName`
        # @return [String]
        attr_accessor :instance_display_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @instance_display_name = args[:instance_display_name] if args.key?(:instance_display_name)
        end
      end
      
      # Specification for the BigQuery connection to a Cloud SQL instance.
      class GoogleCloudDatacatalogV1CloudSqlBigQueryConnectionSpec
        include Google::Apis::Core::Hashable
      
        # Database name.
        # Corresponds to the JSON property `database`
        # @return [String]
        attr_accessor :database
      
        # Cloud SQL instance ID in the format of `project:location:instance`.
        # Corresponds to the JSON property `instanceId`
        # @return [String]
        attr_accessor :instance_id
      
        # Type of the Cloud SQL database.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database = args[:database] if args.key?(:database)
          @instance_id = args[:instance_id] if args.key?(:instance_id)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # A column within a schema. Columns can be nested inside other columns.
      class GoogleCloudDatacatalogV1ColumnSchema
        include Google::Apis::Core::Hashable
      
        # Required. Name of the column. Must be a UTF-8 string without dots (.). The
        # maximum size is 64 bytes.
        # Corresponds to the JSON property `column`
        # @return [String]
        attr_accessor :column
      
        # Optional. Default value for the column.
        # Corresponds to the JSON property `defaultValue`
        # @return [String]
        attr_accessor :default_value
      
        # Optional. Description of the column. Default value is an empty string. The
        # description must be a UTF-8 string with the maximum size of 2000 bytes.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Optional. Garbage collection policy for the column or column family. Applies
        # to systems like Cloud Bigtable.
        # Corresponds to the JSON property `gcRule`
        # @return [String]
        attr_accessor :gc_rule
      
        # Optional. Most important inclusion of this column.
        # Corresponds to the JSON property `highestIndexingType`
        # @return [String]
        attr_accessor :highest_indexing_type
      
        # Column info specific to Looker System.
        # Corresponds to the JSON property `lookerColumnSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpec]
        attr_accessor :looker_column_spec
      
        # Optional. A column's mode indicates whether values in this column are required,
        # nullable, or repeated. Only `NULLABLE`, `REQUIRED`, and `REPEATED` values are
        # supported. Default mode is `NULLABLE`.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        # Optional. Ordinal position
        # Corresponds to the JSON property `ordinalPosition`
        # @return [Fixnum]
        attr_accessor :ordinal_position
      
        # Represents the type of a field element.
        # Corresponds to the JSON property `rangeElementType`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ColumnSchemaFieldElementType]
        attr_accessor :range_element_type
      
        # Optional. Schema of sub-columns. A column can have zero or more sub-columns.
        # Corresponds to the JSON property `subcolumns`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ColumnSchema>]
        attr_accessor :subcolumns
      
        # Required. Type of the column. Must be a UTF-8 string with the maximum size of
        # 128 bytes.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
          @default_value = args[:default_value] if args.key?(:default_value)
          @description = args[:description] if args.key?(:description)
          @gc_rule = args[:gc_rule] if args.key?(:gc_rule)
          @highest_indexing_type = args[:highest_indexing_type] if args.key?(:highest_indexing_type)
          @looker_column_spec = args[:looker_column_spec] if args.key?(:looker_column_spec)
          @mode = args[:mode] if args.key?(:mode)
          @ordinal_position = args[:ordinal_position] if args.key?(:ordinal_position)
          @range_element_type = args[:range_element_type] if args.key?(:range_element_type)
          @subcolumns = args[:subcolumns] if args.key?(:subcolumns)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Represents the type of a field element.
      class GoogleCloudDatacatalogV1ColumnSchemaFieldElementType
        include Google::Apis::Core::Hashable
      
        # Required. The type of a field element. See ColumnSchema.type.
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
      
      # Column info specific to Looker System.
      class GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpec
        include Google::Apis::Core::Hashable
      
        # Looker specific column type of this column.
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
      
      # Common statistics on the entry's usage. They can be set on any system.
      class GoogleCloudDatacatalogV1CommonUsageStats
        include Google::Apis::Core::Hashable
      
        # View count in source system.
        # Corresponds to the JSON property `viewCount`
        # @return [Fixnum]
        attr_accessor :view_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @view_count = args[:view_count] if args.key?(:view_count)
        end
      end
      
      # Contact people for the entry.
      class GoogleCloudDatacatalogV1Contacts
        include Google::Apis::Core::Hashable
      
        # The list of contact people for the entry.
        # Corresponds to the JSON property `people`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ContactsPerson>]
        attr_accessor :people
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @people = args[:people] if args.key?(:people)
        end
      end
      
      # A contact person for the entry.
      class GoogleCloudDatacatalogV1ContactsPerson
        include Google::Apis::Core::Hashable
      
        # Designation of the person, for example, Data Steward.
        # Corresponds to the JSON property `designation`
        # @return [String]
        attr_accessor :designation
      
        # Email of the person in the format of `john.doe@xyz`, ``, or `John Doe`.
        # Corresponds to the JSON property `email`
        # @return [String]
        attr_accessor :email
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @designation = args[:designation] if args.key?(:designation)
          @email = args[:email] if args.key?(:email)
        end
      end
      
      # Cross-regional source used to import an existing taxonomy into a different
      # region.
      class GoogleCloudDatacatalogV1CrossRegionalSource
        include Google::Apis::Core::Hashable
      
        # Required. The resource name of the source taxonomy to import.
        # Corresponds to the JSON property `taxonomy`
        # @return [String]
        attr_accessor :taxonomy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @taxonomy = args[:taxonomy] if args.key?(:taxonomy)
        end
      end
      
      # Physical location of an entry.
      class GoogleCloudDatacatalogV1DataSource
        include Google::Apis::Core::Hashable
      
        # Full name of a resource as defined by the service. For example: `//bigquery.
        # googleapis.com/projects/`PROJECT_ID`/locations/`LOCATION`/datasets/`DATASET_ID`
        # /tables/`TABLE_ID``
        # Corresponds to the JSON property `resource`
        # @return [String]
        attr_accessor :resource
      
        # Service that physically stores the data.
        # Corresponds to the JSON property `service`
        # @return [String]
        attr_accessor :service
      
        # Output only. Data Catalog entry name, if applicable.
        # Corresponds to the JSON property `sourceEntry`
        # @return [String]
        attr_accessor :source_entry
      
        # Details the properties of the underlying storage.
        # Corresponds to the JSON property `storageProperties`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1StorageProperties]
        attr_accessor :storage_properties
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @resource = args[:resource] if args.key?(:resource)
          @service = args[:service] if args.key?(:service)
          @source_entry = args[:source_entry] if args.key?(:source_entry)
          @storage_properties = args[:storage_properties] if args.key?(:storage_properties)
        end
      end
      
      # Specification that applies to a data source connection. Valid only for entries
      # with the `DATA_SOURCE_CONNECTION` type. Only one of internal specs can be set
      # at the time, and cannot be changed later.
      class GoogleCloudDatacatalogV1DataSourceConnectionSpec
        include Google::Apis::Core::Hashable
      
        # Specification for the BigQuery connection.
        # Corresponds to the JSON property `bigqueryConnectionSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1BigQueryConnectionSpec]
        attr_accessor :bigquery_connection_spec
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bigquery_connection_spec = args[:bigquery_connection_spec] if args.key?(:bigquery_connection_spec)
        end
      end
      
      # Specification that applies to a table resource. Valid only for entries with
      # the `TABLE` type.
      class GoogleCloudDatacatalogV1DatabaseTableSpec
        include Google::Apis::Core::Hashable
      
        # Specification that applies to database view.
        # Corresponds to the JSON property `databaseViewSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpec]
        attr_accessor :database_view_spec
      
        # Entry specification for a Dataplex Universal Catalog table.
        # Corresponds to the JSON property `dataplexTable`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DataplexTableSpec]
        attr_accessor :dataplex_table
      
        # Type of this table.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database_view_spec = args[:database_view_spec] if args.key?(:database_view_spec)
          @dataplex_table = args[:dataplex_table] if args.key?(:dataplex_table)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Specification that applies to database view.
      class GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpec
        include Google::Apis::Core::Hashable
      
        # Name of a singular table this view reflects one to one.
        # Corresponds to the JSON property `baseTable`
        # @return [String]
        attr_accessor :base_table
      
        # SQL query used to generate this view.
        # Corresponds to the JSON property `sqlQuery`
        # @return [String]
        attr_accessor :sql_query
      
        # Type of this view.
        # Corresponds to the JSON property `viewType`
        # @return [String]
        attr_accessor :view_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @base_table = args[:base_table] if args.key?(:base_table)
          @sql_query = args[:sql_query] if args.key?(:sql_query)
          @view_type = args[:view_type] if args.key?(:view_type)
        end
      end
      
      # External table registered by Dataplex Universal Catalog. Dataplex Universal
      # Catalog publishes data discovered from an asset into multiple other systems (
      # BigQuery, DPMS) in form of tables. We call them "external tables". External
      # tables are also synced into the Data Catalog. This message contains pointers
      # to those external tables (fully qualified name, resource name et cetera)
      # within the Data Catalog.
      class GoogleCloudDatacatalogV1DataplexExternalTable
        include Google::Apis::Core::Hashable
      
        # Name of the Data Catalog entry representing the external table.
        # Corresponds to the JSON property `dataCatalogEntry`
        # @return [String]
        attr_accessor :data_catalog_entry
      
        # Fully qualified name (FQN) of the external table.
        # Corresponds to the JSON property `fullyQualifiedName`
        # @return [String]
        attr_accessor :fully_qualified_name
      
        # Google Cloud resource name of the external table.
        # Corresponds to the JSON property `googleCloudResource`
        # @return [String]
        attr_accessor :google_cloud_resource
      
        # Service in which the external table is registered.
        # Corresponds to the JSON property `system`
        # @return [String]
        attr_accessor :system
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_catalog_entry = args[:data_catalog_entry] if args.key?(:data_catalog_entry)
          @fully_qualified_name = args[:fully_qualified_name] if args.key?(:fully_qualified_name)
          @google_cloud_resource = args[:google_cloud_resource] if args.key?(:google_cloud_resource)
          @system = args[:system] if args.key?(:system)
        end
      end
      
      # Entry specification for a Dataplex Universal Catalog fileset.
      class GoogleCloudDatacatalogV1DataplexFilesetSpec
        include Google::Apis::Core::Hashable
      
        # Common Dataplex Universal Catalog fields.
        # Corresponds to the JSON property `dataplexSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DataplexSpec]
        attr_accessor :dataplex_spec
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataplex_spec = args[:dataplex_spec] if args.key?(:dataplex_spec)
        end
      end
      
      # Common Dataplex Universal Catalog fields.
      class GoogleCloudDatacatalogV1DataplexSpec
        include Google::Apis::Core::Hashable
      
        # Fully qualified resource name of an asset in Dataplex Universal Catalog, to
        # which the underlying data source (Cloud Storage bucket or BigQuery dataset) of
        # the entity is attached.
        # Corresponds to the JSON property `asset`
        # @return [String]
        attr_accessor :asset
      
        # Compression format of the data, e.g., zip, gzip etc.
        # Corresponds to the JSON property `compressionFormat`
        # @return [String]
        attr_accessor :compression_format
      
        # Native schema used by a resource represented as an entry. Used by query
        # engines for deserializing and parsing source data.
        # Corresponds to the JSON property `dataFormat`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PhysicalSchema]
        attr_accessor :data_format
      
        # Project ID of the underlying Cloud Storage or BigQuery data. Note that this
        # may not be the same project as the corresponding Dataplex Universal Catalog
        # lake / zone / asset.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @asset = args[:asset] if args.key?(:asset)
          @compression_format = args[:compression_format] if args.key?(:compression_format)
          @data_format = args[:data_format] if args.key?(:data_format)
          @project_id = args[:project_id] if args.key?(:project_id)
        end
      end
      
      # Entry specification for a Dataplex Universal Catalog table.
      class GoogleCloudDatacatalogV1DataplexTableSpec
        include Google::Apis::Core::Hashable
      
        # Common Dataplex Universal Catalog fields.
        # Corresponds to the JSON property `dataplexSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DataplexSpec]
        attr_accessor :dataplex_spec
      
        # List of external tables registered by Dataplex Universal Catalog in other
        # systems based on the same underlying data. External tables allow to query this
        # data in those systems.
        # Corresponds to the JSON property `externalTables`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DataplexExternalTable>]
        attr_accessor :external_tables
      
        # Indicates if the table schema is managed by the user or not.
        # Corresponds to the JSON property `userManaged`
        # @return [Boolean]
        attr_accessor :user_managed
        alias_method :user_managed?, :user_managed
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataplex_spec = args[:dataplex_spec] if args.key?(:dataplex_spec)
          @external_tables = args[:external_tables] if args.key?(:external_tables)
          @user_managed = args[:user_managed] if args.key?(:user_managed)
        end
      end
      
      # Specification that applies to a dataset. Valid only for entries with the `
      # DATASET` type.
      class GoogleCloudDatacatalogV1DatasetSpec
        include Google::Apis::Core::Hashable
      
        # Specification for vertex dataset resources.
        # Corresponds to the JSON property `vertexDatasetSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1VertexDatasetSpec]
        attr_accessor :vertex_dataset_spec
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vertex_dataset_spec = args[:vertex_dataset_spec] if args.key?(:vertex_dataset_spec)
        end
      end
      
      # Wrapper for any item that can be contained in the dump.
      class GoogleCloudDatacatalogV1DumpItem
        include Google::Apis::Core::Hashable
      
        # Wrapper containing Entry and information about Tags that should and should not
        # be attached to it.
        # Corresponds to the JSON property `taggedEntry`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1TaggedEntry]
        attr_accessor :tagged_entry
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @tagged_entry = args[:tagged_entry] if args.key?(:tagged_entry)
        end
      end
      
      # Entry metadata. A Data Catalog entry represents another resource in Google
      # Cloud Platform (such as a BigQuery dataset or a Pub/Sub topic) or outside of
      # it. You can use the `linked_resource` field in the entry resource to refer to
      # the original resource ID of the source system. An entry resource contains
      # resource details, for example, its schema. Additionally, you can attach
      # flexible metadata to an entry in the form of a Tag.
      class GoogleCloudDatacatalogV1Entry
        include Google::Apis::Core::Hashable
      
        # Specification for a group of BigQuery tables with the `[prefix]YYYYMMDD` name
        # pattern. For more information, see [Introduction to partitioned tables] (https:
        # //cloud.google.com/bigquery/docs/partitioned-tables#
        # partitioning_versus_sharding).
        # Corresponds to the JSON property `bigqueryDateShardedSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1BigQueryDateShardedSpec]
        attr_accessor :bigquery_date_sharded_spec
      
        # Describes a BigQuery table.
        # Corresponds to the JSON property `bigqueryTableSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1BigQueryTableSpec]
        attr_accessor :bigquery_table_spec
      
        # Business Context of the entry.
        # Corresponds to the JSON property `businessContext`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1BusinessContext]
        attr_accessor :business_context
      
        # Specification that applies to all entries that are part of `CLOUD_BIGTABLE`
        # system (user_specified_type)
        # Corresponds to the JSON property `cloudBigtableSystemSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1CloudBigtableSystemSpec]
        attr_accessor :cloud_bigtable_system_spec
      
        # Physical location of an entry.
        # Corresponds to the JSON property `dataSource`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DataSource]
        attr_accessor :data_source
      
        # Specification that applies to a data source connection. Valid only for entries
        # with the `DATA_SOURCE_CONNECTION` type. Only one of internal specs can be set
        # at the time, and cannot be changed later.
        # Corresponds to the JSON property `dataSourceConnectionSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DataSourceConnectionSpec]
        attr_accessor :data_source_connection_spec
      
        # Specification that applies to a table resource. Valid only for entries with
        # the `TABLE` type.
        # Corresponds to the JSON property `databaseTableSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DatabaseTableSpec]
        attr_accessor :database_table_spec
      
        # Specification that applies to a dataset. Valid only for entries with the `
        # DATASET` type.
        # Corresponds to the JSON property `datasetSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DatasetSpec]
        attr_accessor :dataset_spec
      
        # Entry description that can consist of several sentences or paragraphs that
        # describe entry contents. The description must not contain Unicode non-
        # characters as well as C0 and C1 control codes except tabs (HT), new lines (LF),
        # carriage returns (CR), and page breaks (FF). The maximum size is 2000 bytes
        # when encoded in UTF-8. Default value is an empty string.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Display name of an entry. The maximum size is 500 bytes when encoded in UTF-8.
        # Default value is an empty string.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Detail description of the source information of a Vertex Feature Online Store.
        # Corresponds to the JSON property `featureOnlineStoreSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1FeatureOnlineStoreSpec]
        attr_accessor :feature_online_store_spec
      
        # Specification that applies to a fileset. Valid only for entries with the '
        # FILESET' type.
        # Corresponds to the JSON property `filesetSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1FilesetSpec]
        attr_accessor :fileset_spec
      
        # [Fully Qualified Name (FQN)](https://cloud.google.com//data-catalog/docs/fully-
        # qualified-names) of the resource. Set automatically for entries representing
        # resources from synced systems. Settable only during creation, and read-only
        # later. Can be used for search and lookup of the entries.
        # Corresponds to the JSON property `fullyQualifiedName`
        # @return [String]
        attr_accessor :fully_qualified_name
      
        # Describes a Cloud Storage fileset entry.
        # Corresponds to the JSON property `gcsFilesetSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GcsFilesetSpec]
        attr_accessor :gcs_fileset_spec
      
        # Specification that applies to a graph.
        # Corresponds to the JSON property `graphSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GraphSpec]
        attr_accessor :graph_spec
      
        # Output only. Indicates the entry's source system that Data Catalog integrates
        # with, such as BigQuery, Pub/Sub, or Dataproc Metastore.
        # Corresponds to the JSON property `integratedSystem`
        # @return [String]
        attr_accessor :integrated_system
      
        # Cloud labels attached to the entry. In Data Catalog, you can create and modify
        # labels attached only to custom entries. Synced entries have unmodifiable
        # labels that come from the source system.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # The resource this metadata entry refers to. For Google Cloud Platform
        # resources, `linked_resource` is the [Full Resource Name] (https://cloud.google.
        # com/apis/design/resource_names#full_resource_name). For example, the `
        # linked_resource` for a table resource from BigQuery is: `//bigquery.googleapis.
        # com/projects/`PROJECT_ID`/datasets/`DATASET_ID`/tables/`TABLE_ID`` Output only
        # when the entry is one of the types in the `EntryType` enum. For entries with a
        # `user_specified_type`, this field is optional and defaults to an empty string.
        # The resource string must contain only letters (a-z, A-Z), numbers (0-9),
        # underscores (_), periods (.), colons (:), slashes (/), dashes (-), and hashes (
        # #). The maximum size is 200 bytes when encoded in UTF-8.
        # Corresponds to the JSON property `linkedResource`
        # @return [String]
        attr_accessor :linked_resource
      
        # Specification that applies to entries that are part `LOOKER` system (
        # user_specified_type)
        # Corresponds to the JSON property `lookerSystemSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1LookerSystemSpec]
        attr_accessor :looker_system_spec
      
        # Specification that applies to a model. Valid only for entries with the `MODEL`
        # type.
        # Corresponds to the JSON property `modelSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ModelSpec]
        attr_accessor :model_spec
      
        # Output only. Identifier. The resource name of an entry in URL format. Note:
        # The entry itself and its child resources might not be stored in the location
        # specified in its name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Entry metadata relevant only to the user and private to them.
        # Corresponds to the JSON property `personalDetails`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PersonalDetails]
        attr_accessor :personal_details
      
        # Specification that applies to a routine. Valid only for entries with the `
        # ROUTINE` type.
        # Corresponds to the JSON property `routineSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1RoutineSpec]
        attr_accessor :routine_spec
      
        # Represents a schema, for example, a BigQuery, GoogleSQL, or Avro schema.
        # Corresponds to the JSON property `schema`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1Schema]
        attr_accessor :schema
      
        # Specification that applies to a Service resource. Valid only for entries with
        # the `SERVICE` type.
        # Corresponds to the JSON property `serviceSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ServiceSpec]
        attr_accessor :service_spec
      
        # Timestamps associated with this resource in a particular system.
        # Corresponds to the JSON property `sourceSystemTimestamps`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SystemTimestamps]
        attr_accessor :source_system_timestamps
      
        # Specification of a Spanner table.
        # Corresponds to the JSON property `spannerTableSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SpannerTableSpec]
        attr_accessor :spanner_table_spec
      
        # Specification that applies to entries that are part `SQL_DATABASE` system (
        # user_specified_type)
        # Corresponds to the JSON property `sqlDatabaseSystemSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SqlDatabaseSystemSpec]
        attr_accessor :sql_database_system_spec
      
        # The type of the entry. For details, see [`EntryType`](#entrytype).
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # The set of all usage signals that Data Catalog stores. Note: Usually, these
        # signals are updated daily. In rare cases, an update may fail but will be
        # performed again on the next day.
        # Corresponds to the JSON property `usageSignal`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1UsageSignal]
        attr_accessor :usage_signal
      
        # Indicates the entry's source system that Data Catalog doesn't automatically
        # integrate with. The `user_specified_system` string has the following
        # limitations: * Is case insensitive. * Must begin with a letter or underscore. *
        # Can only contain letters, numbers, and underscores. * Must be at least 1
        # character and at most 64 characters long.
        # Corresponds to the JSON property `userSpecifiedSystem`
        # @return [String]
        attr_accessor :user_specified_system
      
        # Custom entry type that doesn't match any of the values allowed for input and
        # listed in the `EntryType` enum. When creating an entry, first check the type
        # values in the enum. If there are no appropriate types for the new entry,
        # provide a custom value, for example, `my_special_type`. The `
        # user_specified_type` string has the following limitations: * Is case
        # insensitive. * Must begin with a letter or underscore. * Can only contain
        # letters, numbers, and underscores. * Must be at least 1 character and at most
        # 64 characters long.
        # Corresponds to the JSON property `userSpecifiedType`
        # @return [String]
        attr_accessor :user_specified_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bigquery_date_sharded_spec = args[:bigquery_date_sharded_spec] if args.key?(:bigquery_date_sharded_spec)
          @bigquery_table_spec = args[:bigquery_table_spec] if args.key?(:bigquery_table_spec)
          @business_context = args[:business_context] if args.key?(:business_context)
          @cloud_bigtable_system_spec = args[:cloud_bigtable_system_spec] if args.key?(:cloud_bigtable_system_spec)
          @data_source = args[:data_source] if args.key?(:data_source)
          @data_source_connection_spec = args[:data_source_connection_spec] if args.key?(:data_source_connection_spec)
          @database_table_spec = args[:database_table_spec] if args.key?(:database_table_spec)
          @dataset_spec = args[:dataset_spec] if args.key?(:dataset_spec)
          @description = args[:description] if args.key?(:description)
          @display_name = args[:display_name] if args.key?(:display_name)
          @feature_online_store_spec = args[:feature_online_store_spec] if args.key?(:feature_online_store_spec)
          @fileset_spec = args[:fileset_spec] if args.key?(:fileset_spec)
          @fully_qualified_name = args[:fully_qualified_name] if args.key?(:fully_qualified_name)
          @gcs_fileset_spec = args[:gcs_fileset_spec] if args.key?(:gcs_fileset_spec)
          @graph_spec = args[:graph_spec] if args.key?(:graph_spec)
          @integrated_system = args[:integrated_system] if args.key?(:integrated_system)
          @labels = args[:labels] if args.key?(:labels)
          @linked_resource = args[:linked_resource] if args.key?(:linked_resource)
          @looker_system_spec = args[:looker_system_spec] if args.key?(:looker_system_spec)
          @model_spec = args[:model_spec] if args.key?(:model_spec)
          @name = args[:name] if args.key?(:name)
          @personal_details = args[:personal_details] if args.key?(:personal_details)
          @routine_spec = args[:routine_spec] if args.key?(:routine_spec)
          @schema = args[:schema] if args.key?(:schema)
          @service_spec = args[:service_spec] if args.key?(:service_spec)
          @source_system_timestamps = args[:source_system_timestamps] if args.key?(:source_system_timestamps)
          @spanner_table_spec = args[:spanner_table_spec] if args.key?(:spanner_table_spec)
          @sql_database_system_spec = args[:sql_database_system_spec] if args.key?(:sql_database_system_spec)
          @type = args[:type] if args.key?(:type)
          @usage_signal = args[:usage_signal] if args.key?(:usage_signal)
          @user_specified_system = args[:user_specified_system] if args.key?(:user_specified_system)
          @user_specified_type = args[:user_specified_type] if args.key?(:user_specified_type)
        end
      end
      
      # Entry overview fields for rich text descriptions of entries.
      class GoogleCloudDatacatalogV1EntryOverview
        include Google::Apis::Core::Hashable
      
        # Entry overview with support for rich text. The overview must only contain
        # Unicode characters, and should be formatted using HTML. The maximum length is
        # 10 MiB as this value holds HTML descriptions including encoded images. The
        # maximum length of the text without images is 100 KiB.
        # Corresponds to the JSON property `overview`
        # @return [String]
        attr_accessor :overview
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @overview = args[:overview] if args.key?(:overview)
        end
      end
      
      # Response message for ExportTaxonomies.
      class GoogleCloudDatacatalogV1ExportTaxonomiesResponse
        include Google::Apis::Core::Hashable
      
        # List of taxonomies and policy tags as nested protocol buffers.
        # Corresponds to the JSON property `taxonomies`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SerializedTaxonomy>]
        attr_accessor :taxonomies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @taxonomies = args[:taxonomies] if args.key?(:taxonomies)
        end
      end
      
      # Detail description of the source information of a Vertex Feature Online Store.
      class GoogleCloudDatacatalogV1FeatureOnlineStoreSpec
        include Google::Apis::Core::Hashable
      
        # Output only. Type of underlying storage for the FeatureOnlineStore.
        # Corresponds to the JSON property `storageType`
        # @return [String]
        attr_accessor :storage_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @storage_type = args[:storage_type] if args.key?(:storage_type)
        end
      end
      
      # Specification that applies to a fileset. Valid only for entries with the '
      # FILESET' type.
      class GoogleCloudDatacatalogV1FilesetSpec
        include Google::Apis::Core::Hashable
      
        # Entry specification for a Dataplex Universal Catalog fileset.
        # Corresponds to the JSON property `dataplexFileset`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1DataplexFilesetSpec]
        attr_accessor :dataplex_fileset
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataplex_fileset = args[:dataplex_fileset] if args.key?(:dataplex_fileset)
        end
      end
      
      # Specification of a single file in Cloud Storage.
      class GoogleCloudDatacatalogV1GcsFileSpec
        include Google::Apis::Core::Hashable
      
        # Required. Full file path. Example: `gs://bucket_name/a/b.txt`.
        # Corresponds to the JSON property `filePath`
        # @return [String]
        attr_accessor :file_path
      
        # Timestamps associated with this resource in a particular system.
        # Corresponds to the JSON property `gcsTimestamps`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SystemTimestamps]
        attr_accessor :gcs_timestamps
      
        # Output only. File size in bytes.
        # Corresponds to the JSON property `sizeBytes`
        # @return [Fixnum]
        attr_accessor :size_bytes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_path = args[:file_path] if args.key?(:file_path)
          @gcs_timestamps = args[:gcs_timestamps] if args.key?(:gcs_timestamps)
          @size_bytes = args[:size_bytes] if args.key?(:size_bytes)
        end
      end
      
      # Describes a Cloud Storage fileset entry.
      class GoogleCloudDatacatalogV1GcsFilesetSpec
        include Google::Apis::Core::Hashable
      
        # Required. Patterns to identify a set of files in Google Cloud Storage. For
        # more information, see [Wildcard Names] (https://cloud.google.com/storage/docs/
        # wildcards). Note: Currently, bucket wildcards are not supported. Examples of
        # valid `file_patterns`: * `gs://bucket_name/dir/*`: matches all files in `
        # bucket_name/dir` directory * `gs://bucket_name/dir/**`: matches all files in `
        # bucket_name/dir` and all subdirectories * `gs://bucket_name/file*`: matches
        # files prefixed by `file` in `bucket_name` * `gs://bucket_name/??.txt`: matches
        # files with two characters followed by `.txt` in `bucket_name` * `gs://
        # bucket_name/[aeiou].txt`: matches files that contain a single vowel character
        # followed by `.txt` in `bucket_name` * `gs://bucket_name/[a-m].txt`: matches
        # files that contain `a`, `b`, ... or `m` followed by `.txt` in `bucket_name` * `
        # gs://bucket_name/a/*/b`: matches all files in `bucket_name` that match the `a/*
        # /b` pattern, such as `a/c/b`, `a/d/b` * `gs://another_bucket/a.txt`: matches `
        # gs://another_bucket/a.txt` You can combine wildcards to match complex sets of
        # files, for example: `gs://bucket_name/[a-m]??.j*g`
        # Corresponds to the JSON property `filePatterns`
        # @return [Array<String>]
        attr_accessor :file_patterns
      
        # Output only. Sample files contained in this fileset, not all files contained
        # in this fileset are represented here.
        # Corresponds to the JSON property `sampleGcsFileSpecs`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GcsFileSpec>]
        attr_accessor :sample_gcs_file_specs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_patterns = args[:file_patterns] if args.key?(:file_patterns)
          @sample_gcs_file_specs = args[:sample_gcs_file_specs] if args.key?(:sample_gcs_file_specs)
        end
      end
      
      # Specification that applies to a graph.
      class GoogleCloudDatacatalogV1GraphSpec
        include Google::Apis::Core::Hashable
      
        # Optional. Edge tables of the graph.
        # Corresponds to the JSON property `edgeTables`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GraphSpecGraphElementTable>]
        attr_accessor :edge_tables
      
        # Output only. Fully qualified graph name. e.g. `named_catalog.MyGraph`
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Node tables of the graph.
        # Corresponds to the JSON property `nodeTables`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GraphSpecGraphElementTable>]
        attr_accessor :node_tables
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @edge_tables = args[:edge_tables] if args.key?(:edge_tables)
          @name = args[:name] if args.key?(:name)
          @node_tables = args[:node_tables] if args.key?(:node_tables)
        end
      end
      
      # Element table definition.
      class GoogleCloudDatacatalogV1GraphSpecGraphElementTable
        include Google::Apis::Core::Hashable
      
        # Required. The alias name of the graph element.
        # Corresponds to the JSON property `alias`
        # @return [String]
        attr_accessor :alias
      
        # Required. The name of the data source. This is either a table name or a view
        # name that is used for graph element input source. E.g. `Person` table or `
        # PersonView` view.
        # Corresponds to the JSON property `dataSource`
        # @return [String]
        attr_accessor :data_source
      
        # A reference to a source or destination node in a graph edge.
        # Corresponds to the JSON property `destinationNodeReference`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GraphSpecGraphElementTableGraphNodeReference]
        attr_accessor :destination_node_reference
      
        # Optional. If set, this is the input column for dynamic label in schemaless
        # data model.
        # Corresponds to the JSON property `dynamicLabelColumn`
        # @return [String]
        attr_accessor :dynamic_label_column
      
        # Optional. If set, this is the input column for dynamic properties in
        # schemaless data model.
        # Corresponds to the JSON property `dynamicPropertiesColumn`
        # @return [String]
        attr_accessor :dynamic_properties_column
      
        # Required. The name of the keys of the elements in the table.
        # Corresponds to the JSON property `elementKeys`
        # @return [Array<String>]
        attr_accessor :element_keys
      
        # Required. The input source of the graph element.
        # Corresponds to the JSON property `inputSource`
        # @return [String]
        attr_accessor :input_source
      
        # Required. The kind of the graph element.
        # Corresponds to the JSON property `kind`
        # @return [String]
        attr_accessor :kind
      
        # Required. The labels and their properties for the graph element.
        # Corresponds to the JSON property `labelAndProperties`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GraphSpecGraphElementTableLabelAndProperties>]
        attr_accessor :label_and_properties
      
        # A reference to a source or destination node in a graph edge.
        # Corresponds to the JSON property `sourceNodeReference`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GraphSpecGraphElementTableGraphNodeReference]
        attr_accessor :source_node_reference
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alias = args[:alias] if args.key?(:alias)
          @data_source = args[:data_source] if args.key?(:data_source)
          @destination_node_reference = args[:destination_node_reference] if args.key?(:destination_node_reference)
          @dynamic_label_column = args[:dynamic_label_column] if args.key?(:dynamic_label_column)
          @dynamic_properties_column = args[:dynamic_properties_column] if args.key?(:dynamic_properties_column)
          @element_keys = args[:element_keys] if args.key?(:element_keys)
          @input_source = args[:input_source] if args.key?(:input_source)
          @kind = args[:kind] if args.key?(:kind)
          @label_and_properties = args[:label_and_properties] if args.key?(:label_and_properties)
          @source_node_reference = args[:source_node_reference] if args.key?(:source_node_reference)
        end
      end
      
      # A reference to a source or destination node in a graph edge.
      class GoogleCloudDatacatalogV1GraphSpecGraphElementTableGraphNodeReference
        include Google::Apis::Core::Hashable
      
        # Required. The referencing columns in the edge table. The size of `
        # edge_table_columns` must be equal to the size of `node_table_columns`.
        # Corresponds to the JSON property `edgeTableColumns`
        # @return [Array<String>]
        attr_accessor :edge_table_columns
      
        # Required. The reference to the source/destination node of the edge. This name
        # must be a valid `alias` of a node element in the same graph. Example, `Person`
        # node can be a source node name of an edge element `Person_to_Address`.
        # Corresponds to the JSON property `nodeAlias`
        # @return [String]
        attr_accessor :node_alias
      
        # Required. The referenced columns of the source node table.
        # Corresponds to the JSON property `nodeTableColumns`
        # @return [Array<String>]
        attr_accessor :node_table_columns
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @edge_table_columns = args[:edge_table_columns] if args.key?(:edge_table_columns)
          @node_alias = args[:node_alias] if args.key?(:node_alias)
          @node_table_columns = args[:node_table_columns] if args.key?(:node_table_columns)
        end
      end
      
      # The label and its properties. Each label is associated with a set of
      # properties.
      class GoogleCloudDatacatalogV1GraphSpecGraphElementTableLabelAndProperties
        include Google::Apis::Core::Hashable
      
        # Required. The name of the label.
        # Corresponds to the JSON property `label`
        # @return [String]
        attr_accessor :label
      
        # Optional. The properties associated with the label.
        # Corresponds to the JSON property `properties`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1GraphSpecGraphElementTableProperty>]
        attr_accessor :properties
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @label = args[:label] if args.key?(:label)
          @properties = args[:properties] if args.key?(:properties)
        end
      end
      
      # A property declaration.
      class GoogleCloudDatacatalogV1GraphSpecGraphElementTableProperty
        include Google::Apis::Core::Hashable
      
        # Required. Property name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Property data type.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Metadata message for long-running operation returned by the ImportEntries.
      class GoogleCloudDatacatalogV1ImportEntriesMetadata
        include Google::Apis::Core::Hashable
      
        # Partial errors that are encountered during the ImportEntries operation. There
        # is no guarantee that all the encountered errors are reported. However, if no
        # errors are reported, it means that no errors were encountered.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::DatacatalogV1::Status>]
        attr_accessor :errors
      
        # State of the import operation.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @errors = args[:errors] if args.key?(:errors)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # Response message for long-running operation returned by the ImportEntries.
      class GoogleCloudDatacatalogV1ImportEntriesResponse
        include Google::Apis::Core::Hashable
      
        # Number of entries deleted as a result of import operation.
        # Corresponds to the JSON property `deletedEntriesCount`
        # @return [Fixnum]
        attr_accessor :deleted_entries_count
      
        # Cumulative number of entries created and entries updated as a result of import
        # operation.
        # Corresponds to the JSON property `upsertedEntriesCount`
        # @return [Fixnum]
        attr_accessor :upserted_entries_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deleted_entries_count = args[:deleted_entries_count] if args.key?(:deleted_entries_count)
          @upserted_entries_count = args[:upserted_entries_count] if args.key?(:upserted_entries_count)
        end
      end
      
      # Request message for ImportTaxonomies.
      class GoogleCloudDatacatalogV1ImportTaxonomiesRequest
        include Google::Apis::Core::Hashable
      
        # Cross-regional source used to import an existing taxonomy into a different
        # region.
        # Corresponds to the JSON property `crossRegionalSource`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1CrossRegionalSource]
        attr_accessor :cross_regional_source
      
        # Inline source containing taxonomies to import.
        # Corresponds to the JSON property `inlineSource`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1InlineSource]
        attr_accessor :inline_source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cross_regional_source = args[:cross_regional_source] if args.key?(:cross_regional_source)
          @inline_source = args[:inline_source] if args.key?(:inline_source)
        end
      end
      
      # Response message for ImportTaxonomies.
      class GoogleCloudDatacatalogV1ImportTaxonomiesResponse
        include Google::Apis::Core::Hashable
      
        # Imported taxonomies.
        # Corresponds to the JSON property `taxonomies`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1Taxonomy>]
        attr_accessor :taxonomies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @taxonomies = args[:taxonomies] if args.key?(:taxonomies)
        end
      end
      
      # Inline source containing taxonomies to import.
      class GoogleCloudDatacatalogV1InlineSource
        include Google::Apis::Core::Hashable
      
        # Required. Taxonomies to import.
        # Corresponds to the JSON property `taxonomies`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SerializedTaxonomy>]
        attr_accessor :taxonomies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @taxonomies = args[:taxonomies] if args.key?(:taxonomies)
        end
      end
      
      # Response message for ListPolicyTags.
      class GoogleCloudDatacatalogV1ListPolicyTagsResponse
        include Google::Apis::Core::Hashable
      
        # Pagination token of the next results page. Empty if there are no more results
        # in the list.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The policy tags that belong to the taxonomy.
        # Corresponds to the JSON property `policyTags`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PolicyTag>]
        attr_accessor :policy_tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @policy_tags = args[:policy_tags] if args.key?(:policy_tags)
        end
      end
      
      # Response message for ListTaxonomies.
      class GoogleCloudDatacatalogV1ListTaxonomiesResponse
        include Google::Apis::Core::Hashable
      
        # Pagination token of the next results page. Empty if there are no more results
        # in the list.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Taxonomies that the project contains.
        # Corresponds to the JSON property `taxonomies`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1Taxonomy>]
        attr_accessor :taxonomies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @taxonomies = args[:taxonomies] if args.key?(:taxonomies)
        end
      end
      
      # Specification that applies to entries that are part `LOOKER` system (
      # user_specified_type)
      class GoogleCloudDatacatalogV1LookerSystemSpec
        include Google::Apis::Core::Hashable
      
        # Name of the parent Looker Instance. Empty if it does not exist.
        # Corresponds to the JSON property `parentInstanceDisplayName`
        # @return [String]
        attr_accessor :parent_instance_display_name
      
        # ID of the parent Looker Instance. Empty if it does not exist. Example value: `
        # someinstance.looker.com`
        # Corresponds to the JSON property `parentInstanceId`
        # @return [String]
        attr_accessor :parent_instance_id
      
        # Name of the parent Model. Empty if it does not exist.
        # Corresponds to the JSON property `parentModelDisplayName`
        # @return [String]
        attr_accessor :parent_model_display_name
      
        # ID of the parent Model. Empty if it does not exist.
        # Corresponds to the JSON property `parentModelId`
        # @return [String]
        attr_accessor :parent_model_id
      
        # Name of the parent View. Empty if it does not exist.
        # Corresponds to the JSON property `parentViewDisplayName`
        # @return [String]
        attr_accessor :parent_view_display_name
      
        # ID of the parent View. Empty if it does not exist.
        # Corresponds to the JSON property `parentViewId`
        # @return [String]
        attr_accessor :parent_view_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @parent_instance_display_name = args[:parent_instance_display_name] if args.key?(:parent_instance_display_name)
          @parent_instance_id = args[:parent_instance_id] if args.key?(:parent_instance_id)
          @parent_model_display_name = args[:parent_model_display_name] if args.key?(:parent_model_display_name)
          @parent_model_id = args[:parent_model_id] if args.key?(:parent_model_id)
          @parent_view_display_name = args[:parent_view_display_name] if args.key?(:parent_view_display_name)
          @parent_view_id = args[:parent_view_id] if args.key?(:parent_view_id)
        end
      end
      
      # The configuration related to the migration to Dataplex Universal Catalog
      # applied to an organization or project. It is the response message for
      # SetConfig and RetrieveEffectiveConfig.
      class GoogleCloudDatacatalogV1MigrationConfig
        include Google::Apis::Core::Hashable
      
        # Opt-in status for the UI switch to Dataplex Universal Catalog.
        # Corresponds to the JSON property `catalogUiExperience`
        # @return [String]
        attr_accessor :catalog_ui_experience
      
        # Opt-in status for the migration of Tag Templates to Dataplex Universal Catalog.
        # Corresponds to the JSON property `tagTemplateMigration`
        # @return [String]
        attr_accessor :tag_template_migration
      
        # The time when the Tag Template migration was enabled. If the Tag Template
        # migration is not enabled, this field is not set.
        # Corresponds to the JSON property `templateMigrationEnabledTime`
        # @return [String]
        attr_accessor :template_migration_enabled_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @catalog_ui_experience = args[:catalog_ui_experience] if args.key?(:catalog_ui_experience)
          @tag_template_migration = args[:tag_template_migration] if args.key?(:tag_template_migration)
          @template_migration_enabled_time = args[:template_migration_enabled_time] if args.key?(:template_migration_enabled_time)
        end
      end
      
      # Specification that applies to a model. Valid only for entries with the `MODEL`
      # type.
      class GoogleCloudDatacatalogV1ModelSpec
        include Google::Apis::Core::Hashable
      
        # Specification for vertex model resources.
        # Corresponds to the JSON property `vertexModelSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1VertexModelSpec]
        attr_accessor :vertex_model_spec
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vertex_model_spec = args[:vertex_model_spec] if args.key?(:vertex_model_spec)
        end
      end
      
      # The configuration related to the migration from Data Catalog to Dataplex
      # Universal Catalog that has been applied to an organization and any projects
      # under it. It is the response message for RetrieveConfig.
      class GoogleCloudDatacatalogV1OrganizationConfig
        include Google::Apis::Core::Hashable
      
        # Map of organizations and project resource names and their configuration. The
        # format for the map keys is `organizations/`organizationId`` or `projects/`
        # projectId``.
        # Corresponds to the JSON property `config`
        # @return [Hash<String,Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1MigrationConfig>]
        attr_accessor :config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @config = args[:config] if args.key?(:config)
        end
      end
      
      # Entry metadata relevant only to the user and private to them.
      class GoogleCloudDatacatalogV1PersonalDetails
        include Google::Apis::Core::Hashable
      
        # Set if the entry is starred; unset otherwise.
        # Corresponds to the JSON property `starTime`
        # @return [String]
        attr_accessor :star_time
      
        # True if the entry is starred by the user; false otherwise.
        # Corresponds to the JSON property `starred`
        # @return [Boolean]
        attr_accessor :starred
        alias_method :starred?, :starred
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @star_time = args[:star_time] if args.key?(:star_time)
          @starred = args[:starred] if args.key?(:starred)
        end
      end
      
      # Native schema used by a resource represented as an entry. Used by query
      # engines for deserializing and parsing source data.
      class GoogleCloudDatacatalogV1PhysicalSchema
        include Google::Apis::Core::Hashable
      
        # Schema in Avro JSON format.
        # Corresponds to the JSON property `avro`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PhysicalSchemaAvroSchema]
        attr_accessor :avro
      
        # Marks a CSV-encoded data source.
        # Corresponds to the JSON property `csv`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PhysicalSchemaCsvSchema]
        attr_accessor :csv
      
        # Marks an ORC-encoded data source.
        # Corresponds to the JSON property `orc`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PhysicalSchemaOrcSchema]
        attr_accessor :orc
      
        # Marks a Parquet-encoded data source.
        # Corresponds to the JSON property `parquet`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PhysicalSchemaParquetSchema]
        attr_accessor :parquet
      
        # Schema in protocol buffer format.
        # Corresponds to the JSON property `protobuf`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchema]
        attr_accessor :protobuf
      
        # Schema in Thrift format.
        # Corresponds to the JSON property `thrift`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1PhysicalSchemaThriftSchema]
        attr_accessor :thrift
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @avro = args[:avro] if args.key?(:avro)
          @csv = args[:csv] if args.key?(:csv)
          @orc = args[:orc] if args.key?(:orc)
          @parquet = args[:parquet] if args.key?(:parquet)
          @protobuf = args[:protobuf] if args.key?(:protobuf)
          @thrift = args[:thrift] if args.key?(:thrift)
        end
      end
      
      # Schema in Avro JSON format.
      class GoogleCloudDatacatalogV1PhysicalSchemaAvroSchema
        include Google::Apis::Core::Hashable
      
        # JSON source of the Avro schema.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # Marks a CSV-encoded data source.
      class GoogleCloudDatacatalogV1PhysicalSchemaCsvSchema
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Marks an ORC-encoded data source.
      class GoogleCloudDatacatalogV1PhysicalSchemaOrcSchema
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Marks a Parquet-encoded data source.
      class GoogleCloudDatacatalogV1PhysicalSchemaParquetSchema
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Schema in protocol buffer format.
      class GoogleCloudDatacatalogV1PhysicalSchemaProtobufSchema
        include Google::Apis::Core::Hashable
      
        # Protocol buffer source of the schema.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # Schema in Thrift format.
      class GoogleCloudDatacatalogV1PhysicalSchemaThriftSchema
        include Google::Apis::Core::Hashable
      
        # Thrift IDL source of the schema.
        # Corresponds to the JSON property `text`
        # @return [String]
        attr_accessor :text
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @text = args[:text] if args.key?(:text)
        end
      end
      
      # Denotes one policy tag in a taxonomy, for example, SSN. Policy tags can be
      # defined in a hierarchy. For example: ``` + Geolocation + LatLong + City +
      # ZipCode ``` Where the "Geolocation" policy tag contains three children.
      class GoogleCloudDatacatalogV1PolicyTag
        include Google::Apis::Core::Hashable
      
        # Output only. Resource names of child policy tags of this policy tag.
        # Corresponds to the JSON property `childPolicyTags`
        # @return [Array<String>]
        attr_accessor :child_policy_tags
      
        # Description of this policy tag. If not set, defaults to empty. The description
        # must contain only Unicode characters, tabs, newlines, carriage returns and
        # page breaks, and be at most 2000 bytes long when encoded in UTF-8.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Required. User-defined name of this policy tag. The name can't start or end
        # with spaces and must be unique within the parent taxonomy, contain only
        # Unicode letters, numbers, underscores, dashes and spaces, and be at most 200
        # bytes long when encoded in UTF-8.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Identifier. Resource name of this policy tag in the URL format. The policy tag
        # manager generates unique taxonomy IDs and policy tag IDs.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Resource name of this policy tag's parent policy tag. If empty, this is a top
        # level tag. If not set, defaults to an empty string. For example, for the "
        # LatLong" policy tag in the example above, this field contains the resource
        # name of the "Geolocation" policy tag, and, for "Geolocation", this field is
        # empty.
        # Corresponds to the JSON property `parentPolicyTag`
        # @return [String]
        attr_accessor :parent_policy_tag
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @child_policy_tags = args[:child_policy_tags] if args.key?(:child_policy_tags)
          @description = args[:description] if args.key?(:description)
          @display_name = args[:display_name] if args.key?(:display_name)
          @name = args[:name] if args.key?(:name)
          @parent_policy_tag = args[:parent_policy_tag] if args.key?(:parent_policy_tag)
        end
      end
      
      # Long-running operation metadata message returned by the ReconcileTags.
      class GoogleCloudDatacatalogV1ReconcileTagsMetadata
        include Google::Apis::Core::Hashable
      
        # Maps the name of each tagged column (or empty string for a sole entry) to
        # tagging operation status.
        # Corresponds to the JSON property `errors`
        # @return [Hash<String,Google::Apis::DatacatalogV1::Status>]
        attr_accessor :errors
      
        # State of the reconciliation operation.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @errors = args[:errors] if args.key?(:errors)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # Long-running operation response message returned by ReconcileTags.
      class GoogleCloudDatacatalogV1ReconcileTagsResponse
        include Google::Apis::Core::Hashable
      
        # Number of tags created in the request.
        # Corresponds to the JSON property `createdTagsCount`
        # @return [Fixnum]
        attr_accessor :created_tags_count
      
        # Number of tags deleted in the request.
        # Corresponds to the JSON property `deletedTagsCount`
        # @return [Fixnum]
        attr_accessor :deleted_tags_count
      
        # Number of tags updated in the request.
        # Corresponds to the JSON property `updatedTagsCount`
        # @return [Fixnum]
        attr_accessor :updated_tags_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @created_tags_count = args[:created_tags_count] if args.key?(:created_tags_count)
          @deleted_tags_count = args[:deleted_tags_count] if args.key?(:deleted_tags_count)
          @updated_tags_count = args[:updated_tags_count] if args.key?(:updated_tags_count)
        end
      end
      
      # Request message for ReplaceTaxonomy.
      class GoogleCloudDatacatalogV1ReplaceTaxonomyRequest
        include Google::Apis::Core::Hashable
      
        # A nested protocol buffer that represents a taxonomy and the hierarchy of its
        # policy tags. Used for taxonomy replacement, import, and export.
        # Corresponds to the JSON property `serializedTaxonomy`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SerializedTaxonomy]
        attr_accessor :serialized_taxonomy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @serialized_taxonomy = args[:serialized_taxonomy] if args.key?(:serialized_taxonomy)
        end
      end
      
      # Specification that applies to a routine. Valid only for entries with the `
      # ROUTINE` type.
      class GoogleCloudDatacatalogV1RoutineSpec
        include Google::Apis::Core::Hashable
      
        # Fields specific for BigQuery routines.
        # Corresponds to the JSON property `bigqueryRoutineSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1BigQueryRoutineSpec]
        attr_accessor :bigquery_routine_spec
      
        # The body of the routine.
        # Corresponds to the JSON property `definitionBody`
        # @return [String]
        attr_accessor :definition_body
      
        # The language the routine is written in. The exact value depends on the source
        # system. For BigQuery routines, possible values are: * `SQL` * `JAVASCRIPT`
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Return type of the argument. The exact value depends on the source system and
        # the language.
        # Corresponds to the JSON property `returnType`
        # @return [String]
        attr_accessor :return_type
      
        # Arguments of the routine.
        # Corresponds to the JSON property `routineArguments`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1RoutineSpecArgument>]
        attr_accessor :routine_arguments
      
        # The type of the routine.
        # Corresponds to the JSON property `routineType`
        # @return [String]
        attr_accessor :routine_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bigquery_routine_spec = args[:bigquery_routine_spec] if args.key?(:bigquery_routine_spec)
          @definition_body = args[:definition_body] if args.key?(:definition_body)
          @language = args[:language] if args.key?(:language)
          @return_type = args[:return_type] if args.key?(:return_type)
          @routine_arguments = args[:routine_arguments] if args.key?(:routine_arguments)
          @routine_type = args[:routine_type] if args.key?(:routine_type)
        end
      end
      
      # Input or output argument of a function or stored procedure.
      class GoogleCloudDatacatalogV1RoutineSpecArgument
        include Google::Apis::Core::Hashable
      
        # Specifies whether the argument is input or output.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        # The name of the argument. A return argument of a function might not have a
        # name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Type of the argument. The exact value depends on the source system and the
        # language.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mode = args[:mode] if args.key?(:mode)
          @name = args[:name] if args.key?(:name)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Represents a schema, for example, a BigQuery, GoogleSQL, or Avro schema.
      class GoogleCloudDatacatalogV1Schema
        include Google::Apis::Core::Hashable
      
        # The unified GoogleSQL-like schema of columns. The overall maximum number of
        # columns and nested columns is 10,000. The maximum nested depth is 15 levels.
        # Corresponds to the JSON property `columns`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1ColumnSchema>]
        attr_accessor :columns
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @columns = args[:columns] if args.key?(:columns)
        end
      end
      
      # A nested protocol buffer that represents a policy tag and all its descendants.
      class GoogleCloudDatacatalogV1SerializedPolicyTag
        include Google::Apis::Core::Hashable
      
        # Children of the policy tag, if any.
        # Corresponds to the JSON property `childPolicyTags`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SerializedPolicyTag>]
        attr_accessor :child_policy_tags
      
        # Description of the serialized policy tag. At most 2000 bytes when encoded in
        # UTF-8. If not set, defaults to an empty description.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Required. Display name of the policy tag. At most 200 bytes when encoded in
        # UTF-8.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Resource name of the policy tag. This field is ignored when calling `
        # ImportTaxonomies`.
        # Corresponds to the JSON property `policyTag`
        # @return [String]
        attr_accessor :policy_tag
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @child_policy_tags = args[:child_policy_tags] if args.key?(:child_policy_tags)
          @description = args[:description] if args.key?(:description)
          @display_name = args[:display_name] if args.key?(:display_name)
          @policy_tag = args[:policy_tag] if args.key?(:policy_tag)
        end
      end
      
      # A nested protocol buffer that represents a taxonomy and the hierarchy of its
      # policy tags. Used for taxonomy replacement, import, and export.
      class GoogleCloudDatacatalogV1SerializedTaxonomy
        include Google::Apis::Core::Hashable
      
        # A list of policy types that are activated per taxonomy.
        # Corresponds to the JSON property `activatedPolicyTypes`
        # @return [Array<String>]
        attr_accessor :activated_policy_types
      
        # Description of the serialized taxonomy. At most 2000 bytes when encoded in UTF-
        # 8. If not set, defaults to an empty description.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Required. Display name of the taxonomy. At most 200 bytes when encoded in UTF-
        # 8.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Top level policy tags associated with the taxonomy, if any.
        # Corresponds to the JSON property `policyTags`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SerializedPolicyTag>]
        attr_accessor :policy_tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activated_policy_types = args[:activated_policy_types] if args.key?(:activated_policy_types)
          @description = args[:description] if args.key?(:description)
          @display_name = args[:display_name] if args.key?(:display_name)
          @policy_tags = args[:policy_tags] if args.key?(:policy_tags)
        end
      end
      
      # Specification that applies to a Service resource. Valid only for entries with
      # the `SERVICE` type.
      class GoogleCloudDatacatalogV1ServiceSpec
        include Google::Apis::Core::Hashable
      
        # Specification that applies to Instance entries that are part of `
        # CLOUD_BIGTABLE` system. (user_specified_type)
        # Corresponds to the JSON property `cloudBigtableInstanceSpec`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1CloudBigtableInstanceSpec]
        attr_accessor :cloud_bigtable_instance_spec
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_bigtable_instance_spec = args[:cloud_bigtable_instance_spec] if args.key?(:cloud_bigtable_instance_spec)
        end
      end
      
      # Request message for SetConfig.
      class GoogleCloudDatacatalogV1SetConfigRequest
        include Google::Apis::Core::Hashable
      
        # Opt-in status for the UI switch to Dataplex Universal Catalog.
        # Corresponds to the JSON property `catalogUiExperience`
        # @return [String]
        attr_accessor :catalog_ui_experience
      
        # Opt-in status for the migration of Tag Templates to Dataplex Universal Catalog.
        # Corresponds to the JSON property `tagTemplateMigration`
        # @return [String]
        attr_accessor :tag_template_migration
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @catalog_ui_experience = args[:catalog_ui_experience] if args.key?(:catalog_ui_experience)
          @tag_template_migration = args[:tag_template_migration] if args.key?(:tag_template_migration)
        end
      end
      
      # Specification of a Spanner table.
      class GoogleCloudDatacatalogV1SpannerTableSpec
        include Google::Apis::Core::Hashable
      
        # Output only. The foreign keys of the table.
        # Corresponds to the JSON property `foreignKeys`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SpannerTableSpecSpannerForeignKey>]
        attr_accessor :foreign_keys
      
        # Specification of a Spanner primary key.
        # Corresponds to the JSON property `primaryKey`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SpannerTableSpecSpannerPrimaryKey]
        attr_accessor :primary_key
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @foreign_keys = args[:foreign_keys] if args.key?(:foreign_keys)
          @primary_key = args[:primary_key] if args.key?(:primary_key)
        end
      end
      
      # Specification of a Spanner foreign key.
      class GoogleCloudDatacatalogV1SpannerTableSpecSpannerForeignKey
        include Google::Apis::Core::Hashable
      
        # Output only. The ordered list of column mappings for this foreign key.
        # Corresponds to the JSON property `columnMappings`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SpannerTableSpecSpannerForeignKeyForeignKeyColumnMapping>]
        attr_accessor :column_mappings
      
        # Output only. The table name this foreign key referenced to. Format: `projects/`
        # PROJECT_ID`/locations/`LOCATION`/entryGroups/`ENTRY_GROUP_ID`/entries/`
        # ENTRY_ID``
        # Corresponds to the JSON property `entry`
        # @return [String]
        attr_accessor :entry
      
        # Output only. The constraint_name of the foreign key, for example,
        # FK_CustomerOrder.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column_mappings = args[:column_mappings] if args.key?(:column_mappings)
          @entry = args[:entry] if args.key?(:entry)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Column mapping for a Spanner foreign key.
      class GoogleCloudDatacatalogV1SpannerTableSpecSpannerForeignKeyForeignKeyColumnMapping
        include Google::Apis::Core::Hashable
      
        # Output only. The column in the current table that is part of the foreign key.
        # Corresponds to the JSON property `column`
        # @return [String]
        attr_accessor :column
      
        # Output only. The column in the referenced table that is part of the foreign
        # key.
        # Corresponds to the JSON property `referenceColumn`
        # @return [String]
        attr_accessor :reference_column
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
          @reference_column = args[:reference_column] if args.key?(:reference_column)
        end
      end
      
      # Specification of a Spanner primary key.
      class GoogleCloudDatacatalogV1SpannerTableSpecSpannerPrimaryKey
        include Google::Apis::Core::Hashable
      
        # Output only. Column names of the primary key.
        # Corresponds to the JSON property `columns`
        # @return [Array<String>]
        attr_accessor :columns
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @columns = args[:columns] if args.key?(:columns)
        end
      end
      
      # Specification that applies to entries that are part `SQL_DATABASE` system (
      # user_specified_type)
      class GoogleCloudDatacatalogV1SqlDatabaseSystemSpec
        include Google::Apis::Core::Hashable
      
        # Version of the database engine.
        # Corresponds to the JSON property `databaseVersion`
        # @return [String]
        attr_accessor :database_version
      
        # Host of the SQL database enum InstanceHost ` UNDEFINED = 0; SELF_HOSTED = 1;
        # CLOUD_SQL = 2; AMAZON_RDS = 3; AZURE_SQL = 4; ` Host of the enclousing
        # database instance.
        # Corresponds to the JSON property `instanceHost`
        # @return [String]
        attr_accessor :instance_host
      
        # SQL Database Engine. enum SqlEngine ` UNDEFINED = 0; MY_SQL = 1; POSTGRE_SQL =
        # 2; SQL_SERVER = 3; ` Engine of the enclosing database instance.
        # Corresponds to the JSON property `sqlEngine`
        # @return [String]
        attr_accessor :sql_engine
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database_version = args[:database_version] if args.key?(:database_version)
          @instance_host = args[:instance_host] if args.key?(:instance_host)
          @sql_engine = args[:sql_engine] if args.key?(:sql_engine)
        end
      end
      
      # Details the properties of the underlying storage.
      class GoogleCloudDatacatalogV1StorageProperties
        include Google::Apis::Core::Hashable
      
        # Patterns to identify a set of files for this fileset. Examples of a valid `
        # file_pattern`: * `gs://bucket_name/dir/*`: matches all files in the `
        # bucket_name/dir` directory * `gs://bucket_name/dir/**`: matches all files in
        # the `bucket_name/dir` and all subdirectories recursively * `gs://bucket_name/
        # file*`: matches files prefixed by `file` in `bucket_name` * `gs://bucket_name/?
        # ?.txt`: matches files with two characters followed by `.txt` in `bucket_name` *
        # `gs://bucket_name/[aeiou].txt`: matches files that contain a single vowel
        # character followed by `.txt` in `bucket_name` * `gs://bucket_name/[a-m].txt`:
        # matches files that contain `a`, `b`, ... or `m` followed by `.txt` in `
        # bucket_name` * `gs://bucket_name/a/*/b`: matches all files in `bucket_name`
        # that match the `a/*/b` pattern, such as `a/c/b`, `a/d/b` * `gs://
        # another_bucket/a.txt`: matches `gs://another_bucket/a.txt`
        # Corresponds to the JSON property `filePattern`
        # @return [Array<String>]
        attr_accessor :file_pattern
      
        # File type in MIME format, for example, `text/plain`.
        # Corresponds to the JSON property `fileType`
        # @return [String]
        attr_accessor :file_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_pattern = args[:file_pattern] if args.key?(:file_pattern)
          @file_type = args[:file_type] if args.key?(:file_type)
        end
      end
      
      # Timestamps associated with this resource in a particular system.
      class GoogleCloudDatacatalogV1SystemTimestamps
        include Google::Apis::Core::Hashable
      
        # Creation timestamp of the resource within the given system.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. Expiration timestamp of the resource within the given system.
        # Currently only applicable to BigQuery resources.
        # Corresponds to the JSON property `expireTime`
        # @return [String]
        attr_accessor :expire_time
      
        # Timestamp of the last modification of the resource or its metadata within a
        # given system. Note: Depending on the source system, not every modification
        # updates this timestamp. For example, BigQuery timestamps every metadata
        # modification but not data or permission changes.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @expire_time = args[:expire_time] if args.key?(:expire_time)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Normal BigQuery table specification.
      class GoogleCloudDatacatalogV1TableSpec
        include Google::Apis::Core::Hashable
      
        # Output only. If the table is date-sharded, that is, it matches the `[prefix]
        # YYYYMMDD` name pattern, this field is the Data Catalog resource name of the
        # date-sharded grouped entry. For example: `projects/`PROJECT_ID`/locations/`
        # LOCATION`/entrygroups/`ENTRY_GROUP_ID`/entries/`ENTRY_ID``. Otherwise, `
        # grouped_entry` is empty.
        # Corresponds to the JSON property `groupedEntry`
        # @return [String]
        attr_accessor :grouped_entry
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @grouped_entry = args[:grouped_entry] if args.key?(:grouped_entry)
        end
      end
      
      # Tags contain custom metadata and are attached to Data Catalog resources. Tags
      # conform with the specification of their tag template. See [Data Catalog IAM](
      # https://cloud.google.com/data-catalog/docs/concepts/iam) for information on
      # the permissions needed to create or view tags.
      class GoogleCloudDatacatalogV1Tag
        include Google::Apis::Core::Hashable
      
        # Resources like entry can have schemas associated with them. This scope allows
        # you to attach tags to an individual column based on that schema. To attach a
        # tag to a nested column, separate column names with a dot (`.`). Example: `
        # column.nested_column`.
        # Corresponds to the JSON property `column`
        # @return [String]
        attr_accessor :column
      
        # Output only. Denotes the transfer status of the Tag Template.
        # Corresponds to the JSON property `dataplexTransferStatus`
        # @return [String]
        attr_accessor :dataplex_transfer_status
      
        # Required. Maps the ID of a tag field to its value and additional information
        # about that field. Tag template defines valid field IDs. A tag must have at
        # least 1 field and at most 500 fields.
        # Corresponds to the JSON property `fields`
        # @return [Hash<String,Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1TagField>]
        attr_accessor :fields
      
        # Identifier. The resource name of the tag in URL format where tag ID is a
        # system-generated identifier. Note: The tag itself might not be stored in the
        # location specified in its name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. The resource name of the tag template this tag uses. Example: `
        # projects/`PROJECT_ID`/locations/`LOCATION`/tagTemplates/`TAG_TEMPLATE_ID``
        # This field cannot be modified after creation.
        # Corresponds to the JSON property `template`
        # @return [String]
        attr_accessor :template
      
        # Output only. The display name of the tag template.
        # Corresponds to the JSON property `templateDisplayName`
        # @return [String]
        attr_accessor :template_display_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
          @dataplex_transfer_status = args[:dataplex_transfer_status] if args.key?(:dataplex_transfer_status)
          @fields = args[:fields] if args.key?(:fields)
          @name = args[:name] if args.key?(:name)
          @template = args[:template] if args.key?(:template)
          @template_display_name = args[:template_display_name] if args.key?(:template_display_name)
        end
      end
      
      # Contains the value and additional information on a field within a Tag.
      class GoogleCloudDatacatalogV1TagField
        include Google::Apis::Core::Hashable
      
        # The value of a tag field with a boolean type.
        # Corresponds to the JSON property `boolValue`
        # @return [Boolean]
        attr_accessor :bool_value
        alias_method :bool_value?, :bool_value
      
        # Output only. The display name of this field.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # The value of a tag field with a double type.
        # Corresponds to the JSON property `doubleValue`
        # @return [Float]
        attr_accessor :double_value
      
        # An enum value.
        # Corresponds to the JSON property `enumValue`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1TagFieldEnumValue]
        attr_accessor :enum_value
      
        # Output only. The order of this field with respect to other fields in this tag.
        # Can be set by Tag. For example, a higher value can indicate a more important
        # field. The value can be negative. Multiple fields can have the same order, and
        # field orders within a tag don't have to be sequential.
        # Corresponds to the JSON property `order`
        # @return [Fixnum]
        attr_accessor :order
      
        # The value of a tag field with a rich text type. The maximum length is 10 MiB
        # as this value holds HTML descriptions including encoded images. The maximum
        # length of the text without images is 100 KiB.
        # Corresponds to the JSON property `richtextValue`
        # @return [String]
        attr_accessor :richtext_value
      
        # The value of a tag field with a string type. The maximum length is 2000 UTF-8
        # characters.
        # Corresponds to the JSON property `stringValue`
        # @return [String]
        attr_accessor :string_value
      
        # The value of a tag field with a timestamp type.
        # Corresponds to the JSON property `timestampValue`
        # @return [String]
        attr_accessor :timestamp_value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bool_value = args[:bool_value] if args.key?(:bool_value)
          @display_name = args[:display_name] if args.key?(:display_name)
          @double_value = args[:double_value] if args.key?(:double_value)
          @enum_value = args[:enum_value] if args.key?(:enum_value)
          @order = args[:order] if args.key?(:order)
          @richtext_value = args[:richtext_value] if args.key?(:richtext_value)
          @string_value = args[:string_value] if args.key?(:string_value)
          @timestamp_value = args[:timestamp_value] if args.key?(:timestamp_value)
        end
      end
      
      # An enum value.
      class GoogleCloudDatacatalogV1TagFieldEnumValue
        include Google::Apis::Core::Hashable
      
        # The display name of the enum value.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @display_name = args[:display_name] if args.key?(:display_name)
        end
      end
      
      # Wrapper containing Entry and information about Tags that should and should not
      # be attached to it.
      class GoogleCloudDatacatalogV1TaggedEntry
        include Google::Apis::Core::Hashable
      
        # Optional. Tags that should be deleted from the Data Catalog. Caller should
        # populate template name and column only.
        # Corresponds to the JSON property `absentTags`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1Tag>]
        attr_accessor :absent_tags
      
        # Optional. Tags that should be ingested into the Data Catalog. Caller should
        # populate template name, column and fields.
        # Corresponds to the JSON property `presentTags`
        # @return [Array<Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1Tag>]
        attr_accessor :present_tags
      
        # Entry metadata. A Data Catalog entry represents another resource in Google
        # Cloud Platform (such as a BigQuery dataset or a Pub/Sub topic) or outside of
        # it. You can use the `linked_resource` field in the entry resource to refer to
        # the original resource ID of the source system. An entry resource contains
        # resource details, for example, its schema. Additionally, you can attach
        # flexible metadata to an entry in the form of a Tag.
        # Corresponds to the JSON property `v1Entry`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1Entry]
        attr_accessor :v1_entry
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @absent_tags = args[:absent_tags] if args.key?(:absent_tags)
          @present_tags = args[:present_tags] if args.key?(:present_tags)
          @v1_entry = args[:v1_entry] if args.key?(:v1_entry)
        end
      end
      
      # A taxonomy is a collection of hierarchical policy tags that classify data
      # along a common axis. For example, a "data sensitivity" taxonomy might contain
      # the following policy tags: ``` + PII + Account number + Age + SSN + Zipcode +
      # Financials + Revenue ``` A "data origin" taxonomy might contain the following
      # policy tags: ``` + User data + Employee data + Partner data + Public data ```
      class GoogleCloudDatacatalogV1Taxonomy
        include Google::Apis::Core::Hashable
      
        # Optional. A list of policy types that are activated for this taxonomy. If not
        # set, defaults to an empty list.
        # Corresponds to the JSON property `activatedPolicyTypes`
        # @return [Array<String>]
        attr_accessor :activated_policy_types
      
        # Optional. Description of this taxonomy. If not set, defaults to empty. The
        # description must contain only Unicode characters, tabs, newlines, carriage
        # returns, and page breaks, and be at most 2000 bytes long when encoded in UTF-8.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Required. User-defined name of this taxonomy. The name can't start or end with
        # spaces, must contain only Unicode letters, numbers, underscores, dashes, and
        # spaces, and be at most 200 bytes long when encoded in UTF-8. The taxonomy
        # display name must be unique within an organization.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Identifier. Resource name of this taxonomy in URL format. Note: Policy tag
        # manager generates unique taxonomy IDs.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. Number of policy tags in this taxonomy.
        # Corresponds to the JSON property `policyTagCount`
        # @return [Fixnum]
        attr_accessor :policy_tag_count
      
        # The source system of the Taxonomy.
        # Corresponds to the JSON property `service`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1TaxonomyService]
        attr_accessor :service
      
        # Timestamps associated with this resource in a particular system.
        # Corresponds to the JSON property `taxonomyTimestamps`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1SystemTimestamps]
        attr_accessor :taxonomy_timestamps
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activated_policy_types = args[:activated_policy_types] if args.key?(:activated_policy_types)
          @description = args[:description] if args.key?(:description)
          @display_name = args[:display_name] if args.key?(:display_name)
          @name = args[:name] if args.key?(:name)
          @policy_tag_count = args[:policy_tag_count] if args.key?(:policy_tag_count)
          @service = args[:service] if args.key?(:service)
          @taxonomy_timestamps = args[:taxonomy_timestamps] if args.key?(:taxonomy_timestamps)
        end
      end
      
      # The source system of the Taxonomy.
      class GoogleCloudDatacatalogV1TaxonomyService
        include Google::Apis::Core::Hashable
      
        # The service agent for the service.
        # Corresponds to the JSON property `identity`
        # @return [String]
        attr_accessor :identity
      
        # The Google Cloud service name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @identity = args[:identity] if args.key?(:identity)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # The set of all usage signals that Data Catalog stores. Note: Usually, these
      # signals are updated daily. In rare cases, an update may fail but will be
      # performed again on the next day.
      class GoogleCloudDatacatalogV1UsageSignal
        include Google::Apis::Core::Hashable
      
        # Common usage statistics over each of the predefined time ranges. Supported
        # time ranges are ``"24H", "7D", "30D", "Lifetime"``.
        # Corresponds to the JSON property `commonUsageWithinTimeRange`
        # @return [Hash<String,Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1CommonUsageStats>]
        attr_accessor :common_usage_within_time_range
      
        # Favorite count in the source system.
        # Corresponds to the JSON property `favoriteCount`
        # @return [Fixnum]
        attr_accessor :favorite_count
      
        # The end timestamp of the duration of usage statistics.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Output only. BigQuery usage statistics over each of the predefined time ranges.
        # Supported time ranges are ``"24H", "7D", "30D"``.
        # Corresponds to the JSON property `usageWithinTimeRange`
        # @return [Hash<String,Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1UsageStats>]
        attr_accessor :usage_within_time_range
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @common_usage_within_time_range = args[:common_usage_within_time_range] if args.key?(:common_usage_within_time_range)
          @favorite_count = args[:favorite_count] if args.key?(:favorite_count)
          @update_time = args[:update_time] if args.key?(:update_time)
          @usage_within_time_range = args[:usage_within_time_range] if args.key?(:usage_within_time_range)
        end
      end
      
      # Detailed statistics on the entry's usage. Usage statistics have the following
      # limitations: - Only BigQuery tables have them. - They only include BigQuery
      # query jobs. - They might be underestimated because wildcard table references
      # are not yet counted. For more information, see [Querying multiple tables using
      # a wildcard table] (https://cloud.google.com/bigquery/docs/querying-wildcard-
      # tables)
      class GoogleCloudDatacatalogV1UsageStats
        include Google::Apis::Core::Hashable
      
        # The number of cancelled attempts to use the underlying entry.
        # Corresponds to the JSON property `totalCancellations`
        # @return [Float]
        attr_accessor :total_cancellations
      
        # The number of successful uses of the underlying entry.
        # Corresponds to the JSON property `totalCompletions`
        # @return [Float]
        attr_accessor :total_completions
      
        # Total time spent only on successful uses, in milliseconds.
        # Corresponds to the JSON property `totalExecutionTimeForCompletionsMillis`
        # @return [Float]
        attr_accessor :total_execution_time_for_completions_millis
      
        # The number of failed attempts to use the underlying entry.
        # Corresponds to the JSON property `totalFailures`
        # @return [Float]
        attr_accessor :total_failures
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @total_cancellations = args[:total_cancellations] if args.key?(:total_cancellations)
          @total_completions = args[:total_completions] if args.key?(:total_completions)
          @total_execution_time_for_completions_millis = args[:total_execution_time_for_completions_millis] if args.key?(:total_execution_time_for_completions_millis)
          @total_failures = args[:total_failures] if args.key?(:total_failures)
        end
      end
      
      # Specification for vertex dataset resources.
      class GoogleCloudDatacatalogV1VertexDatasetSpec
        include Google::Apis::Core::Hashable
      
        # The number of DataItems in this Dataset. Only apply for non-structured Dataset.
        # Corresponds to the JSON property `dataItemCount`
        # @return [Fixnum]
        attr_accessor :data_item_count
      
        # Type of the dataset.
        # Corresponds to the JSON property `dataType`
        # @return [String]
        attr_accessor :data_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_item_count = args[:data_item_count] if args.key?(:data_item_count)
          @data_type = args[:data_type] if args.key?(:data_type)
        end
      end
      
      # Detail description of the source information of a Vertex model.
      class GoogleCloudDatacatalogV1VertexModelSourceInfo
        include Google::Apis::Core::Hashable
      
        # If this Model is copy of another Model. If true then source_type pertains to
        # the original.
        # Corresponds to the JSON property `copy`
        # @return [Boolean]
        attr_accessor :copy
        alias_method :copy?, :copy
      
        # Type of the model source.
        # Corresponds to the JSON property `sourceType`
        # @return [String]
        attr_accessor :source_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @copy = args[:copy] if args.key?(:copy)
          @source_type = args[:source_type] if args.key?(:source_type)
        end
      end
      
      # Specification for vertex model resources.
      class GoogleCloudDatacatalogV1VertexModelSpec
        include Google::Apis::Core::Hashable
      
        # URI of the Docker image to be used as the custom container for serving
        # predictions.
        # Corresponds to the JSON property `containerImageUri`
        # @return [String]
        attr_accessor :container_image_uri
      
        # User provided version aliases so that a model version can be referenced via
        # alias
        # Corresponds to the JSON property `versionAliases`
        # @return [Array<String>]
        attr_accessor :version_aliases
      
        # The description of this version.
        # Corresponds to the JSON property `versionDescription`
        # @return [String]
        attr_accessor :version_description
      
        # The version ID of the model.
        # Corresponds to the JSON property `versionId`
        # @return [String]
        attr_accessor :version_id
      
        # Detail description of the source information of a Vertex model.
        # Corresponds to the JSON property `vertexModelSourceInfo`
        # @return [Google::Apis::DatacatalogV1::GoogleCloudDatacatalogV1VertexModelSourceInfo]
        attr_accessor :vertex_model_source_info
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @container_image_uri = args[:container_image_uri] if args.key?(:container_image_uri)
          @version_aliases = args[:version_aliases] if args.key?(:version_aliases)
          @version_description = args[:version_description] if args.key?(:version_description)
          @version_id = args[:version_id] if args.key?(:version_id)
          @vertex_model_source_info = args[:vertex_model_source_info] if args.key?(:vertex_model_source_info)
        end
      end
      
      # Table view specification.
      class GoogleCloudDatacatalogV1ViewSpec
        include Google::Apis::Core::Hashable
      
        # Output only. The query that defines the table view.
        # Corresponds to the JSON property `viewQuery`
        # @return [String]
        attr_accessor :view_query
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @view_query = args[:view_query] if args.key?(:view_query)
        end
      end
      
      # An Identity and Access Management (IAM) policy, which specifies access
      # controls for Google Cloud resources. A `Policy` is a collection of `bindings`.
      # A `binding` binds one or more `members`, or principals, to a single `role`.
      # Principals can be user accounts, service accounts, Google groups, and domains (
      # such as G Suite). A `role` is a named list of permissions; each `role` can be
      # an IAM predefined role or a user-created custom role. For some types of Google
      # Cloud resources, a `binding` can also specify a `condition`, which is a
      # logical expression that allows access to a resource only if the expression
      # evaluates to `true`. A condition can add constraints based on attributes of
      # the request, the resource, or both. To learn which resources support
      # conditions in their IAM policies, see the [IAM documentation](https://cloud.
      # google.com/iam/help/conditions/resource-policies). **JSON example:** ``` ` "
      # bindings": [ ` "role": "roles/resourcemanager.organizationAdmin", "members": [
      # "user:mike@example.com", "group:admins@example.com", "domain:google.com", "
      # serviceAccount:my-project-id@appspot.gserviceaccount.com" ] `, ` "role": "
      # roles/resourcemanager.organizationViewer", "members": [ "user:eve@example.com"
      # ], "condition": ` "title": "expirable access", "description": "Does not grant
      # access after Sep 2020", "expression": "request.time < timestamp('2020-10-01T00:
      # 00:00.000Z')", ` ` ], "etag": "BwWWja0YfJA=", "version": 3 ` ``` **YAML
      # example:** ``` bindings: - members: - user:mike@example.com - group:admins@
      # example.com - domain:google.com - serviceAccount:my-project-id@appspot.
      # gserviceaccount.com role: roles/resourcemanager.organizationAdmin - members: -
      # user:eve@example.com role: roles/resourcemanager.organizationViewer condition:
      # title: expirable access description: Does not grant access after Sep 2020
      # expression: request.time < timestamp('2020-10-01T00:00:00.000Z') etag:
      # BwWWja0YfJA= version: 3 ``` For a description of IAM and its features, see the
      # [IAM documentation](https://cloud.google.com/iam/docs/).
      class Policy
        include Google::Apis::Core::Hashable
      
        # Associates a list of `members`, or principals, with a `role`. Optionally, may
        # specify a `condition` that determines how and when the `bindings` are applied.
        # Each of the `bindings` must contain at least one principal. The `bindings` in
        # a `Policy` can refer to up to 1,500 principals; up to 250 of these principals
        # can be Google groups. Each occurrence of a principal counts towards these
        # limits. For example, if the `bindings` grant 50 different roles to `user:alice@
        # example.com`, and not to any other principal, then you can add another 1,450
        # principals to the `bindings` in the `Policy`.
        # Corresponds to the JSON property `bindings`
        # @return [Array<Google::Apis::DatacatalogV1::Binding>]
        attr_accessor :bindings
      
        # `etag` is used for optimistic concurrency control as a way to help prevent
        # simultaneous updates of a policy from overwriting each other. It is strongly
        # suggested that systems make use of the `etag` in the read-modify-write cycle
        # to perform policy updates in order to avoid race conditions: An `etag` is
        # returned in the response to `getIamPolicy`, and systems are expected to put
        # that etag in the request to `setIamPolicy` to ensure that their change will be
        # applied to the same version of the policy. **Important:** If you use IAM
        # Conditions, you must include the `etag` field whenever you call `setIamPolicy`.
        # If you omit this field, then IAM allows you to overwrite a version `3` policy
        # with a version `1` policy, and all of the conditions in the version `3` policy
        # are lost.
        # Corresponds to the JSON property `etag`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :etag
      
        # Specifies the format of the policy. Valid values are `0`, `1`, and `3`.
        # Requests that specify an invalid value are rejected. Any operation that
        # affects conditional role bindings must specify version `3`. This requirement
        # applies to the following operations: * Getting a policy that includes a
        # conditional role binding * Adding a conditional role binding to a policy *
        # Changing a conditional role binding in a policy * Removing any role binding,
        # with or without a condition, from a policy that includes conditions **
        # Important:** If you use IAM Conditions, you must include the `etag` field
        # whenever you call `setIamPolicy`. If you omit this field, then IAM allows you
        # to overwrite a version `3` policy with a version `1` policy, and all of the
        # conditions in the version `3` policy are lost. If a policy does not include
        # any conditions, operations on that policy may specify any valid version or
        # leave the field unset. To learn which resources support conditions in their
        # IAM policies, see the [IAM documentation](https://cloud.google.com/iam/help/
        # conditions/resource-policies).
        # Corresponds to the JSON property `version`
        # @return [Fixnum]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bindings = args[:bindings] if args.key?(:bindings)
          @etag = args[:etag] if args.key?(:etag)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Request message for `SetIamPolicy` method.
      class SetIamPolicyRequest
        include Google::Apis::Core::Hashable
      
        # An Identity and Access Management (IAM) policy, which specifies access
        # controls for Google Cloud resources. A `Policy` is a collection of `bindings`.
        # A `binding` binds one or more `members`, or principals, to a single `role`.
        # Principals can be user accounts, service accounts, Google groups, and domains (
        # such as G Suite). A `role` is a named list of permissions; each `role` can be
        # an IAM predefined role or a user-created custom role. For some types of Google
        # Cloud resources, a `binding` can also specify a `condition`, which is a
        # logical expression that allows access to a resource only if the expression
        # evaluates to `true`. A condition can add constraints based on attributes of
        # the request, the resource, or both. To learn which resources support
        # conditions in their IAM policies, see the [IAM documentation](https://cloud.
        # google.com/iam/help/conditions/resource-policies). **JSON example:** ``` ` "
        # bindings": [ ` "role": "roles/resourcemanager.organizationAdmin", "members": [
        # "user:mike@example.com", "group:admins@example.com", "domain:google.com", "
        # serviceAccount:my-project-id@appspot.gserviceaccount.com" ] `, ` "role": "
        # roles/resourcemanager.organizationViewer", "members": [ "user:eve@example.com"
        # ], "condition": ` "title": "expirable access", "description": "Does not grant
        # access after Sep 2020", "expression": "request.time < timestamp('2020-10-01T00:
        # 00:00.000Z')", ` ` ], "etag": "BwWWja0YfJA=", "version": 3 ` ``` **YAML
        # example:** ``` bindings: - members: - user:mike@example.com - group:admins@
        # example.com - domain:google.com - serviceAccount:my-project-id@appspot.
        # gserviceaccount.com role: roles/resourcemanager.organizationAdmin - members: -
        # user:eve@example.com role: roles/resourcemanager.organizationViewer condition:
        # title: expirable access description: Does not grant access after Sep 2020
        # expression: request.time < timestamp('2020-10-01T00:00:00.000Z') etag:
        # BwWWja0YfJA= version: 3 ``` For a description of IAM and its features, see the
        # [IAM documentation](https://cloud.google.com/iam/docs/).
        # Corresponds to the JSON property `policy`
        # @return [Google::Apis::DatacatalogV1::Policy]
        attr_accessor :policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy = args[:policy] if args.key?(:policy)
        end
      end
      
      # The `Status` type defines a logical error model that is suitable for different
      # programming environments, including REST APIs and RPC APIs. It is used by [
      # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
      # data: error code, error message, and error details. You can find out more
      # about this error model and how to work with it in the [API Design Guide](https:
      # //cloud.google.com/apis/design/errors).
      class Status
        include Google::Apis::Core::Hashable
      
        # The status code, which should be an enum value of google.rpc.Code.
        # Corresponds to the JSON property `code`
        # @return [Fixnum]
        attr_accessor :code
      
        # A list of messages that carry the error details. There is a common set of
        # message types for APIs to use.
        # Corresponds to the JSON property `details`
        # @return [Array<Hash<String,Object>>]
        attr_accessor :details
      
        # A developer-facing error message, which should be in English. Any user-facing
        # error message should be localized and sent in the google.rpc.Status.details
        # field, or localized by the client.
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code = args[:code] if args.key?(:code)
          @details = args[:details] if args.key?(:details)
          @message = args[:message] if args.key?(:message)
        end
      end
      
      # Request message for `TestIamPermissions` method.
      class TestIamPermissionsRequest
        include Google::Apis::Core::Hashable
      
        # The set of permissions to check for the `resource`. Permissions with wildcards
        # (such as `*` or `storage.*`) are not allowed. For more information see [IAM
        # Overview](https://cloud.google.com/iam/docs/overview#permissions).
        # Corresponds to the JSON property `permissions`
        # @return [Array<String>]
        attr_accessor :permissions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @permissions = args[:permissions] if args.key?(:permissions)
        end
      end
      
      # Response message for `TestIamPermissions` method.
      class TestIamPermissionsResponse
        include Google::Apis::Core::Hashable
      
        # A subset of `TestPermissionsRequest.permissions` that the caller is allowed.
        # Corresponds to the JSON property `permissions`
        # @return [Array<String>]
        attr_accessor :permissions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @permissions = args[:permissions] if args.key?(:permissions)
        end
      end
    end
  end
end
