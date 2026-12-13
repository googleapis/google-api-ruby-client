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
    module NotebooksV2
      
      # An accelerator configuration for a VM instance Definition of a hardware
      # accelerator. Note that there is no check on `type` and `core_count`
      # combinations. TPUs are not supported. See [GPUs on Compute Engine](https://
      # cloud.google.com/compute/docs/gpus/#gpus-list) to find a valid combination.
      class AcceleratorConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Count of cores of this accelerator.
        # Corresponds to the JSON property `coreCount`
        # @return [Fixnum]
        attr_accessor :core_count
      
        # Optional. Type of this accelerator.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @core_count = args[:core_count] if args.key?(:core_count)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # An access configuration attached to an instance's network interface.
      class AccessConfig
        include Google::Apis::Core::Hashable
      
        # Optional. An external IP address associated with this instance. Specify an
        # unused static external IP address available to the project or leave this field
        # undefined to use an IP from a shared ephemeral IP address pool. If you specify
        # a static external IP address, it must live in the same region as the zone of
        # the instance.
        # Corresponds to the JSON property `externalIp`
        # @return [String]
        attr_accessor :external_ip
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @external_ip = args[:external_ip] if args.key?(:external_ip)
        end
      end
      
      # An AI agent session started on the instance.
      class AgentSessionStart
        include Google::Apis::Core::Hashable
      
        # Required. The agent.
        # Corresponds to the JSON property `agent`
        # @return [String]
        attr_accessor :agent
      
        # Required. Where the user started the session.
        # Corresponds to the JSON property `surface`
        # @return [String]
        attr_accessor :surface
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @agent = args[:agent] if args.key?(:agent)
          @surface = args[:surface] if args.key?(:surface)
        end
      end
      
      # A use of a feature of the BigQuery JupyterLab plugin.
      class BigQueryFeatureUse
        include Google::Apis::Core::Hashable
      
        # Required. The feature that was used.
        # Corresponds to the JSON property `feature`
        # @return [String]
        attr_accessor :feature
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @feature = args[:feature] if args.key?(:feature)
        end
      end
      
      # A query that the BigQuery JupyterLab plugin ran.
      class BigQueryJob
        include Google::Apis::Core::Hashable
      
        # Whether BigQuery answered from its cache of query results.
        # Corresponds to the JSON property `cacheHit`
        # @return [Boolean]
        attr_accessor :cache_hit
        alias_method :cache_hit?, :cache_hit
      
        # Optional. Time from submitting the query until it ended, in milliseconds.
        # Corresponds to the JSON property `durationMs`
        # @return [Fixnum]
        attr_accessor :duration_ms
      
        # Optional. Why the query failed. Set only when it failed.
        # Corresponds to the JSON property `failureReason`
        # @return [String]
        attr_accessor :failure_reason
      
        # Required. How the query ended.
        # Corresponds to the JSON property `outcome`
        # @return [String]
        attr_accessor :outcome
      
        # Bytes that BigQuery reported as processed.
        # Corresponds to the JSON property `processedBytes`
        # @return [Fixnum]
        attr_accessor :processed_bytes
      
        # Whether the query editor ran only the selected text.
        # Corresponds to the JSON property `ranSelection`
        # @return [Boolean]
        attr_accessor :ran_selection
        alias_method :ran_selection?, :ran_selection
      
        # Optional. The kind of statement. Set whatever the outcome when the kind is
        # known.
        # Corresponds to the JSON property `statementKind`
        # @return [String]
        attr_accessor :statement_kind
      
        # Required. Where in the plugin the query ran.
        # Corresponds to the JSON property `surface`
        # @return [String]
        attr_accessor :surface
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cache_hit = args[:cache_hit] if args.key?(:cache_hit)
          @duration_ms = args[:duration_ms] if args.key?(:duration_ms)
          @failure_reason = args[:failure_reason] if args.key?(:failure_reason)
          @outcome = args[:outcome] if args.key?(:outcome)
          @processed_bytes = args[:processed_bytes] if args.key?(:processed_bytes)
          @ran_selection = args[:ran_selection] if args.key?(:ran_selection)
          @statement_kind = args[:statement_kind] if args.key?(:statement_kind)
          @surface = args[:surface] if args.key?(:surface)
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
        # @return [Google::Apis::NotebooksV2::Expr]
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
      
      # The definition of a boot disk.
      class BootDisk
        include Google::Apis::Core::Hashable
      
        # Optional. Disk encryption method used on the boot and data disks, defaults to
        # GMEK.
        # Corresponds to the JSON property `diskEncryption`
        # @return [String]
        attr_accessor :disk_encryption
      
        # Optional. The size of the boot disk in GB attached to this instance, up to a
        # maximum of 64000 GB (64 TB). If not specified, this defaults to the
        # recommended value of 150GB.
        # Corresponds to the JSON property `diskSizeGb`
        # @return [Fixnum]
        attr_accessor :disk_size_gb
      
        # Optional. Indicates the type of the disk.
        # Corresponds to the JSON property `diskType`
        # @return [String]
        attr_accessor :disk_type
      
        # Optional. The KMS key used to encrypt the disks, only applicable if
        # disk_encryption is CMEK. Format: `projects/`project_id`/locations/`location`/
        # keyRings/`key_ring_id`/cryptoKeys/`key_id`` Learn more about using your own
        # encryption keys.
        # Corresponds to the JSON property `kmsKey`
        # @return [String]
        attr_accessor :kms_key
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disk_encryption = args[:disk_encryption] if args.key?(:disk_encryption)
          @disk_size_gb = args[:disk_size_gb] if args.key?(:disk_size_gb)
          @disk_type = args[:disk_type] if args.key?(:disk_type)
          @kms_key = args[:kms_key] if args.key?(:kms_key)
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
      
      # A notebook cell finished running.
      class CellExecution
        include Google::Apis::Core::Hashable
      
        # Optional. Tags on the cell that are on a Google-maintained allowlist.
        # Corresponds to the JSON property `cellTags`
        # @return [Array<String>]
        attr_accessor :cell_tags
      
        # Optional. Packages that the cell imports and that are on a Google-maintained
        # allowlist.
        # Corresponds to the JSON property `importedPackages`
        # @return [Array<String>]
        attr_accessor :imported_packages
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cell_tags = args[:cell_tags] if args.key?(:cell_tags)
          @imported_packages = args[:imported_packages] if args.key?(:imported_packages)
        end
      end
      
      # Request message for checking authorization for the instance owner.
      class CheckAuthorizationRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The details of the OAuth authorization response. This may include
        # additional params such as dry_run, version_info, origin, propagate, etc.
        # Corresponds to the JSON property `authorizationDetails`
        # @return [Hash<String,String>]
        attr_accessor :authorization_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @authorization_details = args[:authorization_details] if args.key?(:authorization_details)
        end
      end
      
      # Response message for checking authorization for the instance owner.
      class CheckAuthorizationResponse
        include Google::Apis::Core::Hashable
      
        # Output only. Timestamp when this Authorization request was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # If the user has not completed OAuth consent, then the oauth_url is returned.
        # Otherwise, this field is not set.
        # Corresponds to the JSON property `oauth_uri`
        # @return [String]
        attr_accessor :oauth_uri
      
        # Success indicates that the user completed OAuth consent and access tokens can
        # be generated.
        # Corresponds to the JSON property `success`
        # @return [Boolean]
        attr_accessor :success
        alias_method :success?, :success
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @oauth_uri = args[:oauth_uri] if args.key?(:oauth_uri)
          @success = args[:success] if args.key?(:success)
        end
      end
      
      # Response for checking if a notebook instance is upgradeable.
      class CheckInstanceUpgradabilityResponse
        include Google::Apis::Core::Hashable
      
        # The new image self link this instance will be upgraded to if calling the
        # upgrade endpoint. This field will only be populated if field upgradeable is
        # true.
        # Corresponds to the JSON property `upgradeImage`
        # @return [String]
        attr_accessor :upgrade_image
      
        # Additional information about upgrade.
        # Corresponds to the JSON property `upgradeInfo`
        # @return [String]
        attr_accessor :upgrade_info
      
        # The version this instance will be upgraded to if calling the upgrade endpoint.
        # This field will only be populated if field upgradeable is true.
        # Corresponds to the JSON property `upgradeVersion`
        # @return [String]
        attr_accessor :upgrade_version
      
        # If an instance is upgradeable.
        # Corresponds to the JSON property `upgradeable`
        # @return [Boolean]
        attr_accessor :upgradeable
        alias_method :upgradeable?, :upgradeable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @upgrade_image = args[:upgrade_image] if args.key?(:upgrade_image)
          @upgrade_info = args[:upgrade_info] if args.key?(:upgrade_info)
          @upgrade_version = args[:upgrade_version] if args.key?(:upgrade_version)
          @upgradeable = args[:upgradeable] if args.key?(:upgradeable)
        end
      end
      
      # A set of Confidential Instance options.
      class ConfidentialInstanceConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Defines the type of technology used by the confidential instance.
        # Corresponds to the JSON property `confidentialInstanceType`
        # @return [String]
        attr_accessor :confidential_instance_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @confidential_instance_type = args[:confidential_instance_type] if args.key?(:confidential_instance_type)
        end
      end
      
      # Response for getting WbI configurations in a location
      class Config
        include Google::Apis::Core::Hashable
      
        # Output only. The list of available images to create a WbI.
        # Corresponds to the JSON property `availableImages`
        # @return [Array<Google::Apis::NotebooksV2::ImageRelease>]
        attr_accessor :available_images
      
        # DefaultValues represents the default configuration values.
        # Corresponds to the JSON property `defaultValues`
        # @return [Google::Apis::NotebooksV2::DefaultValues]
        attr_accessor :default_values
      
        # Output only. Flag to disable the creation of legacy Workbench notebooks (User-
        # managed notebooks and Google-managed notebooks).
        # Corresponds to the JSON property `disableWorkbenchLegacyCreation`
        # @return [Boolean]
        attr_accessor :disable_workbench_legacy_creation
        alias_method :disable_workbench_legacy_creation?, :disable_workbench_legacy_creation
      
        # SupportedValues represents the values supported by the configuration.
        # Corresponds to the JSON property `supportedValues`
        # @return [Google::Apis::NotebooksV2::SupportedValues]
        attr_accessor :supported_values
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @available_images = args[:available_images] if args.key?(:available_images)
          @default_values = args[:default_values] if args.key?(:default_values)
          @disable_workbench_legacy_creation = args[:disable_workbench_legacy_creation] if args.key?(:disable_workbench_legacy_creation)
          @supported_values = args[:supported_values] if args.key?(:supported_values)
        end
      end
      
      # Definition of a container image for starting a notebook instance with the
      # environment installed in a container.
      class ContainerImage
        include Google::Apis::Core::Hashable
      
        # Required. The path to the container image repository. For example: `gcr.io/`
        # project_id`/`image_name``
        # Corresponds to the JSON property `repository`
        # @return [String]
        attr_accessor :repository
      
        # Optional. The tag of the container image. If not specified, this defaults to
        # the latest tag.
        # Corresponds to the JSON property `tag`
        # @return [String]
        attr_accessor :tag
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @repository = args[:repository] if args.key?(:repository)
          @tag = args[:tag] if args.key?(:tag)
        end
      end
      
      # An instance-attached disk resource.
      class DataDisk
        include Google::Apis::Core::Hashable
      
        # Optional. Disk encryption method used on the boot and data disks, defaults to
        # GMEK.
        # Corresponds to the JSON property `diskEncryption`
        # @return [String]
        attr_accessor :disk_encryption
      
        # Optional. The size of the disk in GB attached to this VM instance, up to a
        # maximum of 64000 GB (64 TB). If not specified, this defaults to 100.
        # Corresponds to the JSON property `diskSizeGb`
        # @return [Fixnum]
        attr_accessor :disk_size_gb
      
        # Optional. Indicates the type of the disk.
        # Corresponds to the JSON property `diskType`
        # @return [String]
        attr_accessor :disk_type
      
        # Optional. The KMS key used to encrypt the disks, only applicable if
        # disk_encryption is CMEK. Format: `projects/`project_id`/locations/`location`/
        # keyRings/`key_ring_id`/cryptoKeys/`key_id`` Learn more about using your own
        # encryption keys.
        # Corresponds to the JSON property `kmsKey`
        # @return [String]
        attr_accessor :kms_key
      
        # Optional. The resource policies to apply to the data disk.
        # Corresponds to the JSON property `resourcePolicies`
        # @return [Array<String>]
        attr_accessor :resource_policies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disk_encryption = args[:disk_encryption] if args.key?(:disk_encryption)
          @disk_size_gb = args[:disk_size_gb] if args.key?(:disk_size_gb)
          @disk_type = args[:disk_type] if args.key?(:disk_type)
          @kms_key = args[:kms_key] if args.key?(:kms_key)
          @resource_policies = args[:resource_policies] if args.key?(:resource_policies)
        end
      end
      
      # DefaultValues represents the default configuration values.
      class DefaultValues
        include Google::Apis::Core::Hashable
      
        # Output only. The default machine type used by the backend if not provided by
        # the user.
        # Corresponds to the JSON property `machineType`
        # @return [String]
        attr_accessor :machine_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @machine_type = args[:machine_type] if args.key?(:machine_type)
        end
      end
      
      # Request for creating a notebook instance diagnostic file.
      class DiagnoseInstanceRequest
        include Google::Apis::Core::Hashable
      
        # Defines flags that are used to run the diagnostic tool
        # Corresponds to the JSON property `diagnosticConfig`
        # @return [Google::Apis::NotebooksV2::DiagnosticConfig]
        attr_accessor :diagnostic_config
      
        # Optional. Maximum amount of time in minutes before the operation times out.
        # Corresponds to the JSON property `timeoutMinutes`
        # @return [Fixnum]
        attr_accessor :timeout_minutes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @diagnostic_config = args[:diagnostic_config] if args.key?(:diagnostic_config)
          @timeout_minutes = args[:timeout_minutes] if args.key?(:timeout_minutes)
        end
      end
      
      # Defines flags that are used to run the diagnostic tool
      class DiagnosticConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Enables flag to copy all `/home/jupyter` folder contents
        # Corresponds to the JSON property `enableCopyHomeFilesFlag`
        # @return [Boolean]
        attr_accessor :enable_copy_home_files_flag
        alias_method :enable_copy_home_files_flag?, :enable_copy_home_files_flag
      
        # Optional. Enables flag to capture packets from the instance for 30 seconds
        # Corresponds to the JSON property `enablePacketCaptureFlag`
        # @return [Boolean]
        attr_accessor :enable_packet_capture_flag
        alias_method :enable_packet_capture_flag?, :enable_packet_capture_flag
      
        # Optional. Enables flag to repair service for instance
        # Corresponds to the JSON property `enableRepairFlag`
        # @return [Boolean]
        attr_accessor :enable_repair_flag
        alias_method :enable_repair_flag?, :enable_repair_flag
      
        # Required. User Cloud Storage bucket location (REQUIRED). Must be formatted
        # with path prefix (`gs://$GCS_BUCKET`). Permissions: User Managed Notebooks: -
        # storage.buckets.writer: Must be given to the project's service account
        # attached to VM. Google Managed Notebooks: - storage.buckets.writer: Must be
        # given to the project's service account or user credentials attached to VM
        # depending on authentication mode. Cloud Storage bucket Log file will be
        # written to `gs://$GCS_BUCKET/$RELATIVE_PATH/$VM_DATE_$TIME.tar.gz`
        # Corresponds to the JSON property `gcsBucket`
        # @return [String]
        attr_accessor :gcs_bucket
      
        # Optional. Defines the relative storage path in the Cloud Storage bucket where
        # the diagnostic logs will be written: Default path will be the root directory
        # of the Cloud Storage bucket (`gs://$GCS_BUCKET/$DATE_$TIME.tar.gz`) Example of
        # full path where Log file will be written: `gs://$GCS_BUCKET/$RELATIVE_PATH/`
        # Corresponds to the JSON property `relativePath`
        # @return [String]
        attr_accessor :relative_path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_copy_home_files_flag = args[:enable_copy_home_files_flag] if args.key?(:enable_copy_home_files_flag)
          @enable_packet_capture_flag = args[:enable_packet_capture_flag] if args.key?(:enable_packet_capture_flag)
          @enable_repair_flag = args[:enable_repair_flag] if args.key?(:enable_repair_flag)
          @gcs_bucket = args[:gcs_bucket] if args.key?(:gcs_bucket)
          @relative_path = args[:relative_path] if args.key?(:relative_path)
        end
      end
      
      # A notebook was open in JupyterLab until the user closed it or left it idle.
      class EditingSession
        include Google::Apis::Core::Hashable
      
        # Optional. How long the notebook was open, in milliseconds.
        # Corresponds to the JSON property `durationMs`
        # @return [Fixnum]
        attr_accessor :duration_ms
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration_ms = args[:duration_ms] if args.key?(:duration_ms)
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
      
      # The definition of an Event for a managed / semi-managed notebook instance.
      class Event
        include Google::Apis::Core::Hashable
      
        # Optional. Event details. This field is used to pass event information.
        # Corresponds to the JSON property `details`
        # @return [Hash<String,String>]
        attr_accessor :details
      
        # Optional. Event report time.
        # Corresponds to the JSON property `reportTime`
        # @return [String]
        attr_accessor :report_time
      
        # Optional. Event type.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @details = args[:details] if args.key?(:details)
          @report_time = args[:report_time] if args.key?(:report_time)
          @type = args[:type] if args.key?(:type)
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
      
      # The user used a JupyterLab extension.
      class ExtensionUsage
        include Google::Apis::Core::Hashable
      
        # Optional. How long the user worked in a panel that the extension adds, in
        # milliseconds. Unset when the use was a command.
        # Corresponds to the JSON property `durationMs`
        # @return [Fixnum]
        attr_accessor :duration_ms
      
        # Optional. Package name of the extension, when it is on a Google-maintained
        # allowlist.
        # Corresponds to the JSON property `extensionName`
        # @return [String]
        attr_accessor :extension_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration_ms = args[:duration_ms] if args.key?(:duration_ms)
          @extension_name = args[:extension_name] if args.key?(:extension_name)
        end
      end
      
      # A GPU driver configuration
      class GpuDriverConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Specify a custom Cloud Storage path where the GPU driver is stored.
        # If not specified, we'll automatically choose from official GPU drivers.
        # Corresponds to the JSON property `customGpuDriverPath`
        # @return [String]
        attr_accessor :custom_gpu_driver_path
      
        # Optional. Whether the end user authorizes Google Cloud to install GPU driver
        # on this VM instance. If this field is empty or set to false, the GPU driver
        # won't be installed. Only applicable to instances with GPUs.
        # Corresponds to the JSON property `enableGpuDriver`
        # @return [Boolean]
        attr_accessor :enable_gpu_driver
        alias_method :enable_gpu_driver?, :enable_gpu_driver
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_gpu_driver_path = args[:custom_gpu_driver_path] if args.key?(:custom_gpu_driver_path)
          @enable_gpu_driver = args[:enable_gpu_driver] if args.key?(:enable_gpu_driver)
        end
      end
      
      # The definition of how to configure a VM instance outside of Resources and
      # Identity.
      class GceSetup
        include Google::Apis::Core::Hashable
      
        # Optional. The hardware accelerators used on this instance. If you use
        # accelerators, make sure that your configuration has [enough vCPUs and memory
        # to support the `machine_type` you have selected](https://cloud.google.com/
        # compute/docs/gpus/#gpus-list). Currently supports only one accelerator
        # configuration.
        # Corresponds to the JSON property `acceleratorConfigs`
        # @return [Array<Google::Apis::NotebooksV2::AcceleratorConfig>]
        attr_accessor :accelerator_configs
      
        # The definition of a boot disk.
        # Corresponds to the JSON property `bootDisk`
        # @return [Google::Apis::NotebooksV2::BootDisk]
        attr_accessor :boot_disk
      
        # A set of Confidential Instance options.
        # Corresponds to the JSON property `confidentialInstanceConfig`
        # @return [Google::Apis::NotebooksV2::ConfidentialInstanceConfig]
        attr_accessor :confidential_instance_config
      
        # Definition of a container image for starting a notebook instance with the
        # environment installed in a container.
        # Corresponds to the JSON property `containerImage`
        # @return [Google::Apis::NotebooksV2::ContainerImage]
        attr_accessor :container_image
      
        # Optional. Data disks attached to the VM instance. Currently supports only one
        # data disk.
        # Corresponds to the JSON property `dataDisks`
        # @return [Array<Google::Apis::NotebooksV2::DataDisk>]
        attr_accessor :data_disks
      
        # Optional. If true, no external IP will be assigned to this VM instance.
        # Corresponds to the JSON property `disablePublicIp`
        # @return [Boolean]
        attr_accessor :disable_public_ip
        alias_method :disable_public_ip?, :disable_public_ip
      
        # Optional. Flag to enable ip forwarding or not, default false/off. https://
        # cloud.google.com/vpc/docs/using-routes#canipforward
        # Corresponds to the JSON property `enableIpForwarding`
        # @return [Boolean]
        attr_accessor :enable_ip_forwarding
        alias_method :enable_ip_forwarding?, :enable_ip_forwarding
      
        # A GPU driver configuration
        # Corresponds to the JSON property `gpuDriverConfig`
        # @return [Google::Apis::NotebooksV2::GpuDriverConfig]
        attr_accessor :gpu_driver_config
      
        # Output only. The unique ID of the Compute Engine instance resource.
        # Corresponds to the JSON property `instanceId`
        # @return [String]
        attr_accessor :instance_id
      
        # Optional. The machine type of the VM instance. https://cloud.google.com/
        # compute/docs/machine-resource
        # Corresponds to the JSON property `machineType`
        # @return [String]
        attr_accessor :machine_type
      
        # Optional. Custom metadata to apply to this instance.
        # Corresponds to the JSON property `metadata`
        # @return [Hash<String,String>]
        attr_accessor :metadata
      
        # Optional. The minimum CPU platform to use for this instance. The list of valid
        # values can be found in https://cloud.google.com/compute/docs/instances/specify-
        # min-cpu-platform#availablezones
        # Corresponds to the JSON property `minCpuPlatform`
        # @return [String]
        attr_accessor :min_cpu_platform
      
        # Optional. The network interfaces for the VM. Supports only one interface.
        # Corresponds to the JSON property `networkInterfaces`
        # @return [Array<Google::Apis::NotebooksV2::NetworkInterface>]
        attr_accessor :network_interfaces
      
        # A reservation that an instance can consume from.
        # Corresponds to the JSON property `reservationAffinity`
        # @return [Google::Apis::NotebooksV2::ReservationAffinity]
        attr_accessor :reservation_affinity
      
        # Optional. The service account that serves as an identity for the VM instance.
        # Currently supports only one service account.
        # Corresponds to the JSON property `serviceAccounts`
        # @return [Array<Google::Apis::NotebooksV2::ServiceAccount>]
        attr_accessor :service_accounts
      
        # A set of Shielded Instance options. See [Images using supported Shielded VM
        # features](https://cloud.google.com/compute/docs/instances/modifying-shielded-
        # vm). Not all combinations are valid.
        # Corresponds to the JSON property `shieldedInstanceConfig`
        # @return [Google::Apis::NotebooksV2::ShieldedInstanceConfig]
        attr_accessor :shielded_instance_config
      
        # Output only. Represents system-managed metadata for this instance: the subset
        # of `metadata` whose keys are recognized Workbench system keys.
        # Corresponds to the JSON property `systemMetadata`
        # @return [Hash<String,String>]
        attr_accessor :system_metadata
      
        # Optional. The Compute Engine network tags to add to runtime (see [Add network
        # tags](https://cloud.google.com/vpc/docs/add-remove-network-tags)).
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        # Definition of a custom Compute Engine virtual machine image for starting a
        # notebook instance with the environment installed directly on the VM.
        # Corresponds to the JSON property `vmImage`
        # @return [Google::Apis::NotebooksV2::VmImage]
        attr_accessor :vm_image
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accelerator_configs = args[:accelerator_configs] if args.key?(:accelerator_configs)
          @boot_disk = args[:boot_disk] if args.key?(:boot_disk)
          @confidential_instance_config = args[:confidential_instance_config] if args.key?(:confidential_instance_config)
          @container_image = args[:container_image] if args.key?(:container_image)
          @data_disks = args[:data_disks] if args.key?(:data_disks)
          @disable_public_ip = args[:disable_public_ip] if args.key?(:disable_public_ip)
          @enable_ip_forwarding = args[:enable_ip_forwarding] if args.key?(:enable_ip_forwarding)
          @gpu_driver_config = args[:gpu_driver_config] if args.key?(:gpu_driver_config)
          @instance_id = args[:instance_id] if args.key?(:instance_id)
          @machine_type = args[:machine_type] if args.key?(:machine_type)
          @metadata = args[:metadata] if args.key?(:metadata)
          @min_cpu_platform = args[:min_cpu_platform] if args.key?(:min_cpu_platform)
          @network_interfaces = args[:network_interfaces] if args.key?(:network_interfaces)
          @reservation_affinity = args[:reservation_affinity] if args.key?(:reservation_affinity)
          @service_accounts = args[:service_accounts] if args.key?(:service_accounts)
          @shielded_instance_config = args[:shielded_instance_config] if args.key?(:shielded_instance_config)
          @system_metadata = args[:system_metadata] if args.key?(:system_metadata)
          @tags = args[:tags] if args.key?(:tags)
          @vm_image = args[:vm_image] if args.key?(:vm_image)
        end
      end
      
      # Request message for generating an EUC for the instance owner.
      class GenerateAccessTokenRequest
        include Google::Apis::Core::Hashable
      
        # Required. The VM identity token (a JWT) for authenticating the VM. https://
        # cloud.google.com/compute/docs/instances/verifying-instance-identity
        # Corresponds to the JSON property `vmToken`
        # @return [String]
        attr_accessor :vm_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vm_token = args[:vm_token] if args.key?(:vm_token)
        end
      end
      
      # Response message for generating an EUC for the instance owner.
      class GenerateAccessTokenResponse
        include Google::Apis::Core::Hashable
      
        # Short-lived access token string which may be used to access Google APIs.
        # Corresponds to the JSON property `access_token`
        # @return [String]
        attr_accessor :access_token
      
        # The time in seconds when the access token expires. Typically that's 3600.
        # Corresponds to the JSON property `expires_in`
        # @return [Fixnum]
        attr_accessor :expires_in
      
        # Space-separated list of scopes contained in the returned token. https://cloud.
        # google.com/docs/authentication/token-types#access-contents
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        # Type of the returned access token (e.g. "Bearer"). It specifies how the token
        # must be used. Bearer tokens may be used by any entity without proof of
        # identity.
        # Corresponds to the JSON property `token_type`
        # @return [String]
        attr_accessor :token_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @access_token = args[:access_token] if args.key?(:access_token)
          @expires_in = args[:expires_in] if args.key?(:expires_in)
          @scope = args[:scope] if args.key?(:scope)
          @token_type = args[:token_type] if args.key?(:token_type)
        end
      end
      
      # ConfigImage represents an image release available to create a WbI
      class ImageRelease
        include Google::Apis::Core::Hashable
      
        # Output only. The description of the image.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Output only. The image family of the image. (ex: workbench-instances or
        # workbench-2603)
        # Corresponds to the JSON property `imageFamily`
        # @return [String]
        attr_accessor :image_family
      
        # Output only. The name of the image of the form workbench-instances-vYYYYmmdd--
        # Corresponds to the JSON property `imageName`
        # @return [String]
        attr_accessor :image_name
      
        # Output only. The release of the image of the form m123
        # Corresponds to the JSON property `releaseName`
        # @return [String]
        attr_accessor :release_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @image_family = args[:image_family] if args.key?(:image_family)
          @image_name = args[:image_name] if args.key?(:image_name)
          @release_name = args[:release_name] if args.key?(:release_name)
        end
      end
      
      # An installed package.
      class InstalledPackage
        include Google::Apis::Core::Hashable
      
        # Optional. The package manager that installed the package.
        # Corresponds to the JSON property `manager`
        # @return [String]
        attr_accessor :manager
      
        # Optional. The package name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. The public release version.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @manager = args[:manager] if args.key?(:manager)
          @name = args[:name] if args.key?(:name)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # The packages installed in one kernel environment on the instance.
      class InstalledPackages
        include Google::Apis::Core::Hashable
      
        # Optional. Packages whose names are on a Google-maintained allowlist.
        # Corresponds to the JSON property `packages`
        # @return [Array<Google::Apis::NotebooksV2::InstalledPackage>]
        attr_accessor :packages
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @packages = args[:packages] if args.key?(:packages)
        end
      end
      
      # The definition of a notebook instance.
      class Instance
        include Google::Apis::Core::Hashable
      
        # Output only. Instance creation time.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. Email address of entity that sent original CreateInstance request.
        # Corresponds to the JSON property `creator`
        # @return [String]
        attr_accessor :creator
      
        # Optional. If true, the notebook instance will not register with the proxy.
        # Corresponds to the JSON property `disableProxyAccess`
        # @return [Boolean]
        attr_accessor :disable_proxy_access
        alias_method :disable_proxy_access?, :disable_proxy_access
      
        # Optional. If true, deletion protection will be enabled for this Workbench
        # Instance. If false, deletion protection will be disabled for this Workbench
        # Instance.
        # Corresponds to the JSON property `enableDeletionProtection`
        # @return [Boolean]
        attr_accessor :enable_deletion_protection
        alias_method :enable_deletion_protection?, :enable_deletion_protection
      
        # Optional. Flag to enable managed end user credentials for the instance.
        # Corresponds to the JSON property `enableManagedEuc`
        # @return [Boolean]
        attr_accessor :enable_managed_euc
        alias_method :enable_managed_euc?, :enable_managed_euc
      
        # Optional. Flag that specifies that a notebook can be accessed with third party
        # identity provider.
        # Corresponds to the JSON property `enableThirdPartyIdentity`
        # @return [Boolean]
        attr_accessor :enable_third_party_identity
        alias_method :enable_third_party_identity?, :enable_third_party_identity
      
        # The definition of how to configure a VM instance outside of Resources and
        # Identity.
        # Corresponds to the JSON property `gceSetup`
        # @return [Google::Apis::NotebooksV2::GceSetup]
        attr_accessor :gce_setup
      
        # Output only. Additional information about instance health. Example: healthInfo"
        # : ` "docker_proxy_agent_status": "1", "docker_status": "1", "
        # jupyterlab_api_status": "-1", "jupyterlab_status": "-1", "updated": "2020-10-
        # 18 09:40:03.573409" `
        # Corresponds to the JSON property `healthInfo`
        # @return [Hash<String,String>]
        attr_accessor :health_info
      
        # Output only. Instance health_state.
        # Corresponds to the JSON property `healthState`
        # @return [String]
        attr_accessor :health_state
      
        # Output only. Unique ID of the resource.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Optional. The owner of this instance after creation. Format: `alias@example.
        # com` Currently supports one owner only. If not specified, all of the service
        # account users of your VM instance's service account can use the instance.
        # Corresponds to the JSON property `instanceOwners`
        # @return [Array<String>]
        attr_accessor :instance_owners
      
        # Optional. Labels to apply to this instance. These can be later modified by the
        # UpdateInstance method.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Output only. Identifier. The name of this notebook instance. Format: `projects/
        # `project_id`/locations/`location`/instances/`instance_id``
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The proxy endpoint that is used to access the Jupyter notebook.
        # Corresponds to the JSON property `proxyUri`
        # @return [String]
        attr_accessor :proxy_uri
      
        # Output only. Reserved for future use for Zone Isolation.
        # Corresponds to the JSON property `satisfiesPzi`
        # @return [Boolean]
        attr_accessor :satisfies_pzi
        alias_method :satisfies_pzi?, :satisfies_pzi
      
        # Output only. Reserved for future use for Zone Separation.
        # Corresponds to the JSON property `satisfiesPzs`
        # @return [Boolean]
        attr_accessor :satisfies_pzs
        alias_method :satisfies_pzs?, :satisfies_pzs
      
        # Output only. The state of this instance.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Output only. The workforce pools proxy endpoint that is used to access the
        # Jupyter notebook.
        # Corresponds to the JSON property `thirdPartyProxyUrl`
        # @return [String]
        attr_accessor :third_party_proxy_url
      
        # Output only. Instance update time.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Output only. The upgrade history of this instance.
        # Corresponds to the JSON property `upgradeHistory`
        # @return [Array<Google::Apis::NotebooksV2::UpgradeHistoryEntry>]
        attr_accessor :upgrade_history
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @creator = args[:creator] if args.key?(:creator)
          @disable_proxy_access = args[:disable_proxy_access] if args.key?(:disable_proxy_access)
          @enable_deletion_protection = args[:enable_deletion_protection] if args.key?(:enable_deletion_protection)
          @enable_managed_euc = args[:enable_managed_euc] if args.key?(:enable_managed_euc)
          @enable_third_party_identity = args[:enable_third_party_identity] if args.key?(:enable_third_party_identity)
          @gce_setup = args[:gce_setup] if args.key?(:gce_setup)
          @health_info = args[:health_info] if args.key?(:health_info)
          @health_state = args[:health_state] if args.key?(:health_state)
          @id = args[:id] if args.key?(:id)
          @instance_owners = args[:instance_owners] if args.key?(:instance_owners)
          @labels = args[:labels] if args.key?(:labels)
          @name = args[:name] if args.key?(:name)
          @proxy_uri = args[:proxy_uri] if args.key?(:proxy_uri)
          @satisfies_pzi = args[:satisfies_pzi] if args.key?(:satisfies_pzi)
          @satisfies_pzs = args[:satisfies_pzs] if args.key?(:satisfies_pzs)
          @state = args[:state] if args.key?(:state)
          @third_party_proxy_url = args[:third_party_proxy_url] if args.key?(:third_party_proxy_url)
          @update_time = args[:update_time] if args.key?(:update_time)
          @upgrade_history = args[:upgrade_history] if args.key?(:upgrade_history)
        end
      end
      
      # A kernel.
      class Kernel
        include Google::Apis::Core::Hashable
      
        # Optional. The kernel's language.
        # Corresponds to the JSON property `language`
        # @return [String]
        attr_accessor :language
      
        # Optional. Where the kernel spec comes from.
        # Corresponds to the JSON property `origin`
        # @return [String]
        attr_accessor :origin
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @language = args[:language] if args.key?(:language)
          @origin = args[:origin] if args.key?(:origin)
        end
      end
      
      # Response for listing notebook instances.
      class ListInstancesResponse
        include Google::Apis::Core::Hashable
      
        # A list of returned instances.
        # Corresponds to the JSON property `instances`
        # @return [Array<Google::Apis::NotebooksV2::Instance>]
        attr_accessor :instances
      
        # Page token that can be used to continue listing from the last result in the
        # next list call.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Unordered list. Locations that could not be reached. For example, ['us-west1-a'
        # , 'us-central1-b']. A ListInstancesResponse will only contain either instances
        # or unreachables,
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @instances = args[:instances] if args.key?(:instances)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # The response message for Locations.ListLocations.
      class ListLocationsResponse
        include Google::Apis::Core::Hashable
      
        # A list of locations that matches the specified filter in the request.
        # Corresponds to the JSON property `locations`
        # @return [Array<Google::Apis::NotebooksV2::Location>]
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
      
      # The response message for Operations.ListOperations.
      class ListOperationsResponse
        include Google::Apis::Core::Hashable
      
        # The standard List next-page token.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # A list of operations that matches the specified filter in the request.
        # Corresponds to the JSON property `operations`
        # @return [Array<Google::Apis::NotebooksV2::Operation>]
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
      
      # The definition of a network interface resource attached to a VM.
      class NetworkInterface
        include Google::Apis::Core::Hashable
      
        # Optional. An array of configurations for this interface. Currently, only one
        # access config, ONE_TO_ONE_NAT, is supported. If no accessConfigs specified,
        # the instance will have an external internet access through an ephemeral
        # external IP address.
        # Corresponds to the JSON property `accessConfigs`
        # @return [Array<Google::Apis::NotebooksV2::AccessConfig>]
        attr_accessor :access_configs
      
        # Optional. An internal IP address associated with this instance. Specify an
        # unused static internal IP address available to the subnet this instance is in,
        # or leave this field undefined to use an IP from the subnet's ephemeral range.
        # Corresponds to the JSON property `internalIp`
        # @return [String]
        attr_accessor :internal_ip
      
        # Optional. The name of the VPC that this VM instance is in. Format: `projects/`
        # project_id`/global/networks/`network_id``
        # Corresponds to the JSON property `network`
        # @return [String]
        attr_accessor :network
      
        # Optional. The type of vNIC to be used on this interface. This may be gVNIC or
        # VirtioNet.
        # Corresponds to the JSON property `nicType`
        # @return [String]
        attr_accessor :nic_type
      
        # Optional. The name of the subnet that this VM instance is in. Format: `
        # projects/`project_id`/regions/`region`/subnetworks/`subnetwork_id``
        # Corresponds to the JSON property `subnet`
        # @return [String]
        attr_accessor :subnet
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @access_configs = args[:access_configs] if args.key?(:access_configs)
          @internal_ip = args[:internal_ip] if args.key?(:internal_ip)
          @network = args[:network] if args.key?(:network)
          @nic_type = args[:nic_type] if args.key?(:nic_type)
          @subnet = args[:subnet] if args.key?(:subnet)
        end
      end
      
      # A file operation on a notebook (.ipynb) file in JupyterLab.
      class NotebookFileAction
        include Google::Apis::Core::Hashable
      
        # Required. The operation.
        # Corresponds to the JSON property `action`
        # @return [String]
        attr_accessor :action
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @action = args[:action] if args.key?(:action)
        end
      end
      
      # Number of notebooks on the instance.
      class NotebookInventory
        include Google::Apis::Core::Hashable
      
        # Notebook (.ipynb) files under the Jupyter root directory.
        # Corresponds to the JSON property `notebookCount`
        # @return [Fixnum]
        attr_accessor :notebook_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @notebook_count = args[:notebook_count] if args.key?(:notebook_count)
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
        # @return [Google::Apis::NotebooksV2::Status]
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
      
      # Represents the metadata of the long-running operation.
      class OperationMetadata
        include Google::Apis::Core::Hashable
      
        # API version used to start the operation.
        # Corresponds to the JSON property `apiVersion`
        # @return [String]
        attr_accessor :api_version
      
        # The time the operation was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The time the operation finished running.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # API endpoint name of this operation.
        # Corresponds to the JSON property `endpoint`
        # @return [String]
        attr_accessor :endpoint
      
        # Identifies whether the user has requested cancellation of the operation.
        # Operations that have successfully been cancelled have google.longrunning.
        # Operation.error value with a google.rpc.Status.code of `1`, corresponding to `
        # Code.CANCELLED`.
        # Corresponds to the JSON property `requestedCancellation`
        # @return [Boolean]
        attr_accessor :requested_cancellation
        alias_method :requested_cancellation?, :requested_cancellation
      
        # Human-readable status of the operation, if any.
        # Corresponds to the JSON property `statusMessage`
        # @return [String]
        attr_accessor :status_message
      
        # Server-defined resource path for the target of the operation.
        # Corresponds to the JSON property `target`
        # @return [String]
        attr_accessor :target
      
        # Name of the verb executed by the operation.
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
          @endpoint = args[:endpoint] if args.key?(:endpoint)
          @requested_cancellation = args[:requested_cancellation] if args.key?(:requested_cancellation)
          @status_message = args[:status_message] if args.key?(:status_message)
          @target = args[:target] if args.key?(:target)
          @verb = args[:verb] if args.key?(:verb)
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
        # @return [Array<Google::Apis::NotebooksV2::Binding>]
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
      
      # Request for notebook instances to report information to Notebooks API.
      class ReportInstanceInfoSystemRequest
        include Google::Apis::Core::Hashable
      
        # The definition of an Event for a managed / semi-managed notebook instance.
        # Corresponds to the JSON property `event`
        # @return [Google::Apis::NotebooksV2::Event]
        attr_accessor :event
      
        # Required. The VM hardware token for authenticating the VM. https://cloud.
        # google.com/compute/docs/instances/verifying-instance-identity
        # Corresponds to the JSON property `vmId`
        # @return [String]
        attr_accessor :vm_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @event = args[:event] if args.key?(:event)
          @vm_id = args[:vm_id] if args.key?(:vm_id)
        end
      end
      
      # Request for a Workbench instance to report usage events.
      class ReportInstanceTelemetryRequest
        include Google::Apis::Core::Hashable
      
        # Required. The events to report, in the order they happened. At most 1,000 per
        # request.
        # Corresponds to the JSON property `events`
        # @return [Array<Google::Apis::NotebooksV2::UsageEvent>]
        attr_accessor :events
      
        # Required. The VM identity token (a JWT) for authenticating the VM. https://
        # cloud.google.com/compute/docs/instances/verifying-instance-identity
        # Corresponds to the JSON property `vmId`
        # @return [String]
        attr_accessor :vm_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @events = args[:events] if args.key?(:events)
          @vm_id = args[:vm_id] if args.key?(:vm_id)
        end
      end
      
      # Response for a Workbench instance's report of usage events.
      class ReportInstanceTelemetryResponse
        include Google::Apis::Core::Hashable
      
        # How long the instance should wait before its next report.
        # Corresponds to the JSON property `nextReportDelay`
        # @return [String]
        attr_accessor :next_report_delay
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_report_delay = args[:next_report_delay] if args.key?(:next_report_delay)
        end
      end
      
      # A reservation that an instance can consume from.
      class ReservationAffinity
        include Google::Apis::Core::Hashable
      
        # Required. Specifies the type of reservation from which this instance can
        # consume resources: RESERVATION_ANY (default), RESERVATION_SPECIFIC, or
        # RESERVATION_NONE. See Consuming reserved instances for examples.
        # Corresponds to the JSON property `consumeReservationType`
        # @return [String]
        attr_accessor :consume_reservation_type
      
        # Optional. Corresponds to the label key of a reservation resource. To target a
        # RESERVATION_SPECIFIC by name, use compute.googleapis.com/reservation-name as
        # the key and specify the name of your reservation as its value.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # Optional. Corresponds to the label values of a reservation resource. This can
        # be either a name to a reservation in the same project or "projects/different-
        # project/reservations/some-reservation-name" to target a shared reservation in
        # the same zone but in a different project.
        # Corresponds to the JSON property `values`
        # @return [Array<String>]
        attr_accessor :values
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @consume_reservation_type = args[:consume_reservation_type] if args.key?(:consume_reservation_type)
          @key = args[:key] if args.key?(:key)
          @values = args[:values] if args.key?(:values)
        end
      end
      
      # Request for resetting a notebook instance
      class ResetInstanceRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Request for resizing the notebook instance disks
      class ResizeDiskRequest
        include Google::Apis::Core::Hashable
      
        # The definition of a boot disk.
        # Corresponds to the JSON property `bootDisk`
        # @return [Google::Apis::NotebooksV2::BootDisk]
        attr_accessor :boot_disk
      
        # An instance-attached disk resource.
        # Corresponds to the JSON property `dataDisk`
        # @return [Google::Apis::NotebooksV2::DataDisk]
        attr_accessor :data_disk
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @boot_disk = args[:boot_disk] if args.key?(:boot_disk)
          @data_disk = args[:data_disk] if args.key?(:data_disk)
        end
      end
      
      # CPU, GPU and disk use on the instance over a window of time. Percentages are
      # rounded to whole numbers.
      class ResourceUsage
        include Google::Apis::Core::Hashable
      
        # Size of the boot disk's filesystem, in bytes.
        # Corresponds to the JSON property `bootDiskTotalBytes`
        # @return [Fixnum]
        attr_accessor :boot_disk_total_bytes
      
        # Highest share of the boot disk's space in use, from 0 to 100.
        # Corresponds to the JSON property `bootDiskUsedPercent`
        # @return [Fixnum]
        attr_accessor :boot_disk_used_percent
      
        # The highest CPU utilization over a single sample, from 0 to 100.
        # Corresponds to the JSON property `cpuUtilizationMaxPercent`
        # @return [Fixnum]
        attr_accessor :cpu_utilization_max_percent
      
        # Share of the time that the vCPUs were busy, from 0 to 100.
        # Corresponds to the JSON property `cpuUtilizationPercent`
        # @return [Fixnum]
        attr_accessor :cpu_utilization_percent
      
        # Size of the data disk's filesystem, in bytes.
        # Corresponds to the JSON property `dataDiskTotalBytes`
        # @return [Fixnum]
        attr_accessor :data_disk_total_bytes
      
        # Highest share of the data disk's space in use, from 0 to 100.
        # Corresponds to the JSON property `dataDiskUsedPercent`
        # @return [Fixnum]
        attr_accessor :data_disk_used_percent
      
        # Number of GPUs sampled. Unset when there are none.
        # Corresponds to the JSON property `gpuCount`
        # @return [Fixnum]
        attr_accessor :gpu_count
      
        # Share of GPU memory in use, from 0 to 100, averaged over the GPUs.
        # Corresponds to the JSON property `gpuMemoryUsedPercent`
        # @return [Fixnum]
        attr_accessor :gpu_memory_used_percent
      
        # GPU utilization, from 0 to 100, averaged over the GPUs.
        # Corresponds to the JSON property `gpuUtilizationPercent`
        # @return [Fixnum]
        attr_accessor :gpu_utilization_percent
      
        # Optional. Length of the window, in milliseconds.
        # Corresponds to the JSON property `windowMs`
        # @return [Fixnum]
        attr_accessor :window_ms
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @boot_disk_total_bytes = args[:boot_disk_total_bytes] if args.key?(:boot_disk_total_bytes)
          @boot_disk_used_percent = args[:boot_disk_used_percent] if args.key?(:boot_disk_used_percent)
          @cpu_utilization_max_percent = args[:cpu_utilization_max_percent] if args.key?(:cpu_utilization_max_percent)
          @cpu_utilization_percent = args[:cpu_utilization_percent] if args.key?(:cpu_utilization_percent)
          @data_disk_total_bytes = args[:data_disk_total_bytes] if args.key?(:data_disk_total_bytes)
          @data_disk_used_percent = args[:data_disk_used_percent] if args.key?(:data_disk_used_percent)
          @gpu_count = args[:gpu_count] if args.key?(:gpu_count)
          @gpu_memory_used_percent = args[:gpu_memory_used_percent] if args.key?(:gpu_memory_used_percent)
          @gpu_utilization_percent = args[:gpu_utilization_percent] if args.key?(:gpu_utilization_percent)
          @window_ms = args[:window_ms] if args.key?(:window_ms)
        end
      end
      
      # Request for restoring the notebook instance from a BackupSource.
      class RestoreInstanceRequest
        include Google::Apis::Core::Hashable
      
        # Snapshot represents the snapshot of the data disk used to restore the
        # Workbench Instance from. Refers to: compute/v1/projects/`project_id`/global/
        # snapshots/`snapshot_id`
        # Corresponds to the JSON property `snapshot`
        # @return [Google::Apis::NotebooksV2::Snapshot]
        attr_accessor :snapshot
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @snapshot = args[:snapshot] if args.key?(:snapshot)
        end
      end
      
      # Request for rollbacking a notebook instance
      class RollbackInstanceRequest
        include Google::Apis::Core::Hashable
      
        # Required. Output only. Revision Id
        # Corresponds to the JSON property `revisionId`
        # @return [String]
        attr_accessor :revision_id
      
        # Required. The snapshot for rollback. Example: "projects/test-project/global/
        # snapshots/krwlzipynril".
        # Corresponds to the JSON property `targetSnapshot`
        # @return [String]
        attr_accessor :target_snapshot
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @revision_id = args[:revision_id] if args.key?(:revision_id)
          @target_snapshot = args[:target_snapshot] if args.key?(:target_snapshot)
        end
      end
      
      # A Jupyter Server session ended.
      class RuntimeSession
        include Google::Apis::Core::Hashable
      
        # Optional. How long the session lasted, in milliseconds.
        # Corresponds to the JSON property `durationMs`
        # @return [Fixnum]
        attr_accessor :duration_ms
      
        # Optional. Why the session ended.
        # Corresponds to the JSON property `endReason`
        # @return [String]
        attr_accessor :end_reason
      
        # A kernel.
        # Corresponds to the JSON property `kernel`
        # @return [Google::Apis::NotebooksV2::Kernel]
        attr_accessor :kernel
      
        # Optional. What the session connects to the kernel.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration_ms = args[:duration_ms] if args.key?(:duration_ms)
          @end_reason = args[:end_reason] if args.key?(:end_reason)
          @kernel = args[:kernel] if args.key?(:kernel)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # JupyterLab tried to save a notebook.
      class SaveAttempt
        include Google::Apis::Core::Hashable
      
        # Optional. Time from the save request until Jupyter Server responded or the
        # request failed, in milliseconds.
        # Corresponds to the JSON property `durationMs`
        # @return [Fixnum]
        attr_accessor :duration_ms
      
        # Optional. Why the save failed. Set only when it failed.
        # Corresponds to the JSON property `failureReason`
        # @return [String]
        attr_accessor :failure_reason
      
        # Optional. Where the notebook is stored.
        # Corresponds to the JSON property `storageType`
        # @return [String]
        attr_accessor :storage_type
      
        # Whether the save succeeded.
        # Corresponds to the JSON property `succeeded`
        # @return [Boolean]
        attr_accessor :succeeded
        alias_method :succeeded?, :succeeded
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration_ms = args[:duration_ms] if args.key?(:duration_ms)
          @failure_reason = args[:failure_reason] if args.key?(:failure_reason)
          @storage_type = args[:storage_type] if args.key?(:storage_type)
          @succeeded = args[:succeeded] if args.key?(:succeeded)
        end
      end
      
      # A service account that acts as an identity.
      class ServiceAccount
        include Google::Apis::Core::Hashable
      
        # Optional. Email address of the service account.
        # Corresponds to the JSON property `email`
        # @return [String]
        attr_accessor :email
      
        # Output only. The list of scopes to be made available for this service account.
        # Set by the CLH to https://www.googleapis.com/auth/cloud-platform
        # Corresponds to the JSON property `scopes`
        # @return [Array<String>]
        attr_accessor :scopes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @email = args[:email] if args.key?(:email)
          @scopes = args[:scopes] if args.key?(:scopes)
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
        # @return [Google::Apis::NotebooksV2::Policy]
        attr_accessor :policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy = args[:policy] if args.key?(:policy)
        end
      end
      
      # A set of Shielded Instance options. See [Images using supported Shielded VM
      # features](https://cloud.google.com/compute/docs/instances/modifying-shielded-
      # vm). Not all combinations are valid.
      class ShieldedInstanceConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Defines whether the VM instance has integrity monitoring enabled.
        # Enables monitoring and attestation of the boot integrity of the VM instance.
        # The attestation is performed against the integrity policy baseline. This
        # baseline is initially derived from the implicitly trusted boot image when the
        # VM instance is created.
        # Corresponds to the JSON property `enableIntegrityMonitoring`
        # @return [Boolean]
        attr_accessor :enable_integrity_monitoring
        alias_method :enable_integrity_monitoring?, :enable_integrity_monitoring
      
        # Optional. Defines whether the VM instance has Secure Boot enabled. Secure Boot
        # helps ensure that the system only runs authentic software by verifying the
        # digital signature of all boot components, and halting the boot process if
        # signature verification fails. Disabled by default.
        # Corresponds to the JSON property `enableSecureBoot`
        # @return [Boolean]
        attr_accessor :enable_secure_boot
        alias_method :enable_secure_boot?, :enable_secure_boot
      
        # Optional. Defines whether the VM instance has the vTPM enabled.
        # Corresponds to the JSON property `enableVtpm`
        # @return [Boolean]
        attr_accessor :enable_vtpm
        alias_method :enable_vtpm?, :enable_vtpm
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_integrity_monitoring = args[:enable_integrity_monitoring] if args.key?(:enable_integrity_monitoring)
          @enable_secure_boot = args[:enable_secure_boot] if args.key?(:enable_secure_boot)
          @enable_vtpm = args[:enable_vtpm] if args.key?(:enable_vtpm)
        end
      end
      
      # Snapshot represents the snapshot of the data disk used to restore the
      # Workbench Instance from. Refers to: compute/v1/projects/`project_id`/global/
      # snapshots/`snapshot_id`
      class Snapshot
        include Google::Apis::Core::Hashable
      
        # Required. The project ID of the snapshot.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Required. The ID of the snapshot.
        # Corresponds to the JSON property `snapshotId`
        # @return [String]
        attr_accessor :snapshot_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @project_id = args[:project_id] if args.key?(:project_id)
          @snapshot_id = args[:snapshot_id] if args.key?(:snapshot_id)
        end
      end
      
      # Request for starting a notebook instance
      class StartInstanceRequest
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
      
      # Request for stopping a notebook instance
      class StopInstanceRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # SupportedValues represents the values supported by the configuration.
      class SupportedValues
        include Google::Apis::Core::Hashable
      
        # Output only. The accelerator types supported by WbI.
        # Corresponds to the JSON property `acceleratorTypes`
        # @return [Array<String>]
        attr_accessor :accelerator_types
      
        # Output only. The machine types supported by WbI.
        # Corresponds to the JSON property `machineTypes`
        # @return [Array<String>]
        attr_accessor :machine_types
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accelerator_types = args[:accelerator_types] if args.key?(:accelerator_types)
          @machine_types = args[:machine_types] if args.key?(:machine_types)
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
      
      # The entry of VM image upgrade history.
      class UpgradeHistoryEntry
        include Google::Apis::Core::Hashable
      
        # Optional. Action. Rolloback or Upgrade.
        # Corresponds to the JSON property `action`
        # @return [String]
        attr_accessor :action
      
        # Optional. The container image before this instance upgrade.
        # Corresponds to the JSON property `containerImage`
        # @return [String]
        attr_accessor :container_image
      
        # Immutable. The time that this instance upgrade history entry is created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Optional. The framework of this notebook instance.
        # Corresponds to the JSON property `framework`
        # @return [String]
        attr_accessor :framework
      
        # Optional. The snapshot of the boot disk of this notebook instance before
        # upgrade.
        # Corresponds to the JSON property `snapshot`
        # @return [String]
        attr_accessor :snapshot
      
        # Output only. The state of this instance upgrade history entry.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Optional. Target VM Version, like m63.
        # Corresponds to the JSON property `targetVersion`
        # @return [String]
        attr_accessor :target_version
      
        # Optional. The version of the notebook instance before this upgrade.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        # Optional. The VM image before this instance upgrade.
        # Corresponds to the JSON property `vmImage`
        # @return [String]
        attr_accessor :vm_image
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @action = args[:action] if args.key?(:action)
          @container_image = args[:container_image] if args.key?(:container_image)
          @create_time = args[:create_time] if args.key?(:create_time)
          @framework = args[:framework] if args.key?(:framework)
          @snapshot = args[:snapshot] if args.key?(:snapshot)
          @state = args[:state] if args.key?(:state)
          @target_version = args[:target_version] if args.key?(:target_version)
          @version = args[:version] if args.key?(:version)
          @vm_image = args[:vm_image] if args.key?(:vm_image)
        end
      end
      
      # Request for upgrading a notebook instance
      class UpgradeInstanceRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The Compute Engine image family resource name to upgrade to. Format:
        # `projects/`project_id`/global/images/family/`image_family`` If specified, the
        # instance will be upgraded to the latest image in the specified image family,
        # allowing upgrades across image families. If not specified, the instance will
        # be upgraded to the latest image in its current image family.
        # Corresponds to the JSON property `imageFamily`
        # @return [String]
        attr_accessor :image_family
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @image_family = args[:image_family] if args.key?(:image_family)
        end
      end
      
      # Request for upgrading a notebook instance from within the VM
      class UpgradeInstanceSystemRequest
        include Google::Apis::Core::Hashable
      
        # Required. The VM hardware token for authenticating the VM. https://cloud.
        # google.com/compute/docs/instances/verifying-instance-identity
        # Corresponds to the JSON property `vmId`
        # @return [String]
        attr_accessor :vm_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @vm_id = args[:vm_id] if args.key?(:vm_id)
        end
      end
      
      # A usage event from a Workbench instance.
      class UsageEvent
        include Google::Apis::Core::Hashable
      
        # An AI agent session started on the instance.
        # Corresponds to the JSON property `agentSessionStart`
        # @return [Google::Apis::NotebooksV2::AgentSessionStart]
        attr_accessor :agent_session_start
      
        # A use of a feature of the BigQuery JupyterLab plugin.
        # Corresponds to the JSON property `bigqueryFeatureUse`
        # @return [Google::Apis::NotebooksV2::BigQueryFeatureUse]
        attr_accessor :bigquery_feature_use
      
        # A query that the BigQuery JupyterLab plugin ran.
        # Corresponds to the JSON property `bigqueryJob`
        # @return [Google::Apis::NotebooksV2::BigQueryJob]
        attr_accessor :bigquery_job
      
        # A notebook cell finished running.
        # Corresponds to the JSON property `cellExecution`
        # @return [Google::Apis::NotebooksV2::CellExecution]
        attr_accessor :cell_execution
      
        # A notebook was open in JupyterLab until the user closed it or left it idle.
        # Corresponds to the JSON property `editingSession`
        # @return [Google::Apis::NotebooksV2::EditingSession]
        attr_accessor :editing_session
      
        # Required. When the event happened on the instance.
        # Corresponds to the JSON property `eventTime`
        # @return [String]
        attr_accessor :event_time
      
        # The user used a JupyterLab extension.
        # Corresponds to the JSON property `extensionUsage`
        # @return [Google::Apis::NotebooksV2::ExtensionUsage]
        attr_accessor :extension_usage
      
        # The packages installed in one kernel environment on the instance.
        # Corresponds to the JSON property `installedPackages`
        # @return [Google::Apis::NotebooksV2::InstalledPackages]
        attr_accessor :installed_packages
      
        # A file operation on a notebook (.ipynb) file in JupyterLab.
        # Corresponds to the JSON property `notebookFileAction`
        # @return [Google::Apis::NotebooksV2::NotebookFileAction]
        attr_accessor :notebook_file_action
      
        # Number of notebooks on the instance.
        # Corresponds to the JSON property `notebookInventory`
        # @return [Google::Apis::NotebooksV2::NotebookInventory]
        attr_accessor :notebook_inventory
      
        # CPU, GPU and disk use on the instance over a window of time. Percentages are
        # rounded to whole numbers.
        # Corresponds to the JSON property `resourceUsage`
        # @return [Google::Apis::NotebooksV2::ResourceUsage]
        attr_accessor :resource_usage
      
        # A Jupyter Server session ended.
        # Corresponds to the JSON property `runtimeSession`
        # @return [Google::Apis::NotebooksV2::RuntimeSession]
        attr_accessor :runtime_session
      
        # JupyterLab tried to save a notebook.
        # Corresponds to the JSON property `saveAttempt`
        # @return [Google::Apis::NotebooksV2::SaveAttempt]
        attr_accessor :save_attempt
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @agent_session_start = args[:agent_session_start] if args.key?(:agent_session_start)
          @bigquery_feature_use = args[:bigquery_feature_use] if args.key?(:bigquery_feature_use)
          @bigquery_job = args[:bigquery_job] if args.key?(:bigquery_job)
          @cell_execution = args[:cell_execution] if args.key?(:cell_execution)
          @editing_session = args[:editing_session] if args.key?(:editing_session)
          @event_time = args[:event_time] if args.key?(:event_time)
          @extension_usage = args[:extension_usage] if args.key?(:extension_usage)
          @installed_packages = args[:installed_packages] if args.key?(:installed_packages)
          @notebook_file_action = args[:notebook_file_action] if args.key?(:notebook_file_action)
          @notebook_inventory = args[:notebook_inventory] if args.key?(:notebook_inventory)
          @resource_usage = args[:resource_usage] if args.key?(:resource_usage)
          @runtime_session = args[:runtime_session] if args.key?(:runtime_session)
          @save_attempt = args[:save_attempt] if args.key?(:save_attempt)
        end
      end
      
      # Definition of a custom Compute Engine virtual machine image for starting a
      # notebook instance with the environment installed directly on the VM.
      class VmImage
        include Google::Apis::Core::Hashable
      
        # Optional. Use this VM image family to find the image; the newest image in this
        # family will be used.
        # Corresponds to the JSON property `family`
        # @return [String]
        attr_accessor :family
      
        # Output only. A human-readable description of the image running on the instance
        # (for example, "Debian 11, Python 3.10"), derived at read time from the image
        # release configuration (the source of truth). Set to "Custom" for unrecognized
        # boot-disk images.
        # Corresponds to the JSON property `imageDescription`
        # @return [String]
        attr_accessor :image_description
      
        # Output only. The ID of the specific Compute Engine VM image the instance is
        # currently running (for example, "workbench-instances-2603-20260918-2130-rc0").
        # Corresponds to the JSON property `imageId`
        # @return [String]
        attr_accessor :image_id
      
        # Optional. Use VM image name to find the image.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. The name of the Google Cloud project that this VM image belongs to.
        # Format: ``project_id``
        # Corresponds to the JSON property `project`
        # @return [String]
        attr_accessor :project
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @family = args[:family] if args.key?(:family)
          @image_description = args[:image_description] if args.key?(:image_description)
          @image_id = args[:image_id] if args.key?(:image_id)
          @name = args[:name] if args.key?(:name)
          @project = args[:project] if args.key?(:project)
        end
      end
    end
  end
end
