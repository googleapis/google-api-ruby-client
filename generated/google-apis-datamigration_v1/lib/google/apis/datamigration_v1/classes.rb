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
    module DatamigrationV1
      
      # Specifies required connection parameters, and the parameters required to
      # create an AlloyDB destination cluster.
      class AlloyDbConnectionProfile
        include Google::Apis::Core::Hashable
      
        # Required. The AlloyDB cluster ID that this connection profile is associated
        # with.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # Settings for creating an AlloyDB cluster.
        # Corresponds to the JSON property `settings`
        # @return [Google::Apis::DatamigrationV1::AlloyDbSettings]
        attr_accessor :settings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @settings = args[:settings] if args.key?(:settings)
        end
      end
      
      # Settings for creating an AlloyDB cluster.
      class AlloyDbSettings
        include Google::Apis::Core::Hashable
      
        # Optional. The database engine major version. This is an optional field. If a
        # database version is not supplied at cluster creation time, then a default
        # database version will be used.
        # Corresponds to the JSON property `databaseVersion`
        # @return [String]
        attr_accessor :database_version
      
        # EncryptionConfig describes the encryption config of a cluster that is
        # encrypted with a CMEK (customer-managed encryption key).
        # Corresponds to the JSON property `encryptionConfig`
        # @return [Google::Apis::DatamigrationV1::EncryptionConfig]
        attr_accessor :encryption_config
      
        # The username/password for a database user. Used for specifying initial users
        # at cluster creation time.
        # Corresponds to the JSON property `initialUser`
        # @return [Google::Apis::DatamigrationV1::UserPassword]
        attr_accessor :initial_user
      
        # Labels for the AlloyDB cluster created by DMS. An object containing a list of '
        # key', 'value' pairs.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Settings for the cluster's primary instance
        # Corresponds to the JSON property `primaryInstanceSettings`
        # @return [Google::Apis::DatamigrationV1::PrimaryInstanceSettings]
        attr_accessor :primary_instance_settings
      
        # Required. The resource link for the VPC network in which cluster resources are
        # created and from which they are accessible via Private IP. The network must
        # belong to the same project as the cluster. It is specified in the form: "
        # projects/`project_number`/global/networks/`network_id`". This is required to
        # create a cluster.
        # Corresponds to the JSON property `vpcNetwork`
        # @return [String]
        attr_accessor :vpc_network
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database_version = args[:database_version] if args.key?(:database_version)
          @encryption_config = args[:encryption_config] if args.key?(:encryption_config)
          @initial_user = args[:initial_user] if args.key?(:initial_user)
          @labels = args[:labels] if args.key?(:labels)
          @primary_instance_settings = args[:primary_instance_settings] if args.key?(:primary_instance_settings)
          @vpc_network = args[:vpc_network] if args.key?(:vpc_network)
        end
      end
      
      # Request message for 'ApplyConversionWorkspace' request.
      class ApplyConversionWorkspaceRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Specifies whether the conversion workspace is to be committed
        # automatically after the apply.
        # Corresponds to the JSON property `autoCommit`
        # @return [Boolean]
        attr_accessor :auto_commit
        alias_method :auto_commit?, :auto_commit
      
        # Optional. Fully qualified (Uri) name of the destination connection profile.
        # Corresponds to the JSON property `connectionProfile`
        # @return [String]
        attr_accessor :connection_profile
      
        # Optional. Only validates the apply process, but doesn't change the destination
        # database. Only works for PostgreSQL destination connection profile.
        # Corresponds to the JSON property `dryRun`
        # @return [Boolean]
        attr_accessor :dry_run
        alias_method :dry_run?, :dry_run
      
        # Optional. Filter which entities to apply. Leaving this field empty will apply
        # all of the entities. Supports Google AIP 160 based filtering.
        # Corresponds to the JSON property `filter`
        # @return [String]
        attr_accessor :filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_commit = args[:auto_commit] if args.key?(:auto_commit)
          @connection_profile = args[:connection_profile] if args.key?(:connection_profile)
          @dry_run = args[:dry_run] if args.key?(:dry_run)
          @filter = args[:filter] if args.key?(:filter)
        end
      end
      
      # Apply a hash function on the value.
      class ApplyHash
        include Google::Apis::Core::Hashable
      
        # A generic empty message that you can re-use to avoid defining duplicated empty
        # messages in your APIs. A typical example is to use it as the request or the
        # response type of an API method. For instance: service Foo ` rpc Bar(google.
        # protobuf.Empty) returns (google.protobuf.Empty); `
        # Corresponds to the JSON property `uuidFromBytes`
        # @return [Google::Apis::DatamigrationV1::Empty]
        attr_accessor :uuid_from_bytes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uuid_from_bytes = args[:uuid_from_bytes] if args.key?(:uuid_from_bytes)
        end
      end
      
      # Details regarding an Apply background job.
      class ApplyJobDetails
        include Google::Apis::Core::Hashable
      
        # Output only. The connection profile which was used for the apply job.
        # Corresponds to the JSON property `connectionProfile`
        # @return [String]
        attr_accessor :connection_profile
      
        # Output only. AIP-160 based filter used to specify the entities to apply
        # Corresponds to the JSON property `filter`
        # @return [String]
        attr_accessor :filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @connection_profile = args[:connection_profile] if args.key?(:connection_profile)
          @filter = args[:filter] if args.key?(:filter)
        end
      end
      
      # Set to a specific value (value is converted to fit the target data type)
      class AssignSpecificValue
        include Google::Apis::Core::Hashable
      
        # Required. Specific value to be assigned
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
      
      # Specifies the audit configuration for a service. The configuration determines
      # which permission types are logged, and what identities, if any, are exempted
      # from logging. An AuditConfig must have one or more AuditLogConfigs. If there
      # are AuditConfigs for both `allServices` and a specific service, the union of
      # the two AuditConfigs is used for that service: the log_types specified in each
      # AuditConfig are enabled, and the exempted_members in each AuditLogConfig are
      # exempted. Example Policy with multiple AuditConfigs: ` "audit_configs": [ ` "
      # service": "allServices", "audit_log_configs": [ ` "log_type": "DATA_READ", "
      # exempted_members": [ "user:jose@example.com" ] `, ` "log_type": "DATA_WRITE" `,
      # ` "log_type": "ADMIN_READ" ` ] `, ` "service": "sampleservice.googleapis.com",
      # "audit_log_configs": [ ` "log_type": "DATA_READ" `, ` "log_type": "DATA_WRITE"
      # , "exempted_members": [ "user:aliya@example.com" ] ` ] ` ] ` For sampleservice,
      # this policy enables DATA_READ, DATA_WRITE and ADMIN_READ logging. It also
      # exempts `jose@example.com` from DATA_READ logging, and `aliya@example.com`
      # from DATA_WRITE logging.
      class AuditConfig
        include Google::Apis::Core::Hashable
      
        # The configuration for logging of each type of permission.
        # Corresponds to the JSON property `auditLogConfigs`
        # @return [Array<Google::Apis::DatamigrationV1::AuditLogConfig>]
        attr_accessor :audit_log_configs
      
        # Specifies a service that will be enabled for audit logging. For example, `
        # storage.googleapis.com`, `cloudsql.googleapis.com`. `allServices` is a special
        # value that covers all services.
        # Corresponds to the JSON property `service`
        # @return [String]
        attr_accessor :service
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @audit_log_configs = args[:audit_log_configs] if args.key?(:audit_log_configs)
          @service = args[:service] if args.key?(:service)
        end
      end
      
      # Provides the configuration for logging a type of permissions. Example: ` "
      # audit_log_configs": [ ` "log_type": "DATA_READ", "exempted_members": [ "user:
      # jose@example.com" ] `, ` "log_type": "DATA_WRITE" ` ] ` This enables '
      # DATA_READ' and 'DATA_WRITE' logging, while exempting jose@example.com from
      # DATA_READ logging.
      class AuditLogConfig
        include Google::Apis::Core::Hashable
      
        # Specifies the identities that do not cause logging for this type of permission.
        # Follows the same format of Binding.members.
        # Corresponds to the JSON property `exemptedMembers`
        # @return [Array<String>]
        attr_accessor :exempted_members
      
        # The log type that this config enables.
        # Corresponds to the JSON property `logType`
        # @return [String]
        attr_accessor :log_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @exempted_members = args[:exempted_members] if args.key?(:exempted_members)
          @log_type = args[:log_type] if args.key?(:log_type)
        end
      end
      
      # AuthorizedNetwork contains metadata for an authorized network.
      class AuthorizedNetwork
        include Google::Apis::Core::Hashable
      
        # Optional. CIDR range for one authorzied network of the instance.
        # Corresponds to the JSON property `cidrRange`
        # @return [String]
        attr_accessor :cidr_range
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cidr_range = args[:cidr_range] if args.key?(:cidr_range)
        end
      end
      
      # Execution log of a background job.
      class BackgroundJobLogEntry
        include Google::Apis::Core::Hashable
      
        # Details regarding an Apply background job.
        # Corresponds to the JSON property `applyJobDetails`
        # @return [Google::Apis::DatamigrationV1::ApplyJobDetails]
        attr_accessor :apply_job_details
      
        # Output only. Job completion comment, such as how many entities were seeded,
        # how many warnings were found during conversion, and similar information.
        # Corresponds to the JSON property `completionComment`
        # @return [String]
        attr_accessor :completion_comment
      
        # Output only. Job completion state, i.e. the final state after the job
        # completed.
        # Corresponds to the JSON property `completionState`
        # @return [String]
        attr_accessor :completion_state
      
        # Details regarding a Convert background job.
        # Corresponds to the JSON property `convertJobDetails`
        # @return [Google::Apis::DatamigrationV1::ConvertJobDetails]
        attr_accessor :convert_job_details
      
        # The timestamp when the background job was finished.
        # Corresponds to the JSON property `finishTime`
        # @return [String]
        attr_accessor :finish_time
      
        # The background job log entry ID.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Details regarding an Import Rules background job.
        # Corresponds to the JSON property `importRulesJobDetails`
        # @return [Google::Apis::DatamigrationV1::ImportRulesJobDetails]
        attr_accessor :import_rules_job_details
      
        # The type of job that was executed.
        # Corresponds to the JSON property `jobType`
        # @return [String]
        attr_accessor :job_type
      
        # Output only. Whether the client requested the conversion workspace to be
        # committed after a successful completion of the job.
        # Corresponds to the JSON property `requestAutocommit`
        # @return [Boolean]
        attr_accessor :request_autocommit
        alias_method :request_autocommit?, :request_autocommit
      
        # Details regarding a Seed background job.
        # Corresponds to the JSON property `seedJobDetails`
        # @return [Google::Apis::DatamigrationV1::SeedJobDetails]
        attr_accessor :seed_job_details
      
        # The timestamp when the background job was started.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apply_job_details = args[:apply_job_details] if args.key?(:apply_job_details)
          @completion_comment = args[:completion_comment] if args.key?(:completion_comment)
          @completion_state = args[:completion_state] if args.key?(:completion_state)
          @convert_job_details = args[:convert_job_details] if args.key?(:convert_job_details)
          @finish_time = args[:finish_time] if args.key?(:finish_time)
          @id = args[:id] if args.key?(:id)
          @import_rules_job_details = args[:import_rules_job_details] if args.key?(:import_rules_job_details)
          @job_type = args[:job_type] if args.key?(:job_type)
          @request_autocommit = args[:request_autocommit] if args.key?(:request_autocommit)
          @seed_job_details = args[:seed_job_details] if args.key?(:seed_job_details)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # Describes violations in a client request. This error type focuses on the
      # syntactic aspects of the request.
      class BadRequest
        include Google::Apis::Core::Hashable
      
        # Describes all violations in a client request.
        # Corresponds to the JSON property `fieldViolations`
        # @return [Array<Google::Apis::DatamigrationV1::FieldViolation>]
        attr_accessor :field_violations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @field_violations = args[:field_violations] if args.key?(:field_violations)
        end
      end
      
      # Configuration to use Binary Log Parser CDC technique.
      class BinaryLogParser
        include Google::Apis::Core::Hashable
      
        # Configuration to specify the Oracle directories to access the log files.
        # Corresponds to the JSON property `logFileDirectories`
        # @return [Google::Apis::DatamigrationV1::LogFileDirectories]
        attr_accessor :log_file_directories
      
        # Configuration to use Oracle ASM to access the log files.
        # Corresponds to the JSON property `oracleAsmLogFileAccess`
        # @return [Google::Apis::DatamigrationV1::OracleAsmLogFileAccess]
        attr_accessor :oracle_asm_log_file_access
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @log_file_directories = args[:log_file_directories] if args.key?(:log_file_directories)
          @oracle_asm_log_file_access = args[:oracle_asm_log_file_access] if args.key?(:oracle_asm_log_file_access)
        end
      end
      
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
        # @return [Google::Apis::DatamigrationV1::Expr]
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
      
      # The request message for Operations.CancelOperation.
      class CancelOperationRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Specifies required connection parameters, and, optionally, the parameters
      # required to create a Cloud SQL destination database instance.
      class CloudSqlConnectionProfile
        include Google::Apis::Core::Hashable
      
        # Output only. The Cloud SQL database instance's additional (outgoing) public IP.
        # Used when the Cloud SQL database availability type is REGIONAL (i.e. multiple
        # zones / highly available).
        # Corresponds to the JSON property `additionalPublicIp`
        # @return [String]
        attr_accessor :additional_public_ip
      
        # Output only. The Cloud SQL instance ID that this connection profile is
        # associated with.
        # Corresponds to the JSON property `cloudSqlId`
        # @return [String]
        attr_accessor :cloud_sql_id
      
        # Output only. The Cloud SQL database instance's private IP.
        # Corresponds to the JSON property `privateIp`
        # @return [String]
        attr_accessor :private_ip
      
        # Output only. The Cloud SQL database instance's public IP.
        # Corresponds to the JSON property `publicIp`
        # @return [String]
        attr_accessor :public_ip
      
        # Settings for creating a Cloud SQL database instance.
        # Corresponds to the JSON property `settings`
        # @return [Google::Apis::DatamigrationV1::CloudSqlSettings]
        attr_accessor :settings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @additional_public_ip = args[:additional_public_ip] if args.key?(:additional_public_ip)
          @cloud_sql_id = args[:cloud_sql_id] if args.key?(:cloud_sql_id)
          @private_ip = args[:private_ip] if args.key?(:private_ip)
          @public_ip = args[:public_ip] if args.key?(:public_ip)
          @settings = args[:settings] if args.key?(:settings)
        end
      end
      
      # Settings for creating a Cloud SQL database instance.
      class CloudSqlSettings
        include Google::Apis::Core::Hashable
      
        # The activation policy specifies when the instance is activated; it is
        # applicable only when the instance state is 'RUNNABLE'. Valid values: 'ALWAYS':
        # The instance is on, and remains so even in the absence of connection requests.
        # `NEVER`: The instance is off; it is not activated, even if a connection
        # request arrives.
        # Corresponds to the JSON property `activationPolicy`
        # @return [String]
        attr_accessor :activation_policy
      
        # [default: ON] If you enable this setting, Cloud SQL checks your available
        # storage every 30 seconds. If the available storage falls below a threshold
        # size, Cloud SQL automatically adds additional storage capacity. If the
        # available storage repeatedly falls below the threshold size, Cloud SQL
        # continues to add storage until it reaches the maximum of 30 TB.
        # Corresponds to the JSON property `autoStorageIncrease`
        # @return [Boolean]
        attr_accessor :auto_storage_increase
        alias_method :auto_storage_increase?, :auto_storage_increase
      
        # Optional. Availability type. Potential values: * `ZONAL`: The instance serves
        # data from only one zone. Outages in that zone affect data availability. * `
        # REGIONAL`: The instance can serve data from more than one zone in a region (it
        # is highly available).
        # Corresponds to the JSON property `availabilityType`
        # @return [String]
        attr_accessor :availability_type
      
        # The KMS key name used for the csql instance.
        # Corresponds to the JSON property `cmekKeyName`
        # @return [String]
        attr_accessor :cmek_key_name
      
        # The Cloud SQL default instance level collation.
        # Corresponds to the JSON property `collation`
        # @return [String]
        attr_accessor :collation
      
        # Data cache is an optional feature available for Cloud SQL for MySQL Enterprise
        # Plus edition only. For more information on data cache, see [Data cache
        # overview](https://cloud.google.com/sql/help/mysql-data-cache) in Cloud SQL
        # documentation.
        # Corresponds to the JSON property `dataCacheConfig`
        # @return [Google::Apis::DatamigrationV1::DataCacheConfig]
        attr_accessor :data_cache_config
      
        # Optional. Provisioned number of I/O operations per second for the data disk.
        # This field is only used for hyperdisk-balanced disk types.
        # Corresponds to the JSON property `dataDiskProvisionedIops`
        # @return [Fixnum]
        attr_accessor :data_disk_provisioned_iops
      
        # Optional. Provisioned throughput measured in MiB per second for the data disk.
        # This field is only used for hyperdisk-balanced disk types.
        # Corresponds to the JSON property `dataDiskProvisionedThroughput`
        # @return [Fixnum]
        attr_accessor :data_disk_provisioned_throughput
      
        # The storage capacity available to the database, in GB. The minimum (and
        # default) size is 10GB.
        # Corresponds to the JSON property `dataDiskSizeGb`
        # @return [Fixnum]
        attr_accessor :data_disk_size_gb
      
        # The type of storage: `PD_SSD` (default) or `PD_HDD` or `HYPERDISK_BALANCED`.
        # Corresponds to the JSON property `dataDiskType`
        # @return [String]
        attr_accessor :data_disk_type
      
        # The database flags passed to the Cloud SQL instance at startup. An object
        # containing a list of "key": value pairs. Example: ` "name": "wrench", "mass": "
        # 1.3kg", "count": "3" `.
        # Corresponds to the JSON property `databaseFlags`
        # @return [Hash<String,String>]
        attr_accessor :database_flags
      
        # The database engine type and version. Deprecated. Use database_version_name
        # instead.
        # Corresponds to the JSON property `databaseVersion`
        # @return [String]
        attr_accessor :database_version
      
        # Optional. The database engine type and version name.
        # Corresponds to the JSON property `databaseVersionName`
        # @return [String]
        attr_accessor :database_version_name
      
        # Optional. The edition of the given Cloud SQL instance.
        # Corresponds to the JSON property `edition`
        # @return [String]
        attr_accessor :edition
      
        # IP Management configuration.
        # Corresponds to the JSON property `ipConfig`
        # @return [Google::Apis::DatamigrationV1::SqlIpConfig]
        attr_accessor :ip_config
      
        # Input only. Initial root password.
        # Corresponds to the JSON property `rootPassword`
        # @return [String]
        attr_accessor :root_password
      
        # Output only. Indicates If this connection profile root password is stored.
        # Corresponds to the JSON property `rootPasswordSet`
        # @return [Boolean]
        attr_accessor :root_password_set
        alias_method :root_password_set?, :root_password_set
      
        # Optional. The Google Cloud Platform zone where the failover Cloud SQL database
        # instance is located. Used when the Cloud SQL database availability type is
        # REGIONAL (i.e. multiple zones / highly available).
        # Corresponds to the JSON property `secondaryZone`
        # @return [String]
        attr_accessor :secondary_zone
      
        # The Database Migration Service source connection profile ID, in the format: `
        # projects/my_project_name/locations/us-central1/connectionProfiles/
        # connection_profile_ID`
        # Corresponds to the JSON property `sourceId`
        # @return [String]
        attr_accessor :source_id
      
        # The maximum size to which storage capacity can be automatically increased. The
        # default value is 0, which specifies that there is no limit.
        # Corresponds to the JSON property `storageAutoResizeLimit`
        # @return [Fixnum]
        attr_accessor :storage_auto_resize_limit
      
        # The tier (or machine type) for this instance, for example: `db-n1-standard-1` (
        # MySQL instances) or `db-custom-1-3840` (PostgreSQL instances). For more
        # information, see [Cloud SQL Instance Settings](https://cloud.google.com/sql/
        # docs/mysql/instance-settings).
        # Corresponds to the JSON property `tier`
        # @return [String]
        attr_accessor :tier
      
        # The resource labels for a Cloud SQL instance to use to annotate any related
        # underlying resources such as Compute Engine VMs. An object containing a list
        # of "key": "value" pairs. Example: `` "name": "wrench", "mass": "18kg", "count":
        # "3" ``.
        # Corresponds to the JSON property `userLabels`
        # @return [Hash<String,String>]
        attr_accessor :user_labels
      
        # The Google Cloud Platform zone where your Cloud SQL database instance is
        # located.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @activation_policy = args[:activation_policy] if args.key?(:activation_policy)
          @auto_storage_increase = args[:auto_storage_increase] if args.key?(:auto_storage_increase)
          @availability_type = args[:availability_type] if args.key?(:availability_type)
          @cmek_key_name = args[:cmek_key_name] if args.key?(:cmek_key_name)
          @collation = args[:collation] if args.key?(:collation)
          @data_cache_config = args[:data_cache_config] if args.key?(:data_cache_config)
          @data_disk_provisioned_iops = args[:data_disk_provisioned_iops] if args.key?(:data_disk_provisioned_iops)
          @data_disk_provisioned_throughput = args[:data_disk_provisioned_throughput] if args.key?(:data_disk_provisioned_throughput)
          @data_disk_size_gb = args[:data_disk_size_gb] if args.key?(:data_disk_size_gb)
          @data_disk_type = args[:data_disk_type] if args.key?(:data_disk_type)
          @database_flags = args[:database_flags] if args.key?(:database_flags)
          @database_version = args[:database_version] if args.key?(:database_version)
          @database_version_name = args[:database_version_name] if args.key?(:database_version_name)
          @edition = args[:edition] if args.key?(:edition)
          @ip_config = args[:ip_config] if args.key?(:ip_config)
          @root_password = args[:root_password] if args.key?(:root_password)
          @root_password_set = args[:root_password_set] if args.key?(:root_password_set)
          @secondary_zone = args[:secondary_zone] if args.key?(:secondary_zone)
          @source_id = args[:source_id] if args.key?(:source_id)
          @storage_auto_resize_limit = args[:storage_auto_resize_limit] if args.key?(:storage_auto_resize_limit)
          @tier = args[:tier] if args.key?(:tier)
          @user_labels = args[:user_labels] if args.key?(:user_labels)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # Column is not used as an independent entity, it is retrieved as part of a
      # Table entity.
      class ColumnEntity
        include Google::Apis::Core::Hashable
      
        # Is the column of array type.
        # Corresponds to the JSON property `array`
        # @return [Boolean]
        attr_accessor :array
        alias_method :array?, :array
      
        # If the column is array, of which length.
        # Corresponds to the JSON property `arrayLength`
        # @return [Fixnum]
        attr_accessor :array_length
      
        # Is the column auto-generated/identity.
        # Corresponds to the JSON property `autoGenerated`
        # @return [Boolean]
        attr_accessor :auto_generated
        alias_method :auto_generated?, :auto_generated
      
        # Charset override - instead of table level charset.
        # Corresponds to the JSON property `charset`
        # @return [String]
        attr_accessor :charset
      
        # Collation override - instead of table level collation.
        # Corresponds to the JSON property `collation`
        # @return [String]
        attr_accessor :collation
      
        # Comment associated with the column.
        # Corresponds to the JSON property `comment`
        # @return [String]
        attr_accessor :comment
      
        # Is the column a computed column.
        # Corresponds to the JSON property `computed`
        # @return [Boolean]
        attr_accessor :computed
        alias_method :computed?, :computed
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # Column data type.
        # Corresponds to the JSON property `dataType`
        # @return [String]
        attr_accessor :data_type
      
        # Default value of the column.
        # Corresponds to the JSON property `defaultValue`
        # @return [String]
        attr_accessor :default_value
      
        # Column fractional second precision - used for timestamp based datatypes.
        # Corresponds to the JSON property `fractionalSecondsPrecision`
        # @return [Fixnum]
        attr_accessor :fractional_seconds_precision
      
        # Column length - e.g. varchar (50).
        # Corresponds to the JSON property `length`
        # @return [Fixnum]
        attr_accessor :length
      
        # Column name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Is the column nullable.
        # Corresponds to the JSON property `nullable`
        # @return [Boolean]
        attr_accessor :nullable
        alias_method :nullable?, :nullable
      
        # Column order in the table.
        # Corresponds to the JSON property `ordinalPosition`
        # @return [Fixnum]
        attr_accessor :ordinal_position
      
        # Column precision - when relevant.
        # Corresponds to the JSON property `precision`
        # @return [Fixnum]
        attr_accessor :precision
      
        # Column scale - when relevant.
        # Corresponds to the JSON property `scale`
        # @return [Fixnum]
        attr_accessor :scale
      
        # Specifies the list of values allowed in the column. Only used for set data
        # type.
        # Corresponds to the JSON property `setValues`
        # @return [Array<String>]
        attr_accessor :set_values
      
        # Is the column a UDT.
        # Corresponds to the JSON property `udt`
        # @return [Boolean]
        attr_accessor :udt
        alias_method :udt?, :udt
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @array = args[:array] if args.key?(:array)
          @array_length = args[:array_length] if args.key?(:array_length)
          @auto_generated = args[:auto_generated] if args.key?(:auto_generated)
          @charset = args[:charset] if args.key?(:charset)
          @collation = args[:collation] if args.key?(:collation)
          @comment = args[:comment] if args.key?(:comment)
          @computed = args[:computed] if args.key?(:computed)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @data_type = args[:data_type] if args.key?(:data_type)
          @default_value = args[:default_value] if args.key?(:default_value)
          @fractional_seconds_precision = args[:fractional_seconds_precision] if args.key?(:fractional_seconds_precision)
          @length = args[:length] if args.key?(:length)
          @name = args[:name] if args.key?(:name)
          @nullable = args[:nullable] if args.key?(:nullable)
          @ordinal_position = args[:ordinal_position] if args.key?(:ordinal_position)
          @precision = args[:precision] if args.key?(:precision)
          @scale = args[:scale] if args.key?(:scale)
          @set_values = args[:set_values] if args.key?(:set_values)
          @udt = args[:udt] if args.key?(:udt)
        end
      end
      
      # Request message for 'CommitConversionWorkspace' request.
      class CommitConversionWorkspaceRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Optional name of the commit.
        # Corresponds to the JSON property `commitName`
        # @return [String]
        attr_accessor :commit_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @commit_name = args[:commit_name] if args.key?(:commit_name)
        end
      end
      
      # Options to configure rule type ConditionalColumnSetValue. The rule is used to
      # transform the data which is being replicated/migrated. The rule filter field
      # can refer to one or more entities. The rule scope can be one of: Column.
      class ConditionalColumnSetValue
        include Google::Apis::Core::Hashable
      
        # Optional. Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # Filter for fixed point number data types such as NUMERIC/NUMBER
        # Corresponds to the JSON property `sourceNumericFilter`
        # @return [Google::Apis::DatamigrationV1::SourceNumericFilter]
        attr_accessor :source_numeric_filter
      
        # Filter for text-based data types like varchar.
        # Corresponds to the JSON property `sourceTextFilter`
        # @return [Google::Apis::DatamigrationV1::SourceTextFilter]
        attr_accessor :source_text_filter
      
        # Description of data transformation during migration as part of the
        # ConditionalColumnSetValue.
        # Corresponds to the JSON property `valueTransformation`
        # @return [Google::Apis::DatamigrationV1::ValueTransformation]
        attr_accessor :value_transformation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @source_numeric_filter = args[:source_numeric_filter] if args.key?(:source_numeric_filter)
          @source_text_filter = args[:source_text_filter] if args.key?(:source_text_filter)
          @value_transformation = args[:value_transformation] if args.key?(:value_transformation)
        end
      end
      
      # A connection profile definition.
      class ConnectionProfile
        include Google::Apis::Core::Hashable
      
        # Specifies required connection parameters, and the parameters required to
        # create an AlloyDB destination cluster.
        # Corresponds to the JSON property `alloydb`
        # @return [Google::Apis::DatamigrationV1::AlloyDbConnectionProfile]
        attr_accessor :alloydb
      
        # Specifies required connection parameters, and, optionally, the parameters
        # required to create a Cloud SQL destination database instance.
        # Corresponds to the JSON property `cloudsql`
        # @return [Google::Apis::DatamigrationV1::CloudSqlConnectionProfile]
        attr_accessor :cloudsql
      
        # Output only. The timestamp when the resource was created. A timestamp in
        # RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:
        # 23.045123456Z".
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The connection profile display name.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::DatamigrationV1::Status]
        attr_accessor :error
      
        # The resource labels for connection profile to use to annotate any related
        # underlying resources such as Compute Engine VMs. An object containing a list
        # of "key": "value" pairs. Example: `` "name": "wrench", "mass": "1.3kg", "count"
        # : "3" ``.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Specifies connection parameters required specifically for MySQL databases.
        # Corresponds to the JSON property `mysql`
        # @return [Google::Apis::DatamigrationV1::MySqlConnectionProfile]
        attr_accessor :mysql
      
        # The name of this connection profile resource in the form of projects/`project`/
        # locations/`location`/connectionProfiles/`connectionProfile`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Specifies connection parameters required specifically for Oracle databases.
        # Corresponds to the JSON property `oracle`
        # @return [Google::Apis::DatamigrationV1::OracleConnectionProfile]
        attr_accessor :oracle
      
        # Specifies connection parameters required specifically for PostgreSQL databases.
        # Corresponds to the JSON property `postgresql`
        # @return [Google::Apis::DatamigrationV1::PostgreSqlConnectionProfile]
        attr_accessor :postgresql
      
        # The database provider.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        # Optional. The connection profile role.
        # Corresponds to the JSON property `role`
        # @return [String]
        attr_accessor :role
      
        # Output only. Reserved for future use.
        # Corresponds to the JSON property `satisfiesPzi`
        # @return [Boolean]
        attr_accessor :satisfies_pzi
        alias_method :satisfies_pzi?, :satisfies_pzi
      
        # Output only. Reserved for future use.
        # Corresponds to the JSON property `satisfiesPzs`
        # @return [Boolean]
        attr_accessor :satisfies_pzs
        alias_method :satisfies_pzs?, :satisfies_pzs
      
        # Specifies connection parameters required specifically for SQL Server databases.
        # Corresponds to the JSON property `sqlserver`
        # @return [Google::Apis::DatamigrationV1::SqlServerConnectionProfile]
        attr_accessor :sqlserver
      
        # The current connection profile state (e.g. DRAFT, READY, or FAILED).
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Output only. The timestamp when the resource was last updated. A timestamp in
        # RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:
        # 23.045123456Z".
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alloydb = args[:alloydb] if args.key?(:alloydb)
          @cloudsql = args[:cloudsql] if args.key?(:cloudsql)
          @create_time = args[:create_time] if args.key?(:create_time)
          @display_name = args[:display_name] if args.key?(:display_name)
          @error = args[:error] if args.key?(:error)
          @labels = args[:labels] if args.key?(:labels)
          @mysql = args[:mysql] if args.key?(:mysql)
          @name = args[:name] if args.key?(:name)
          @oracle = args[:oracle] if args.key?(:oracle)
          @postgresql = args[:postgresql] if args.key?(:postgresql)
          @provider = args[:provider] if args.key?(:provider)
          @role = args[:role] if args.key?(:role)
          @satisfies_pzi = args[:satisfies_pzi] if args.key?(:satisfies_pzi)
          @satisfies_pzs = args[:satisfies_pzs] if args.key?(:satisfies_pzs)
          @sqlserver = args[:sqlserver] if args.key?(:sqlserver)
          @state = args[:state] if args.key?(:state)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Constraint is not used as an independent entity, it is retrieved as part of
      # another entity such as Table or View.
      class ConstraintEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The name of the table constraint.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Reference columns which may be associated with the constraint. For example, if
        # the constraint is a FOREIGN_KEY, this represents the list of full names of
        # referenced columns by the foreign key.
        # Corresponds to the JSON property `referenceColumns`
        # @return [Array<String>]
        attr_accessor :reference_columns
      
        # Reference table which may be associated with the constraint. For example, if
        # the constraint is a FOREIGN_KEY, this represents the list of full name of the
        # referenced table by the foreign key.
        # Corresponds to the JSON property `referenceTable`
        # @return [String]
        attr_accessor :reference_table
      
        # Table columns used as part of the Constraint, for example primary key
        # constraint should list the columns which constitutes the key.
        # Corresponds to the JSON property `tableColumns`
        # @return [Array<String>]
        attr_accessor :table_columns
      
        # Table which is associated with the constraint. In case the constraint is
        # defined on a table, this field is left empty as this information is stored in
        # parent_name. However, if constraint is defined on a view, this field stores
        # the table name on which the view is defined.
        # Corresponds to the JSON property `tableName`
        # @return [String]
        attr_accessor :table_name
      
        # Type of constraint, for example unique, primary key, foreign key (currently
        # only primary key is supported).
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @name = args[:name] if args.key?(:name)
          @reference_columns = args[:reference_columns] if args.key?(:reference_columns)
          @reference_table = args[:reference_table] if args.key?(:reference_table)
          @table_columns = args[:table_columns] if args.key?(:table_columns)
          @table_name = args[:table_name] if args.key?(:table_name)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # The main conversion workspace resource entity.
      class ConversionWorkspace
        include Google::Apis::Core::Hashable
      
        # Output only. The timestamp when the workspace resource was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The type and version of a source or destination database.
        # Corresponds to the JSON property `destination`
        # @return [Google::Apis::DatamigrationV1::DatabaseEngineInfo]
        attr_accessor :destination
      
        # Optional. The provider for the destination database.
        # Corresponds to the JSON property `destinationProvider`
        # @return [String]
        attr_accessor :destination_provider
      
        # Optional. The display name for the workspace.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Optional. A generic list of settings for the workspace. The settings are
        # database pair dependant and can indicate default behavior for the mapping
        # rules engine or turn on or off specific features. Such examples can be:
        # convert_foreign_key_to_interleave=true, skip_triggers=false,
        # ignore_non_table_synonyms=true
        # Corresponds to the JSON property `globalSettings`
        # @return [Hash<String,String>]
        attr_accessor :global_settings
      
        # Output only. Whether the workspace has uncommitted changes (changes which were
        # made after the workspace was committed).
        # Corresponds to the JSON property `hasUncommittedChanges`
        # @return [Boolean]
        attr_accessor :has_uncommitted_changes
        alias_method :has_uncommitted_changes?, :has_uncommitted_changes
      
        # Optional. Output only. The timestamp when the workspace was last applied.
        # Corresponds to the JSON property `latestApplyTime`
        # @return [String]
        attr_accessor :latest_apply_time
      
        # Output only. The latest commit ID.
        # Corresponds to the JSON property `latestCommitId`
        # @return [String]
        attr_accessor :latest_commit_id
      
        # Output only. The timestamp when the workspace was committed.
        # Corresponds to the JSON property `latestCommitTime`
        # @return [String]
        attr_accessor :latest_commit_time
      
        # Optional. Output only. The timestamp when the workspace was last converted.
        # Corresponds to the JSON property `latestConvertTime`
        # @return [String]
        attr_accessor :latest_convert_time
      
        # Full name of the workspace resource, in the form of: projects/`project`/
        # locations/`location`/conversionWorkspaces/`conversion_workspace`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The type and version of a source or destination database.
        # Corresponds to the JSON property `source`
        # @return [Google::Apis::DatamigrationV1::DatabaseEngineInfo]
        attr_accessor :source
      
        # Optional. The provider for the source database.
        # Corresponds to the JSON property `sourceProvider`
        # @return [String]
        attr_accessor :source_provider
      
        # Output only. The timestamp when the workspace resource was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @destination = args[:destination] if args.key?(:destination)
          @destination_provider = args[:destination_provider] if args.key?(:destination_provider)
          @display_name = args[:display_name] if args.key?(:display_name)
          @global_settings = args[:global_settings] if args.key?(:global_settings)
          @has_uncommitted_changes = args[:has_uncommitted_changes] if args.key?(:has_uncommitted_changes)
          @latest_apply_time = args[:latest_apply_time] if args.key?(:latest_apply_time)
          @latest_commit_id = args[:latest_commit_id] if args.key?(:latest_commit_id)
          @latest_commit_time = args[:latest_commit_time] if args.key?(:latest_commit_time)
          @latest_convert_time = args[:latest_convert_time] if args.key?(:latest_convert_time)
          @name = args[:name] if args.key?(:name)
          @source = args[:source] if args.key?(:source)
          @source_provider = args[:source_provider] if args.key?(:source_provider)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # A conversion workspace's version.
      class ConversionWorkspaceInfo
        include Google::Apis::Core::Hashable
      
        # The commit ID of the conversion workspace.
        # Corresponds to the JSON property `commitId`
        # @return [String]
        attr_accessor :commit_id
      
        # The resource name (URI) of the conversion workspace.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @commit_id = args[:commit_id] if args.key?(:commit_id)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Request message for 'ConvertConversionWorkspace' request.
      class ConvertConversionWorkspaceRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Specifies whether the conversion workspace is to be committed
        # automatically after the conversion.
        # Corresponds to the JSON property `autoCommit`
        # @return [Boolean]
        attr_accessor :auto_commit
        alias_method :auto_commit?, :auto_commit
      
        # Optional. Automatically convert the full entity path for each entity specified
        # by the filter. For example, if the filter specifies a table, that table schema
        # (and database if there is one) will also be converted.
        # Corresponds to the JSON property `convertFullPath`
        # @return [Boolean]
        attr_accessor :convert_full_path
        alias_method :convert_full_path?, :convert_full_path
      
        # Optional. Filter the entities to convert. Leaving this field empty will
        # convert all of the entities. Supports Google AIP-160 style filtering.
        # Corresponds to the JSON property `filter`
        # @return [String]
        attr_accessor :filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_commit = args[:auto_commit] if args.key?(:auto_commit)
          @convert_full_path = args[:convert_full_path] if args.key?(:convert_full_path)
          @filter = args[:filter] if args.key?(:filter)
        end
      end
      
      # Details regarding a Convert background job.
      class ConvertJobDetails
        include Google::Apis::Core::Hashable
      
        # Output only. AIP-160 based filter used to specify the entities to convert
        # Corresponds to the JSON property `filter`
        # @return [String]
        attr_accessor :filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @filter = args[:filter] if args.key?(:filter)
        end
      end
      
      # Options to configure rule type ConvertROWIDToColumn. The rule is used to add
      # column rowid to destination tables based on an Oracle rowid function/property.
      # The rule filter field can refer to one or more entities. The rule scope can be
      # one of: Table. This rule requires additional filter to be specified beyond the
      # basic rule filter field, which is whether or not to work on tables which
      # already have a primary key defined.
      class ConvertRowIdToColumn
        include Google::Apis::Core::Hashable
      
        # Required. Only work on tables without primary key defined
        # Corresponds to the JSON property `onlyIfNoPrimaryKey`
        # @return [Boolean]
        attr_accessor :only_if_no_primary_key
        alias_method :only_if_no_primary_key?, :only_if_no_primary_key
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @only_if_no_primary_key = args[:only_if_no_primary_key] if args.key?(:only_if_no_primary_key)
        end
      end
      
      # Data cache is an optional feature available for Cloud SQL for MySQL Enterprise
      # Plus edition only. For more information on data cache, see [Data cache
      # overview](https://cloud.google.com/sql/help/mysql-data-cache) in Cloud SQL
      # documentation.
      class DataCacheConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Whether data cache is enabled for the instance.
        # Corresponds to the JSON property `dataCacheEnabled`
        # @return [Boolean]
        attr_accessor :data_cache_enabled
        alias_method :data_cache_enabled?, :data_cache_enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_cache_enabled = args[:data_cache_enabled] if args.key?(:data_cache_enabled)
        end
      end
      
      # The type and version of a source or destination database.
      class DatabaseEngineInfo
        include Google::Apis::Core::Hashable
      
        # Required. Engine type.
        # Corresponds to the JSON property `engine`
        # @return [String]
        attr_accessor :engine
      
        # Required. Engine version, for example "12.c.1".
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @engine = args[:engine] if args.key?(:engine)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # The base entity type for all the database related entities. The message
      # contains the entity name, the name of its parent, the entity type, and the
      # specific details per entity type.
      class DatabaseEntity
        include Google::Apis::Core::Hashable
      
        # DatabaseInstance acts as a parent entity to other database entities.
        # Corresponds to the JSON property `database`
        # @return [Google::Apis::DatamigrationV1::DatabaseInstanceEntity]
        attr_accessor :database
      
        # Function's parent is a schema.
        # Corresponds to the JSON property `databaseFunction`
        # @return [Google::Apis::DatamigrationV1::FunctionEntity]
        attr_accessor :database_function
      
        # Package's parent is a schema.
        # Corresponds to the JSON property `databasePackage`
        # @return [Google::Apis::DatamigrationV1::PackageEntity]
        attr_accessor :database_package
      
        # Details about the entity DDL script. Multiple DDL scripts are provided for
        # child entities such as a table entity will have one DDL for the table with
        # additional DDLs for each index, constraint and such.
        # Corresponds to the JSON property `entityDdl`
        # @return [Array<Google::Apis::DatamigrationV1::EntityDdl>]
        attr_accessor :entity_ddl
      
        # The type of the database entity (table, view, index, ...).
        # Corresponds to the JSON property `entityType`
        # @return [String]
        attr_accessor :entity_type
      
        # Details about the various issues found for the entity.
        # Corresponds to the JSON property `issues`
        # @return [Array<Google::Apis::DatamigrationV1::EntityIssue>]
        attr_accessor :issues
      
        # Details about entity mappings. For source tree entities, this holds the draft
        # entities which were generated by the mapping rules. For draft tree entities,
        # this holds the source entities which were converted to form the draft entity.
        # Destination entities will have no mapping details.
        # Corresponds to the JSON property `mappings`
        # @return [Array<Google::Apis::DatamigrationV1::EntityMapping>]
        attr_accessor :mappings
      
        # MaterializedView's parent is a schema.
        # Corresponds to the JSON property `materializedView`
        # @return [Google::Apis::DatamigrationV1::MaterializedViewEntity]
        attr_accessor :materialized_view
      
        # The full name of the parent entity (e.g. schema name).
        # Corresponds to the JSON property `parentEntity`
        # @return [String]
        attr_accessor :parent_entity
      
        # Schema typically has no parent entity, but can have a parent entity
        # DatabaseInstance (for database engines which support it). For some database
        # engines, the terms schema and user can be used interchangeably when they refer
        # to a namespace or a collection of other database entities. Can store
        # additional information which is schema specific.
        # Corresponds to the JSON property `schema`
        # @return [Google::Apis::DatamigrationV1::SchemaEntity]
        attr_accessor :schema
      
        # Sequence's parent is a schema.
        # Corresponds to the JSON property `sequence`
        # @return [Google::Apis::DatamigrationV1::SequenceEntity]
        attr_accessor :sequence
      
        # The short name (e.g. table name) of the entity.
        # Corresponds to the JSON property `shortName`
        # @return [String]
        attr_accessor :short_name
      
        # Stored procedure's parent is a schema.
        # Corresponds to the JSON property `storedProcedure`
        # @return [Google::Apis::DatamigrationV1::StoredProcedureEntity]
        attr_accessor :stored_procedure
      
        # Synonym's parent is a schema.
        # Corresponds to the JSON property `synonym`
        # @return [Google::Apis::DatamigrationV1::SynonymEntity]
        attr_accessor :synonym
      
        # Table's parent is a schema.
        # Corresponds to the JSON property `table`
        # @return [Google::Apis::DatamigrationV1::TableEntity]
        attr_accessor :table
      
        # The type of tree the entity belongs to.
        # Corresponds to the JSON property `tree`
        # @return [String]
        attr_accessor :tree
      
        # UDT's parent is a schema.
        # Corresponds to the JSON property `udt`
        # @return [Google::Apis::DatamigrationV1::UdtEntity]
        attr_accessor :udt
      
        # View's parent is a schema.
        # Corresponds to the JSON property `view`
        # @return [Google::Apis::DatamigrationV1::ViewEntity]
        attr_accessor :view
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database = args[:database] if args.key?(:database)
          @database_function = args[:database_function] if args.key?(:database_function)
          @database_package = args[:database_package] if args.key?(:database_package)
          @entity_ddl = args[:entity_ddl] if args.key?(:entity_ddl)
          @entity_type = args[:entity_type] if args.key?(:entity_type)
          @issues = args[:issues] if args.key?(:issues)
          @mappings = args[:mappings] if args.key?(:mappings)
          @materialized_view = args[:materialized_view] if args.key?(:materialized_view)
          @parent_entity = args[:parent_entity] if args.key?(:parent_entity)
          @schema = args[:schema] if args.key?(:schema)
          @sequence = args[:sequence] if args.key?(:sequence)
          @short_name = args[:short_name] if args.key?(:short_name)
          @stored_procedure = args[:stored_procedure] if args.key?(:stored_procedure)
          @synonym = args[:synonym] if args.key?(:synonym)
          @table = args[:table] if args.key?(:table)
          @tree = args[:tree] if args.key?(:tree)
          @udt = args[:udt] if args.key?(:udt)
          @view = args[:view] if args.key?(:view)
        end
      end
      
      # DatabaseInstance acts as a parent entity to other database entities.
      class DatabaseInstanceEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
        end
      end
      
      # A message defining the database engine and provider.
      class DatabaseType
        include Google::Apis::Core::Hashable
      
        # The database engine.
        # Corresponds to the JSON property `engine`
        # @return [String]
        attr_accessor :engine
      
        # The database provider.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @engine = args[:engine] if args.key?(:engine)
          @provider = args[:provider] if args.key?(:provider)
        end
      end
      
      # Describes additional debugging info.
      class DebugInfo
        include Google::Apis::Core::Hashable
      
        # Additional debugging information provided by the server.
        # Corresponds to the JSON property `detail`
        # @return [String]
        attr_accessor :detail
      
        # The stack trace entries indicating where the error occurred.
        # Corresponds to the JSON property `stackEntries`
        # @return [Array<String>]
        attr_accessor :stack_entries
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @detail = args[:detail] if args.key?(:detail)
          @stack_entries = args[:stack_entries] if args.key?(:stack_entries)
        end
      end
      
      # Request message for 'DemoteDestination' request.
      class DemoteDestinationRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Response message for 'DescribeConversionWorkspaceRevisions' request.
      class DescribeConversionWorkspaceRevisionsResponse
        include Google::Apis::Core::Hashable
      
        # The list of conversion workspace revisions.
        # Corresponds to the JSON property `revisions`
        # @return [Array<Google::Apis::DatamigrationV1::ConversionWorkspace>]
        attr_accessor :revisions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @revisions = args[:revisions] if args.key?(:revisions)
        end
      end
      
      # Response message for 'DescribeDatabaseEntities' request.
      class DescribeDatabaseEntitiesResponse
        include Google::Apis::Core::Hashable
      
        # The list of database entities for the conversion workspace.
        # Corresponds to the JSON property `databaseEntities`
        # @return [Array<Google::Apis::DatamigrationV1::DatabaseEntity>]
        attr_accessor :database_entities
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database_entities = args[:database_entities] if args.key?(:database_entities)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Filter based on relation between source value and compare value of type double
      # in ConditionalColumnSetValue
      class DoubleComparisonFilter
        include Google::Apis::Core::Hashable
      
        # Required. Double compare value to be used
        # Corresponds to the JSON property `value`
        # @return [Float]
        attr_accessor :value
      
        # Required. Relation between source value and compare value
        # Corresponds to the JSON property `valueComparison`
        # @return [String]
        attr_accessor :value_comparison
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @value = args[:value] if args.key?(:value)
          @value_comparison = args[:value_comparison] if args.key?(:value_comparison)
        end
      end
      
      # Dump flag definition.
      class DumpFlag
        include Google::Apis::Core::Hashable
      
        # The name of the flag
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The value of the flag.
        # Corresponds to the JSON property `value`
        # @return [String]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Dump flags definition.
      class DumpFlags
        include Google::Apis::Core::Hashable
      
        # The flags for the initial dump.
        # Corresponds to the JSON property `dumpFlags`
        # @return [Array<Google::Apis::DatamigrationV1::DumpFlag>]
        attr_accessor :dump_flags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dump_flags = args[:dump_flags] if args.key?(:dump_flags)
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
      
      # EncryptionConfig describes the encryption config of a cluster that is
      # encrypted with a CMEK (customer-managed encryption key).
      class EncryptionConfig
        include Google::Apis::Core::Hashable
      
        # The fully-qualified resource name of the KMS key. Each Cloud KMS key is
        # regionalized and has the following format: projects/[PROJECT]/locations/[
        # REGION]/keyRings/[RING]/cryptoKeys/[KEY_NAME]
        # Corresponds to the JSON property `kmsKeyName`
        # @return [String]
        attr_accessor :kms_key_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @kms_key_name = args[:kms_key_name] if args.key?(:kms_key_name)
        end
      end
      
      # A single DDL statement for a specific entity
      class EntityDdl
        include Google::Apis::Core::Hashable
      
        # The actual ddl code.
        # Corresponds to the JSON property `ddl`
        # @return [String]
        attr_accessor :ddl
      
        # The DDL Kind selected for apply, or UNSPECIFIED if the entity wasn't converted
        # yet.
        # Corresponds to the JSON property `ddlKind`
        # @return [String]
        attr_accessor :ddl_kind
      
        # Type of DDL (Create, Alter).
        # Corresponds to the JSON property `ddlType`
        # @return [String]
        attr_accessor :ddl_type
      
        # If ddl_kind is USER_EDIT, this holds the DDL kind of the original content -
        # DETERMINISTIC, AI, or AI_EDIT. Otherwise, this is DDL_KIND_UNSPECIFIED.
        # Corresponds to the JSON property `editedDdlKind`
        # @return [String]
        attr_accessor :edited_ddl_kind
      
        # The name of the database entity the ddl refers to.
        # Corresponds to the JSON property `entity`
        # @return [String]
        attr_accessor :entity
      
        # The entity type (if the DDL is for a sub entity).
        # Corresponds to the JSON property `entityType`
        # @return [String]
        attr_accessor :entity_type
      
        # EntityIssues found for this ddl.
        # Corresponds to the JSON property `issueId`
        # @return [Array<String>]
        attr_accessor :issue_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ddl = args[:ddl] if args.key?(:ddl)
          @ddl_kind = args[:ddl_kind] if args.key?(:ddl_kind)
          @ddl_type = args[:ddl_type] if args.key?(:ddl_type)
          @edited_ddl_kind = args[:edited_ddl_kind] if args.key?(:edited_ddl_kind)
          @entity = args[:entity] if args.key?(:entity)
          @entity_type = args[:entity_type] if args.key?(:entity_type)
          @issue_id = args[:issue_id] if args.key?(:issue_id)
        end
      end
      
      # An entity identifier.
      class EntityId
        include Google::Apis::Core::Hashable
      
        # The parent entity full name.
        # Corresponds to the JSON property `parentName`
        # @return [String]
        attr_accessor :parent_name
      
        # The type of the database entity (schema, table, view, ...).
        # Corresponds to the JSON property `parentType`
        # @return [String]
        attr_accessor :parent_type
      
        # The short name (e.g. table name) of the entity.
        # Corresponds to the JSON property `shortName`
        # @return [String]
        attr_accessor :short_name
      
        # The type of the database entity (schema, table, view, index, ...).
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @parent_name = args[:parent_name] if args.key?(:parent_name)
          @parent_type = args[:parent_type] if args.key?(:parent_type)
          @short_name = args[:short_name] if args.key?(:short_name)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Issue related to the entity.
      class EntityIssue
        include Google::Apis::Core::Hashable
      
        # Error/Warning code
        # Corresponds to the JSON property `code`
        # @return [String]
        attr_accessor :code
      
        # The ddl which caused the issue, if relevant.
        # Corresponds to the JSON property `ddl`
        # @return [String]
        attr_accessor :ddl
      
        # The entity type (if the DDL is for a sub entity).
        # Corresponds to the JSON property `entityType`
        # @return [String]
        attr_accessor :entity_type
      
        # Unique Issue ID.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Issue detailed message
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        # Issue position.
        # Corresponds to the JSON property `position`
        # @return [Google::Apis::DatamigrationV1::Position]
        attr_accessor :position
      
        # Severity of the issue
        # Corresponds to the JSON property `severity`
        # @return [String]
        attr_accessor :severity
      
        # The type of the issue.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code = args[:code] if args.key?(:code)
          @ddl = args[:ddl] if args.key?(:ddl)
          @entity_type = args[:entity_type] if args.key?(:entity_type)
          @id = args[:id] if args.key?(:id)
          @message = args[:message] if args.key?(:message)
          @position = args[:position] if args.key?(:position)
          @severity = args[:severity] if args.key?(:severity)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Details of the mappings of a database entity.
      class EntityMapping
        include Google::Apis::Core::Hashable
      
        # Target entity full name. The draft entity can also include a column, index or
        # constraint using the same naming notation schema.table.column.
        # Corresponds to the JSON property `draftEntity`
        # @return [String]
        attr_accessor :draft_entity
      
        # Type of draft entity.
        # Corresponds to the JSON property `draftType`
        # @return [String]
        attr_accessor :draft_type
      
        # Entity mapping log entries. Multiple rules can be effective and contribute
        # changes to a converted entity, such as a rule can handle the entity name,
        # another rule can handle an entity type. In addition, rules which did not
        # change the entity are also logged along with the reason preventing them to do
        # so.
        # Corresponds to the JSON property `mappingLog`
        # @return [Array<Google::Apis::DatamigrationV1::EntityMappingLogEntry>]
        attr_accessor :mapping_log
      
        # Source entity full name. The source entity can also be a column, index or
        # constraint using the same naming notation schema.table.column.
        # Corresponds to the JSON property `sourceEntity`
        # @return [String]
        attr_accessor :source_entity
      
        # Type of source entity.
        # Corresponds to the JSON property `sourceType`
        # @return [String]
        attr_accessor :source_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @draft_entity = args[:draft_entity] if args.key?(:draft_entity)
          @draft_type = args[:draft_type] if args.key?(:draft_type)
          @mapping_log = args[:mapping_log] if args.key?(:mapping_log)
          @source_entity = args[:source_entity] if args.key?(:source_entity)
          @source_type = args[:source_type] if args.key?(:source_type)
        end
      end
      
      # A single record of a rule which was used for a mapping.
      class EntityMappingLogEntry
        include Google::Apis::Core::Hashable
      
        # Comment.
        # Corresponds to the JSON property `mappingComment`
        # @return [String]
        attr_accessor :mapping_comment
      
        # Which rule caused this log entry.
        # Corresponds to the JSON property `ruleId`
        # @return [String]
        attr_accessor :rule_id
      
        # Rule revision ID.
        # Corresponds to the JSON property `ruleRevisionId`
        # @return [String]
        attr_accessor :rule_revision_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mapping_comment = args[:mapping_comment] if args.key?(:mapping_comment)
          @rule_id = args[:rule_id] if args.key?(:rule_id)
          @rule_revision_id = args[:rule_revision_id] if args.key?(:rule_revision_id)
        end
      end
      
      # Options to configure rule type EntityMove. The rule is used to move an entity
      # to a new schema. The rule filter field can refer to one or more entities. The
      # rule scope can be one of: Table, Column, Constraint, Index, View, Function,
      # Stored Procedure, Materialized View, Sequence, UDT
      class EntityMove
        include Google::Apis::Core::Hashable
      
        # Required. The new schema
        # Corresponds to the JSON property `newSchema`
        # @return [String]
        attr_accessor :new_schema
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_schema = args[:new_schema] if args.key?(:new_schema)
        end
      end
      
      # A single entity for the UI view.
      class EntityStatusView
        include Google::Apis::Core::Hashable
      
        # Optional. The set of entities that this entity directly depends on, i.e., it
        # does not include transitive dependencies. Provided only for
        # FULL_WITH_DEPENDENCIES view. Dependencies are provided according to the
        # request tree type.
        # Corresponds to the JSON property `dependencies`
        # @return [Array<Google::Apis::DatamigrationV1::EntityId>]
        attr_accessor :dependencies
      
        # The DDL Kind selected for apply. If UNSPECIFIED, the entity wasn't converted
        # yet. For SUMMARY view, this rolls up from descendants with the logic of
        # UNSPECIFIED < DETERMINISTIC < AI. USER_EDIT and AI_EDIT are not propagated.
        # Corresponds to the JSON property `draftDdlKind`
        # @return [String]
        attr_accessor :draft_ddl_kind
      
        # An entity identifier.
        # Corresponds to the JSON property `draftEntity`
        # @return [Google::Apis::DatamigrationV1::EntityId]
        attr_accessor :draft_entity
      
        # If ddl_kind is USER_EDIT, this holds the DDL kind of the original content -
        # DETERMINISTIC, AI, or AI_EDIT. Otherwise, this is DDL_KIND_UNSPECIFIED.
        # Relevant only for FULL view.
        # Corresponds to the JSON property `editedDdlKind`
        # @return [String]
        attr_accessor :edited_ddl_kind
      
        # Aggregate issue information.
        # Corresponds to the JSON property `issues`
        # @return [Google::Apis::DatamigrationV1::IssueAggregateData]
        attr_accessor :issues
      
        # Aggregate issue information.
        # Corresponds to the JSON property `resolvedIssues`
        # @return [Google::Apis::DatamigrationV1::IssueAggregateData]
        attr_accessor :resolved_issues
      
        # An entity identifier.
        # Corresponds to the JSON property `sourceEntity`
        # @return [Google::Apis::DatamigrationV1::EntityId]
        attr_accessor :source_entity
      
        # Optional. Whether the entity has successfully generated and executed
        # validation tests.
        # Corresponds to the JSON property `testedEntity`
        # @return [Boolean]
        attr_accessor :tested_entity
        alias_method :tested_entity?, :tested_entity
      
        # Was the entity applied on the destination. Relevant only for FULL view.
        # Corresponds to the JSON property `wasApplied`
        # @return [Boolean]
        attr_accessor :was_applied
        alias_method :was_applied?, :was_applied
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dependencies = args[:dependencies] if args.key?(:dependencies)
          @draft_ddl_kind = args[:draft_ddl_kind] if args.key?(:draft_ddl_kind)
          @draft_entity = args[:draft_entity] if args.key?(:draft_entity)
          @edited_ddl_kind = args[:edited_ddl_kind] if args.key?(:edited_ddl_kind)
          @issues = args[:issues] if args.key?(:issues)
          @resolved_issues = args[:resolved_issues] if args.key?(:resolved_issues)
          @source_entity = args[:source_entity] if args.key?(:source_entity)
          @tested_entity = args[:tested_entity] if args.key?(:tested_entity)
          @was_applied = args[:was_applied] if args.key?(:was_applied)
        end
      end
      
      # Describes the cause of the error with structured details. Example of an error
      # when contacting the "pubsub.googleapis.com" API when it is not enabled: ` "
      # reason": "API_DISABLED" "domain": "googleapis.com" "metadata": ` "resource": "
      # projects/123", "service": "pubsub.googleapis.com" ` ` This response indicates
      # that the pubsub.googleapis.com API is not enabled. Example of an error that is
      # returned when attempting to create a Spanner instance in a region that is out
      # of stock: ` "reason": "STOCKOUT" "domain": "spanner.googleapis.com", "metadata"
      # : ` "availableRegions": "us-central1,us-east2" ` `
      class ErrorInfo
        include Google::Apis::Core::Hashable
      
        # The logical grouping to which the "reason" belongs. The error domain is
        # typically the registered service name of the tool or product that generates
        # the error. Example: "pubsub.googleapis.com". If the error is generated by some
        # common infrastructure, the error domain must be a globally unique value that
        # identifies the infrastructure. For Google API infrastructure, the error domain
        # is "googleapis.com".
        # Corresponds to the JSON property `domain`
        # @return [String]
        attr_accessor :domain
      
        # Additional structured details about this error. Keys must match a regular
        # expression of `a-z+` but should ideally be lowerCamelCase. Also, they must be
        # limited to 64 characters in length. When identifying the current value of an
        # exceeded limit, the units should be contained in the key, not the value. For
        # example, rather than ``"instanceLimit": "100/request"``, should be returned as,
        # ``"instanceLimitPerRequest": "100"``, if the client exceeds the number of
        # instances that can be created in a single (batch) request.
        # Corresponds to the JSON property `metadata`
        # @return [Hash<String,String>]
        attr_accessor :metadata
      
        # The reason for the error. This is a constant value that identifies the
        # proximate cause of the error. Error reasons are unique within a particular
        # domain of errors. This should be at most 63 characters and match a regular
        # expression of `A-Z+[A-Z0-9]`, which represents UPPER_SNAKE_CASE.
        # Corresponds to the JSON property `reason`
        # @return [String]
        attr_accessor :reason
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @domain = args[:domain] if args.key?(:domain)
          @metadata = args[:metadata] if args.key?(:metadata)
          @reason = args[:reason] if args.key?(:reason)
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
      
      # Response message for DataMigrationService.FetchEntitiesStatusView.
      class FetchEntitiesStatusViewResponse
        include Google::Apis::Core::Hashable
      
        # A list of the entities matching the request, sorted by their full name (source
        # name if requested the SOURCE tree, draft name if requested the DRAFT tree).
        # Sub-entities (such as indexes) always appear immediately after their parent
        # element.
        # Corresponds to the JSON property `entities`
        # @return [Array<Google::Apis::DatamigrationV1::EntityStatusView>]
        attr_accessor :entities
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @entities = args[:entities] if args.key?(:entities)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response for fetching issues of a conversion workspace.
      class FetchIssuesResponse
        include Google::Apis::Core::Hashable
      
        # The list of issues for the conversion workspace.
        # Corresponds to the JSON property `issues`
        # @return [Array<Google::Apis::DatamigrationV1::Issue>]
        attr_accessor :issues
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @issues = args[:issues] if args.key?(:issues)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Issue position.
      class FetchIssuesResponseIssuePosition
        include Google::Apis::Core::Hashable
      
        # Issue column number.
        # Corresponds to the JSON property `column`
        # @return [Fixnum]
        attr_accessor :column
      
        # Issue length.
        # Corresponds to the JSON property `length`
        # @return [Fixnum]
        attr_accessor :length
      
        # Issue line number.
        # Corresponds to the JSON property `line`
        # @return [Fixnum]
        attr_accessor :line
      
        # Issue offset.
        # Corresponds to the JSON property `offset`
        # @return [Fixnum]
        attr_accessor :offset
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
          @length = args[:length] if args.key?(:length)
          @line = args[:line] if args.key?(:line)
          @offset = args[:offset] if args.key?(:offset)
        end
      end
      
      # Response message for a 'FetchStaticIps' request.
      class FetchStaticIpsResponse
        include Google::Apis::Core::Hashable
      
        # A token that can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # List of static IPs.
        # Corresponds to the JSON property `staticIps`
        # @return [Array<String>]
        attr_accessor :static_ips
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @static_ips = args[:static_ips] if args.key?(:static_ips)
        end
      end
      
      # A message type used to describe a single bad request field.
      class FieldViolation
        include Google::Apis::Core::Hashable
      
        # A description of why the request element is bad.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # A path that leads to a field in the request body. The value will be a sequence
        # of dot-separated identifiers that identify a protocol buffer field. Consider
        # the following: message CreateContactRequest ` message EmailAddress ` enum Type
        # ` TYPE_UNSPECIFIED = 0; HOME = 1; WORK = 2; ` optional string email = 1;
        # repeated EmailType type = 2; ` string full_name = 1; repeated EmailAddress
        # email_addresses = 2; ` In this example, in proto `field` could take one of the
        # following values: * `full_name` for a violation in the `full_name` value * `
        # email_addresses[0].email` for a violation in the `email` field of the first `
        # email_addresses` message * `email_addresses[2].type[1]` for a violation in the
        # second `type` value in the third `email_addresses` message. In JSON, the same
        # values are represented as: * `fullName` for a violation in the `fullName`
        # value * `emailAddresses[0].email` for a violation in the `email` field of the
        # first `emailAddresses` message * `emailAddresses[2].type[1]` for a violation
        # in the second `type` value in the third `emailAddresses` message.
        # Corresponds to the JSON property `field`
        # @return [String]
        attr_accessor :field
      
        # Provides a localized error message that is safe to return to the user which
        # can be attached to an RPC error.
        # Corresponds to the JSON property `localizedMessage`
        # @return [Google::Apis::DatamigrationV1::LocalizedMessage]
        attr_accessor :localized_message
      
        # The reason for the field-level error. This is a constant value that identifies
        # the proximate cause of the field-level error. It should uniquely identify the
        # type of the FieldViolation within the scope of the google.rpc.ErrorInfo.domain.
        # This should be at most 63 characters and match a regular expression of `A-Z+[
        # A-Z0-9]`, which represents UPPER_SNAKE_CASE.
        # Corresponds to the JSON property `reason`
        # @return [String]
        attr_accessor :reason
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @field = args[:field] if args.key?(:field)
          @localized_message = args[:localized_message] if args.key?(:localized_message)
          @reason = args[:reason] if args.key?(:reason)
        end
      end
      
      # Options to configure rule type FilterTableColumns. The rule is used to filter
      # the list of columns to include or exclude from a table. The rule filter field
      # can refer to one entity. The rule scope can be: Table Only one of the two
      # lists can be specified for the rule.
      class FilterTableColumns
        include Google::Apis::Core::Hashable
      
        # Optional. List of columns to be excluded for a particular table.
        # Corresponds to the JSON property `excludeColumns`
        # @return [Array<String>]
        attr_accessor :exclude_columns
      
        # Optional. List of columns to be included for a particular table.
        # Corresponds to the JSON property `includeColumns`
        # @return [Array<String>]
        attr_accessor :include_columns
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @exclude_columns = args[:exclude_columns] if args.key?(:exclude_columns)
          @include_columns = args[:include_columns] if args.key?(:include_columns)
        end
      end
      
      # Forward SSH Tunnel connectivity.
      class ForwardSshTunnelConnectivity
        include Google::Apis::Core::Hashable
      
        # Required. Hostname for the SSH tunnel.
        # Corresponds to the JSON property `hostname`
        # @return [String]
        attr_accessor :hostname
      
        # Input only. SSH password.
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # Port for the SSH tunnel, default value is 22.
        # Corresponds to the JSON property `port`
        # @return [Fixnum]
        attr_accessor :port
      
        # Input only. SSH private key.
        # Corresponds to the JSON property `privateKey`
        # @return [String]
        attr_accessor :private_key
      
        # Required. Username for the SSH tunnel.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hostname = args[:hostname] if args.key?(:hostname)
          @password = args[:password] if args.key?(:password)
          @port = args[:port] if args.key?(:port)
          @private_key = args[:private_key] if args.key?(:private_key)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # Function's parent is a schema.
      class FunctionEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The SQL code which creates the function.
        # Corresponds to the JSON property `sqlCode`
        # @return [String]
        attr_accessor :sql_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @sql_code = args[:sql_code] if args.key?(:sql_code)
        end
      end
      
      # Cloud Storage source details for seeding.
      class GcsSource
        include Google::Apis::Core::Hashable
      
        # Required. The Cloud Storage bucket containing the schema report files.
        # Corresponds to the JSON property `bucket`
        # @return [String]
        attr_accessor :bucket
      
        # Required. The prefix for the report paths in the bucket. Different seed
        # versions (report versions) might reside in the same bucket, the prefix allows
        # to identify the correct seed version.
        # Corresponds to the JSON property `prefix`
        # @return [String]
        attr_accessor :prefix
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bucket = args[:bucket] if args.key?(:bucket)
          @prefix = args[:prefix] if args.key?(:prefix)
        end
      end
      
      # Request message for 'GenerateSshScript' request.
      class GenerateSshScriptRequest
        include Google::Apis::Core::Hashable
      
        # Required. Bastion VM Instance name to use or to create.
        # Corresponds to the JSON property `vm`
        # @return [String]
        attr_accessor :vm
      
        # VM creation configuration message
        # Corresponds to the JSON property `vmCreationConfig`
        # @return [Google::Apis::DatamigrationV1::VmCreationConfig]
        attr_accessor :vm_creation_config
      
        # The port that will be open on the bastion host.
        # Corresponds to the JSON property `vmPort`
        # @return [Fixnum]
        attr_accessor :vm_port
      
        # VM selection configuration message
        # Corresponds to the JSON property `vmSelectionConfig`
        # @return [Google::Apis::DatamigrationV1::VmSelectionConfig]
        attr_accessor :vm_selection_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vm = args[:vm] if args.key?(:vm)
          @vm_creation_config = args[:vm_creation_config] if args.key?(:vm_creation_config)
          @vm_port = args[:vm_port] if args.key?(:vm_port)
          @vm_selection_config = args[:vm_selection_config] if args.key?(:vm_selection_config)
        end
      end
      
      # Request message for 'GenerateTcpProxyScript' request.
      class GenerateTcpProxyScriptRequest
        include Google::Apis::Core::Hashable
      
        # Required. The type of the Compute instance that will host the proxy.
        # Corresponds to the JSON property `vmMachineType`
        # @return [String]
        attr_accessor :vm_machine_type
      
        # Required. The name of the Compute instance that will host the proxy.
        # Corresponds to the JSON property `vmName`
        # @return [String]
        attr_accessor :vm_name
      
        # Required. The name of the subnet the Compute instance will use for private
        # connectivity. Must be supplied in the form of projects/`project`/regions/`
        # region`/subnetworks/`subnetwork`. Note: the region for the subnet must match
        # the Compute instance region.
        # Corresponds to the JSON property `vmSubnet`
        # @return [String]
        attr_accessor :vm_subnet
      
        # Optional. The Google Cloud Platform zone to create the VM in. The fully
        # qualified name of the zone must be specified, including the region name, for
        # example "us-central1-b". If not specified, uses the "-b" zone of the
        # destination Connection Profile's region.
        # Corresponds to the JSON property `vmZone`
        # @return [String]
        attr_accessor :vm_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vm_machine_type = args[:vm_machine_type] if args.key?(:vm_machine_type)
          @vm_name = args[:vm_name] if args.key?(:vm_name)
          @vm_subnet = args[:vm_subnet] if args.key?(:vm_subnet)
          @vm_zone = args[:vm_zone] if args.key?(:vm_zone)
        end
      end
      
      # Represents the metadata of the long-running operation.
      class GoogleCloudClouddmsV1OperationMetadata
        include Google::Apis::Core::Hashable
      
        # Output only. API version used to start the operation.
        # Corresponds to the JSON property `apiVersion`
        # @return [String]
        attr_accessor :api_version
      
        # Output only. The time the operation was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. The time the operation finished running.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Output only. Additional metadata that is returned by the backend for the
        # operation.
        # Corresponds to the JSON property `metadata`
        # @return [Hash<String,String>]
        attr_accessor :metadata
      
        # Output only. Identifies whether the user has requested cancellation of the
        # operation. Operations that have successfully been cancelled have google.
        # longrunning.Operation.error value with a google.rpc.Status.code of 1,
        # corresponding to `Code.CANCELLED`.
        # Corresponds to the JSON property `requestedCancellation`
        # @return [Boolean]
        attr_accessor :requested_cancellation
        alias_method :requested_cancellation?, :requested_cancellation
      
        # Output only. Human-readable status of the operation, if any.
        # Corresponds to the JSON property `statusMessage`
        # @return [String]
        attr_accessor :status_message
      
        # Output only. Server-defined resource path for the target of the operation.
        # Corresponds to the JSON property `target`
        # @return [String]
        attr_accessor :target
      
        # Output only. Name of the verb executed by the operation.
        # Corresponds to the JSON property `verb`
        # @return [String]
        attr_accessor :verb
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @api_version = args[:api_version] if args.key?(:api_version)
          @create_time = args[:create_time] if args.key?(:create_time)
          @end_time = args[:end_time] if args.key?(:end_time)
          @metadata = args[:metadata] if args.key?(:metadata)
          @requested_cancellation = args[:requested_cancellation] if args.key?(:requested_cancellation)
          @status_message = args[:status_message] if args.key?(:status_message)
          @target = args[:target] if args.key?(:target)
          @verb = args[:verb] if args.key?(:verb)
        end
      end
      
      # Provides links to documentation or for performing an out of band action. For
      # example, if a quota check failed with an error indicating the calling project
      # hasn't enabled the accessed service, this can contain a URL pointing directly
      # to the right place in the developer console to flip the bit.
      class Help
        include Google::Apis::Core::Hashable
      
        # URL(s) pointing to additional information on handling the current error.
        # Corresponds to the JSON property `links`
        # @return [Array<Google::Apis::DatamigrationV1::Link>]
        attr_accessor :links
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @links = args[:links] if args.key?(:links)
        end
      end
      
      # Metadata for heterogeneous migration jobs objects.
      class HeterogeneousMetadata
        include Google::Apis::Core::Hashable
      
        # The number of unsupported events.
        # Corresponds to the JSON property `unsupportedEventsCount`
        # @return [Fixnum]
        attr_accessor :unsupported_events_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @unsupported_events_count = args[:unsupported_events_count] if args.key?(:unsupported_events_count)
        end
      end
      
      # Request message for 'ImportMappingRules' request.
      class ImportMappingRulesRequest
        include Google::Apis::Core::Hashable
      
        # Required. Should the conversion workspace be committed automatically after the
        # import operation.
        # Corresponds to the JSON property `autoCommit`
        # @return [Boolean]
        attr_accessor :auto_commit
        alias_method :auto_commit?, :auto_commit
      
        # Required. One or more rules files.
        # Corresponds to the JSON property `rulesFiles`
        # @return [Array<Google::Apis::DatamigrationV1::RulesFile>]
        attr_accessor :rules_files
      
        # Required. The format of the rules content file.
        # Corresponds to the JSON property `rulesFormat`
        # @return [String]
        attr_accessor :rules_format
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_commit = args[:auto_commit] if args.key?(:auto_commit)
          @rules_files = args[:rules_files] if args.key?(:rules_files)
          @rules_format = args[:rules_format] if args.key?(:rules_format)
        end
      end
      
      # Details regarding an Import Rules background job.
      class ImportRulesJobDetails
        include Google::Apis::Core::Hashable
      
        # Output only. The requested file format.
        # Corresponds to the JSON property `fileFormat`
        # @return [String]
        attr_accessor :file_format
      
        # Output only. File names used for the import rules job.
        # Corresponds to the JSON property `files`
        # @return [Array<String>]
        attr_accessor :files
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_format = args[:file_format] if args.key?(:file_format)
          @files = args[:files] if args.key?(:files)
        end
      end
      
      # Index is not used as an independent entity, it is retrieved as part of a Table
      # entity.
      class IndexEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The name of the index.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Table columns used as part of the Index, for example B-TREE index should list
        # the columns which constitutes the index.
        # Corresponds to the JSON property `tableColumns`
        # @return [Array<String>]
        attr_accessor :table_columns
      
        # For each table_column, mark whether it's sorting order is ascending (false) or
        # descending (true). If no value is defined, assume all columns are sorted in
        # ascending order. Otherwise, the number of items must match that of
        # table_columns with each value specifying the direction of the matched column
        # by its index.
        # Corresponds to the JSON property `tableColumnsDescending`
        # @return [Array<Boolean>]
        attr_accessor :table_columns_descending
      
        # Type of index, for example B-TREE.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # Boolean value indicating whether the index is unique.
        # Corresponds to the JSON property `unique`
        # @return [Boolean]
        attr_accessor :unique
        alias_method :unique?, :unique
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @name = args[:name] if args.key?(:name)
          @table_columns = args[:table_columns] if args.key?(:table_columns)
          @table_columns_descending = args[:table_columns_descending] if args.key?(:table_columns_descending)
          @type = args[:type] if args.key?(:type)
          @unique = args[:unique] if args.key?(:unique)
        end
      end
      
      # Metadata related to instance level network configuration.
      class InstanceNetworkConfig
        include Google::Apis::Core::Hashable
      
        # Optional. A list of external network authorized to access this instance.
        # Corresponds to the JSON property `authorizedExternalNetworks`
        # @return [Array<Google::Apis::DatamigrationV1::AuthorizedNetwork>]
        attr_accessor :authorized_external_networks
      
        # Optional. Enabling an outbound public IP address to support a database server
        # sending requests out into the internet.
        # Corresponds to the JSON property `enableOutboundPublicIp`
        # @return [Boolean]
        attr_accessor :enable_outbound_public_ip
        alias_method :enable_outbound_public_ip?, :enable_outbound_public_ip
      
        # Optional. Enabling public ip for the instance.
        # Corresponds to the JSON property `enablePublicIp`
        # @return [Boolean]
        attr_accessor :enable_public_ip
        alias_method :enable_public_ip?, :enable_public_ip
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @authorized_external_networks = args[:authorized_external_networks] if args.key?(:authorized_external_networks)
          @enable_outbound_public_ip = args[:enable_outbound_public_ip] if args.key?(:enable_outbound_public_ip)
          @enable_public_ip = args[:enable_public_ip] if args.key?(:enable_public_ip)
        end
      end
      
      # Filter based on relation between source value and compare value of type
      # integer in ConditionalColumnSetValue
      class IntComparisonFilter
        include Google::Apis::Core::Hashable
      
        # Required. Integer compare value to be used
        # Corresponds to the JSON property `value`
        # @return [Fixnum]
        attr_accessor :value
      
        # Required. Relation between source value and compare value
        # Corresponds to the JSON property `valueComparison`
        # @return [String]
        attr_accessor :value_comparison
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @value = args[:value] if args.key?(:value)
          @value_comparison = args[:value_comparison] if args.key?(:value_comparison)
        end
      end
      
      # Issue related to the entity.
      class Issue
        include Google::Apis::Core::Hashable
      
        # The category ID.
        # Corresponds to the JSON property `categoryId`
        # @return [String]
        attr_accessor :category_id
      
        # Entity full name.
        # Corresponds to the JSON property `entityFullName`
        # @return [String]
        attr_accessor :entity_full_name
      
        # The entity type (if the DDL is for a sub entity).
        # Corresponds to the JSON property `entityType`
        # @return [String]
        attr_accessor :entity_type
      
        # The group ID.
        # Corresponds to the JSON property `groupId`
        # @return [String]
        attr_accessor :group_id
      
        # Unique Issue ID. Use this ID when referencing a specific issue in other API
        # calls, such as DataMigrationService.SetIssuesState.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # The source of the issue (deterministic, gemini, etc).
        # Corresponds to the JSON property `issueOrigin`
        # @return [String]
        attr_accessor :issue_origin
      
        # Output only. The state of the issue (open, resolved, etc).
        # Corresponds to the JSON property `issueState`
        # @return [String]
        attr_accessor :issue_state
      
        # Issue detailed message.
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        # Issue position.
        # Corresponds to the JSON property `position`
        # @return [Google::Apis::DatamigrationV1::FetchIssuesResponseIssuePosition]
        attr_accessor :position
      
        # Severity of the issue.
        # Corresponds to the JSON property `severity`
        # @return [String]
        attr_accessor :severity
      
        # The type of the issue.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @category_id = args[:category_id] if args.key?(:category_id)
          @entity_full_name = args[:entity_full_name] if args.key?(:entity_full_name)
          @entity_type = args[:entity_type] if args.key?(:entity_type)
          @group_id = args[:group_id] if args.key?(:group_id)
          @id = args[:id] if args.key?(:id)
          @issue_origin = args[:issue_origin] if args.key?(:issue_origin)
          @issue_state = args[:issue_state] if args.key?(:issue_state)
          @message = args[:message] if args.key?(:message)
          @position = args[:position] if args.key?(:position)
          @severity = args[:severity] if args.key?(:severity)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Aggregate issue information.
      class IssueAggregateData
        include Google::Apis::Core::Hashable
      
        # Number of error issues.
        # Corresponds to the JSON property `errorCount`
        # @return [Fixnum]
        attr_accessor :error_count
      
        # Number of info issues.
        # Corresponds to the JSON property `infoCount`
        # @return [Fixnum]
        attr_accessor :info_count
      
        # Number of warning issues.
        # Corresponds to the JSON property `warningCount`
        # @return [Fixnum]
        attr_accessor :warning_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error_count = args[:error_count] if args.key?(:error_count)
          @info_count = args[:info_count] if args.key?(:info_count)
          @warning_count = args[:warning_count] if args.key?(:warning_count)
        end
      end
      
      # Describes a URL link.
      class Link
        include Google::Apis::Core::Hashable
      
        # Describes what the link offers.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # The URL of the link.
        # Corresponds to the JSON property `url`
        # @return [String]
        attr_accessor :url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @url = args[:url] if args.key?(:url)
        end
      end
      
      # Response message for 'ListConnectionProfiles' request.
      class ListConnectionProfilesResponse
        include Google::Apis::Core::Hashable
      
        # The response list of connection profiles.
        # Corresponds to the JSON property `connectionProfiles`
        # @return [Array<Google::Apis::DatamigrationV1::ConnectionProfile>]
        attr_accessor :connection_profiles
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Locations that could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @connection_profiles = args[:connection_profiles] if args.key?(:connection_profiles)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # Response message for 'ListConversionWorkspaces' request.
      class ListConversionWorkspacesResponse
        include Google::Apis::Core::Hashable
      
        # The list of conversion workspace objects.
        # Corresponds to the JSON property `conversionWorkspaces`
        # @return [Array<Google::Apis::DatamigrationV1::ConversionWorkspace>]
        attr_accessor :conversion_workspaces
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Locations that could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @conversion_workspaces = args[:conversion_workspaces] if args.key?(:conversion_workspaces)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # The response message for Locations.ListLocations.
      class ListLocationsResponse
        include Google::Apis::Core::Hashable
      
        # A list of locations that matches the specified filter in the request.
        # Corresponds to the JSON property `locations`
        # @return [Array<Google::Apis::DatamigrationV1::Location>]
        attr_accessor :locations
      
        # The standard List next-page token.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @locations = args[:locations] if args.key?(:locations)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response message for 'ListMappingRulesRequest' request.
      class ListMappingRulesResponse
        include Google::Apis::Core::Hashable
      
        # The list of conversion workspace mapping rules.
        # Corresponds to the JSON property `mappingRules`
        # @return [Array<Google::Apis::DatamigrationV1::MappingRule>]
        attr_accessor :mapping_rules
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mapping_rules = args[:mapping_rules] if args.key?(:mapping_rules)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response containing the objects for a migration job.
      class ListMigrationJobObjectsResponse
        include Google::Apis::Core::Hashable
      
        # List of migration job objects.
        # Corresponds to the JSON property `migrationJobObjects`
        # @return [Array<Google::Apis::DatamigrationV1::MigrationJobObject>]
        attr_accessor :migration_job_objects
      
        # A token, which can be sent as `page_token` to retrieve the next page.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @migration_job_objects = args[:migration_job_objects] if args.key?(:migration_job_objects)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response message for 'ListMigrationJobs' request.
      class ListMigrationJobsResponse
        include Google::Apis::Core::Hashable
      
        # The list of migration jobs objects.
        # Corresponds to the JSON property `migrationJobs`
        # @return [Array<Google::Apis::DatamigrationV1::MigrationJob>]
        attr_accessor :migration_jobs
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Locations that could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @migration_jobs = args[:migration_jobs] if args.key?(:migration_jobs)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # The response message for Operations.ListOperations.
      class ListOperationsResponse
        include Google::Apis::Core::Hashable
      
        # The standard List next-page token.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # A list of operations that matches the specified filter in the request.
        # Corresponds to the JSON property `operations`
        # @return [Array<Google::Apis::DatamigrationV1::Operation>]
        attr_accessor :operations
      
        # Unordered list. Unreachable resources. Populated when the request sets `
        # ListOperationsRequest.return_partial_success` and reads across collections.
        # For example, when attempting to list all resources across all supported
        # locations.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @operations = args[:operations] if args.key?(:operations)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # Response message for 'ListPrivateConnections' request.
      class ListPrivateConnectionsResponse
        include Google::Apis::Core::Hashable
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # List of private connections.
        # Corresponds to the JSON property `privateConnections`
        # @return [Array<Google::Apis::DatamigrationV1::PrivateConnection>]
        attr_accessor :private_connections
      
        # Locations that could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @private_connections = args[:private_connections] if args.key?(:private_connections)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # Provides a localized error message that is safe to return to the user which
      # can be attached to an RPC error.
      class LocalizedMessage
        include Google::Apis::Core::Hashable
      
        # The locale used following the specification defined at https://www.rfc-editor.
        # org/rfc/bcp/bcp47.txt. Examples are: "en-US", "fr-CH", "es-MX"
        # Corresponds to the JSON property `locale`
        # @return [String]
        attr_accessor :locale
      
        # The localized error message in the above locale.
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @locale = args[:locale] if args.key?(:locale)
          @message = args[:message] if args.key?(:message)
        end
      end
      
      # A resource that represents a Google Cloud location.
      class Location
        include Google::Apis::Core::Hashable
      
        # The friendly name for this location, typically a nearby city name. For example,
        # "Tokyo".
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Cross-service attributes for the location. For example `"cloud.googleapis.com/
        # region": "us-east1"`
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # The canonical id for this location. For example: `"us-east1"`.
        # Corresponds to the JSON property `locationId`
        # @return [String]
        attr_accessor :location_id
      
        # Service-specific metadata. For example the available capacity at the given
        # location.
        # Corresponds to the JSON property `metadata`
        # @return [Hash<String,Object>]
        attr_accessor :metadata
      
        # Resource name for the location, which may vary between implementations. For
        # example: `"projects/example-project/locations/us-east1"`
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @display_name = args[:display_name] if args.key?(:display_name)
          @labels = args[:labels] if args.key?(:labels)
          @location_id = args[:location_id] if args.key?(:location_id)
          @metadata = args[:metadata] if args.key?(:metadata)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Configuration to specify the Oracle directories to access the log files.
      class LogFileDirectories
        include Google::Apis::Core::Hashable
      
        # Required. Oracle directory for archived logs.
        # Corresponds to the JSON property `archivedLogDirectory`
        # @return [String]
        attr_accessor :archived_log_directory
      
        # Required. Oracle directory for online logs.
        # Corresponds to the JSON property `onlineLogDirectory`
        # @return [String]
        attr_accessor :online_log_directory
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @archived_log_directory = args[:archived_log_directory] if args.key?(:archived_log_directory)
          @online_log_directory = args[:online_log_directory] if args.key?(:online_log_directory)
        end
      end
      
      # Configuration to use LogMiner CDC method.
      class LogMiner
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request for looking up a specific migration job object by its source object
      # identifier.
      class LookupMigrationJobObjectRequest
        include Google::Apis::Core::Hashable
      
        # An identifier for the Migration Job Object.
        # Corresponds to the JSON property `sourceObjectIdentifier`
        # @return [Google::Apis::DatamigrationV1::SourceObjectIdentifier]
        attr_accessor :source_object_identifier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @source_object_identifier = args[:source_object_identifier] if args.key?(:source_object_identifier)
        end
      end
      
      # MachineConfig describes the configuration of a machine.
      class MachineConfig
        include Google::Apis::Core::Hashable
      
        # The number of CPU's in the VM instance.
        # Corresponds to the JSON property `cpuCount`
        # @return [Fixnum]
        attr_accessor :cpu_count
      
        # Optional. Machine type of the VM instance. E.g. "n2-highmem-4", "n2-highmem-8",
        # "c4a-highmem-4-lssd". cpu_count must match the number of vCPUs in the machine
        # type.
        # Corresponds to the JSON property `machineType`
        # @return [String]
        attr_accessor :machine_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cpu_count = args[:cpu_count] if args.key?(:cpu_count)
          @machine_type = args[:machine_type] if args.key?(:machine_type)
        end
      end
      
      # Definition of a transformation that is to be applied to a group of entities in
      # the source schema. Several such transformations can be applied to an entity
      # sequentially to define the corresponding entity in the target schema.
      class MappingRule
        include Google::Apis::Core::Hashable
      
        # Options to configure rule type ConditionalColumnSetValue. The rule is used to
        # transform the data which is being replicated/migrated. The rule filter field
        # can refer to one or more entities. The rule scope can be one of: Column.
        # Corresponds to the JSON property `conditionalColumnSetValue`
        # @return [Google::Apis::DatamigrationV1::ConditionalColumnSetValue]
        attr_accessor :conditional_column_set_value
      
        # Options to configure rule type ConvertROWIDToColumn. The rule is used to add
        # column rowid to destination tables based on an Oracle rowid function/property.
        # The rule filter field can refer to one or more entities. The rule scope can be
        # one of: Table. This rule requires additional filter to be specified beyond the
        # basic rule filter field, which is whether or not to work on tables which
        # already have a primary key defined.
        # Corresponds to the JSON property `convertRowidColumn`
        # @return [Google::Apis::DatamigrationV1::ConvertRowIdToColumn]
        attr_accessor :convert_rowid_column
      
        # Optional. A human readable name
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Options to configure rule type EntityMove. The rule is used to move an entity
        # to a new schema. The rule filter field can refer to one or more entities. The
        # rule scope can be one of: Table, Column, Constraint, Index, View, Function,
        # Stored Procedure, Materialized View, Sequence, UDT
        # Corresponds to the JSON property `entityMove`
        # @return [Google::Apis::DatamigrationV1::EntityMove]
        attr_accessor :entity_move
      
        # A filter defining the entities that a mapping rule should be applied to. When
        # more than one field is specified, the rule is applied only to entities which
        # match all the fields.
        # Corresponds to the JSON property `filter`
        # @return [Google::Apis::DatamigrationV1::MappingRuleFilter]
        attr_accessor :filter
      
        # Options to configure rule type FilterTableColumns. The rule is used to filter
        # the list of columns to include or exclude from a table. The rule filter field
        # can refer to one entity. The rule scope can be: Table Only one of the two
        # lists can be specified for the rule.
        # Corresponds to the JSON property `filterTableColumns`
        # @return [Google::Apis::DatamigrationV1::FilterTableColumns]
        attr_accessor :filter_table_columns
      
        # Options to configure rule type MultiColumnDatatypeChange. The rule is used to
        # change the data type and associated properties of multiple columns at once.
        # The rule filter field can refer to one or more entities. The rule scope can be
        # one of:Column. This rule requires additional filters to be specified beyond
        # the basic rule filter field, which is the source data type, but the rule
        # supports additional filtering capabilities such as the minimum and maximum
        # field length. All additional filters which are specified are required to be
        # met in order for the rule to be applied (logical AND between the fields).
        # Corresponds to the JSON property `multiColumnDataTypeChange`
        # @return [Google::Apis::DatamigrationV1::MultiColumnDatatypeChange]
        attr_accessor :multi_column_data_type_change
      
        # Options to configure rule type MultiEntityRename. The rule is used to rename
        # multiple entities. The rule filter field can refer to one or more entities.
        # The rule scope can be one of: Database, Schema, Table, Column, Constraint,
        # Index, View, Function, Stored Procedure, Materialized View, Sequence, UDT
        # Corresponds to the JSON property `multiEntityRename`
        # @return [Google::Apis::DatamigrationV1::MultiEntityRename]
        attr_accessor :multi_entity_rename
      
        # Full name of the mapping rule resource, in the form of: projects/`project`/
        # locations/`location`/conversionWorkspaces/`set`/mappingRule/`rule`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The timestamp that the revision was created.
        # Corresponds to the JSON property `revisionCreateTime`
        # @return [String]
        attr_accessor :revision_create_time
      
        # Output only. The revision ID of the mapping rule. A new revision is committed
        # whenever the mapping rule is changed in any way. The format is an 8-character
        # hexadecimal string.
        # Corresponds to the JSON property `revisionId`
        # @return [String]
        attr_accessor :revision_id
      
        # Required. The order in which the rule is applied. Lower order rules are
        # applied before higher value rules so they may end up being overridden.
        # Corresponds to the JSON property `ruleOrder`
        # @return [Fixnum]
        attr_accessor :rule_order
      
        # Required. The rule scope
        # Corresponds to the JSON property `ruleScope`
        # @return [String]
        attr_accessor :rule_scope
      
        # Deprecated: Options to configure rule type SetTablePrimaryKey. The rule is
        # used to specify the columns and name to configure/alter the primary key of a
        # table. The rule filter field can refer to one entity. The rule scope can be
        # one of: Table.
        # Corresponds to the JSON property `setTablePrimaryKey`
        # @return [Google::Apis::DatamigrationV1::SetTablePrimaryKey]
        attr_accessor :set_table_primary_key
      
        # Options to configure rule type SingleColumnChange. The rule is used to change
        # the properties of a column. The rule filter field can refer to one entity. The
        # rule scope can be one of: Column. When using this rule, if a field is not
        # specified than the destination column's configuration will be the same as the
        # one in the source column..
        # Corresponds to the JSON property `singleColumnChange`
        # @return [Google::Apis::DatamigrationV1::SingleColumnChange]
        attr_accessor :single_column_change
      
        # Options to configure rule type SingleEntityRename. The rule is used to rename
        # an entity. The rule filter field can refer to only one entity. The rule scope
        # can be one of: Database, Schema, Table, Column, Constraint, Index, View,
        # Function, Stored Procedure, Materialized View, Sequence, UDT, Synonym
        # Corresponds to the JSON property `singleEntityRename`
        # @return [Google::Apis::DatamigrationV1::SingleEntityRename]
        attr_accessor :single_entity_rename
      
        # Options to configure rule type SinglePackageChange. The rule is used to alter
        # the sql code for a package entities. The rule filter field can refer to one
        # entity. The rule scope can be: Package
        # Corresponds to the JSON property `singlePackageChange`
        # @return [Google::Apis::DatamigrationV1::SinglePackageChange]
        attr_accessor :single_package_change
      
        # Options to configure rule type SourceSqlChange. The rule is used to alter the
        # sql code for database entities. The rule filter field can refer to one entity.
        # The rule scope can be: StoredProcedure, Function, Trigger, View
        # Corresponds to the JSON property `sourceSqlChange`
        # @return [Google::Apis::DatamigrationV1::SourceSqlChange]
        attr_accessor :source_sql_change
      
        # Optional. The mapping rule state
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @conditional_column_set_value = args[:conditional_column_set_value] if args.key?(:conditional_column_set_value)
          @convert_rowid_column = args[:convert_rowid_column] if args.key?(:convert_rowid_column)
          @display_name = args[:display_name] if args.key?(:display_name)
          @entity_move = args[:entity_move] if args.key?(:entity_move)
          @filter = args[:filter] if args.key?(:filter)
          @filter_table_columns = args[:filter_table_columns] if args.key?(:filter_table_columns)
          @multi_column_data_type_change = args[:multi_column_data_type_change] if args.key?(:multi_column_data_type_change)
          @multi_entity_rename = args[:multi_entity_rename] if args.key?(:multi_entity_rename)
          @name = args[:name] if args.key?(:name)
          @revision_create_time = args[:revision_create_time] if args.key?(:revision_create_time)
          @revision_id = args[:revision_id] if args.key?(:revision_id)
          @rule_order = args[:rule_order] if args.key?(:rule_order)
          @rule_scope = args[:rule_scope] if args.key?(:rule_scope)
          @set_table_primary_key = args[:set_table_primary_key] if args.key?(:set_table_primary_key)
          @single_column_change = args[:single_column_change] if args.key?(:single_column_change)
          @single_entity_rename = args[:single_entity_rename] if args.key?(:single_entity_rename)
          @single_package_change = args[:single_package_change] if args.key?(:single_package_change)
          @source_sql_change = args[:source_sql_change] if args.key?(:source_sql_change)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # A filter defining the entities that a mapping rule should be applied to. When
      # more than one field is specified, the rule is applied only to entities which
      # match all the fields.
      class MappingRuleFilter
        include Google::Apis::Core::Hashable
      
        # Optional. The rule should be applied to specific entities defined by their
        # fully qualified names.
        # Corresponds to the JSON property `entities`
        # @return [Array<String>]
        attr_accessor :entities
      
        # Optional. The rule should be applied to entities whose non-qualified name
        # contains the given string.
        # Corresponds to the JSON property `entityNameContains`
        # @return [String]
        attr_accessor :entity_name_contains
      
        # Optional. The rule should be applied to entities whose non-qualified name
        # starts with the given prefix.
        # Corresponds to the JSON property `entityNamePrefix`
        # @return [String]
        attr_accessor :entity_name_prefix
      
        # Optional. The rule should be applied to entities whose non-qualified name ends
        # with the given suffix.
        # Corresponds to the JSON property `entityNameSuffix`
        # @return [String]
        attr_accessor :entity_name_suffix
      
        # Optional. The rule should be applied to entities whose parent entity (fully
        # qualified name) matches the given value. For example, if the rule applies to a
        # table entity, the expected value should be a schema (schema). If the rule
        # applies to a column or index entity, the expected value can be either a schema
        # (schema) or a table (schema.table)
        # Corresponds to the JSON property `parentEntity`
        # @return [String]
        attr_accessor :parent_entity
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @entities = args[:entities] if args.key?(:entities)
          @entity_name_contains = args[:entity_name_contains] if args.key?(:entity_name_contains)
          @entity_name_prefix = args[:entity_name_prefix] if args.key?(:entity_name_prefix)
          @entity_name_suffix = args[:entity_name_suffix] if args.key?(:entity_name_suffix)
          @parent_entity = args[:parent_entity] if args.key?(:parent_entity)
        end
      end
      
      # MaterializedView's parent is a schema.
      class MaterializedViewEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # View indices.
        # Corresponds to the JSON property `indices`
        # @return [Array<Google::Apis::DatamigrationV1::IndexEntity>]
        attr_accessor :indices
      
        # The SQL code which creates the view.
        # Corresponds to the JSON property `sqlCode`
        # @return [String]
        attr_accessor :sql_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @indices = args[:indices] if args.key?(:indices)
          @sql_code = args[:sql_code] if args.key?(:sql_code)
        end
      end
      
      # Represents a Database Migration Service migration job object.
      class MigrationJob
        include Google::Apis::Core::Hashable
      
        # The CMEK (customer-managed encryption key) fully qualified key name used for
        # the migration job. This field supports all migration jobs types except for: *
        # Mysql to Mysql (use the cmek field in the cloudsql connection profile instead).
        # * PostrgeSQL to PostgreSQL (use the cmek field in the cloudsql connection
        # profile instead). * PostgreSQL to AlloyDB (use the kms_key_name field in the
        # alloydb connection profile instead). Each Cloud CMEK key has the following
        # format: projects/[PROJECT]/locations/[REGION]/keyRings/[RING]/cryptoKeys/[
        # KEY_NAME]
        # Corresponds to the JSON property `cmekKeyName`
        # @return [String]
        attr_accessor :cmek_key_name
      
        # A conversion workspace's version.
        # Corresponds to the JSON property `conversionWorkspace`
        # @return [Google::Apis::DatamigrationV1::ConversionWorkspaceInfo]
        attr_accessor :conversion_workspace
      
        # Output only. The timestamp when the migration job resource was created. A
        # timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "
        # 2014-10-02T15:01:23.045123456Z".
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Required. The resource name (URI) of the destination connection profile.
        # Corresponds to the JSON property `destination`
        # @return [String]
        attr_accessor :destination
      
        # A message defining the database engine and provider.
        # Corresponds to the JSON property `destinationDatabase`
        # @return [Google::Apis::DatamigrationV1::DatabaseType]
        attr_accessor :destination_database
      
        # The migration job display name.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Dump flags definition.
        # Corresponds to the JSON property `dumpFlags`
        # @return [Google::Apis::DatamigrationV1::DumpFlags]
        attr_accessor :dump_flags
      
        # The path to the dump file in Google Cloud Storage, in the format: (gs://[
        # BUCKET_NAME]/[OBJECT_NAME]). This field and the "dump_flags" field are
        # mutually exclusive.
        # Corresponds to the JSON property `dumpPath`
        # @return [String]
        attr_accessor :dump_path
      
        # Optional. The type of the data dump. Supported for MySQL to CloudSQL for MySQL
        # migrations only.
        # Corresponds to the JSON property `dumpType`
        # @return [String]
        attr_accessor :dump_type
      
        # Output only. The duration of the migration job (in seconds). A duration in
        # seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
        # Corresponds to the JSON property `duration`
        # @return [String]
        attr_accessor :duration
      
        # Output only. If the migration job is completed, the time when it was completed.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::DatamigrationV1::Status]
        attr_accessor :error
      
        # This field can be used to select the entities to migrate as part of the
        # migration job. It uses AIP-160 notation to select a subset of the entities
        # configured on the associated conversion-workspace. This field should not be
        # set on migration-jobs that are not associated with a conversion workspace.
        # Corresponds to the JSON property `filter`
        # @return [String]
        attr_accessor :filter
      
        # The resource labels for migration job to use to annotate any related
        # underlying resources such as Compute Engine VMs. An object containing a list
        # of "key": "value" pairs. Example: `` "name": "wrench", "mass": "1.3kg", "count"
        # : "3" ``.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Configuration for MySQL to MySQL migrations.
        # Corresponds to the JSON property `mysqlHomogeneousConfig`
        # @return [Google::Apis::DatamigrationV1::MySqlHomogeneousConfig]
        attr_accessor :mysql_homogeneous_config
      
        # The name (URI) of this migration job resource, in the form of: projects/`
        # project`/locations/`location`/migrationJobs/`migrationJob`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Configuration for the objects to be migrated.
        # Corresponds to the JSON property `objectsConfig`
        # @return [Google::Apis::DatamigrationV1::MigrationJobObjectsConfig]
        attr_accessor :objects_config
      
        # Configuration for heterogeneous **Oracle to Cloud SQL for PostgreSQL** and **
        # Oracle to AlloyDB for PostgreSQL** migrations.
        # Corresponds to the JSON property `oracleToPostgresConfig`
        # @return [Google::Apis::DatamigrationV1::OracleToPostgresConfig]
        attr_accessor :oracle_to_postgres_config
      
        # Optional. A failback replication pointer to the resource name (URI) of the
        # original migration job.
        # Corresponds to the JSON property `originalMigrationName`
        # @return [String]
        attr_accessor :original_migration_name
      
        # Performance configuration definition.
        # Corresponds to the JSON property `performanceConfig`
        # @return [Google::Apis::DatamigrationV1::PerformanceConfig]
        attr_accessor :performance_config
      
        # Output only. The current migration job phase.
        # Corresponds to the JSON property `phase`
        # @return [String]
        attr_accessor :phase
      
        # Configuration for PostgreSQL to PostgreSQL migrations.
        # Corresponds to the JSON property `postgresHomogeneousConfig`
        # @return [Google::Apis::DatamigrationV1::PostgresHomogeneousConfig]
        attr_accessor :postgres_homogeneous_config
      
        # Configuration for heterogeneous failback migrations from **PostgreSQL to SQL
        # Server**.
        # Corresponds to the JSON property `postgresToSqlserverConfig`
        # @return [Google::Apis::DatamigrationV1::PostgresToSqlServerConfig]
        attr_accessor :postgres_to_sqlserver_config
      
        # Output only. Migration job mode. Migration jobs can be standard forward jobs
        # or failback migration jobs.
        # Corresponds to the JSON property `purpose`
        # @return [String]
        attr_accessor :purpose
      
        # The details needed to configure a reverse SSH tunnel between the source and
        # destination databases. These details will be used when calling the
        # generateSshScript method (see https://cloud.google.com/database-migration/docs/
        # reference/rest/v1/projects.locations.migrationJobs/generateSshScript) to
        # produce the script that will help set up the reverse SSH tunnel, and to set up
        # the VPC peering between the Cloud SQL private network and the VPC.
        # Corresponds to the JSON property `reverseSshConnectivity`
        # @return [Google::Apis::DatamigrationV1::ReverseSshConnectivity]
        attr_accessor :reverse_ssh_connectivity
      
        # Output only. Reserved for future use.
        # Corresponds to the JSON property `satisfiesPzi`
        # @return [Boolean]
        attr_accessor :satisfies_pzi
        alias_method :satisfies_pzi?, :satisfies_pzi
      
        # Output only. Reserved for future use.
        # Corresponds to the JSON property `satisfiesPzs`
        # @return [Boolean]
        attr_accessor :satisfies_pzs
        alias_method :satisfies_pzs?, :satisfies_pzs
      
        # Required. The resource name (URI) of the source connection profile.
        # Corresponds to the JSON property `source`
        # @return [String]
        attr_accessor :source
      
        # A message defining the database engine and provider.
        # Corresponds to the JSON property `sourceDatabase`
        # @return [Google::Apis::DatamigrationV1::DatabaseType]
        attr_accessor :source_database
      
        # Configuration for homogeneous migration to Cloud SQL for SQL Server.
        # Corresponds to the JSON property `sqlserverHomogeneousMigrationJobConfig`
        # @return [Google::Apis::DatamigrationV1::SqlServerHomogeneousMigrationJobConfig]
        attr_accessor :sqlserver_homogeneous_migration_job_config
      
        # Configuration for heterogeneous **SQL Server to Cloud SQL for PostgreSQL**
        # migrations.
        # Corresponds to the JSON property `sqlserverToPostgresConfig`
        # @return [Google::Apis::DatamigrationV1::SqlServerToPostgresConfig]
        attr_accessor :sqlserver_to_postgres_config
      
        # The current migration job state.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # The source database will allow incoming connections from the public IP of the
        # destination database. You can retrieve the public IP of the Cloud SQL instance
        # from the Cloud SQL console or using Cloud SQL APIs. No additional
        # configuration is required.
        # Corresponds to the JSON property `staticIpConnectivity`
        # @return [Google::Apis::DatamigrationV1::StaticIpConnectivity]
        attr_accessor :static_ip_connectivity
      
        # Required. The migration job type.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # Output only. The timestamp when the migration job resource was last updated. A
        # timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "
        # 2014-10-02T15:01:23.045123456Z".
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # The details of the VPC where the source database is located in Google Cloud.
        # We will use this information to set up the VPC peering connection between
        # Cloud SQL and this VPC.
        # Corresponds to the JSON property `vpcPeeringConnectivity`
        # @return [Google::Apis::DatamigrationV1::VpcPeeringConnectivity]
        attr_accessor :vpc_peering_connectivity
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cmek_key_name = args[:cmek_key_name] if args.key?(:cmek_key_name)
          @conversion_workspace = args[:conversion_workspace] if args.key?(:conversion_workspace)
          @create_time = args[:create_time] if args.key?(:create_time)
          @destination = args[:destination] if args.key?(:destination)
          @destination_database = args[:destination_database] if args.key?(:destination_database)
          @display_name = args[:display_name] if args.key?(:display_name)
          @dump_flags = args[:dump_flags] if args.key?(:dump_flags)
          @dump_path = args[:dump_path] if args.key?(:dump_path)
          @dump_type = args[:dump_type] if args.key?(:dump_type)
          @duration = args[:duration] if args.key?(:duration)
          @end_time = args[:end_time] if args.key?(:end_time)
          @error = args[:error] if args.key?(:error)
          @filter = args[:filter] if args.key?(:filter)
          @labels = args[:labels] if args.key?(:labels)
          @mysql_homogeneous_config = args[:mysql_homogeneous_config] if args.key?(:mysql_homogeneous_config)
          @name = args[:name] if args.key?(:name)
          @objects_config = args[:objects_config] if args.key?(:objects_config)
          @oracle_to_postgres_config = args[:oracle_to_postgres_config] if args.key?(:oracle_to_postgres_config)
          @original_migration_name = args[:original_migration_name] if args.key?(:original_migration_name)
          @performance_config = args[:performance_config] if args.key?(:performance_config)
          @phase = args[:phase] if args.key?(:phase)
          @postgres_homogeneous_config = args[:postgres_homogeneous_config] if args.key?(:postgres_homogeneous_config)
          @postgres_to_sqlserver_config = args[:postgres_to_sqlserver_config] if args.key?(:postgres_to_sqlserver_config)
          @purpose = args[:purpose] if args.key?(:purpose)
          @reverse_ssh_connectivity = args[:reverse_ssh_connectivity] if args.key?(:reverse_ssh_connectivity)
          @satisfies_pzi = args[:satisfies_pzi] if args.key?(:satisfies_pzi)
          @satisfies_pzs = args[:satisfies_pzs] if args.key?(:satisfies_pzs)
          @source = args[:source] if args.key?(:source)
          @source_database = args[:source_database] if args.key?(:source_database)
          @sqlserver_homogeneous_migration_job_config = args[:sqlserver_homogeneous_migration_job_config] if args.key?(:sqlserver_homogeneous_migration_job_config)
          @sqlserver_to_postgres_config = args[:sqlserver_to_postgres_config] if args.key?(:sqlserver_to_postgres_config)
          @state = args[:state] if args.key?(:state)
          @static_ip_connectivity = args[:static_ip_connectivity] if args.key?(:static_ip_connectivity)
          @type = args[:type] if args.key?(:type)
          @update_time = args[:update_time] if args.key?(:update_time)
          @vpc_peering_connectivity = args[:vpc_peering_connectivity] if args.key?(:vpc_peering_connectivity)
        end
      end
      
      # A specific Migration Job Object (e.g. a specifc DB Table)
      class MigrationJobObject
        include Google::Apis::Core::Hashable
      
        # Output only. The creation time of the migration job object.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::DatamigrationV1::Status]
        attr_accessor :error
      
        # Metadata for heterogeneous migration jobs objects.
        # Corresponds to the JSON property `heterogeneousMetadata`
        # @return [Google::Apis::DatamigrationV1::HeterogeneousMetadata]
        attr_accessor :heterogeneous_metadata
      
        # The object's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The phase of the migration job object.
        # Corresponds to the JSON property `phase`
        # @return [String]
        attr_accessor :phase
      
        # An identifier for the Migration Job Object.
        # Corresponds to the JSON property `sourceObject`
        # @return [Google::Apis::DatamigrationV1::SourceObjectIdentifier]
        attr_accessor :source_object
      
        # The state of the migration job object.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Output only. The last update time of the migration job object.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @error = args[:error] if args.key?(:error)
          @heterogeneous_metadata = args[:heterogeneous_metadata] if args.key?(:heterogeneous_metadata)
          @name = args[:name] if args.key?(:name)
          @phase = args[:phase] if args.key?(:phase)
          @source_object = args[:source_object] if args.key?(:source_object)
          @state = args[:state] if args.key?(:state)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Configuration for the objects to be migrated.
      class MigrationJobObjectsConfig
        include Google::Apis::Core::Hashable
      
        # List of configurations for the source objects to be migrated.
        # Corresponds to the JSON property `sourceObjectsConfig`
        # @return [Google::Apis::DatamigrationV1::SourceObjectsConfig]
        attr_accessor :source_objects_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @source_objects_config = args[:source_objects_config] if args.key?(:source_objects_config)
        end
      end
      
      # Error message of a verification Migration job.
      class MigrationJobVerificationError
        include Google::Apis::Core::Hashable
      
        # Output only. An instance of ErrorCode specifying the error that occurred.
        # Corresponds to the JSON property `errorCode`
        # @return [String]
        attr_accessor :error_code
      
        # Output only. A specific detailed error message, if supplied by the engine.
        # Corresponds to the JSON property `errorDetailMessage`
        # @return [String]
        attr_accessor :error_detail_message
      
        # Output only. A formatted message with further details about the error and a
        # CTA.
        # Corresponds to the JSON property `errorMessage`
        # @return [String]
        attr_accessor :error_message
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error_code = args[:error_code] if args.key?(:error_code)
          @error_detail_message = args[:error_detail_message] if args.key?(:error_detail_message)
          @error_message = args[:error_message] if args.key?(:error_message)
        end
      end
      
      # Options to configure rule type MultiColumnDatatypeChange. The rule is used to
      # change the data type and associated properties of multiple columns at once.
      # The rule filter field can refer to one or more entities. The rule scope can be
      # one of:Column. This rule requires additional filters to be specified beyond
      # the basic rule filter field, which is the source data type, but the rule
      # supports additional filtering capabilities such as the minimum and maximum
      # field length. All additional filters which are specified are required to be
      # met in order for the rule to be applied (logical AND between the fields).
      class MultiColumnDatatypeChange
        include Google::Apis::Core::Hashable
      
        # Optional. Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # Required. New data type.
        # Corresponds to the JSON property `newDataType`
        # @return [String]
        attr_accessor :new_data_type
      
        # Optional. Column fractional seconds precision - used only for timestamp based
        # datatypes - if not specified and relevant uses the source column fractional
        # seconds precision.
        # Corresponds to the JSON property `overrideFractionalSecondsPrecision`
        # @return [Fixnum]
        attr_accessor :override_fractional_seconds_precision
      
        # Optional. Column length - e.g. varchar (50) - if not specified and relevant
        # uses the source column length.
        # Corresponds to the JSON property `overrideLength`
        # @return [Fixnum]
        attr_accessor :override_length
      
        # Optional. Column precision - when relevant - if not specified and relevant
        # uses the source column precision.
        # Corresponds to the JSON property `overridePrecision`
        # @return [Fixnum]
        attr_accessor :override_precision
      
        # Optional. Column scale - when relevant - if not specified and relevant uses
        # the source column scale.
        # Corresponds to the JSON property `overrideScale`
        # @return [Fixnum]
        attr_accessor :override_scale
      
        # Required. Filter on source data type.
        # Corresponds to the JSON property `sourceDataTypeFilter`
        # @return [String]
        attr_accessor :source_data_type_filter
      
        # Filter for fixed point number data types such as NUMERIC/NUMBER
        # Corresponds to the JSON property `sourceNumericFilter`
        # @return [Google::Apis::DatamigrationV1::SourceNumericFilter]
        attr_accessor :source_numeric_filter
      
        # Filter for text-based data types like varchar.
        # Corresponds to the JSON property `sourceTextFilter`
        # @return [Google::Apis::DatamigrationV1::SourceTextFilter]
        attr_accessor :source_text_filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @new_data_type = args[:new_data_type] if args.key?(:new_data_type)
          @override_fractional_seconds_precision = args[:override_fractional_seconds_precision] if args.key?(:override_fractional_seconds_precision)
          @override_length = args[:override_length] if args.key?(:override_length)
          @override_precision = args[:override_precision] if args.key?(:override_precision)
          @override_scale = args[:override_scale] if args.key?(:override_scale)
          @source_data_type_filter = args[:source_data_type_filter] if args.key?(:source_data_type_filter)
          @source_numeric_filter = args[:source_numeric_filter] if args.key?(:source_numeric_filter)
          @source_text_filter = args[:source_text_filter] if args.key?(:source_text_filter)
        end
      end
      
      # Options to configure rule type MultiEntityRename. The rule is used to rename
      # multiple entities. The rule filter field can refer to one or more entities.
      # The rule scope can be one of: Database, Schema, Table, Column, Constraint,
      # Index, View, Function, Stored Procedure, Materialized View, Sequence, UDT
      class MultiEntityRename
        include Google::Apis::Core::Hashable
      
        # Optional. The pattern used to generate the new entity's name. This pattern
        # must include the characters '`name`', which will be replaced with the name of
        # the original entity. For example, the pattern 't_`name`' for an entity name
        # jobs would be converted to 't_jobs'. If unspecified, the default value for
        # this field is '`name`'
        # Corresponds to the JSON property `newNamePattern`
        # @return [String]
        attr_accessor :new_name_pattern
      
        # Optional. Additional transformation that can be done on the source entity name
        # before it is being used by the new_name_pattern, for example lower case. If no
        # transformation is desired, use NO_TRANSFORMATION
        # Corresponds to the JSON property `sourceNameTransformation`
        # @return [String]
        attr_accessor :source_name_transformation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_name_pattern = args[:new_name_pattern] if args.key?(:new_name_pattern)
          @source_name_transformation = args[:source_name_transformation] if args.key?(:source_name_transformation)
        end
      end
      
      # Specifies connection parameters required specifically for MySQL databases.
      class MySqlConnectionProfile
        include Google::Apis::Core::Hashable
      
        # If the source is a Cloud SQL database, use this field to provide the Cloud SQL
        # instance ID of the source.
        # Corresponds to the JSON property `cloudSqlId`
        # @return [String]
        attr_accessor :cloud_sql_id
      
        # Required. The IP or hostname of the source MySQL database.
        # Corresponds to the JSON property `host`
        # @return [String]
        attr_accessor :host
      
        # Required. Input only. The password for the user that Database Migration
        # Service will be using to connect to the database. This field is not returned
        # on request, and the value is encrypted when stored in Database Migration
        # Service.
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # Output only. Indicates If this connection profile password is stored.
        # Corresponds to the JSON property `passwordSet`
        # @return [Boolean]
        attr_accessor :password_set
        alias_method :password_set?, :password_set
      
        # Required. The network port of the source MySQL database.
        # Corresponds to the JSON property `port`
        # @return [Fixnum]
        attr_accessor :port
      
        # Private Connectivity.
        # Corresponds to the JSON property `privateConnectivity`
        # @return [Google::Apis::DatamigrationV1::PrivateConnectivity]
        attr_accessor :private_connectivity
      
        # [Private Service Connect connectivity](https://cloud.google.com/vpc/docs/
        # private-service-connect#service-attachments)
        # Corresponds to the JSON property `privateServiceConnectConnectivity`
        # @return [Google::Apis::DatamigrationV1::PrivateServiceConnectConnectivity]
        attr_accessor :private_service_connect_connectivity
      
        # SSL configuration information.
        # Corresponds to the JSON property `ssl`
        # @return [Google::Apis::DatamigrationV1::SslConfig]
        attr_accessor :ssl
      
        # Static IP address connectivity configured on service project.
        # Corresponds to the JSON property `staticServiceIpConnectivity`
        # @return [Google::Apis::DatamigrationV1::StaticServiceIpConnectivity]
        attr_accessor :static_service_ip_connectivity
      
        # Required. The username that Database Migration Service will use to connect to
        # the database. The value is encrypted when stored in Database Migration Service.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cloud_sql_id = args[:cloud_sql_id] if args.key?(:cloud_sql_id)
          @host = args[:host] if args.key?(:host)
          @password = args[:password] if args.key?(:password)
          @password_set = args[:password_set] if args.key?(:password_set)
          @port = args[:port] if args.key?(:port)
          @private_connectivity = args[:private_connectivity] if args.key?(:private_connectivity)
          @private_service_connect_connectivity = args[:private_service_connect_connectivity] if args.key?(:private_service_connect_connectivity)
          @ssl = args[:ssl] if args.key?(:ssl)
          @static_service_ip_connectivity = args[:static_service_ip_connectivity] if args.key?(:static_service_ip_connectivity)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # Configuration for MySQL to MySQL migrations.
      class MySqlHomogeneousConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Whether the destination for the migration job is a primary instance.
        # Corresponds to the JSON property `isPrimaryDestination`
        # @return [Boolean]
        attr_accessor :is_primary_destination
        alias_method :is_primary_destination?, :is_primary_destination
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_primary_destination = args[:is_primary_destination] if args.key?(:is_primary_destination)
        end
      end
      
      # This resource represents a long-running operation that is the result of a
      # network API call.
      class Operation
        include Google::Apis::Core::Hashable
      
        # If the value is `false`, it means the operation is still in progress. If `true`
        # , the operation is completed, and either `error` or `response` is available.
        # Corresponds to the JSON property `done`
        # @return [Boolean]
        attr_accessor :done
        alias_method :done?, :done
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::DatamigrationV1::Status]
        attr_accessor :error
      
        # Service-specific metadata associated with the operation. It typically contains
        # progress information and common metadata such as create time. Some services
        # might not provide such metadata. Any method that returns a long-running
        # operation should document the metadata type, if any.
        # Corresponds to the JSON property `metadata`
        # @return [Hash<String,Object>]
        attr_accessor :metadata
      
        # The server-assigned name, which is only unique within the same service that
        # originally returns it. If you use the default HTTP mapping, the `name` should
        # be a resource name ending with `operations/`unique_id``.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The normal, successful response of the operation. If the original method
        # returns no data on success, such as `Delete`, the response is `google.protobuf.
        # Empty`. If the original method is standard `Get`/`Create`/`Update`, the
        # response should be the resource. For other methods, the response should have
        # the type `XxxResponse`, where `Xxx` is the original method name. For example,
        # if the original method name is `TakeSnapshot()`, the inferred response type is
        # `TakeSnapshotResponse`.
        # Corresponds to the JSON property `response`
        # @return [Hash<String,Object>]
        attr_accessor :response
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @done = args[:done] if args.key?(:done)
          @error = args[:error] if args.key?(:error)
          @metadata = args[:metadata] if args.key?(:metadata)
          @name = args[:name] if args.key?(:name)
          @response = args[:response] if args.key?(:response)
        end
      end
      
      # Configuration for Oracle Automatic Storage Management (ASM) connection.
      class OracleAsmConfig
        include Google::Apis::Core::Hashable
      
        # Required. ASM service name for the Oracle ASM connection.
        # Corresponds to the JSON property `asmService`
        # @return [String]
        attr_accessor :asm_service
      
        # Required. Hostname for the Oracle ASM connection.
        # Corresponds to the JSON property `hostname`
        # @return [String]
        attr_accessor :hostname
      
        # Required. Input only. Password for the Oracle ASM connection.
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # Output only. Indicates whether a new password is included in the request.
        # Corresponds to the JSON property `passwordSet`
        # @return [Boolean]
        attr_accessor :password_set
        alias_method :password_set?, :password_set
      
        # Required. Port for the Oracle ASM connection.
        # Corresponds to the JSON property `port`
        # @return [Fixnum]
        attr_accessor :port
      
        # SSL configuration information.
        # Corresponds to the JSON property `ssl`
        # @return [Google::Apis::DatamigrationV1::SslConfig]
        attr_accessor :ssl
      
        # Required. Username for the Oracle ASM connection.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @asm_service = args[:asm_service] if args.key?(:asm_service)
          @hostname = args[:hostname] if args.key?(:hostname)
          @password = args[:password] if args.key?(:password)
          @password_set = args[:password_set] if args.key?(:password_set)
          @port = args[:port] if args.key?(:port)
          @ssl = args[:ssl] if args.key?(:ssl)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # Configuration to use Oracle ASM to access the log files.
      class OracleAsmLogFileAccess
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Specifies connection parameters required specifically for Oracle databases.
      class OracleConnectionProfile
        include Google::Apis::Core::Hashable
      
        # Required. Database service for the Oracle connection.
        # Corresponds to the JSON property `databaseService`
        # @return [String]
        attr_accessor :database_service
      
        # Forward SSH Tunnel connectivity.
        # Corresponds to the JSON property `forwardSshConnectivity`
        # @return [Google::Apis::DatamigrationV1::ForwardSshTunnelConnectivity]
        attr_accessor :forward_ssh_connectivity
      
        # Required. The IP or hostname of the source Oracle database.
        # Corresponds to the JSON property `host`
        # @return [String]
        attr_accessor :host
      
        # Configuration for Oracle Automatic Storage Management (ASM) connection.
        # Corresponds to the JSON property `oracleAsmConfig`
        # @return [Google::Apis::DatamigrationV1::OracleAsmConfig]
        attr_accessor :oracle_asm_config
      
        # Required. Input only. The password for the user that Database Migration
        # Service will be using to connect to the database. This field is not returned
        # on request, and the value is encrypted when stored in Database Migration
        # Service.
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # Output only. Indicates whether a new password is included in the request.
        # Corresponds to the JSON property `passwordSet`
        # @return [Boolean]
        attr_accessor :password_set
        alias_method :password_set?, :password_set
      
        # Required. The network port of the source Oracle database.
        # Corresponds to the JSON property `port`
        # @return [Fixnum]
        attr_accessor :port
      
        # Private Connectivity.
        # Corresponds to the JSON property `privateConnectivity`
        # @return [Google::Apis::DatamigrationV1::PrivateConnectivity]
        attr_accessor :private_connectivity
      
        # SSL configuration information.
        # Corresponds to the JSON property `ssl`
        # @return [Google::Apis::DatamigrationV1::SslConfig]
        attr_accessor :ssl
      
        # Static IP address connectivity configured on service project.
        # Corresponds to the JSON property `staticServiceIpConnectivity`
        # @return [Google::Apis::DatamigrationV1::StaticServiceIpConnectivity]
        attr_accessor :static_service_ip_connectivity
      
        # Required. The username that Database Migration Service will use to connect to
        # the database. The value is encrypted when stored in Database Migration Service.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database_service = args[:database_service] if args.key?(:database_service)
          @forward_ssh_connectivity = args[:forward_ssh_connectivity] if args.key?(:forward_ssh_connectivity)
          @host = args[:host] if args.key?(:host)
          @oracle_asm_config = args[:oracle_asm_config] if args.key?(:oracle_asm_config)
          @password = args[:password] if args.key?(:password)
          @password_set = args[:password_set] if args.key?(:password_set)
          @port = args[:port] if args.key?(:port)
          @private_connectivity = args[:private_connectivity] if args.key?(:private_connectivity)
          @ssl = args[:ssl] if args.key?(:ssl)
          @static_service_ip_connectivity = args[:static_service_ip_connectivity] if args.key?(:static_service_ip_connectivity)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # Configuration for Oracle as a source in a migration.
      class OracleSourceConfig
        include Google::Apis::Core::Hashable
      
        # Configuration to use Binary Log Parser CDC technique.
        # Corresponds to the JSON property `binaryLogParser`
        # @return [Google::Apis::DatamigrationV1::BinaryLogParser]
        attr_accessor :binary_log_parser
      
        # Optional. The schema change number (SCN) to start CDC data migration from.
        # Corresponds to the JSON property `cdcStartPosition`
        # @return [Fixnum]
        attr_accessor :cdc_start_position
      
        # Configuration to use LogMiner CDC method.
        # Corresponds to the JSON property `logMiner`
        # @return [Google::Apis::DatamigrationV1::LogMiner]
        attr_accessor :log_miner
      
        # Optional. Maximum number of connections Database Migration Service will open
        # to the source for CDC phase.
        # Corresponds to the JSON property `maxConcurrentCdcConnections`
        # @return [Fixnum]
        attr_accessor :max_concurrent_cdc_connections
      
        # Optional. Maximum number of connections Database Migration Service will open
        # to the source for full dump phase.
        # Corresponds to the JSON property `maxConcurrentFullDumpConnections`
        # @return [Fixnum]
        attr_accessor :max_concurrent_full_dump_connections
      
        # Optional. Whether to skip full dump or not.
        # Corresponds to the JSON property `skipFullDump`
        # @return [Boolean]
        attr_accessor :skip_full_dump
        alias_method :skip_full_dump?, :skip_full_dump
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @binary_log_parser = args[:binary_log_parser] if args.key?(:binary_log_parser)
          @cdc_start_position = args[:cdc_start_position] if args.key?(:cdc_start_position)
          @log_miner = args[:log_miner] if args.key?(:log_miner)
          @max_concurrent_cdc_connections = args[:max_concurrent_cdc_connections] if args.key?(:max_concurrent_cdc_connections)
          @max_concurrent_full_dump_connections = args[:max_concurrent_full_dump_connections] if args.key?(:max_concurrent_full_dump_connections)
          @skip_full_dump = args[:skip_full_dump] if args.key?(:skip_full_dump)
        end
      end
      
      # Configuration for heterogeneous **Oracle to Cloud SQL for PostgreSQL** and **
      # Oracle to AlloyDB for PostgreSQL** migrations.
      class OracleToPostgresConfig
        include Google::Apis::Core::Hashable
      
        # Configuration for Oracle as a source in a migration.
        # Corresponds to the JSON property `oracleSourceConfig`
        # @return [Google::Apis::DatamigrationV1::OracleSourceConfig]
        attr_accessor :oracle_source_config
      
        # Configuration for Postgres as a destination in a migration.
        # Corresponds to the JSON property `postgresDestinationConfig`
        # @return [Google::Apis::DatamigrationV1::PostgresDestinationConfig]
        attr_accessor :postgres_destination_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @oracle_source_config = args[:oracle_source_config] if args.key?(:oracle_source_config)
          @postgres_destination_config = args[:postgres_destination_config] if args.key?(:postgres_destination_config)
        end
      end
      
      # Package's parent is a schema.
      class PackageEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The SQL code which creates the package body. If the package specification has
        # cursors or subprograms, then the package body is mandatory.
        # Corresponds to the JSON property `packageBody`
        # @return [String]
        attr_accessor :package_body
      
        # The SQL code which creates the package.
        # Corresponds to the JSON property `packageSqlCode`
        # @return [String]
        attr_accessor :package_sql_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @package_body = args[:package_body] if args.key?(:package_body)
          @package_sql_code = args[:package_sql_code] if args.key?(:package_sql_code)
        end
      end
      
      # Performance configuration definition.
      class PerformanceConfig
        include Google::Apis::Core::Hashable
      
        # Initial dump parallelism level.
        # Corresponds to the JSON property `dumpParallelLevel`
        # @return [String]
        attr_accessor :dump_parallel_level
      
        # Optional. Initial load parallelism level.
        # Corresponds to the JSON property `loadParallelLevel`
        # @return [String]
        attr_accessor :load_parallel_level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dump_parallel_level = args[:dump_parallel_level] if args.key?(:dump_parallel_level)
          @load_parallel_level = args[:load_parallel_level] if args.key?(:load_parallel_level)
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
      
        # Specifies cloud audit logging configuration for this policy.
        # Corresponds to the JSON property `auditConfigs`
        # @return [Array<Google::Apis::DatamigrationV1::AuditConfig>]
        attr_accessor :audit_configs
      
        # Associates a list of `members`, or principals, with a `role`. Optionally, may
        # specify a `condition` that determines how and when the `bindings` are applied.
        # Each of the `bindings` must contain at least one principal. The `bindings` in
        # a `Policy` can refer to up to 1,500 principals; up to 250 of these principals
        # can be Google groups. Each occurrence of a principal counts towards these
        # limits. For example, if the `bindings` grant 50 different roles to `user:alice@
        # example.com`, and not to any other principal, then you can add another 1,450
        # principals to the `bindings` in the `Policy`.
        # Corresponds to the JSON property `bindings`
        # @return [Array<Google::Apis::DatamigrationV1::Binding>]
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
          @audit_configs = args[:audit_configs] if args.key?(:audit_configs)
          @bindings = args[:bindings] if args.key?(:bindings)
          @etag = args[:etag] if args.key?(:etag)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Issue position.
      class Position
        include Google::Apis::Core::Hashable
      
        # Issue column number
        # Corresponds to the JSON property `column`
        # @return [Fixnum]
        attr_accessor :column
      
        # Issue length
        # Corresponds to the JSON property `length`
        # @return [Fixnum]
        attr_accessor :length
      
        # Issue line number
        # Corresponds to the JSON property `line`
        # @return [Fixnum]
        attr_accessor :line
      
        # Issue offset
        # Corresponds to the JSON property `offset`
        # @return [Fixnum]
        attr_accessor :offset
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
          @length = args[:length] if args.key?(:length)
          @line = args[:line] if args.key?(:line)
          @offset = args[:offset] if args.key?(:offset)
        end
      end
      
      # Specifies connection parameters required specifically for PostgreSQL databases.
      class PostgreSqlConnectionProfile
        include Google::Apis::Core::Hashable
      
        # Optional. If the destination is an AlloyDB database, use this field to provide
        # the AlloyDB cluster ID.
        # Corresponds to the JSON property `alloydbClusterId`
        # @return [String]
        attr_accessor :alloydb_cluster_id
      
        # If the source is a Cloud SQL database, use this field to provide the Cloud SQL
        # instance ID of the source.
        # Corresponds to the JSON property `cloudSqlId`
        # @return [String]
        attr_accessor :cloud_sql_id
      
        # Optional. The name of the specific database within the host.
        # Corresponds to the JSON property `database`
        # @return [String]
        attr_accessor :database
      
        # Optional. If true, Database Migration Service will use IAM database
        # authentication to connect to the database.
        # Corresponds to the JSON property `enableIamAuthentication`
        # @return [Boolean]
        attr_accessor :enable_iam_authentication
        alias_method :enable_iam_authentication?, :enable_iam_authentication
      
        # Forward SSH Tunnel connectivity.
        # Corresponds to the JSON property `forwardSshConnectivity`
        # @return [Google::Apis::DatamigrationV1::ForwardSshTunnelConnectivity]
        attr_accessor :forward_ssh_connectivity
      
        # Required. The IP or hostname of the source PostgreSQL database.
        # Corresponds to the JSON property `host`
        # @return [String]
        attr_accessor :host
      
        # Output only. If the source is a Cloud SQL database, this field indicates the
        # network architecture it's associated with.
        # Corresponds to the JSON property `networkArchitecture`
        # @return [String]
        attr_accessor :network_architecture
      
        # Required. Input only. The password for the user that Database Migration
        # Service will be using to connect to the database. This field is not returned
        # on request, and the value is encrypted when stored in Database Migration
        # Service.
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # Output only. Indicates If this connection profile password is stored.
        # Corresponds to the JSON property `passwordSet`
        # @return [Boolean]
        attr_accessor :password_set
        alias_method :password_set?, :password_set
      
        # Required. The network port of the source PostgreSQL database.
        # Corresponds to the JSON property `port`
        # @return [Fixnum]
        attr_accessor :port
      
        # Private Connectivity.
        # Corresponds to the JSON property `privateConnectivity`
        # @return [Google::Apis::DatamigrationV1::PrivateConnectivity]
        attr_accessor :private_connectivity
      
        # [Private Service Connect connectivity](https://cloud.google.com/vpc/docs/
        # private-service-connect#service-attachments)
        # Corresponds to the JSON property `privateServiceConnectConnectivity`
        # @return [Google::Apis::DatamigrationV1::PrivateServiceConnectConnectivity]
        attr_accessor :private_service_connect_connectivity
      
        # SSL configuration information.
        # Corresponds to the JSON property `ssl`
        # @return [Google::Apis::DatamigrationV1::SslConfig]
        attr_accessor :ssl
      
        # The source database will allow incoming connections from the public IP of the
        # destination database. You can retrieve the public IP of the Cloud SQL instance
        # from the Cloud SQL console or using Cloud SQL APIs. No additional
        # configuration is required.
        # Corresponds to the JSON property `staticIpConnectivity`
        # @return [Google::Apis::DatamigrationV1::StaticIpConnectivity]
        attr_accessor :static_ip_connectivity
      
        # Required. The username that Database Migration Service will use to connect to
        # the database. The value is encrypted when stored in Database Migration Service.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alloydb_cluster_id = args[:alloydb_cluster_id] if args.key?(:alloydb_cluster_id)
          @cloud_sql_id = args[:cloud_sql_id] if args.key?(:cloud_sql_id)
          @database = args[:database] if args.key?(:database)
          @enable_iam_authentication = args[:enable_iam_authentication] if args.key?(:enable_iam_authentication)
          @forward_ssh_connectivity = args[:forward_ssh_connectivity] if args.key?(:forward_ssh_connectivity)
          @host = args[:host] if args.key?(:host)
          @network_architecture = args[:network_architecture] if args.key?(:network_architecture)
          @password = args[:password] if args.key?(:password)
          @password_set = args[:password_set] if args.key?(:password_set)
          @port = args[:port] if args.key?(:port)
          @private_connectivity = args[:private_connectivity] if args.key?(:private_connectivity)
          @private_service_connect_connectivity = args[:private_service_connect_connectivity] if args.key?(:private_service_connect_connectivity)
          @ssl = args[:ssl] if args.key?(:ssl)
          @static_ip_connectivity = args[:static_ip_connectivity] if args.key?(:static_ip_connectivity)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # Configuration for Postgres as a destination in a migration.
      class PostgresDestinationConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Maximum number of connections Database Migration Service will open
        # to the destination for data migration.
        # Corresponds to the JSON property `maxConcurrentConnections`
        # @return [Fixnum]
        attr_accessor :max_concurrent_connections
      
        # Optional. Timeout for data migration transactions.
        # Corresponds to the JSON property `transactionTimeout`
        # @return [String]
        attr_accessor :transaction_timeout
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_concurrent_connections = args[:max_concurrent_connections] if args.key?(:max_concurrent_connections)
          @transaction_timeout = args[:transaction_timeout] if args.key?(:transaction_timeout)
        end
      end
      
      # Configuration for PostgreSQL to PostgreSQL migrations.
      class PostgresHomogeneousConfig
        include Google::Apis::Core::Hashable
      
        # Required. Whether the migration is native logical.
        # Corresponds to the JSON property `isNativeLogical`
        # @return [Boolean]
        attr_accessor :is_native_logical
        alias_method :is_native_logical?, :is_native_logical
      
        # Optional. Maximum number of additional subscriptions to use for the migration
        # job.
        # Corresponds to the JSON property `maxAdditionalSubscriptions`
        # @return [Fixnum]
        attr_accessor :max_additional_subscriptions
      
        # Optional. Indicates whether binary format for initial data copy and logical
        # replication (CDC) should be skipped (falling back to text format).
        # Corresponds to the JSON property `skipBinaryReplication`
        # @return [Boolean]
        attr_accessor :skip_binary_replication
        alias_method :skip_binary_replication?, :skip_binary_replication
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @is_native_logical = args[:is_native_logical] if args.key?(:is_native_logical)
          @max_additional_subscriptions = args[:max_additional_subscriptions] if args.key?(:max_additional_subscriptions)
          @skip_binary_replication = args[:skip_binary_replication] if args.key?(:skip_binary_replication)
        end
      end
      
      # Configuration for Postgres as a source in a migration.
      class PostgresSourceConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Whether to skip full dump or not.
        # Corresponds to the JSON property `skipFullDump`
        # @return [Boolean]
        attr_accessor :skip_full_dump
        alias_method :skip_full_dump?, :skip_full_dump
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @skip_full_dump = args[:skip_full_dump] if args.key?(:skip_full_dump)
        end
      end
      
      # Configuration for heterogeneous failback migrations from **PostgreSQL to SQL
      # Server**.
      class PostgresToSqlServerConfig
        include Google::Apis::Core::Hashable
      
        # Configuration for Postgres as a source in a migration.
        # Corresponds to the JSON property `postgresSourceConfig`
        # @return [Google::Apis::DatamigrationV1::PostgresSourceConfig]
        attr_accessor :postgres_source_config
      
        # Configuration for SQL Server as a destination in a migration.
        # Corresponds to the JSON property `sqlserverDestinationConfig`
        # @return [Google::Apis::DatamigrationV1::SqlServerDestinationConfig]
        attr_accessor :sqlserver_destination_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @postgres_source_config = args[:postgres_source_config] if args.key?(:postgres_source_config)
          @sqlserver_destination_config = args[:sqlserver_destination_config] if args.key?(:sqlserver_destination_config)
        end
      end
      
      # Describes what preconditions have failed. For example, if an RPC failed
      # because it required the Terms of Service to be acknowledged, it could list the
      # terms of service violation in the PreconditionFailure message.
      class PreconditionFailure
        include Google::Apis::Core::Hashable
      
        # Describes all precondition violations.
        # Corresponds to the JSON property `violations`
        # @return [Array<Google::Apis::DatamigrationV1::PreconditionFailureViolation>]
        attr_accessor :violations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @violations = args[:violations] if args.key?(:violations)
        end
      end
      
      # A message type used to describe a single precondition failure.
      class PreconditionFailureViolation
        include Google::Apis::Core::Hashable
      
        # A description of how the precondition failed. Developers can use this
        # description to understand how to fix the failure. For example: "Terms of
        # service not accepted".
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # The subject, relative to the type, that failed. For example, "google.com/cloud"
        # relative to the "TOS" type would indicate which terms of service is being
        # referenced.
        # Corresponds to the JSON property `subject`
        # @return [String]
        attr_accessor :subject
      
        # The type of PreconditionFailure. We recommend using a service-specific enum
        # type to define the supported precondition violation subjects. For example, "
        # TOS" for "Terms of Service violation".
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @subject = args[:subject] if args.key?(:subject)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Settings for the cluster's primary instance
      class PrimaryInstanceSettings
        include Google::Apis::Core::Hashable
      
        # Database flags to pass to AlloyDB when DMS is creating the AlloyDB cluster and
        # instances. See the AlloyDB documentation for how these can be used.
        # Corresponds to the JSON property `databaseFlags`
        # @return [Hash<String,String>]
        attr_accessor :database_flags
      
        # Required. The ID of the AlloyDB primary instance. The ID must satisfy the
        # regex expression "[a-z0-9-]+".
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Metadata related to instance level network configuration.
        # Corresponds to the JSON property `instanceNetworkConfig`
        # @return [Google::Apis::DatamigrationV1::InstanceNetworkConfig]
        attr_accessor :instance_network_config
      
        # Labels for the AlloyDB primary instance created by DMS. An object containing a
        # list of 'key', 'value' pairs.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # MachineConfig describes the configuration of a machine.
        # Corresponds to the JSON property `machineConfig`
        # @return [Google::Apis::DatamigrationV1::MachineConfig]
        attr_accessor :machine_config
      
        # Output only. All outbound public IP addresses configured for the instance.
        # Corresponds to the JSON property `outboundPublicIpAddresses`
        # @return [Array<String>]
        attr_accessor :outbound_public_ip_addresses
      
        # Output only. The private IP address for the Instance. This is the connection
        # endpoint for an end-user application.
        # Corresponds to the JSON property `privateIp`
        # @return [String]
        attr_accessor :private_ip
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database_flags = args[:database_flags] if args.key?(:database_flags)
          @id = args[:id] if args.key?(:id)
          @instance_network_config = args[:instance_network_config] if args.key?(:instance_network_config)
          @labels = args[:labels] if args.key?(:labels)
          @machine_config = args[:machine_config] if args.key?(:machine_config)
          @outbound_public_ip_addresses = args[:outbound_public_ip_addresses] if args.key?(:outbound_public_ip_addresses)
          @private_ip = args[:private_ip] if args.key?(:private_ip)
        end
      end
      
      # The PrivateConnection resource is used to establish private connectivity with
      # the customer's network.
      class PrivateConnection
        include Google::Apis::Core::Hashable
      
        # Output only. The create time of the resource.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The private connection display name.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::DatamigrationV1::Status]
        attr_accessor :error
      
        # The resource labels for private connections to use to annotate any related
        # underlying resources such as Compute Engine VMs. An object containing a list
        # of "key": "value" pairs. Example: `` "name": "wrench", "mass": "1.3kg", "count"
        # : "3" ``.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # The name of the resource.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The PSC Interface configuration is used to create PSC Interface between DMS's
        # internal VPC and the consumer's PSC.
        # Corresponds to the JSON property `pscInterfaceConfig`
        # @return [Google::Apis::DatamigrationV1::PscInterfaceConfig]
        attr_accessor :psc_interface_config
      
        # Reserved Public IP configuration.
        # Corresponds to the JSON property `reservedPublicIpConfig`
        # @return [Google::Apis::DatamigrationV1::ReservedPublicIpConfig]
        attr_accessor :reserved_public_ip_config
      
        # Output only. Reserved for future use.
        # Corresponds to the JSON property `satisfiesPzi`
        # @return [Boolean]
        attr_accessor :satisfies_pzi
        alias_method :satisfies_pzi?, :satisfies_pzi
      
        # Output only. Reserved for future use.
        # Corresponds to the JSON property `satisfiesPzs`
        # @return [Boolean]
        attr_accessor :satisfies_pzs
        alias_method :satisfies_pzs?, :satisfies_pzs
      
        # Output only. The state of the private connection.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Output only. The last update time of the resource.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # The VPC peering configuration is used to create VPC peering with the consumer'
        # s VPC.
        # Corresponds to the JSON property `vpcPeeringConfig`
        # @return [Google::Apis::DatamigrationV1::VpcPeeringConfig]
        attr_accessor :vpc_peering_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @display_name = args[:display_name] if args.key?(:display_name)
          @error = args[:error] if args.key?(:error)
          @labels = args[:labels] if args.key?(:labels)
          @name = args[:name] if args.key?(:name)
          @psc_interface_config = args[:psc_interface_config] if args.key?(:psc_interface_config)
          @reserved_public_ip_config = args[:reserved_public_ip_config] if args.key?(:reserved_public_ip_config)
          @satisfies_pzi = args[:satisfies_pzi] if args.key?(:satisfies_pzi)
          @satisfies_pzs = args[:satisfies_pzs] if args.key?(:satisfies_pzs)
          @state = args[:state] if args.key?(:state)
          @update_time = args[:update_time] if args.key?(:update_time)
          @vpc_peering_config = args[:vpc_peering_config] if args.key?(:vpc_peering_config)
        end
      end
      
      # Private Connectivity.
      class PrivateConnectivity
        include Google::Apis::Core::Hashable
      
        # Required. The resource name (URI) of the private connection.
        # Corresponds to the JSON property `privateConnection`
        # @return [String]
        attr_accessor :private_connection
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @private_connection = args[:private_connection] if args.key?(:private_connection)
        end
      end
      
      # [Private Service Connect connectivity](https://cloud.google.com/vpc/docs/
      # private-service-connect#service-attachments)
      class PrivateServiceConnectConnectivity
        include Google::Apis::Core::Hashable
      
        # Required. A service attachment that exposes a database, and has the following
        # format: projects/`project`/regions/`region`/serviceAttachments/`
        # service_attachment_name`
        # Corresponds to the JSON property `serviceAttachment`
        # @return [String]
        attr_accessor :service_attachment
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @service_attachment = args[:service_attachment] if args.key?(:service_attachment)
        end
      end
      
      # Request message for 'PromoteMigrationJob' request.
      class PromoteMigrationJobRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If true, the promote operation will perform a failback promote from
        # destination back to source (only supported when the migration job is in
        # FAILBACK phase).
        # Corresponds to the JSON property `failback`
        # @return [Boolean]
        attr_accessor :failback
        alias_method :failback?, :failback
      
        # Configuration for the objects to be migrated.
        # Corresponds to the JSON property `objectsFilter`
        # @return [Google::Apis::DatamigrationV1::MigrationJobObjectsConfig]
        attr_accessor :objects_filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @failback = args[:failback] if args.key?(:failback)
          @objects_filter = args[:objects_filter] if args.key?(:objects_filter)
        end
      end
      
      # The PSC Interface configuration is used to create PSC Interface between DMS's
      # internal VPC and the consumer's PSC.
      class PscInterfaceConfig
        include Google::Apis::Core::Hashable
      
        # Required. Fully qualified name of the Network Attachment that DMS will connect
        # to. Format: `projects/``project``/regions/``region``/networkAttachments/``name`
        # ``
        # Corresponds to the JSON property `networkAttachment`
        # @return [String]
        attr_accessor :network_attachment
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @network_attachment = args[:network_attachment] if args.key?(:network_attachment)
        end
      end
      
      # Describes how a quota check failed. For example if a daily limit was exceeded
      # for the calling project, a service could respond with a QuotaFailure detail
      # containing the project id and the description of the quota limit that was
      # exceeded. If the calling project hasn't enabled the service in the developer
      # console, then a service could respond with the project id and set `
      # service_disabled` to true. Also see RetryInfo and Help types for other details
      # about handling a quota failure.
      class QuotaFailure
        include Google::Apis::Core::Hashable
      
        # Describes all quota violations.
        # Corresponds to the JSON property `violations`
        # @return [Array<Google::Apis::DatamigrationV1::QuotaFailureViolation>]
        attr_accessor :violations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @violations = args[:violations] if args.key?(:violations)
        end
      end
      
      # A message type used to describe a single quota violation. For example, a daily
      # quota or a custom quota that was exceeded.
      class QuotaFailureViolation
        include Google::Apis::Core::Hashable
      
        # The API Service from which the `QuotaFailure.Violation` originates. In some
        # cases, Quota issues originate from an API Service other than the one that was
        # called. In other words, a dependency of the called API Service could be the
        # cause of the `QuotaFailure`, and this field would have the dependency API
        # service name. For example, if the called API is Kubernetes Engine API (
        # container.googleapis.com), and a quota violation occurs in the Kubernetes
        # Engine API itself, this field would be "container.googleapis.com". On the
        # other hand, if the quota violation occurs when the Kubernetes Engine API
        # creates VMs in the Compute Engine API (compute.googleapis.com), this field
        # would be "compute.googleapis.com".
        # Corresponds to the JSON property `apiService`
        # @return [String]
        attr_accessor :api_service
      
        # A description of how the quota check failed. Clients can use this description
        # to find more about the quota configuration in the service's public
        # documentation, or find the relevant quota limit to adjust through developer
        # console. For example: "Service disabled" or "Daily Limit for read operations
        # exceeded".
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # The new quota value being rolled out at the time of the violation. At the
        # completion of the rollout, this value will be enforced in place of quota_value.
        # If no rollout is in progress at the time of the violation, this field is not
        # set. For example, if at the time of the violation a rollout is in progress
        # changing the number of CPUs quota from 10 to 20, 20 would be the value of this
        # field.
        # Corresponds to the JSON property `futureQuotaValue`
        # @return [Fixnum]
        attr_accessor :future_quota_value
      
        # The dimensions of the violated quota. Every non-global quota is enforced on a
        # set of dimensions. While quota metric defines what to count, the dimensions
        # specify for what aspects the counter should be increased. For example, the
        # quota "CPUs per region per VM family" enforces a limit on the metric "compute.
        # googleapis.com/cpus_per_vm_family" on dimensions "region" and "vm_family". And
        # if the violation occurred in region "us-central1" and for VM family "n1", the
        # quota_dimensions would be, ` "region": "us-central1", "vm_family": "n1", `
        # When a quota is enforced globally, the quota_dimensions would always be empty.
        # Corresponds to the JSON property `quotaDimensions`
        # @return [Hash<String,String>]
        attr_accessor :quota_dimensions
      
        # The id of the violated quota. Also know as "limit name", this is the unique
        # identifier of a quota in the context of an API service. For example, "CPUS-PER-
        # VM-FAMILY-per-project-region".
        # Corresponds to the JSON property `quotaId`
        # @return [String]
        attr_accessor :quota_id
      
        # The metric of the violated quota. A quota metric is a named counter to measure
        # usage, such as API requests or CPUs. When an activity occurs in a service,
        # such as Virtual Machine allocation, one or more quota metrics may be affected.
        # For example, "compute.googleapis.com/cpus_per_vm_family", "storage.googleapis.
        # com/internet_egress_bandwidth".
        # Corresponds to the JSON property `quotaMetric`
        # @return [String]
        attr_accessor :quota_metric
      
        # The enforced quota value at the time of the `QuotaFailure`. For example, if
        # the enforced quota value at the time of the `QuotaFailure` on the number of
        # CPUs is "10", then the value of this field would reflect this quantity.
        # Corresponds to the JSON property `quotaValue`
        # @return [Fixnum]
        attr_accessor :quota_value
      
        # The subject on which the quota check failed. For example, "clientip:" or "
        # project:".
        # Corresponds to the JSON property `subject`
        # @return [String]
        attr_accessor :subject
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @api_service = args[:api_service] if args.key?(:api_service)
          @description = args[:description] if args.key?(:description)
          @future_quota_value = args[:future_quota_value] if args.key?(:future_quota_value)
          @quota_dimensions = args[:quota_dimensions] if args.key?(:quota_dimensions)
          @quota_id = args[:quota_id] if args.key?(:quota_id)
          @quota_metric = args[:quota_metric] if args.key?(:quota_metric)
          @quota_value = args[:quota_value] if args.key?(:quota_value)
          @subject = args[:subject] if args.key?(:subject)
        end
      end
      
      # Contains metadata about the request that clients can attach when filing a bug
      # or providing other forms of feedback.
      class RequestInfo
        include Google::Apis::Core::Hashable
      
        # An opaque string that should only be interpreted by the service generating it.
        # For example, it can be used to identify requests in the service's logs.
        # Corresponds to the JSON property `requestId`
        # @return [String]
        attr_accessor :request_id
      
        # Any data that was used to serve this request. For example, an encrypted stack
        # trace that can be sent back to the service provider for debugging.
        # Corresponds to the JSON property `servingData`
        # @return [String]
        attr_accessor :serving_data
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @request_id = args[:request_id] if args.key?(:request_id)
          @serving_data = args[:serving_data] if args.key?(:serving_data)
        end
      end
      
      # Reserved Public IP configuration.
      class ReservedPublicIpConfig
        include Google::Apis::Core::Hashable
      
        # Output only. The reserved public IPs.
        # Corresponds to the JSON property `egressPublicIps`
        # @return [Array<String>]
        attr_accessor :egress_public_ips
      
        # Optional. Number of static public IP addresses to reserve.
        # Corresponds to the JSON property `natIpsCount`
        # @return [Fixnum]
        attr_accessor :nat_ips_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @egress_public_ips = args[:egress_public_ips] if args.key?(:egress_public_ips)
          @nat_ips_count = args[:nat_ips_count] if args.key?(:nat_ips_count)
        end
      end
      
      # Describes the resource that is being accessed.
      class ResourceInfo
        include Google::Apis::Core::Hashable
      
        # Describes what error is encountered when accessing this resource. For example,
        # updating a cloud project may require the `writer` permission on the developer
        # console project.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # The owner of the resource (optional). For example, "user:" or "project:".
        # Corresponds to the JSON property `owner`
        # @return [String]
        attr_accessor :owner
      
        # The name of the resource being accessed. For example, a shared calendar name: "
        # example.com_4fghdhgsrgh@group.calendar.google.com", if the current error is
        # google.rpc.Code.PERMISSION_DENIED.
        # Corresponds to the JSON property `resourceName`
        # @return [String]
        attr_accessor :resource_name
      
        # A name for the type of resource being accessed, e.g. "sql table", "cloud
        # storage bucket", "file", "Google calendar"; or the type URL of the resource: e.
        # g. "type.googleapis.com/google.pubsub.v1.Topic".
        # Corresponds to the JSON property `resourceType`
        # @return [String]
        attr_accessor :resource_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @owner = args[:owner] if args.key?(:owner)
          @resource_name = args[:resource_name] if args.key?(:resource_name)
          @resource_type = args[:resource_type] if args.key?(:resource_type)
        end
      end
      
      # Request message for 'RestartMigrationJob' request.
      class RestartMigrationJobRequest
        include Google::Apis::Core::Hashable
      
        # Configuration for the objects to be migrated.
        # Corresponds to the JSON property `objectsFilter`
        # @return [Google::Apis::DatamigrationV1::MigrationJobObjectsConfig]
        attr_accessor :objects_filter
      
        # Optional. If true, only failed objects will be restarted.
        # Corresponds to the JSON property `restartFailedObjects`
        # @return [Boolean]
        attr_accessor :restart_failed_objects
        alias_method :restart_failed_objects?, :restart_failed_objects
      
        # Optional. Restart the migration job without running prior configuration
        # verification. Defaults to `false`.
        # Corresponds to the JSON property `skipValidation`
        # @return [Boolean]
        attr_accessor :skip_validation
        alias_method :skip_validation?, :skip_validation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @objects_filter = args[:objects_filter] if args.key?(:objects_filter)
          @restart_failed_objects = args[:restart_failed_objects] if args.key?(:restart_failed_objects)
          @skip_validation = args[:skip_validation] if args.key?(:skip_validation)
        end
      end
      
      # Request message for 'ResumeMigrationJob' request.
      class ResumeMigrationJobRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Resume the migration job without running prior configuration
        # verification. Defaults to `false`.
        # Corresponds to the JSON property `skipValidation`
        # @return [Boolean]
        attr_accessor :skip_validation
        alias_method :skip_validation?, :skip_validation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @skip_validation = args[:skip_validation] if args.key?(:skip_validation)
        end
      end
      
      # Describes when the clients can retry a failed request. Clients could ignore
      # the recommendation here or retry when this information is missing from error
      # responses. It's always recommended that clients should use exponential backoff
      # when retrying. Clients should wait until `retry_delay` amount of time has
      # passed since receiving the error response before retrying. If retrying
      # requests also fail, clients should use an exponential backoff scheme to
      # gradually increase the delay between retries based on `retry_delay`, until
      # either a maximum number of retries have been reached or a maximum retry delay
      # cap has been reached.
      class RetryInfo
        include Google::Apis::Core::Hashable
      
        # Clients should wait at least this long between retrying the same request.
        # Corresponds to the JSON property `retryDelay`
        # @return [String]
        attr_accessor :retry_delay
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @retry_delay = args[:retry_delay] if args.key?(:retry_delay)
        end
      end
      
      # The details needed to configure a reverse SSH tunnel between the source and
      # destination databases. These details will be used when calling the
      # generateSshScript method (see https://cloud.google.com/database-migration/docs/
      # reference/rest/v1/projects.locations.migrationJobs/generateSshScript) to
      # produce the script that will help set up the reverse SSH tunnel, and to set up
      # the VPC peering between the Cloud SQL private network and the VPC.
      class ReverseSshConnectivity
        include Google::Apis::Core::Hashable
      
        # The name of the virtual machine (Compute Engine) used as the bastion server
        # for the SSH tunnel.
        # Corresponds to the JSON property `vm`
        # @return [String]
        attr_accessor :vm
      
        # Required. The IP of the virtual machine (Compute Engine) used as the bastion
        # server for the SSH tunnel.
        # Corresponds to the JSON property `vmIp`
        # @return [String]
        attr_accessor :vm_ip
      
        # Required. The forwarding port of the virtual machine (Compute Engine) used as
        # the bastion server for the SSH tunnel.
        # Corresponds to the JSON property `vmPort`
        # @return [Fixnum]
        attr_accessor :vm_port
      
        # The name of the VPC to peer with the Cloud SQL private network.
        # Corresponds to the JSON property `vpc`
        # @return [String]
        attr_accessor :vpc
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vm = args[:vm] if args.key?(:vm)
          @vm_ip = args[:vm_ip] if args.key?(:vm_ip)
          @vm_port = args[:vm_port] if args.key?(:vm_port)
          @vpc = args[:vpc] if args.key?(:vpc)
        end
      end
      
      # Request message for 'RollbackConversionWorkspace' request.
      class RollbackConversionWorkspaceRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # This allows the data to change scale, for example if the source is 2 digits
      # after the decimal point, specify round to scale value = 2. If for example the
      # value needs to be converted to an integer, use round to scale value = 0.
      class RoundToScale
        include Google::Apis::Core::Hashable
      
        # Required. Scale value to be used
        # Corresponds to the JSON property `scale`
        # @return [Fixnum]
        attr_accessor :scale
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @scale = args[:scale] if args.key?(:scale)
        end
      end
      
      # Details of a single rules file.
      class RulesFile
        include Google::Apis::Core::Hashable
      
        # Required. The text content of the rules that needs to be converted.
        # Corresponds to the JSON property `rulesContent`
        # @return [String]
        attr_accessor :rules_content
      
        # Required. The filename of the rules that needs to be converted. The filename
        # is used mainly so that future logs of the import rules job contain it, and can
        # therefore be searched by it.
        # Corresponds to the JSON property `rulesSourceFilename`
        # @return [String]
        attr_accessor :rules_source_filename
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @rules_content = args[:rules_content] if args.key?(:rules_content)
          @rules_source_filename = args[:rules_source_filename] if args.key?(:rules_source_filename)
        end
      end
      
      # Schema typically has no parent entity, but can have a parent entity
      # DatabaseInstance (for database engines which support it). For some database
      # engines, the terms schema and user can be used interchangeably when they refer
      # to a namespace or a collection of other database entities. Can store
      # additional information which is schema specific.
      class SchemaEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
        end
      end
      
      # Response message for 'SearchBackgroundJobs' request.
      class SearchBackgroundJobsResponse
        include Google::Apis::Core::Hashable
      
        # The list of conversion workspace mapping rules.
        # Corresponds to the JSON property `jobs`
        # @return [Array<Google::Apis::DatamigrationV1::BackgroundJobLogEntry>]
        attr_accessor :jobs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @jobs = args[:jobs] if args.key?(:jobs)
        end
      end
      
      # Request message for 'SeedConversionWorkspace' request.
      class SeedConversionWorkspaceRequest
        include Google::Apis::Core::Hashable
      
        # Should the conversion workspace be committed automatically after the seed
        # operation.
        # Corresponds to the JSON property `autoCommit`
        # @return [Boolean]
        attr_accessor :auto_commit
        alias_method :auto_commit?, :auto_commit
      
        # Optional. Fully qualified (Uri) name of the destination connection profile.
        # Corresponds to the JSON property `destinationConnectionProfile`
        # @return [String]
        attr_accessor :destination_connection_profile
      
        # Cloud Storage source details for seeding.
        # Corresponds to the JSON property `gcsSource`
        # @return [Google::Apis::DatamigrationV1::GcsSource]
        attr_accessor :gcs_source
      
        # Optional. Fully qualified (Uri) name of the source connection profile.
        # Corresponds to the JSON property `sourceConnectionProfile`
        # @return [String]
        attr_accessor :source_connection_profile
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_commit = args[:auto_commit] if args.key?(:auto_commit)
          @destination_connection_profile = args[:destination_connection_profile] if args.key?(:destination_connection_profile)
          @gcs_source = args[:gcs_source] if args.key?(:gcs_source)
          @source_connection_profile = args[:source_connection_profile] if args.key?(:source_connection_profile)
        end
      end
      
      # Details regarding a Seed background job.
      class SeedJobDetails
        include Google::Apis::Core::Hashable
      
        # Output only. The connection profile which was used for the seed job.
        # Corresponds to the JSON property `connectionProfile`
        # @return [String]
        attr_accessor :connection_profile
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @connection_profile = args[:connection_profile] if args.key?(:connection_profile)
        end
      end
      
      # Sequence's parent is a schema.
      class SequenceEntity
        include Google::Apis::Core::Hashable
      
        # Indicates number of entries to cache / precreate.
        # Corresponds to the JSON property `cache`
        # @return [Fixnum]
        attr_accessor :cache
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # Indicates whether the sequence value should cycle through.
        # Corresponds to the JSON property `cycle`
        # @return [Boolean]
        attr_accessor :cycle
        alias_method :cycle?, :cycle
      
        # Increment value for the sequence.
        # Corresponds to the JSON property `increment`
        # @return [Fixnum]
        attr_accessor :increment
      
        # Maximum number for the sequence represented as bytes to accommodate large.
        # numbers
        # Corresponds to the JSON property `maxValue`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :max_value
      
        # Minimum number for the sequence represented as bytes to accommodate large.
        # numbers
        # Corresponds to the JSON property `minValue`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :min_value
      
        # Start number for the sequence represented as bytes to accommodate large.
        # numbers
        # Corresponds to the JSON property `startValue`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :start_value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cache = args[:cache] if args.key?(:cache)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @cycle = args[:cycle] if args.key?(:cycle)
          @increment = args[:increment] if args.key?(:increment)
          @max_value = args[:max_value] if args.key?(:max_value)
          @min_value = args[:min_value] if args.key?(:min_value)
          @start_value = args[:start_value] if args.key?(:start_value)
        end
      end
      
      # Request message for DataMigrationService.SetDraftEntityDdl.
      class SetDraftEntityDdlRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Which DDL (DETERMINISTIC, AI, AI_EDIT, or USER_EDIT) the updated DDL
        # is based on when ddl_kind is USER_EDIT. Defaults to DETERMINISTIC if not
        # specified.
        # Corresponds to the JSON property `basedOnDdlKind`
        # @return [String]
        attr_accessor :based_on_ddl_kind
      
        # Required. The DDL to set.
        # Corresponds to the JSON property `ddl`
        # @return [String]
        attr_accessor :ddl
      
        # Optional. The updated DDL Kind. Can be USER_EDIT (default), AI, or AI_EDIT.
        # Corresponds to the JSON property `ddlKind`
        # @return [String]
        attr_accessor :ddl_kind
      
        # Required. The draft entity full name from the tree. .
        # Corresponds to the JSON property `entityName`
        # @return [String]
        attr_accessor :entity_name
      
        # Required. The type of the database entity (table, view, index, ...).
        # Corresponds to the JSON property `entityType`
        # @return [String]
        attr_accessor :entity_type
      
        # Optional. An optional explanation of the generated DDL if ddl_kind is AI or
        # AI_EDIT.
        # Corresponds to the JSON property `explanation`
        # @return [String]
        attr_accessor :explanation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @based_on_ddl_kind = args[:based_on_ddl_kind] if args.key?(:based_on_ddl_kind)
          @ddl = args[:ddl] if args.key?(:ddl)
          @ddl_kind = args[:ddl_kind] if args.key?(:ddl_kind)
          @entity_name = args[:entity_name] if args.key?(:entity_name)
          @entity_type = args[:entity_type] if args.key?(:entity_type)
          @explanation = args[:explanation] if args.key?(:explanation)
        end
      end
      
      # Response message for DataMigrationService.SetDraftEntityDdl.
      class SetDraftEntityDdlResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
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
        # @return [Google::Apis::DatamigrationV1::Policy]
        attr_accessor :policy
      
        # OPTIONAL: A FieldMask specifying which fields of the policy to modify. Only
        # the fields in the mask will be modified. If no mask is provided, the following
        # default mask is used: `paths: "bindings, etag"`
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy = args[:policy] if args.key?(:policy)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # Deprecated: Options to configure rule type SetTablePrimaryKey. The rule is
      # used to specify the columns and name to configure/alter the primary key of a
      # table. The rule filter field can refer to one entity. The rule scope can be
      # one of: Table.
      class SetTablePrimaryKey
        include Google::Apis::Core::Hashable
      
        # Optional. Name for the primary key
        # Corresponds to the JSON property `primaryKey`
        # @return [String]
        attr_accessor :primary_key
      
        # Required. List of column names for the primary key
        # Corresponds to the JSON property `primaryKeyColumns`
        # @return [Array<String>]
        attr_accessor :primary_key_columns
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @primary_key = args[:primary_key] if args.key?(:primary_key)
          @primary_key_columns = args[:primary_key_columns] if args.key?(:primary_key_columns)
        end
      end
      
      # Options to configure rule type SingleColumnChange. The rule is used to change
      # the properties of a column. The rule filter field can refer to one entity. The
      # rule scope can be one of: Column. When using this rule, if a field is not
      # specified than the destination column's configuration will be the same as the
      # one in the source column..
      class SingleColumnChange
        include Google::Apis::Core::Hashable
      
        # Optional. Is the column of array type.
        # Corresponds to the JSON property `array`
        # @return [Boolean]
        attr_accessor :array
        alias_method :array?, :array
      
        # Optional. The length of the array, only relevant if the column type is an
        # array.
        # Corresponds to the JSON property `arrayLength`
        # @return [Fixnum]
        attr_accessor :array_length
      
        # Optional. Is the column auto-generated/identity.
        # Corresponds to the JSON property `autoGenerated`
        # @return [Boolean]
        attr_accessor :auto_generated
        alias_method :auto_generated?, :auto_generated
      
        # Optional. Charset override - instead of table level charset.
        # Corresponds to the JSON property `charset`
        # @return [String]
        attr_accessor :charset
      
        # Optional. Collation override - instead of table level collation.
        # Corresponds to the JSON property `collation`
        # @return [String]
        attr_accessor :collation
      
        # Optional. Comment associated with the column.
        # Corresponds to the JSON property `comment`
        # @return [String]
        attr_accessor :comment
      
        # Optional. Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # Optional. Column data type name.
        # Corresponds to the JSON property `dataType`
        # @return [String]
        attr_accessor :data_type
      
        # Optional. Column fractional seconds precision - e.g. 2 as in timestamp (2) -
        # when relevant.
        # Corresponds to the JSON property `fractionalSecondsPrecision`
        # @return [Fixnum]
        attr_accessor :fractional_seconds_precision
      
        # Optional. Column length - e.g. 50 as in varchar (50) - when relevant.
        # Corresponds to the JSON property `length`
        # @return [Fixnum]
        attr_accessor :length
      
        # Optional. Is the column nullable.
        # Corresponds to the JSON property `nullable`
        # @return [Boolean]
        attr_accessor :nullable
        alias_method :nullable?, :nullable
      
        # Optional. Column precision - e.g. 8 as in double (8,2) - when relevant.
        # Corresponds to the JSON property `precision`
        # @return [Fixnum]
        attr_accessor :precision
      
        # Optional. Column scale - e.g. 2 as in double (8,2) - when relevant.
        # Corresponds to the JSON property `scale`
        # @return [Fixnum]
        attr_accessor :scale
      
        # Optional. Specifies the list of values allowed in the column.
        # Corresponds to the JSON property `setValues`
        # @return [Array<String>]
        attr_accessor :set_values
      
        # Optional. Is the column a UDT (User-defined Type).
        # Corresponds to the JSON property `udt`
        # @return [Boolean]
        attr_accessor :udt
        alias_method :udt?, :udt
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @array = args[:array] if args.key?(:array)
          @array_length = args[:array_length] if args.key?(:array_length)
          @auto_generated = args[:auto_generated] if args.key?(:auto_generated)
          @charset = args[:charset] if args.key?(:charset)
          @collation = args[:collation] if args.key?(:collation)
          @comment = args[:comment] if args.key?(:comment)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @data_type = args[:data_type] if args.key?(:data_type)
          @fractional_seconds_precision = args[:fractional_seconds_precision] if args.key?(:fractional_seconds_precision)
          @length = args[:length] if args.key?(:length)
          @nullable = args[:nullable] if args.key?(:nullable)
          @precision = args[:precision] if args.key?(:precision)
          @scale = args[:scale] if args.key?(:scale)
          @set_values = args[:set_values] if args.key?(:set_values)
          @udt = args[:udt] if args.key?(:udt)
        end
      end
      
      # Options to configure rule type SingleEntityRename. The rule is used to rename
      # an entity. The rule filter field can refer to only one entity. The rule scope
      # can be one of: Database, Schema, Table, Column, Constraint, Index, View,
      # Function, Stored Procedure, Materialized View, Sequence, UDT, Synonym
      class SingleEntityRename
        include Google::Apis::Core::Hashable
      
        # Required. The new name of the destination entity
        # Corresponds to the JSON property `newName`
        # @return [String]
        attr_accessor :new_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_name = args[:new_name] if args.key?(:new_name)
        end
      end
      
      # Options to configure rule type SinglePackageChange. The rule is used to alter
      # the sql code for a package entities. The rule filter field can refer to one
      # entity. The rule scope can be: Package
      class SinglePackageChange
        include Google::Apis::Core::Hashable
      
        # Optional. Sql code for package body
        # Corresponds to the JSON property `packageBody`
        # @return [String]
        attr_accessor :package_body
      
        # Optional. Sql code for package description
        # Corresponds to the JSON property `packageDescription`
        # @return [String]
        attr_accessor :package_description
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @package_body = args[:package_body] if args.key?(:package_body)
          @package_description = args[:package_description] if args.key?(:package_description)
        end
      end
      
      # Filter for fixed point number data types such as NUMERIC/NUMBER
      class SourceNumericFilter
        include Google::Apis::Core::Hashable
      
        # Required. Enum to set the option defining the datatypes numeric filter has to
        # be applied to
        # Corresponds to the JSON property `numericFilterOption`
        # @return [String]
        attr_accessor :numeric_filter_option
      
        # Optional. The filter will match columns with precision smaller than or equal
        # to this number.
        # Corresponds to the JSON property `sourceMaxPrecisionFilter`
        # @return [Fixnum]
        attr_accessor :source_max_precision_filter
      
        # Optional. The filter will match columns with scale smaller than or equal to
        # this number.
        # Corresponds to the JSON property `sourceMaxScaleFilter`
        # @return [Fixnum]
        attr_accessor :source_max_scale_filter
      
        # Optional. The filter will match columns with precision greater than or equal
        # to this number.
        # Corresponds to the JSON property `sourceMinPrecisionFilter`
        # @return [Fixnum]
        attr_accessor :source_min_precision_filter
      
        # Optional. The filter will match columns with scale greater than or equal to
        # this number.
        # Corresponds to the JSON property `sourceMinScaleFilter`
        # @return [Fixnum]
        attr_accessor :source_min_scale_filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @numeric_filter_option = args[:numeric_filter_option] if args.key?(:numeric_filter_option)
          @source_max_precision_filter = args[:source_max_precision_filter] if args.key?(:source_max_precision_filter)
          @source_max_scale_filter = args[:source_max_scale_filter] if args.key?(:source_max_scale_filter)
          @source_min_precision_filter = args[:source_min_precision_filter] if args.key?(:source_min_precision_filter)
          @source_min_scale_filter = args[:source_min_scale_filter] if args.key?(:source_min_scale_filter)
        end
      end
      
      # Config for a single migration job object.
      class SourceObjectConfig
        include Google::Apis::Core::Hashable
      
        # An identifier for the Migration Job Object.
        # Corresponds to the JSON property `objectIdentifier`
        # @return [Google::Apis::DatamigrationV1::SourceObjectIdentifier]
        attr_accessor :object_identifier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @object_identifier = args[:object_identifier] if args.key?(:object_identifier)
        end
      end
      
      # An identifier for the Migration Job Object.
      class SourceObjectIdentifier
        include Google::Apis::Core::Hashable
      
        # Optional. The database name. This will be required only if the object uses a
        # database name as part of its unique identifier.
        # Corresponds to the JSON property `database`
        # @return [String]
        attr_accessor :database
      
        # Optional. The schema name. This will be required only if the object uses a
        # schema name as part of its unique identifier.
        # Corresponds to the JSON property `schema`
        # @return [String]
        attr_accessor :schema
      
        # Optional. The table name. This will be required only if the object is a level
        # below database or schema.
        # Corresponds to the JSON property `table`
        # @return [String]
        attr_accessor :table
      
        # Required. The type of the migration job object.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database = args[:database] if args.key?(:database)
          @schema = args[:schema] if args.key?(:schema)
          @table = args[:table] if args.key?(:table)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # List of configurations for the source objects to be migrated.
      class SourceObjectsConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The list of the objects to be excluded from the migration. Exclusion
        # takes precedence over inclusion in `object_configs`.
        # Corresponds to the JSON property `excludedObjectConfigs`
        # @return [Array<Google::Apis::DatamigrationV1::SourceObjectConfig>]
        attr_accessor :excluded_object_configs
      
        # Optional. The list of the objects to be included in the migration.
        # Corresponds to the JSON property `objectConfigs`
        # @return [Array<Google::Apis::DatamigrationV1::SourceObjectConfig>]
        attr_accessor :object_configs
      
        # Optional. The objects selection type of the migration job.
        # Corresponds to the JSON property `objectsSelectionType`
        # @return [String]
        attr_accessor :objects_selection_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @excluded_object_configs = args[:excluded_object_configs] if args.key?(:excluded_object_configs)
          @object_configs = args[:object_configs] if args.key?(:object_configs)
          @objects_selection_type = args[:objects_selection_type] if args.key?(:objects_selection_type)
        end
      end
      
      # Options to configure rule type SourceSqlChange. The rule is used to alter the
      # sql code for database entities. The rule filter field can refer to one entity.
      # The rule scope can be: StoredProcedure, Function, Trigger, View
      class SourceSqlChange
        include Google::Apis::Core::Hashable
      
        # Required. Sql code for source (stored procedure, function, trigger or view)
        # Corresponds to the JSON property `sqlCode`
        # @return [String]
        attr_accessor :sql_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @sql_code = args[:sql_code] if args.key?(:sql_code)
        end
      end
      
      # Filter for text-based data types like varchar.
      class SourceTextFilter
        include Google::Apis::Core::Hashable
      
        # Optional. The filter will match columns with length smaller than or equal to
        # this number.
        # Corresponds to the JSON property `sourceMaxLengthFilter`
        # @return [Fixnum]
        attr_accessor :source_max_length_filter
      
        # Optional. The filter will match columns with length greater than or equal to
        # this number.
        # Corresponds to the JSON property `sourceMinLengthFilter`
        # @return [Fixnum]
        attr_accessor :source_min_length_filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @source_max_length_filter = args[:source_max_length_filter] if args.key?(:source_max_length_filter)
          @source_min_length_filter = args[:source_min_length_filter] if args.key?(:source_min_length_filter)
        end
      end
      
      # An entry for an Access Control list.
      class SqlAclEntry
        include Google::Apis::Core::Hashable
      
        # The time when this access control entry expires in [RFC 3339](https://tools.
        # ietf.org/html/rfc3339) format, for example: `2012-11-15T16:19:00.094Z`.
        # Corresponds to the JSON property `expireTime`
        # @return [String]
        attr_accessor :expire_time
      
        # A label to identify this entry.
        # Corresponds to the JSON property `label`
        # @return [String]
        attr_accessor :label
      
        # Input only. The time-to-leave of this access control entry.
        # Corresponds to the JSON property `ttl`
        # @return [String]
        attr_accessor :ttl
      
        # The allowlisted value for the access control list.
        # Corresponds to the JSON property `value`
        # @return [String]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @expire_time = args[:expire_time] if args.key?(:expire_time)
          @label = args[:label] if args.key?(:label)
          @ttl = args[:ttl] if args.key?(:ttl)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # IP Management configuration.
      class SqlIpConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The name of the allocated IP address range for the private IP Cloud
        # SQL instance. This name refers to an already allocated IP range address. If
        # set, the instance IP address will be created in the allocated range. Note that
        # this IP address range can't be modified after the instance is created. If you
        # change the VPC when configuring connectivity settings for the migration job,
        # this field is not relevant.
        # Corresponds to the JSON property `allocatedIpRange`
        # @return [String]
        attr_accessor :allocated_ip_range
      
        # The list of external networks that are allowed to connect to the instance
        # using the IP. See https://en.wikipedia.org/wiki/CIDR_notation#CIDR_notation,
        # also known as 'slash' notation (e.g. `192.168.100.0/24`).
        # Corresponds to the JSON property `authorizedNetworks`
        # @return [Array<Google::Apis::DatamigrationV1::SqlAclEntry>]
        attr_accessor :authorized_networks
      
        # Whether the instance should be assigned an IPv4 address or not.
        # Corresponds to the JSON property `enableIpv4`
        # @return [Boolean]
        attr_accessor :enable_ipv4
        alias_method :enable_ipv4?, :enable_ipv4
      
        # The resource link for the VPC network from which the Cloud SQL instance is
        # accessible for private IP. For example, `projects/myProject/global/networks/
        # default`. This setting can be updated, but it cannot be removed after it is
        # set.
        # Corresponds to the JSON property `privateNetwork`
        # @return [String]
        attr_accessor :private_network
      
        # Whether SSL connections over IP should be enforced or not.
        # Corresponds to the JSON property `requireSsl`
        # @return [Boolean]
        attr_accessor :require_ssl
        alias_method :require_ssl?, :require_ssl
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allocated_ip_range = args[:allocated_ip_range] if args.key?(:allocated_ip_range)
          @authorized_networks = args[:authorized_networks] if args.key?(:authorized_networks)
          @enable_ipv4 = args[:enable_ipv4] if args.key?(:enable_ipv4)
          @private_network = args[:private_network] if args.key?(:private_network)
          @require_ssl = args[:require_ssl] if args.key?(:require_ssl)
        end
      end
      
      # Specifies the backup details in Cloud Storage for homogeneous migration to
      # Cloud SQL for SQL Server.
      class SqlServerBackups
        include Google::Apis::Core::Hashable
      
        # Required. The Cloud Storage bucket that stores backups for all replicated
        # databases.
        # Corresponds to the JSON property `gcsBucket`
        # @return [String]
        attr_accessor :gcs_bucket
      
        # Optional. Cloud Storage path inside the bucket that stores backups.
        # Corresponds to the JSON property `gcsPrefix`
        # @return [String]
        attr_accessor :gcs_prefix
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcs_bucket = args[:gcs_bucket] if args.key?(:gcs_bucket)
          @gcs_prefix = args[:gcs_prefix] if args.key?(:gcs_prefix)
        end
      end
      
      # Specifies connection parameters required specifically for SQL Server databases.
      class SqlServerConnectionProfile
        include Google::Apis::Core::Hashable
      
        # Specifies the backup details in Cloud Storage for homogeneous migration to
        # Cloud SQL for SQL Server.
        # Corresponds to the JSON property `backups`
        # @return [Google::Apis::DatamigrationV1::SqlServerBackups]
        attr_accessor :backups
      
        # If the source is a Cloud SQL database, use this field to provide the Cloud SQL
        # instance ID of the source.
        # Corresponds to the JSON property `cloudSqlId`
        # @return [String]
        attr_accessor :cloud_sql_id
      
        # Optional. The project id of the Cloud SQL instance. If not provided, the
        # project id of the connection profile will be used.
        # Corresponds to the JSON property `cloudSqlProjectId`
        # @return [String]
        attr_accessor :cloud_sql_project_id
      
        # Required. The name of the specific database within the host.
        # Corresponds to the JSON property `database`
        # @return [String]
        attr_accessor :database
      
        # Optional. The Database Mirroring (DBM) port of the source SQL Server instance.
        # Corresponds to the JSON property `dbmPort`
        # @return [Fixnum]
        attr_accessor :dbm_port
      
        # Forward SSH Tunnel connectivity.
        # Corresponds to the JSON property `forwardSshConnectivity`
        # @return [Google::Apis::DatamigrationV1::ForwardSshTunnelConnectivity]
        attr_accessor :forward_ssh_connectivity
      
        # Required. The IP or hostname of the source SQL Server database.
        # Corresponds to the JSON property `host`
        # @return [String]
        attr_accessor :host
      
        # Required. Input only. The password for the user that Database Migration
        # Service will be using to connect to the database. This field is not returned
        # on request, and the value is encrypted when stored in Database Migration
        # Service.
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # Output only. Indicates whether a new password is included in the request.
        # Corresponds to the JSON property `passwordSet`
        # @return [Boolean]
        attr_accessor :password_set
        alias_method :password_set?, :password_set
      
        # Required. The network port of the source SQL Server database.
        # Corresponds to the JSON property `port`
        # @return [Fixnum]
        attr_accessor :port
      
        # Private Connectivity.
        # Corresponds to the JSON property `privateConnectivity`
        # @return [Google::Apis::DatamigrationV1::PrivateConnectivity]
        attr_accessor :private_connectivity
      
        # [Private Service Connect connectivity](https://cloud.google.com/vpc/docs/
        # private-service-connect#service-attachments)
        # Corresponds to the JSON property `privateServiceConnectConnectivity`
        # @return [Google::Apis::DatamigrationV1::PrivateServiceConnectConnectivity]
        attr_accessor :private_service_connect_connectivity
      
        # SSL configuration information.
        # Corresponds to the JSON property `ssl`
        # @return [Google::Apis::DatamigrationV1::SslConfig]
        attr_accessor :ssl
      
        # The source database will allow incoming connections from the public IP of the
        # destination database. You can retrieve the public IP of the Cloud SQL instance
        # from the Cloud SQL console or using Cloud SQL APIs. No additional
        # configuration is required.
        # Corresponds to the JSON property `staticIpConnectivity`
        # @return [Google::Apis::DatamigrationV1::StaticIpConnectivity]
        attr_accessor :static_ip_connectivity
      
        # Required. The username that Database Migration Service will use to connect to
        # the database. The value is encrypted when stored in Database Migration Service.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @backups = args[:backups] if args.key?(:backups)
          @cloud_sql_id = args[:cloud_sql_id] if args.key?(:cloud_sql_id)
          @cloud_sql_project_id = args[:cloud_sql_project_id] if args.key?(:cloud_sql_project_id)
          @database = args[:database] if args.key?(:database)
          @dbm_port = args[:dbm_port] if args.key?(:dbm_port)
          @forward_ssh_connectivity = args[:forward_ssh_connectivity] if args.key?(:forward_ssh_connectivity)
          @host = args[:host] if args.key?(:host)
          @password = args[:password] if args.key?(:password)
          @password_set = args[:password_set] if args.key?(:password_set)
          @port = args[:port] if args.key?(:port)
          @private_connectivity = args[:private_connectivity] if args.key?(:private_connectivity)
          @private_service_connect_connectivity = args[:private_service_connect_connectivity] if args.key?(:private_service_connect_connectivity)
          @ssl = args[:ssl] if args.key?(:ssl)
          @static_ip_connectivity = args[:static_ip_connectivity] if args.key?(:static_ip_connectivity)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # Configuration for distributed availability group (DAG) for the SQL Server
      # homogeneous migration.
      class SqlServerDagConfig
        include Google::Apis::Core::Hashable
      
        # Required. The name of the linked server that points to the source SQL Server
        # instance. Only used by DAG migrations.
        # Corresponds to the JSON property `linkedServer`
        # @return [String]
        attr_accessor :linked_server
      
        # Required. The name of the source availability group. Only used by DAG
        # migrations.
        # Corresponds to the JSON property `sourceAg`
        # @return [String]
        attr_accessor :source_ag
      
        # Optional. Whether to use manual seeding via backups in Cloud Storage before
        # joining the Distributed Availability Group. Only used by DAG migrations.
        # Corresponds to the JSON property `useManualSeeding`
        # @return [Boolean]
        attr_accessor :use_manual_seeding
        alias_method :use_manual_seeding?, :use_manual_seeding
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @linked_server = args[:linked_server] if args.key?(:linked_server)
          @source_ag = args[:source_ag] if args.key?(:source_ag)
          @use_manual_seeding = args[:use_manual_seeding] if args.key?(:use_manual_seeding)
        end
      end
      
      # Specifies the backup details for a single database in Cloud Storage for
      # homogeneous migration to Cloud SQL for SQL Server.
      class SqlServerDatabaseBackup
        include Google::Apis::Core::Hashable
      
        # Required. Name of a SQL Server database for which to define backup
        # configuration.
        # Corresponds to the JSON property `database`
        # @return [String]
        attr_accessor :database
      
        # Encryption settings for the SQL Server database.
        # Corresponds to the JSON property `encryptionOptions`
        # @return [Google::Apis::DatamigrationV1::SqlServerEncryptionOptions]
        attr_accessor :encryption_options
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database = args[:database] if args.key?(:database)
          @encryption_options = args[:encryption_options] if args.key?(:encryption_options)
        end
      end
      
      # Configuration for SQL Server as a destination in a migration.
      class SqlServerDestinationConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Maximum number of connections Database Migration Service will open
        # to the destination for data migration.
        # Corresponds to the JSON property `maxConcurrentConnections`
        # @return [Fixnum]
        attr_accessor :max_concurrent_connections
      
        # Optional. Timeout for data migration transactions.
        # Corresponds to the JSON property `transactionTimeout`
        # @return [String]
        attr_accessor :transaction_timeout
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_concurrent_connections = args[:max_concurrent_connections] if args.key?(:max_concurrent_connections)
          @transaction_timeout = args[:transaction_timeout] if args.key?(:transaction_timeout)
        end
      end
      
      # Encryption settings for the SQL Server database.
      class SqlServerEncryptionOptions
        include Google::Apis::Core::Hashable
      
        # Required. Path to the Certificate (.cer) in Cloud Storage, in the form `gs://
        # bucketName/fileName`. The instance must have write permissions to the bucket
        # and read access to the file.
        # Corresponds to the JSON property `certPath`
        # @return [String]
        attr_accessor :cert_path
      
        # Required. Input only. Password that encrypts the private key.
        # Corresponds to the JSON property `pvkPassword`
        # @return [String]
        attr_accessor :pvk_password
      
        # Required. Path to the Certificate Private Key (.pvk) in Cloud Storage, in the
        # form `gs://bucketName/fileName`. The instance must have write permissions to
        # the bucket and read access to the file.
        # Corresponds to the JSON property `pvkPath`
        # @return [String]
        attr_accessor :pvk_path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cert_path = args[:cert_path] if args.key?(:cert_path)
          @pvk_password = args[:pvk_password] if args.key?(:pvk_password)
          @pvk_path = args[:pvk_path] if args.key?(:pvk_path)
        end
      end
      
      # Configuration for homogeneous migration to Cloud SQL for SQL Server.
      class SqlServerHomogeneousMigrationJobConfig
        include Google::Apis::Core::Hashable
      
        # Required. Pattern that describes the default backup naming strategy. The
        # specified pattern should ensure lexicographical order of backups. The pattern
        # must define one of the following capture group sets: Capture group set #1 yy/
        # yyyy - year, 2 or 4 digits mm - month number, 1-12 dd - day of month, 1-31 hh -
        # hour of day, 00-23 mi - minutes, 00-59 ss - seconds, 00-59 Example: For
        # backup file TestDB_20230802_155400.trn, use pattern: (?.*)_backup_(?\d`4`)(?\d`
        # 2`)(?\d`2`)_(?\d`2`)(?\d`2`)(?\d`2`).trn Capture group set #2 timestamp - unix
        # timestamp Example: For backup file TestDB.1691448254.trn, use pattern: (?.*)\.(
        # ?\d*).trn or (?.*)\.(?\d*).trn
        # Corresponds to the JSON property `backupFilePattern`
        # @return [String]
        attr_accessor :backup_file_pattern
      
        # Configuration for distributed availability group (DAG) for the SQL Server
        # homogeneous migration.
        # Corresponds to the JSON property `dagConfig`
        # @return [Google::Apis::DatamigrationV1::SqlServerDagConfig]
        attr_accessor :dag_config
      
        # Required. Backup details per database in Cloud Storage.
        # Corresponds to the JSON property `databaseBackups`
        # @return [Array<Google::Apis::DatamigrationV1::SqlServerDatabaseBackup>]
        attr_accessor :database_backups
      
        # Optional. Promote databases when ready.
        # Corresponds to the JSON property `promoteWhenReady`
        # @return [Boolean]
        attr_accessor :promote_when_ready
        alias_method :promote_when_ready?, :promote_when_ready
      
        # Optional. Enable differential backups.
        # Corresponds to the JSON property `useDiffBackup`
        # @return [Boolean]
        attr_accessor :use_diff_backup
        alias_method :use_diff_backup?, :use_diff_backup
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @backup_file_pattern = args[:backup_file_pattern] if args.key?(:backup_file_pattern)
          @dag_config = args[:dag_config] if args.key?(:dag_config)
          @database_backups = args[:database_backups] if args.key?(:database_backups)
          @promote_when_ready = args[:promote_when_ready] if args.key?(:promote_when_ready)
          @use_diff_backup = args[:use_diff_backup] if args.key?(:use_diff_backup)
        end
      end
      
      # Configuration for SQL Server as a source in a migration.
      class SqlServerSourceConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The log sequence number (LSN) to start CDC data migration from.
        # Corresponds to the JSON property `cdcStartPosition`
        # @return [String]
        attr_accessor :cdc_start_position
      
        # Optional. Maximum number of connections Database Migration Service will open
        # to the source for CDC phase.
        # Corresponds to the JSON property `maxConcurrentCdcConnections`
        # @return [Fixnum]
        attr_accessor :max_concurrent_cdc_connections
      
        # Optional. Maximum number of connections Database Migration Service will open
        # to the source for full dump phase.
        # Corresponds to the JSON property `maxConcurrentFullDumpConnections`
        # @return [Fixnum]
        attr_accessor :max_concurrent_full_dump_connections
      
        # Optional. Whether to skip full dump or not.
        # Corresponds to the JSON property `skipFullDump`
        # @return [Boolean]
        attr_accessor :skip_full_dump
        alias_method :skip_full_dump?, :skip_full_dump
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cdc_start_position = args[:cdc_start_position] if args.key?(:cdc_start_position)
          @max_concurrent_cdc_connections = args[:max_concurrent_cdc_connections] if args.key?(:max_concurrent_cdc_connections)
          @max_concurrent_full_dump_connections = args[:max_concurrent_full_dump_connections] if args.key?(:max_concurrent_full_dump_connections)
          @skip_full_dump = args[:skip_full_dump] if args.key?(:skip_full_dump)
        end
      end
      
      # Configuration for heterogeneous **SQL Server to Cloud SQL for PostgreSQL**
      # migrations.
      class SqlServerToPostgresConfig
        include Google::Apis::Core::Hashable
      
        # Configuration for Postgres as a destination in a migration.
        # Corresponds to the JSON property `postgresDestinationConfig`
        # @return [Google::Apis::DatamigrationV1::PostgresDestinationConfig]
        attr_accessor :postgres_destination_config
      
        # Configuration for SQL Server as a source in a migration.
        # Corresponds to the JSON property `sqlserverSourceConfig`
        # @return [Google::Apis::DatamigrationV1::SqlServerSourceConfig]
        attr_accessor :sqlserver_source_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @postgres_destination_config = args[:postgres_destination_config] if args.key?(:postgres_destination_config)
          @sqlserver_source_config = args[:sqlserver_source_config] if args.key?(:sqlserver_source_config)
        end
      end
      
      # Response message for 'GenerateSshScript' request.
      class SshScript
        include Google::Apis::Core::Hashable
      
        # The ssh configuration script.
        # Corresponds to the JSON property `script`
        # @return [String]
        attr_accessor :script
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @script = args[:script] if args.key?(:script)
        end
      end
      
      # SSL configuration information.
      class SslConfig
        include Google::Apis::Core::Hashable
      
        # Required. Input only. The x509 PEM-encoded certificate of the CA that signed
        # the source database server's certificate. The replica will use this
        # certificate to verify it's connecting to the right host.
        # Corresponds to the JSON property `caCertificate`
        # @return [String]
        attr_accessor :ca_certificate
      
        # Input only. The x509 PEM-encoded certificate that will be used by the replica
        # to authenticate against the source database server.If this field is used then
        # the 'client_key' field is mandatory.
        # Corresponds to the JSON property `clientCertificate`
        # @return [String]
        attr_accessor :client_certificate
      
        # Input only. The unencrypted PKCS#1 or PKCS#8 PEM-encoded private key
        # associated with the Client Certificate. If this field is used then the '
        # client_certificate' field is mandatory.
        # Corresponds to the JSON property `clientKey`
        # @return [String]
        attr_accessor :client_key
      
        # Optional. SSL flags used for establishing SSL connection to the source
        # database. Only source specific flags are supported. An object containing a
        # list of "key": "value" pairs. Examples: ` "server_certificate_dn": "CN=server.
        # com,OU=RDS,O=Amazon.com,C=US"` or ` "server_certificate_hostname": "server.com"
        # `.
        # Corresponds to the JSON property `sslFlags`
        # @return [Hash<String,String>]
        attr_accessor :ssl_flags
      
        # Optional. The ssl config type according to 'client_key', 'client_certificate'
        # and 'ca_certificate'.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ca_certificate = args[:ca_certificate] if args.key?(:ca_certificate)
          @client_certificate = args[:client_certificate] if args.key?(:client_certificate)
          @client_key = args[:client_key] if args.key?(:client_key)
          @ssl_flags = args[:ssl_flags] if args.key?(:ssl_flags)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Request message for 'StartMigrationJob' request.
      class StartMigrationJobRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Start the migration job without running prior configuration
        # verification. Defaults to `false`.
        # Corresponds to the JSON property `skipValidation`
        # @return [Boolean]
        attr_accessor :skip_validation
        alias_method :skip_validation?, :skip_validation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @skip_validation = args[:skip_validation] if args.key?(:skip_validation)
        end
      end
      
      # The source database will allow incoming connections from the public IP of the
      # destination database. You can retrieve the public IP of the Cloud SQL instance
      # from the Cloud SQL console or using Cloud SQL APIs. No additional
      # configuration is required.
      class StaticIpConnectivity
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Static IP address connectivity configured on service project.
      class StaticServiceIpConnectivity
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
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
      
      # Request message for 'StopMigrationJob' request.
      class StopMigrationJobRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Stored procedure's parent is a schema.
      class StoredProcedureEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The SQL code which creates the stored procedure.
        # Corresponds to the JSON property `sqlCode`
        # @return [String]
        attr_accessor :sql_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @sql_code = args[:sql_code] if args.key?(:sql_code)
        end
      end
      
      # Synonym's parent is a schema.
      class SynonymEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The name of the entity for which the synonym is being created (the source).
        # Corresponds to the JSON property `sourceEntity`
        # @return [String]
        attr_accessor :source_entity
      
        # The type of the entity for which the synonym is being created (usually a table
        # or a sequence).
        # Corresponds to the JSON property `sourceType`
        # @return [String]
        attr_accessor :source_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @source_entity = args[:source_entity] if args.key?(:source_entity)
          @source_type = args[:source_type] if args.key?(:source_type)
        end
      end
      
      # Table's parent is a schema.
      class TableEntity
        include Google::Apis::Core::Hashable
      
        # Table columns.
        # Corresponds to the JSON property `columns`
        # @return [Array<Google::Apis::DatamigrationV1::ColumnEntity>]
        attr_accessor :columns
      
        # Comment associated with the table.
        # Corresponds to the JSON property `comment`
        # @return [String]
        attr_accessor :comment
      
        # Table constraints.
        # Corresponds to the JSON property `constraints`
        # @return [Array<Google::Apis::DatamigrationV1::ConstraintEntity>]
        attr_accessor :constraints
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # Table indices.
        # Corresponds to the JSON property `indices`
        # @return [Array<Google::Apis::DatamigrationV1::IndexEntity>]
        attr_accessor :indices
      
        # Table triggers.
        # Corresponds to the JSON property `triggers`
        # @return [Array<Google::Apis::DatamigrationV1::TriggerEntity>]
        attr_accessor :triggers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @columns = args[:columns] if args.key?(:columns)
          @comment = args[:comment] if args.key?(:comment)
          @constraints = args[:constraints] if args.key?(:constraints)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @indices = args[:indices] if args.key?(:indices)
          @triggers = args[:triggers] if args.key?(:triggers)
        end
      end
      
      # Response message for 'GenerateTcpProxyScript' request.
      class TcpProxyScript
        include Google::Apis::Core::Hashable
      
        # The TCP Proxy configuration script.
        # Corresponds to the JSON property `script`
        # @return [String]
        attr_accessor :script
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @script = args[:script] if args.key?(:script)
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
      
      # Trigger is not used as an independent entity, it is retrieved as part of a
      # Table entity.
      class TriggerEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The name of the trigger.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The SQL code which creates the trigger.
        # Corresponds to the JSON property `sqlCode`
        # @return [String]
        attr_accessor :sql_code
      
        # Indicates when the trigger fires, for example BEFORE STATEMENT, AFTER EACH ROW.
        # Corresponds to the JSON property `triggerType`
        # @return [String]
        attr_accessor :trigger_type
      
        # The DML, DDL, or database events that fire the trigger, for example INSERT,
        # UPDATE.
        # Corresponds to the JSON property `triggeringEvents`
        # @return [Array<String>]
        attr_accessor :triggering_events
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @name = args[:name] if args.key?(:name)
          @sql_code = args[:sql_code] if args.key?(:sql_code)
          @trigger_type = args[:trigger_type] if args.key?(:trigger_type)
          @triggering_events = args[:triggering_events] if args.key?(:triggering_events)
        end
      end
      
      # UDT's parent is a schema.
      class UdtEntity
        include Google::Apis::Core::Hashable
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The SQL code which creates the udt body.
        # Corresponds to the JSON property `udtBody`
        # @return [String]
        attr_accessor :udt_body
      
        # The SQL code which creates the udt.
        # Corresponds to the JSON property `udtSqlCode`
        # @return [String]
        attr_accessor :udt_sql_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @udt_body = args[:udt_body] if args.key?(:udt_body)
          @udt_sql_code = args[:udt_sql_code] if args.key?(:udt_sql_code)
        end
      end
      
      # The username/password for a database user. Used for specifying initial users
      # at cluster creation time.
      class UserPassword
        include Google::Apis::Core::Hashable
      
        # The initial password for the user.
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # Output only. Indicates if the initial_user.password field has been set.
        # Corresponds to the JSON property `passwordSet`
        # @return [Boolean]
        attr_accessor :password_set
        alias_method :password_set?, :password_set
      
        # The database username.
        # Corresponds to the JSON property `user`
        # @return [String]
        attr_accessor :user
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @password = args[:password] if args.key?(:password)
          @password_set = args[:password_set] if args.key?(:password_set)
          @user = args[:user] if args.key?(:user)
        end
      end
      
      # A list of values to filter by in ConditionalColumnSetValue
      class ValueListFilter
        include Google::Apis::Core::Hashable
      
        # Required. Whether to ignore case when filtering by values. Defaults to false
        # Corresponds to the JSON property `ignoreCase`
        # @return [Boolean]
        attr_accessor :ignore_case
        alias_method :ignore_case?, :ignore_case
      
        # Required. Indicates whether the filter matches rows with values that are
        # present in the list or those with values not present in it.
        # Corresponds to the JSON property `valuePresentList`
        # @return [String]
        attr_accessor :value_present_list
      
        # Required. The list to be used to filter by
        # Corresponds to the JSON property `values`
        # @return [Array<String>]
        attr_accessor :values
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ignore_case = args[:ignore_case] if args.key?(:ignore_case)
          @value_present_list = args[:value_present_list] if args.key?(:value_present_list)
          @values = args[:values] if args.key?(:values)
        end
      end
      
      # Description of data transformation during migration as part of the
      # ConditionalColumnSetValue.
      class ValueTransformation
        include Google::Apis::Core::Hashable
      
        # Apply a hash function on the value.
        # Corresponds to the JSON property `applyHash`
        # @return [Google::Apis::DatamigrationV1::ApplyHash]
        attr_accessor :apply_hash
      
        # A generic empty message that you can re-use to avoid defining duplicated empty
        # messages in your APIs. A typical example is to use it as the request or the
        # response type of an API method. For instance: service Foo ` rpc Bar(google.
        # protobuf.Empty) returns (google.protobuf.Empty); `
        # Corresponds to the JSON property `assignMaxValue`
        # @return [Google::Apis::DatamigrationV1::Empty]
        attr_accessor :assign_max_value
      
        # A generic empty message that you can re-use to avoid defining duplicated empty
        # messages in your APIs. A typical example is to use it as the request or the
        # response type of an API method. For instance: service Foo ` rpc Bar(google.
        # protobuf.Empty) returns (google.protobuf.Empty); `
        # Corresponds to the JSON property `assignMinValue`
        # @return [Google::Apis::DatamigrationV1::Empty]
        attr_accessor :assign_min_value
      
        # A generic empty message that you can re-use to avoid defining duplicated empty
        # messages in your APIs. A typical example is to use it as the request or the
        # response type of an API method. For instance: service Foo ` rpc Bar(google.
        # protobuf.Empty) returns (google.protobuf.Empty); `
        # Corresponds to the JSON property `assignNull`
        # @return [Google::Apis::DatamigrationV1::Empty]
        attr_accessor :assign_null
      
        # Set to a specific value (value is converted to fit the target data type)
        # Corresponds to the JSON property `assignSpecificValue`
        # @return [Google::Apis::DatamigrationV1::AssignSpecificValue]
        attr_accessor :assign_specific_value
      
        # Filter based on relation between source value and compare value of type double
        # in ConditionalColumnSetValue
        # Corresponds to the JSON property `doubleComparison`
        # @return [Google::Apis::DatamigrationV1::DoubleComparisonFilter]
        attr_accessor :double_comparison
      
        # Filter based on relation between source value and compare value of type
        # integer in ConditionalColumnSetValue
        # Corresponds to the JSON property `intComparison`
        # @return [Google::Apis::DatamigrationV1::IntComparisonFilter]
        attr_accessor :int_comparison
      
        # A generic empty message that you can re-use to avoid defining duplicated empty
        # messages in your APIs. A typical example is to use it as the request or the
        # response type of an API method. For instance: service Foo ` rpc Bar(google.
        # protobuf.Empty) returns (google.protobuf.Empty); `
        # Corresponds to the JSON property `isNull`
        # @return [Google::Apis::DatamigrationV1::Empty]
        attr_accessor :is_null
      
        # This allows the data to change scale, for example if the source is 2 digits
        # after the decimal point, specify round to scale value = 2. If for example the
        # value needs to be converted to an integer, use round to scale value = 0.
        # Corresponds to the JSON property `roundScale`
        # @return [Google::Apis::DatamigrationV1::RoundToScale]
        attr_accessor :round_scale
      
        # A list of values to filter by in ConditionalColumnSetValue
        # Corresponds to the JSON property `valueList`
        # @return [Google::Apis::DatamigrationV1::ValueListFilter]
        attr_accessor :value_list
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apply_hash = args[:apply_hash] if args.key?(:apply_hash)
          @assign_max_value = args[:assign_max_value] if args.key?(:assign_max_value)
          @assign_min_value = args[:assign_min_value] if args.key?(:assign_min_value)
          @assign_null = args[:assign_null] if args.key?(:assign_null)
          @assign_specific_value = args[:assign_specific_value] if args.key?(:assign_specific_value)
          @double_comparison = args[:double_comparison] if args.key?(:double_comparison)
          @int_comparison = args[:int_comparison] if args.key?(:int_comparison)
          @is_null = args[:is_null] if args.key?(:is_null)
          @round_scale = args[:round_scale] if args.key?(:round_scale)
          @value_list = args[:value_list] if args.key?(:value_list)
        end
      end
      
      # Request message for 'VerifyMigrationJob' request.
      class VerifyMigrationJobRequest
        include Google::Apis::Core::Hashable
      
        # Represents a Database Migration Service migration job object.
        # Corresponds to the JSON property `migrationJob`
        # @return [Google::Apis::DatamigrationV1::MigrationJob]
        attr_accessor :migration_job
      
        # Optional. Field mask is used to specify the changed fields to be verified. It
        # will not update the migration job.
        # Corresponds to the JSON property `updateMask`
        # @return [String]
        attr_accessor :update_mask
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @migration_job = args[:migration_job] if args.key?(:migration_job)
          @update_mask = args[:update_mask] if args.key?(:update_mask)
        end
      end
      
      # View's parent is a schema.
      class ViewEntity
        include Google::Apis::Core::Hashable
      
        # View constraints.
        # Corresponds to the JSON property `constraints`
        # @return [Array<Google::Apis::DatamigrationV1::ConstraintEntity>]
        attr_accessor :constraints
      
        # Custom engine specific features.
        # Corresponds to the JSON property `customFeatures`
        # @return [Hash<String,Object>]
        attr_accessor :custom_features
      
        # The SQL code which creates the view.
        # Corresponds to the JSON property `sqlCode`
        # @return [String]
        attr_accessor :sql_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @constraints = args[:constraints] if args.key?(:constraints)
          @custom_features = args[:custom_features] if args.key?(:custom_features)
          @sql_code = args[:sql_code] if args.key?(:sql_code)
        end
      end
      
      # VM creation configuration message
      class VmCreationConfig
        include Google::Apis::Core::Hashable
      
        # The subnet name the vm needs to be created in.
        # Corresponds to the JSON property `subnet`
        # @return [String]
        attr_accessor :subnet
      
        # Required. VM instance machine type to create.
        # Corresponds to the JSON property `vmMachineType`
        # @return [String]
        attr_accessor :vm_machine_type
      
        # The Google Cloud Platform zone to create the VM in.
        # Corresponds to the JSON property `vmZone`
        # @return [String]
        attr_accessor :vm_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subnet = args[:subnet] if args.key?(:subnet)
          @vm_machine_type = args[:vm_machine_type] if args.key?(:vm_machine_type)
          @vm_zone = args[:vm_zone] if args.key?(:vm_zone)
        end
      end
      
      # VM selection configuration message
      class VmSelectionConfig
        include Google::Apis::Core::Hashable
      
        # Required. The Google Cloud Platform zone the VM is located.
        # Corresponds to the JSON property `vmZone`
        # @return [String]
        attr_accessor :vm_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vm_zone = args[:vm_zone] if args.key?(:vm_zone)
        end
      end
      
      # The VPC peering configuration is used to create VPC peering with the consumer'
      # s VPC.
      class VpcPeeringConfig
        include Google::Apis::Core::Hashable
      
        # Required. A free subnet for peering. (CIDR of /29)
        # Corresponds to the JSON property `subnet`
        # @return [String]
        attr_accessor :subnet
      
        # Required. Fully qualified name of the VPC that Database Migration Service will
        # peer to.
        # Corresponds to the JSON property `vpcName`
        # @return [String]
        attr_accessor :vpc_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @subnet = args[:subnet] if args.key?(:subnet)
          @vpc_name = args[:vpc_name] if args.key?(:vpc_name)
        end
      end
      
      # The details of the VPC where the source database is located in Google Cloud.
      # We will use this information to set up the VPC peering connection between
      # Cloud SQL and this VPC.
      class VpcPeeringConnectivity
        include Google::Apis::Core::Hashable
      
        # The name of the VPC network to peer with the Cloud SQL private network.
        # Corresponds to the JSON property `vpc`
        # @return [String]
        attr_accessor :vpc
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vpc = args[:vpc] if args.key?(:vpc)
        end
      end
    end
  end
end
