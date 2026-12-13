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
    module ArtifactregistryV1
      
      # A detailed representation of an Apt artifact. Information in the record is
      # derived from the archive's control file. See https://www.debian.org/doc/debian-
      # policy/ch-controlfields.html
      class AptArtifact
        include Google::Apis::Core::Hashable
      
        # Output only. Operating system architecture of the artifact.
        # Corresponds to the JSON property `architecture`
        # @return [String]
        attr_accessor :architecture
      
        # Output only. Repository component of the artifact.
        # Corresponds to the JSON property `component`
        # @return [String]
        attr_accessor :component
      
        # Output only. Contents of the artifact's control metadata file.
        # Corresponds to the JSON property `controlFile`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :control_file
      
        # Output only. The Artifact Registry resource name of the artifact.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The Apt package name of the artifact.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Output only. An artifact is a binary or source package.
        # Corresponds to the JSON property `packageType`
        # @return [String]
        attr_accessor :package_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @architecture = args[:architecture] if args.key?(:architecture)
          @component = args[:component] if args.key?(:component)
          @control_file = args[:control_file] if args.key?(:control_file)
          @name = args[:name] if args.key?(:name)
          @package_name = args[:package_name] if args.key?(:package_name)
          @package_type = args[:package_type] if args.key?(:package_type)
        end
      end
      
      # Configuration for an Apt remote repository.
      class AptRepository
        include Google::Apis::Core::Hashable
      
        # Customer-specified publicly available remote repository.
        # Corresponds to the JSON property `customRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryCustomRepository]
        attr_accessor :custom_repository
      
        # Publicly available Apt repositories constructed from a common repository base
        # and a custom repository path.
        # Corresponds to the JSON property `publicRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepository]
        attr_accessor :public_repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_repository = args[:custom_repository] if args.key?(:custom_repository)
          @public_repository = args[:public_repository] if args.key?(:public_repository)
        end
      end
      
      # An Attachment refers to additional metadata that can be attached to artifacts
      # in Artifact Registry. An attachment consists of one or more files.
      class Attachment
        include Google::Apis::Core::Hashable
      
        # Optional. User annotations. These attributes can only be set and used by the
        # user, and not by Artifact Registry. See https://google.aip.dev/128#annotations
        # for more details such as format and size limitations.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # The namespace this attachment belongs to. E.g. If an attachment is created by
        # artifact analysis, namespace is set to `artifactanalysis.googleapis.com`.
        # Corresponds to the JSON property `attachmentNamespace`
        # @return [String]
        attr_accessor :attachment_namespace
      
        # Output only. The time when the attachment was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Required. The files that belong to this attachment. If the file ID part
        # contains slashes, they are escaped. E.g. `projects/p1/locations/us-central1/
        # repositories/repo1/files/sha:`.
        # Corresponds to the JSON property `files`
        # @return [Array<String>]
        attr_accessor :files
      
        # The name of the attachment. E.g. `projects/p1/locations/us/repositories/repo/
        # attachments/sbom`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The name of the OCI version that this attachment created. Only
        # populated for Docker attachments. E.g. `projects/p1/locations/us-central1/
        # repositories/repo1/packages/p1/versions/v1`.
        # Corresponds to the JSON property `ociVersionName`
        # @return [String]
        attr_accessor :oci_version_name
      
        # Required. The target the attachment is for, can be a Version, Package or
        # Repository. E.g. `projects/p1/locations/us-central1/repositories/repo1/
        # packages/p1/versions/v1`.
        # Corresponds to the JSON property `target`
        # @return [String]
        attr_accessor :target
      
        # Type of attachment. E.g. `application/vnd.spdx+json`
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # Output only. The time when the attachment was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @annotations = args[:annotations] if args.key?(:annotations)
          @attachment_namespace = args[:attachment_namespace] if args.key?(:attachment_namespace)
          @create_time = args[:create_time] if args.key?(:create_time)
          @files = args[:files] if args.key?(:files)
          @name = args[:name] if args.key?(:name)
          @oci_version_name = args[:oci_version_name] if args.key?(:oci_version_name)
          @target = args[:target] if args.key?(:target)
          @type = args[:type] if args.key?(:type)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # The metadata of an LRO from deleting multiple versions.
      class BatchDeleteVersionsMetadata
        include Google::Apis::Core::Hashable
      
        # The versions the operation failed to delete.
        # Corresponds to the JSON property `failedVersions`
        # @return [Array<String>]
        attr_accessor :failed_versions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @failed_versions = args[:failed_versions] if args.key?(:failed_versions)
        end
      end
      
      # The request to delete multiple versions across a repository.
      class BatchDeleteVersionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. The names of the versions to delete. The maximum number of versions
        # deleted per batch is determined by the service and is dependent on the
        # available resources in the region.
        # Corresponds to the JSON property `names`
        # @return [Array<String>]
        attr_accessor :names
      
        # If true, the request is performed without deleting data, following AIP-163.
        # Corresponds to the JSON property `validateOnly`
        # @return [Boolean]
        attr_accessor :validate_only
        alias_method :validate_only?, :validate_only
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @names = args[:names] if args.key?(:names)
          @validate_only = args[:validate_only] if args.key?(:validate_only)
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
        # @return [Google::Apis::ArtifactregistryV1::Expr]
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
      
      # The request for checking an artifact for streaming.
      class CheckPrewarmedArtifactRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The location of the prewarmed artifact. multi-region is not
        # supported for this field.
        # Corresponds to the JSON property `streamLocation`
        # @return [String]
        attr_accessor :stream_location
      
        # Optional. The artifact tag Format:projects/`project`/locations/`location`/
        # repositories/`repository`/packages/`package`/tags/`tag`
        # Corresponds to the JSON property `tag`
        # @return [String]
        attr_accessor :tag
      
        # Optional. The artifact version Format: projects/`project`/locations/`location`/
        # repositories/`repository`/packages/`package`/versions/`version`
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @stream_location = args[:stream_location] if args.key?(:stream_location)
          @tag = args[:tag] if args.key?(:tag)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # The response for checking an artifact for streaming.
      class CheckPrewarmedArtifactResponse
        include Google::Apis::Core::Hashable
      
        # PrewarmedArtifact represents a streamed artifact.
        # Corresponds to the JSON property `prewarmedArtifact`
        # @return [Google::Apis::ArtifactregistryV1::PrewarmedArtifact]
        attr_accessor :prewarmed_artifact
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @prewarmed_artifact = args[:prewarmed_artifact] if args.key?(:prewarmed_artifact)
        end
      end
      
      # Artifact policy configuration for repository cleanup policies.
      class CleanupPolicy
        include Google::Apis::Core::Hashable
      
        # Policy action.
        # Corresponds to the JSON property `action`
        # @return [String]
        attr_accessor :action
      
        # CleanupPolicyCondition is a set of conditions attached to a CleanupPolicy. If
        # multiple entries are set, all must be satisfied for the condition to be
        # satisfied.
        # Corresponds to the JSON property `condition`
        # @return [Google::Apis::ArtifactregistryV1::CleanupPolicyCondition]
        attr_accessor :condition
      
        # The user-provided ID of the cleanup policy.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # CleanupPolicyMostRecentVersions is an alternate condition of a CleanupPolicy
        # for retaining a minimum number of versions.
        # Corresponds to the JSON property `mostRecentVersions`
        # @return [Google::Apis::ArtifactregistryV1::CleanupPolicyMostRecentVersions]
        attr_accessor :most_recent_versions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @action = args[:action] if args.key?(:action)
          @condition = args[:condition] if args.key?(:condition)
          @id = args[:id] if args.key?(:id)
          @most_recent_versions = args[:most_recent_versions] if args.key?(:most_recent_versions)
        end
      end
      
      # CleanupPolicyCondition is a set of conditions attached to a CleanupPolicy. If
      # multiple entries are set, all must be satisfied for the condition to be
      # satisfied.
      class CleanupPolicyCondition
        include Google::Apis::Core::Hashable
      
        # Match versions newer than a duration.
        # Corresponds to the JSON property `newerThan`
        # @return [String]
        attr_accessor :newer_than
      
        # Match versions older than a duration.
        # Corresponds to the JSON property `olderThan`
        # @return [String]
        attr_accessor :older_than
      
        # Match versions by package prefix. Applied on any prefix match.
        # Corresponds to the JSON property `packageNamePrefixes`
        # @return [Array<String>]
        attr_accessor :package_name_prefixes
      
        # Match versions by tag prefix. Applied on any prefix match.
        # Corresponds to the JSON property `tagPrefixes`
        # @return [Array<String>]
        attr_accessor :tag_prefixes
      
        # Match versions by tag status.
        # Corresponds to the JSON property `tagState`
        # @return [String]
        attr_accessor :tag_state
      
        # Match versions by version name prefix. Applied on any prefix match.
        # Corresponds to the JSON property `versionNamePrefixes`
        # @return [Array<String>]
        attr_accessor :version_name_prefixes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @newer_than = args[:newer_than] if args.key?(:newer_than)
          @older_than = args[:older_than] if args.key?(:older_than)
          @package_name_prefixes = args[:package_name_prefixes] if args.key?(:package_name_prefixes)
          @tag_prefixes = args[:tag_prefixes] if args.key?(:tag_prefixes)
          @tag_state = args[:tag_state] if args.key?(:tag_state)
          @version_name_prefixes = args[:version_name_prefixes] if args.key?(:version_name_prefixes)
        end
      end
      
      # CleanupPolicyMostRecentVersions is an alternate condition of a CleanupPolicy
      # for retaining a minimum number of versions.
      class CleanupPolicyMostRecentVersions
        include Google::Apis::Core::Hashable
      
        # Minimum number of versions to keep.
        # Corresponds to the JSON property `keepCount`
        # @return [Fixnum]
        attr_accessor :keep_count
      
        # List of package name prefixes that will apply this rule.
        # Corresponds to the JSON property `packageNamePrefixes`
        # @return [Array<String>]
        attr_accessor :package_name_prefixes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @keep_count = args[:keep_count] if args.key?(:keep_count)
          @package_name_prefixes = args[:package_name_prefixes] if args.key?(:package_name_prefixes)
        end
      end
      
      # Common remote repository settings type.
      class CommonRemoteRepository
        include Google::Apis::Core::Hashable
      
        # Required. A common public repository base for remote repository.
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # DockerImage represents a docker artifact. The following fields are returned as
      # untyped metadata in the Version resource, using camelcase keys (i.e. metadata.
      # imageSizeBytes): * imageSizeBytes * mediaType * buildTime
      class DockerImage
        include Google::Apis::Core::Hashable
      
        # ArtifactType of this image, e.g. "application/vnd.example+type". If the `
        # subject_digest` is set and no `artifact_type` is given, the `media_type` will
        # be considered as the `artifact_type`. This field is returned as the `metadata.
        # artifactType` field in the Version resource.
        # Corresponds to the JSON property `artifactType`
        # @return [String]
        attr_accessor :artifact_type
      
        # The time this image was built. This field is returned as the 'metadata.
        # buildTime' field in the Version resource. The build time is returned to the
        # client as an RFC 3339 string, which can be easily used with the JavaScript
        # Date constructor.
        # Corresponds to the JSON property `buildTime`
        # @return [String]
        attr_accessor :build_time
      
        # Optional. For multi-arch images (manifest lists), this field contains the list
        # of image manifests.
        # Corresponds to the JSON property `imageManifests`
        # @return [Array<Google::Apis::ArtifactregistryV1::ImageManifest>]
        attr_accessor :image_manifests
      
        # Calculated size of the image. This field is returned as the 'metadata.
        # imageSizeBytes' field in the Version resource.
        # Corresponds to the JSON property `imageSizeBytes`
        # @return [Fixnum]
        attr_accessor :image_size_bytes
      
        # Media type of this image, e.g. "application/vnd.docker.distribution.manifest.
        # v2+json". This field is returned as the 'metadata.mediaType' field in the
        # Version resource.
        # Corresponds to the JSON property `mediaType`
        # @return [String]
        attr_accessor :media_type
      
        # Required. registry_location, project_id, repository_name and image id forms a
        # unique image name:`projects//locations//repositories//dockerImages/`. For
        # example, "projects/test-project/locations/us-west4/repositories/test-repo/
        # dockerImages/ nginx@sha256:
        # e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf", where "us-
        # west4" is the registry_location, "test-project" is the project_id, "test-repo"
        # is the repository_name and "nginx@sha256:
        # e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf" is the image'
        # s digest.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Tags attached to this image.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        # Output only. The time when the docker image was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Time the image was uploaded.
        # Corresponds to the JSON property `uploadTime`
        # @return [String]
        attr_accessor :upload_time
      
        # Required. URL to access the image. Example: us-west4-docker.pkg.dev/test-
        # project/test-repo/nginx@sha256:
        # e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @artifact_type = args[:artifact_type] if args.key?(:artifact_type)
          @build_time = args[:build_time] if args.key?(:build_time)
          @image_manifests = args[:image_manifests] if args.key?(:image_manifests)
          @image_size_bytes = args[:image_size_bytes] if args.key?(:image_size_bytes)
          @media_type = args[:media_type] if args.key?(:media_type)
          @name = args[:name] if args.key?(:name)
          @tags = args[:tags] if args.key?(:tags)
          @update_time = args[:update_time] if args.key?(:update_time)
          @upload_time = args[:upload_time] if args.key?(:upload_time)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # Configuration for a Docker remote repository.
      class DockerRepository
        include Google::Apis::Core::Hashable
      
        # Customer-specified publicly available remote repository.
        # Corresponds to the JSON property `customRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigDockerRepositoryCustomRepository]
        attr_accessor :custom_repository
      
        # One of the publicly available Docker repositories supported by Artifact
        # Registry.
        # Corresponds to the JSON property `publicRepository`
        # @return [String]
        attr_accessor :public_repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_repository = args[:custom_repository] if args.key?(:custom_repository)
          @public_repository = args[:public_repository] if args.key?(:public_repository)
        end
      end
      
      # DockerRepositoryConfig is docker related repository details. Provides
      # additional configuration details for repositories of the docker format type.
      class DockerRepositoryConfig
        include Google::Apis::Core::Hashable
      
        # The repository which enabled this flag prevents all tags from being modified,
        # moved or deleted. This does not prevent tags from being created.
        # Corresponds to the JSON property `immutableTags`
        # @return [Boolean]
        attr_accessor :immutable_tags
        alias_method :immutable_tags?, :immutable_tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @immutable_tags = args[:immutable_tags] if args.key?(:immutable_tags)
        end
      end
      
      # The response to download a file.
      class DownloadFileResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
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
      
      # The LRO metadata for exporting an artifact.
      class ExportArtifactMetadata
        include Google::Apis::Core::Hashable
      
        # The exported artifact files.
        # Corresponds to the JSON property `exportedFiles`
        # @return [Array<Google::Apis::ArtifactregistryV1::ExportedFile>]
        attr_accessor :exported_files
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @exported_files = args[:exported_files] if args.key?(:exported_files)
        end
      end
      
      # The request for exporting an artifact to a destination.
      class ExportArtifactRequest
        include Google::Apis::Core::Hashable
      
        # The Cloud Storage path to export the artifact to. Should start with the bucket
        # name, and optionally have a directory path. Examples: `dst_bucket`, `
        # dst_bucket/sub_dir`. Existing objects with the same path will be overwritten.
        # Corresponds to the JSON property `gcsPath`
        # @return [String]
        attr_accessor :gcs_path
      
        # The artifact tag to export. Format:projects/`project`/locations/`location`/
        # repositories/`repository`/packages/`package`/tags/`tag`
        # Corresponds to the JSON property `sourceTag`
        # @return [String]
        attr_accessor :source_tag
      
        # The artifact version to export. Format: projects/`project`/locations/`location`
        # /repositories/`repository`/packages/`package`/versions/`version`
        # Corresponds to the JSON property `sourceVersion`
        # @return [String]
        attr_accessor :source_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcs_path = args[:gcs_path] if args.key?(:gcs_path)
          @source_tag = args[:source_tag] if args.key?(:source_tag)
          @source_version = args[:source_version] if args.key?(:source_version)
        end
      end
      
      # The response for exporting an artifact to a destination.
      class ExportArtifactResponse
        include Google::Apis::Core::Hashable
      
        # The body of a version resource. A version resource represents a collection of
        # components, such as files and other data. This may correspond to a version in
        # many package management schemes.
        # Corresponds to the JSON property `exportedVersion`
        # @return [Google::Apis::ArtifactregistryV1::Version]
        attr_accessor :exported_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @exported_version = args[:exported_version] if args.key?(:exported_version)
        end
      end
      
      # The exported artifact file.
      class ExportedFile
        include Google::Apis::Core::Hashable
      
        # Cloud Storage Object path of the exported file. Examples: `dst_bucket/file1`, `
        # dst_bucket/sub_dir/file1`
        # Corresponds to the JSON property `gcsObjectPath`
        # @return [String]
        attr_accessor :gcs_object_path
      
        # The hashes of the file content.
        # Corresponds to the JSON property `hashes`
        # @return [Array<Google::Apis::ArtifactregistryV1::HashProp>]
        attr_accessor :hashes
      
        # Name of the exported artifact file. Format: `projects/p1/locations/us/
        # repositories/repo1/files/file1`
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcs_object_path = args[:gcs_object_path] if args.key?(:gcs_object_path)
          @hashes = args[:hashes] if args.key?(:hashes)
          @name = args[:name] if args.key?(:name)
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
      
      # GenericArtifact represents a generic artifact
      class GenericArtifact
        include Google::Apis::Core::Hashable
      
        # Output only. The time when the Generic module is created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Resource name of the generic artifact. project, location, repository,
        # package_id and version_id create a unique generic artifact. i.e. "projects/
        # test-project/locations/us-west4/repositories/test-repo/ genericArtifacts/
        # package_id:version_id"
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The time when the Generic module is updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # The version of the generic artifact.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @name = args[:name] if args.key?(:name)
          @update_time = args[:update_time] if args.key?(:update_time)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # GoModule represents a Go module.
      class GoModule
        include Google::Apis::Core::Hashable
      
        # Output only. The time when the Go module is created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The resource name of a Go module.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The time when the Go module is updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # The version of the Go module. Must be a valid canonical version as defined in
        # https://go.dev/ref/mod#glos-canonical-version.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @name = args[:name] if args.key?(:name)
          @update_time = args[:update_time] if args.key?(:update_time)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # A detailed representation of a GooGet artifact.
      class GoogetArtifact
        include Google::Apis::Core::Hashable
      
        # Output only. Operating system architecture of the artifact.
        # Corresponds to the JSON property `architecture`
        # @return [String]
        attr_accessor :architecture
      
        # Output only. The Artifact Registry resource name of the artifact.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The GooGet package name of the artifact.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @architecture = args[:architecture] if args.key?(:architecture)
          @name = args[:name] if args.key?(:name)
          @package_name = args[:package_name] if args.key?(:package_name)
        end
      end
      
      # Files store content that is potentially associated with Packages or Versions.
      class GoogleDevtoolsArtifactregistryV1File
        include Google::Apis::Core::Hashable
      
        # Optional. Client specified annotations.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # Output only. The time when the File was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. The time when the last attempt to refresh the file's data was
        # made. Only set when the repository is remote.
        # Corresponds to the JSON property `fetchTime`
        # @return [String]
        attr_accessor :fetch_time
      
        # The hashes of the file content.
        # Corresponds to the JSON property `hashes`
        # @return [Array<Google::Apis::ArtifactregistryV1::HashProp>]
        attr_accessor :hashes
      
        # The name of the file, for example: `projects/p1/locations/us-central1/
        # repositories/repo1/files/a%2Fb%2Fc.txt`. If the file ID part contains slashes,
        # they are escaped.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The name of the Package or Version that owns this file, if any.
        # Corresponds to the JSON property `owner`
        # @return [String]
        attr_accessor :owner
      
        # The size of the File in bytes.
        # Corresponds to the JSON property `sizeBytes`
        # @return [Fixnum]
        attr_accessor :size_bytes
      
        # Output only. The time when the File was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @annotations = args[:annotations] if args.key?(:annotations)
          @create_time = args[:create_time] if args.key?(:create_time)
          @fetch_time = args[:fetch_time] if args.key?(:fetch_time)
          @hashes = args[:hashes] if args.key?(:hashes)
          @name = args[:name] if args.key?(:name)
          @owner = args[:owner] if args.key?(:owner)
          @size_bytes = args[:size_bytes] if args.key?(:size_bytes)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Customer-specified publicly available remote repository.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryCustomRepository
        include Google::Apis::Core::Hashable
      
        # An https uri reference to the upstream remote repository, for ex: "https://my.
        # apt.registry/".
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # Publicly available Apt repositories constructed from a common repository base
      # and a custom repository path.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepository
        include Google::Apis::Core::Hashable
      
        # A common public repository base for Apt.
        # Corresponds to the JSON property `repositoryBase`
        # @return [String]
        attr_accessor :repository_base
      
        # A custom field to define a path to a specific repository from the base.
        # Corresponds to the JSON property `repositoryPath`
        # @return [String]
        attr_accessor :repository_path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @repository_base = args[:repository_base] if args.key?(:repository_base)
          @repository_path = args[:repository_path] if args.key?(:repository_path)
        end
      end
      
      # Customer-specified publicly available remote repository.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigDockerRepositoryCustomRepository
        include Google::Apis::Core::Hashable
      
        # An https uri reference to the custom remote repository, for ex: "https://
        # registry-1.docker.io".
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # Customer-specified publicly available remote repository.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigMavenRepositoryCustomRepository
        include Google::Apis::Core::Hashable
      
        # An https uri reference to the upstream remote repository, for ex: "https://my.
        # maven.registry/".
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # Customer-specified publicly available remote repository.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigNpmRepositoryCustomRepository
        include Google::Apis::Core::Hashable
      
        # An https uri reference to the upstream remote repository, for ex: "https://my.
        # npm.registry/".
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # Customer-specified publicly available remote repository.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigPythonRepositoryCustomRepository
        include Google::Apis::Core::Hashable
      
        # An https uri reference to the upstream remote repository, for ex: "https://my.
        # python.registry/".
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # Customer-specified publicly available remote repository.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryCustomRepository
        include Google::Apis::Core::Hashable
      
        # An https uri reference to the upstream remote repository, for ex: "https://my.
        # yum.registry/".
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # Publicly available Yum repositories constructed from a common repository base
      # and a custom repository path.
      class GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepository
        include Google::Apis::Core::Hashable
      
        # A common public repository base for Yum.
        # Corresponds to the JSON property `repositoryBase`
        # @return [String]
        attr_accessor :repository_base
      
        # A custom field to define a path to a specific repository from the base.
        # Corresponds to the JSON property `repositoryPath`
        # @return [String]
        attr_accessor :repository_path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @repository_base = args[:repository_base] if args.key?(:repository_base)
          @repository_path = args[:repository_path] if args.key?(:repository_path)
        end
      end
      
      # A rule defines the deny or allow action of the operation it applies to and the
      # conditions required for the rule to apply. You can set one rule for an entire
      # repository and one rule for each package within.
      class GoogleDevtoolsArtifactregistryV1Rule
        include Google::Apis::Core::Hashable
      
        # The action this rule takes.
        # Corresponds to the JSON property `action`
        # @return [String]
        attr_accessor :action
      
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
        # @return [Google::Apis::ArtifactregistryV1::Expr]
        attr_accessor :condition
      
        # The name of the rule, for example: `projects/p1/locations/us-central1/
        # repositories/repo1/rules/rule1`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # 
        # Corresponds to the JSON property `operation`
        # @return [String]
        attr_accessor :operation
      
        # The package ID the rule applies to. If empty, this rule applies to all
        # packages inside the repository.
        # Corresponds to the JSON property `packageId`
        # @return [String]
        attr_accessor :package_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @action = args[:action] if args.key?(:action)
          @condition = args[:condition] if args.key?(:condition)
          @name = args[:name] if args.key?(:name)
          @operation = args[:operation] if args.key?(:operation)
          @package_id = args[:package_id] if args.key?(:package_id)
        end
      end
      
      # A hash of file content.
      class HashProp
        include Google::Apis::Core::Hashable
      
        # The algorithm used to compute the hash value.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        # The hash value.
        # Corresponds to the JSON property `value`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @type = args[:type] if args.key?(:type)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Details of a single image manifest within a multi-arch image.
      class ImageManifest
        include Google::Apis::Core::Hashable
      
        # Optional. The CPU architecture of the image. Values are provided by the Docker
        # client and are not validated by Artifact Registry. Example values include "
        # amd64", "arm64", "ppc64le", "s390x", "riscv64", "mips64le", etc.
        # Corresponds to the JSON property `architecture`
        # @return [String]
        attr_accessor :architecture
      
        # Optional. The manifest digest, in the format "sha256:".
        # Corresponds to the JSON property `digest`
        # @return [String]
        attr_accessor :digest
      
        # Optional. The media type of the manifest, e.g., "application/vnd.docker.
        # distribution.manifest.v2+json"
        # Corresponds to the JSON property `mediaType`
        # @return [String]
        attr_accessor :media_type
      
        # Optional. The operating system of the image. Values are provided by the Docker
        # client and are not validated by Artifact Registry. Example values include "
        # linux", "windows", "darwin", "aix", etc.
        # Corresponds to the JSON property `os`
        # @return [String]
        attr_accessor :os
      
        # Optional. The required OS features for the image, for example on Windows `
        # win32k`.
        # Corresponds to the JSON property `osFeatures`
        # @return [Array<String>]
        attr_accessor :os_features
      
        # Optional. The OS version of the image, for example on Windows `10.0.14393.1066`
        # .
        # Corresponds to the JSON property `osVersion`
        # @return [String]
        attr_accessor :os_version
      
        # Optional. The variant of the CPU in the image, for example `v7` to specify
        # ARMv7 when architecture is `arm`.
        # Corresponds to the JSON property `variant`
        # @return [String]
        attr_accessor :variant
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @architecture = args[:architecture] if args.key?(:architecture)
          @digest = args[:digest] if args.key?(:digest)
          @media_type = args[:media_type] if args.key?(:media_type)
          @os = args[:os] if args.key?(:os)
          @os_features = args[:os_features] if args.key?(:os_features)
          @os_version = args[:os_version] if args.key?(:os_version)
          @variant = args[:variant] if args.key?(:variant)
        end
      end
      
      # Error information explaining why a package was not imported.
      class ImportAptArtifactsErrorInfo
        include Google::Apis::Core::Hashable
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::ArtifactregistryV1::Status]
        attr_accessor :error
      
        # Google Cloud Storage location where the artifacts currently reside.
        # Corresponds to the JSON property `gcsSource`
        # @return [Google::Apis::ArtifactregistryV1::ImportAptArtifactsGcsSource]
        attr_accessor :gcs_source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error = args[:error] if args.key?(:error)
          @gcs_source = args[:gcs_source] if args.key?(:gcs_source)
        end
      end
      
      # Google Cloud Storage location where the artifacts currently reside.
      class ImportAptArtifactsGcsSource
        include Google::Apis::Core::Hashable
      
        # Cloud Storage paths URI (e.g., gs://my_bucket//my_object).
        # Corresponds to the JSON property `uris`
        # @return [Array<String>]
        attr_accessor :uris
      
        # Supports URI wildcards for matching multiple objects from a single URI.
        # Corresponds to the JSON property `useWildcards`
        # @return [Boolean]
        attr_accessor :use_wildcards
        alias_method :use_wildcards?, :use_wildcards
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uris = args[:uris] if args.key?(:uris)
          @use_wildcards = args[:use_wildcards] if args.key?(:use_wildcards)
        end
      end
      
      # The operation metadata for importing artifacts.
      class ImportAptArtifactsMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to import new apt artifacts.
      class ImportAptArtifactsRequest
        include Google::Apis::Core::Hashable
      
        # Google Cloud Storage location where the artifacts currently reside.
        # Corresponds to the JSON property `gcsSource`
        # @return [Google::Apis::ArtifactregistryV1::ImportAptArtifactsGcsSource]
        attr_accessor :gcs_source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcs_source = args[:gcs_source] if args.key?(:gcs_source)
        end
      end
      
      # The response message from importing APT artifacts.
      class ImportAptArtifactsResponse
        include Google::Apis::Core::Hashable
      
        # The Apt artifacts imported.
        # Corresponds to the JSON property `aptArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::AptArtifact>]
        attr_accessor :apt_artifacts
      
        # Detailed error info for packages that were not imported.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::ArtifactregistryV1::ImportAptArtifactsErrorInfo>]
        attr_accessor :errors
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apt_artifacts = args[:apt_artifacts] if args.key?(:apt_artifacts)
          @errors = args[:errors] if args.key?(:errors)
        end
      end
      
      # Error information explaining why a package was not imported.
      class ImportGoogetArtifactsErrorInfo
        include Google::Apis::Core::Hashable
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::ArtifactregistryV1::Status]
        attr_accessor :error
      
        # Google Cloud Storage location where the artifacts currently reside.
        # Corresponds to the JSON property `gcsSource`
        # @return [Google::Apis::ArtifactregistryV1::ImportGoogetArtifactsGcsSource]
        attr_accessor :gcs_source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error = args[:error] if args.key?(:error)
          @gcs_source = args[:gcs_source] if args.key?(:gcs_source)
        end
      end
      
      # Google Cloud Storage location where the artifacts currently reside.
      class ImportGoogetArtifactsGcsSource
        include Google::Apis::Core::Hashable
      
        # Cloud Storage paths URI (e.g., `gs://my_bucket/my_object`).
        # Corresponds to the JSON property `uris`
        # @return [Array<String>]
        attr_accessor :uris
      
        # Supports URI wildcards for matching multiple objects from a single URI.
        # Corresponds to the JSON property `useWildcards`
        # @return [Boolean]
        attr_accessor :use_wildcards
        alias_method :use_wildcards?, :use_wildcards
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uris = args[:uris] if args.key?(:uris)
          @use_wildcards = args[:use_wildcards] if args.key?(:use_wildcards)
        end
      end
      
      # The operation metadata for importing artifacts.
      class ImportGoogetArtifactsMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to import new googet artifacts.
      class ImportGoogetArtifactsRequest
        include Google::Apis::Core::Hashable
      
        # Google Cloud Storage location where the artifacts currently reside.
        # Corresponds to the JSON property `gcsSource`
        # @return [Google::Apis::ArtifactregistryV1::ImportGoogetArtifactsGcsSource]
        attr_accessor :gcs_source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcs_source = args[:gcs_source] if args.key?(:gcs_source)
        end
      end
      
      # The response message from importing artifacts.
      class ImportGoogetArtifactsResponse
        include Google::Apis::Core::Hashable
      
        # Detailed error info for packages that were not imported.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::ArtifactregistryV1::ImportGoogetArtifactsErrorInfo>]
        attr_accessor :errors
      
        # The GooGet artifacts updated.
        # Corresponds to the JSON property `googetArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::GoogetArtifact>]
        attr_accessor :googet_artifacts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @errors = args[:errors] if args.key?(:errors)
          @googet_artifacts = args[:googet_artifacts] if args.key?(:googet_artifacts)
        end
      end
      
      # Error information explaining why a package was not imported.
      class ImportYumArtifactsErrorInfo
        include Google::Apis::Core::Hashable
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `error`
        # @return [Google::Apis::ArtifactregistryV1::Status]
        attr_accessor :error
      
        # Google Cloud Storage location where the artifacts currently reside.
        # Corresponds to the JSON property `gcsSource`
        # @return [Google::Apis::ArtifactregistryV1::ImportYumArtifactsGcsSource]
        attr_accessor :gcs_source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error = args[:error] if args.key?(:error)
          @gcs_source = args[:gcs_source] if args.key?(:gcs_source)
        end
      end
      
      # Google Cloud Storage location where the artifacts currently reside.
      class ImportYumArtifactsGcsSource
        include Google::Apis::Core::Hashable
      
        # Cloud Storage paths URI (e.g., gs://my_bucket//my_object).
        # Corresponds to the JSON property `uris`
        # @return [Array<String>]
        attr_accessor :uris
      
        # Supports URI wildcards for matching multiple objects from a single URI.
        # Corresponds to the JSON property `useWildcards`
        # @return [Boolean]
        attr_accessor :use_wildcards
        alias_method :use_wildcards?, :use_wildcards
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uris = args[:uris] if args.key?(:uris)
          @use_wildcards = args[:use_wildcards] if args.key?(:use_wildcards)
        end
      end
      
      # The operation metadata for importing artifacts.
      class ImportYumArtifactsMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to import new yum artifacts.
      class ImportYumArtifactsRequest
        include Google::Apis::Core::Hashable
      
        # Google Cloud Storage location where the artifacts currently reside.
        # Corresponds to the JSON property `gcsSource`
        # @return [Google::Apis::ArtifactregistryV1::ImportYumArtifactsGcsSource]
        attr_accessor :gcs_source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcs_source = args[:gcs_source] if args.key?(:gcs_source)
        end
      end
      
      # The response message from importing YUM artifacts.
      class ImportYumArtifactsResponse
        include Google::Apis::Core::Hashable
      
        # Detailed error info for packages that were not imported.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::ArtifactregistryV1::ImportYumArtifactsErrorInfo>]
        attr_accessor :errors
      
        # The yum artifacts imported.
        # Corresponds to the JSON property `yumArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::YumArtifact>]
        attr_accessor :yum_artifacts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @errors = args[:errors] if args.key?(:errors)
          @yum_artifacts = args[:yum_artifacts] if args.key?(:yum_artifacts)
        end
      end
      
      # A detailed representation of a KFP artifact.
      class KfpArtifact
        include Google::Apis::Core::Hashable
      
        # Output only. Resource name of the KFP artifact. Since users don't directly
        # interact with this resource, the name will be derived from the associated
        # version. For example, when version = ".../versions/sha256:abcdef...", the name
        # will be ".../kfpArtifacts/sha256:abcdef...".
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The version associated with the KFP artifact. Must follow the Semantic
        # Versioning standard.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # The response from listing attachments.
      class ListAttachmentsResponse
        include Google::Apis::Core::Hashable
      
        # The attachments returned.
        # Corresponds to the JSON property `attachments`
        # @return [Array<Google::Apis::ArtifactregistryV1::Attachment>]
        attr_accessor :attachments
      
        # The token to retrieve the next page of attachments, or empty if there are no
        # more attachments to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @attachments = args[:attachments] if args.key?(:attachments)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # The response from listing docker images.
      class ListDockerImagesResponse
        include Google::Apis::Core::Hashable
      
        # The docker images returned.
        # Corresponds to the JSON property `dockerImages`
        # @return [Array<Google::Apis::ArtifactregistryV1::DockerImage>]
        attr_accessor :docker_images
      
        # The token to retrieve the next page of artifacts, or empty if there are no
        # more artifacts to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @docker_images = args[:docker_images] if args.key?(:docker_images)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # The response from listing files.
      class ListFilesResponse
        include Google::Apis::Core::Hashable
      
        # The files returned.
        # Corresponds to the JSON property `files`
        # @return [Array<Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1File>]
        attr_accessor :files
      
        # The token to retrieve the next page of files, or empty if there are no more
        # files to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @files = args[:files] if args.key?(:files)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # The response message for Locations.ListLocations.
      class ListLocationsResponse
        include Google::Apis::Core::Hashable
      
        # A list of locations that matches the specified filter in the request.
        # Corresponds to the JSON property `locations`
        # @return [Array<Google::Apis::ArtifactregistryV1::Location>]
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
      
      # The response from listing maven artifacts.
      class ListMavenArtifactsResponse
        include Google::Apis::Core::Hashable
      
        # The maven artifacts returned.
        # Corresponds to the JSON property `mavenArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::MavenArtifact>]
        attr_accessor :maven_artifacts
      
        # The token to retrieve the next page of artifacts, or empty if there are no
        # more artifacts to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @maven_artifacts = args[:maven_artifacts] if args.key?(:maven_artifacts)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # The response from listing npm packages.
      class ListNpmPackagesResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of artifacts, or empty if there are no
        # more artifacts to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The npm packages returned.
        # Corresponds to the JSON property `npmPackages`
        # @return [Array<Google::Apis::ArtifactregistryV1::NpmPackage>]
        attr_accessor :npm_packages
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @npm_packages = args[:npm_packages] if args.key?(:npm_packages)
        end
      end
      
      # The response from listing packages.
      class ListPackagesResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of packages, or empty if there are no more
        # packages to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The packages returned.
        # Corresponds to the JSON property `packages`
        # @return [Array<Google::Apis::ArtifactregistryV1::Package>]
        attr_accessor :packages
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @packages = args[:packages] if args.key?(:packages)
        end
      end
      
      # The response for listing artifacts for streaming.
      class ListPrewarmedArtifactsResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of prewarmed artifacts, or empty if there
        # are no more streamings to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The prewarmed artifacts.
        # Corresponds to the JSON property `prewarmedArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::PrewarmedArtifact>]
        attr_accessor :prewarmed_artifacts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @prewarmed_artifacts = args[:prewarmed_artifacts] if args.key?(:prewarmed_artifacts)
        end
      end
      
      # The response from listing python packages.
      class ListPythonPackagesResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of artifacts, or empty if there are no
        # more artifacts to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The python packages returned.
        # Corresponds to the JSON property `pythonPackages`
        # @return [Array<Google::Apis::ArtifactregistryV1::PythonPackage>]
        attr_accessor :python_packages
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @python_packages = args[:python_packages] if args.key?(:python_packages)
        end
      end
      
      # The response from listing repositories.
      class ListRepositoriesResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of repositories, or empty if there are no
        # more repositories to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The repositories returned.
        # Corresponds to the JSON property `repositories`
        # @return [Array<Google::Apis::ArtifactregistryV1::Repository>]
        attr_accessor :repositories
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @repositories = args[:repositories] if args.key?(:repositories)
        end
      end
      
      # The response from listing rules.
      class ListRulesResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of rules, or empty if there are no more
        # rules to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The rules returned.
        # Corresponds to the JSON property `rules`
        # @return [Array<Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1Rule>]
        attr_accessor :rules
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @rules = args[:rules] if args.key?(:rules)
        end
      end
      
      # The response from listing tags.
      class ListTagsResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of tags, or empty if there are no more
        # tags to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The tags returned.
        # Corresponds to the JSON property `tags`
        # @return [Array<Google::Apis::ArtifactregistryV1::Tag>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # The response from listing versions.
      class ListVersionsResponse
        include Google::Apis::Core::Hashable
      
        # The token to retrieve the next page of versions, or empty if there are no more
        # versions to return.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The versions returned.
        # Corresponds to the JSON property `versions`
        # @return [Array<Google::Apis::ArtifactregistryV1::Version>]
        attr_accessor :versions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @versions = args[:versions] if args.key?(:versions)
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
      
      # MavenArtifact represents a maven artifact.
      class MavenArtifact
        include Google::Apis::Core::Hashable
      
        # Artifact ID for the artifact.
        # Corresponds to the JSON property `artifactId`
        # @return [String]
        attr_accessor :artifact_id
      
        # Output only. Time the artifact was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Group ID for the artifact. Example: com.google.guava
        # Corresponds to the JSON property `groupId`
        # @return [String]
        attr_accessor :group_id
      
        # Required. registry_location, project_id, repository_name and maven_artifact
        # forms a unique artifact For example, "projects/test-project/locations/us-west4/
        # repositories/test-repo/mavenArtifacts/ com.google.guava:guava:31.0-jre", where
        # "us-west4" is the registry_location, "test-project" is the project_id, "test-
        # repo" is the repository_name and "com.google.guava:guava:31.0-jre" is the
        # maven artifact.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. URL to access the pom file of the artifact. Example: us-west4-maven.
        # pkg.dev/test-project/test-repo/com/google/guava/guava/31.0/guava-31.0.pom
        # Corresponds to the JSON property `pomUri`
        # @return [String]
        attr_accessor :pom_uri
      
        # Output only. Time the artifact was updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Version of this artifact.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @artifact_id = args[:artifact_id] if args.key?(:artifact_id)
          @create_time = args[:create_time] if args.key?(:create_time)
          @group_id = args[:group_id] if args.key?(:group_id)
          @name = args[:name] if args.key?(:name)
          @pom_uri = args[:pom_uri] if args.key?(:pom_uri)
          @update_time = args[:update_time] if args.key?(:update_time)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Configuration for a Maven remote repository.
      class MavenRepository
        include Google::Apis::Core::Hashable
      
        # Customer-specified publicly available remote repository.
        # Corresponds to the JSON property `customRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigMavenRepositoryCustomRepository]
        attr_accessor :custom_repository
      
        # One of the publicly available Maven repositories supported by Artifact
        # Registry.
        # Corresponds to the JSON property `publicRepository`
        # @return [String]
        attr_accessor :public_repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_repository = args[:custom_repository] if args.key?(:custom_repository)
          @public_repository = args[:public_repository] if args.key?(:public_repository)
        end
      end
      
      # MavenRepositoryConfig is maven related repository details. Provides additional
      # configuration details for repositories of the maven format type.
      class MavenRepositoryConfig
        include Google::Apis::Core::Hashable
      
        # The repository with this flag will allow publishing the same snapshot versions.
        # Corresponds to the JSON property `allowSnapshotOverwrites`
        # @return [Boolean]
        attr_accessor :allow_snapshot_overwrites
        alias_method :allow_snapshot_overwrites?, :allow_snapshot_overwrites
      
        # Version policy defines the versions that the registry will accept.
        # Corresponds to the JSON property `versionPolicy`
        # @return [String]
        attr_accessor :version_policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_snapshot_overwrites = args[:allow_snapshot_overwrites] if args.key?(:allow_snapshot_overwrites)
          @version_policy = args[:version_policy] if args.key?(:version_policy)
        end
      end
      
      # The configuration for the no-cache fetching mode, which acts as a non-caching
      # proxy.
      class NoCacheFetching
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # NpmPackage represents an npm artifact.
      class NpmPackage
        include Google::Apis::Core::Hashable
      
        # Output only. Time the package was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Required. registry_location, project_id, repository_name and npm_package forms
        # a unique package For example, "projects/test-project/locations/us-west4/
        # repositories/test-repo/npmPackages/ npm_test:1.0.0", where "us-west4" is the
        # registry_location, "test-project" is the project_id, "test-repo" is the
        # repository_name and npm_test:1.0.0" is the npm package.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Package for the artifact.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Tags attached to this package.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        # Output only. Time the package was updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Version of this package.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @name = args[:name] if args.key?(:name)
          @package_name = args[:package_name] if args.key?(:package_name)
          @tags = args[:tags] if args.key?(:tags)
          @update_time = args[:update_time] if args.key?(:update_time)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Configuration for a Npm remote repository.
      class NpmRepository
        include Google::Apis::Core::Hashable
      
        # Customer-specified publicly available remote repository.
        # Corresponds to the JSON property `customRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigNpmRepositoryCustomRepository]
        attr_accessor :custom_repository
      
        # One of the publicly available Npm repositories supported by Artifact Registry.
        # Corresponds to the JSON property `publicRepository`
        # @return [String]
        attr_accessor :public_repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_repository = args[:custom_repository] if args.key?(:custom_repository)
          @public_repository = args[:public_repository] if args.key?(:public_repository)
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
        # @return [Google::Apis::ArtifactregistryV1::Status]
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
      
      # Metadata type for longrunning-operations, currently empty.
      class OperationMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Packages are named collections of versions.
      class Package
        include Google::Apis::Core::Hashable
      
        # Optional. Client specified annotations.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # The time when the package was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The display name of the package.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # The name of the package, for example: `projects/p1/locations/us-central1/
        # repositories/repo1/packages/pkg1`. If the package ID part contains slashes,
        # the slashes are escaped.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The time when the package was last updated. This includes publishing a new
        # version of the package.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @annotations = args[:annotations] if args.key?(:annotations)
          @create_time = args[:create_time] if args.key?(:create_time)
          @display_name = args[:display_name] if args.key?(:display_name)
          @name = args[:name] if args.key?(:name)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # The platform logs config for a project or a repository.
      class PlatformLogsConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The state of the platform logs: enabled or disabled.
        # Corresponds to the JSON property `loggingState`
        # @return [String]
        attr_accessor :logging_state
      
        # Optional. The severity level for the logs. Logs will be generated if their
        # severity level is >= than the value of the severity level mentioned here.
        # Corresponds to the JSON property `severityLevel`
        # @return [String]
        attr_accessor :severity_level
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @logging_state = args[:logging_state] if args.key?(:logging_state)
          @severity_level = args[:severity_level] if args.key?(:severity_level)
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
        # @return [Array<Google::Apis::ArtifactregistryV1::Binding>]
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
      
      # The request for prewarming an artifact for streaming.
      class PrewarmArtifactRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If true, old artifact will be evicted to make room for the new
        # artifact.
        # Corresponds to the JSON property `force`
        # @return [Boolean]
        attr_accessor :force
        alias_method :force?, :force
      
        # The platform (architecture and OS) of the image. This is a sub-message.
        # Corresponds to the JSON property `platform`
        # @return [Google::Apis::ArtifactregistryV1::PrewarmPlatform]
        attr_accessor :platform
      
        # Optional. The retention days of the prewarmed artifact. If not specified, the
        # artifact will be cached for 3 days.
        # Corresponds to the JSON property `retentionDays`
        # @return [Fixnum]
        attr_accessor :retention_days
      
        # Optional. The location to cache the artifact in. If not specified, the
        # artifact will be cached in the same location as the artifact. multi-region is
        # not supported for this field.
        # Corresponds to the JSON property `streamLocation`
        # @return [String]
        attr_accessor :stream_location
      
        # Optional. The artifact tag Format:projects/`project`/locations/`location`/
        # repositories/`repository`/packages/`package`/tags/`tag`
        # Corresponds to the JSON property `tag`
        # @return [String]
        attr_accessor :tag
      
        # Optional. The artifact version Format: projects/`project`/locations/`location`/
        # repositories/`repository`/packages/`package`/versions/`version`
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @force = args[:force] if args.key?(:force)
          @platform = args[:platform] if args.key?(:platform)
          @retention_days = args[:retention_days] if args.key?(:retention_days)
          @stream_location = args[:stream_location] if args.key?(:stream_location)
          @tag = args[:tag] if args.key?(:tag)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # The response for prewarming an artifact for streaming.
      class PrewarmArtifactResponse
        include Google::Apis::Core::Hashable
      
        # PrewarmedArtifact represents a streamed artifact.
        # Corresponds to the JSON property `prewarmedArtifact`
        # @return [Google::Apis::ArtifactregistryV1::PrewarmedArtifact]
        attr_accessor :prewarmed_artifact
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @prewarmed_artifact = args[:prewarmed_artifact] if args.key?(:prewarmed_artifact)
        end
      end
      
      # The platform (architecture and OS) of the image. This is a sub-message.
      class PrewarmPlatform
        include Google::Apis::Core::Hashable
      
        # Optional. The architecture of the image or tag. For example, "arm64" or "amd64"
        # .
        # Corresponds to the JSON property `architecture`
        # @return [String]
        attr_accessor :architecture
      
        # Optional. The OS of the image or tag. For example, "linux" or "windows".
        # Corresponds to the JSON property `os`
        # @return [String]
        attr_accessor :os
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @architecture = args[:architecture] if args.key?(:architecture)
          @os = args[:os] if args.key?(:os)
        end
      end
      
      # PrewarmedArtifact represents a streamed artifact.
      class PrewarmedArtifact
        include Google::Apis::Core::Hashable
      
        # Output only. The time the artifact was first prewarmed.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. The error message if the state is `FAILED`.
        # Corresponds to the JSON property `errorMessage`
        # @return [String]
        attr_accessor :error_message
      
        # The expiration time of the prewarmed artifact.
        # Corresponds to the JSON property `expirationTime`
        # @return [String]
        attr_accessor :expiration_time
      
        # The location of the prewarmed artifact.
        # Corresponds to the JSON property `location`
        # @return [String]
        attr_accessor :location
      
        # Output only. The compressed size of the prewarmed artifact in bytes. This is
        # the size counted against the prewarm storage quota.
        # Corresponds to the JSON property `sizeBytes`
        # @return [Fixnum]
        attr_accessor :size_bytes
      
        # Output only. The caching state of the prewarmed artifact.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # URL to access the image. Example: us-west4-docker.pkg.dev/test-project/test-
        # repo/nginx@sha256:
        # e9954c1fc875017be1c3e36eca16be2d9e9bccc4bf072163515467d6a823c7cf
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @error_message = args[:error_message] if args.key?(:error_message)
          @expiration_time = args[:expiration_time] if args.key?(:expiration_time)
          @location = args[:location] if args.key?(:location)
          @size_bytes = args[:size_bytes] if args.key?(:size_bytes)
          @state = args[:state] if args.key?(:state)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # The Artifact Registry logging configurations that apply to a Project.
      class ProjectConfig
        include Google::Apis::Core::Hashable
      
        # Identifier. The name of the project's configuration. Always of the form:
        # projects/`project`/locations/`location`/projectConfig
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The platform logs config for a project or a repository.
        # Corresponds to the JSON property `platformLogsConfig`
        # @return [Google::Apis::ArtifactregistryV1::PlatformLogsConfig]
        attr_accessor :platform_logs_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @platform_logs_config = args[:platform_logs_config] if args.key?(:platform_logs_config)
        end
      end
      
      # The Artifact Registry settings that apply to a Project.
      class ProjectSettings
        include Google::Apis::Core::Hashable
      
        # The redirection state of the legacy repositories in this project.
        # Corresponds to the JSON property `legacyRedirectionState`
        # @return [String]
        attr_accessor :legacy_redirection_state
      
        # The name of the project's settings. Always of the form: projects/`project-id`/
        # projectSettings In update request: never set In response: always set
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The percentage of pull traffic to redirect from GCR to AR when using partial
        # redirection.
        # Corresponds to the JSON property `pullPercent`
        # @return [Fixnum]
        attr_accessor :pull_percent
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @legacy_redirection_state = args[:legacy_redirection_state] if args.key?(:legacy_redirection_state)
          @name = args[:name] if args.key?(:name)
          @pull_percent = args[:pull_percent] if args.key?(:pull_percent)
        end
      end
      
      # PythonPackage represents a python artifact.
      class PythonPackage
        include Google::Apis::Core::Hashable
      
        # Output only. Time the package was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Required. registry_location, project_id, repository_name and python_package
        # forms a unique package name:`projects//locations//repository//pythonPackages/`.
        # For example, "projects/test-project/locations/us-west4/repositories/test-repo/
        # pythonPackages/ python_package:1.0.0", where "us-west4" is the
        # registry_location, "test-project" is the project_id, "test-repo" is the
        # repository_name and python_package:1.0.0" is the python package.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Package for the artifact.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Output only. Time the package was updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Required. URL to access the package. Example: us-west4-python.pkg.dev/test-
        # project/test-repo/python_package/file-name-1.0.0.tar.gz
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        # Version of this package.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @name = args[:name] if args.key?(:name)
          @package_name = args[:package_name] if args.key?(:package_name)
          @update_time = args[:update_time] if args.key?(:update_time)
          @uri = args[:uri] if args.key?(:uri)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Configuration for a Python remote repository.
      class PythonRepository
        include Google::Apis::Core::Hashable
      
        # Customer-specified publicly available remote repository.
        # Corresponds to the JSON property `customRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigPythonRepositoryCustomRepository]
        attr_accessor :custom_repository
      
        # One of the publicly available Python repositories supported by Artifact
        # Registry.
        # Corresponds to the JSON property `publicRepository`
        # @return [String]
        attr_accessor :public_repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_repository = args[:custom_repository] if args.key?(:custom_repository)
          @public_repository = args[:public_repository] if args.key?(:public_repository)
        end
      end
      
      # Remote repository configuration.
      class RemoteRepositoryConfig
        include Google::Apis::Core::Hashable
      
        # Configuration for an Apt remote repository.
        # Corresponds to the JSON property `aptRepository`
        # @return [Google::Apis::ArtifactregistryV1::AptRepository]
        attr_accessor :apt_repository
      
        # Common remote repository settings type.
        # Corresponds to the JSON property `commonRepository`
        # @return [Google::Apis::ArtifactregistryV1::CommonRemoteRepository]
        attr_accessor :common_repository
      
        # The description of the remote source.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Input only. A create/update remote repo option to avoid making a HEAD/GET
        # request to validate a remote repo and any supplied upstream credentials.
        # Corresponds to the JSON property `disableUpstreamValidation`
        # @return [Boolean]
        attr_accessor :disable_upstream_validation
        alias_method :disable_upstream_validation?, :disable_upstream_validation
      
        # Configuration for a Docker remote repository.
        # Corresponds to the JSON property `dockerRepository`
        # @return [Google::Apis::ArtifactregistryV1::DockerRepository]
        attr_accessor :docker_repository
      
        # Configuration for a Maven remote repository.
        # Corresponds to the JSON property `mavenRepository`
        # @return [Google::Apis::ArtifactregistryV1::MavenRepository]
        attr_accessor :maven_repository
      
        # The configuration for the no-cache fetching mode, which acts as a non-caching
        # proxy.
        # Corresponds to the JSON property `noCache`
        # @return [Google::Apis::ArtifactregistryV1::NoCacheFetching]
        attr_accessor :no_cache
      
        # Configuration for a Npm remote repository.
        # Corresponds to the JSON property `npmRepository`
        # @return [Google::Apis::ArtifactregistryV1::NpmRepository]
        attr_accessor :npm_repository
      
        # Configuration for a Python remote repository.
        # Corresponds to the JSON property `pythonRepository`
        # @return [Google::Apis::ArtifactregistryV1::PythonRepository]
        attr_accessor :python_repository
      
        # The credentials to access the remote repository.
        # Corresponds to the JSON property `upstreamCredentials`
        # @return [Google::Apis::ArtifactregistryV1::UpstreamCredentials]
        attr_accessor :upstream_credentials
      
        # Configuration for a Yum remote repository.
        # Corresponds to the JSON property `yumRepository`
        # @return [Google::Apis::ArtifactregistryV1::YumRepository]
        attr_accessor :yum_repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apt_repository = args[:apt_repository] if args.key?(:apt_repository)
          @common_repository = args[:common_repository] if args.key?(:common_repository)
          @description = args[:description] if args.key?(:description)
          @disable_upstream_validation = args[:disable_upstream_validation] if args.key?(:disable_upstream_validation)
          @docker_repository = args[:docker_repository] if args.key?(:docker_repository)
          @maven_repository = args[:maven_repository] if args.key?(:maven_repository)
          @no_cache = args[:no_cache] if args.key?(:no_cache)
          @npm_repository = args[:npm_repository] if args.key?(:npm_repository)
          @python_repository = args[:python_repository] if args.key?(:python_repository)
          @upstream_credentials = args[:upstream_credentials] if args.key?(:upstream_credentials)
          @yum_repository = args[:yum_repository] if args.key?(:yum_repository)
        end
      end
      
      # The request for removing an artifact from streaming.
      class RemovePrewarmedArtifactRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The location of the prewarmed artifact. multi-region is not
        # supported for this field.
        # Corresponds to the JSON property `streamLocation`
        # @return [String]
        attr_accessor :stream_location
      
        # Optional. The artifact tag Format:projects/`project`/locations/`location`/
        # repositories/`repository`/packages/`package`/tags/`tag`
        # Corresponds to the JSON property `tag`
        # @return [String]
        attr_accessor :tag
      
        # Optional. The artifact version Format: projects/`project`/locations/`location`/
        # repositories/`repository`/packages/`package`/versions/`version`
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @stream_location = args[:stream_location] if args.key?(:stream_location)
          @tag = args[:tag] if args.key?(:tag)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # The response for removing an artifact from streaming.
      class RemovePrewarmedArtifactResponse
        include Google::Apis::Core::Hashable
      
        # PrewarmedArtifact represents a streamed artifact.
        # Corresponds to the JSON property `prewarmedArtifact`
        # @return [Google::Apis::ArtifactregistryV1::PrewarmedArtifact]
        attr_accessor :prewarmed_artifact
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @prewarmed_artifact = args[:prewarmed_artifact] if args.key?(:prewarmed_artifact)
        end
      end
      
      # A Repository for storing artifacts with a specific format.
      class Repository
        include Google::Apis::Core::Hashable
      
        # Optional. Cleanup policies for this repository. Cleanup policies indicate when
        # certain package versions can be automatically deleted. Map keys are policy IDs
        # supplied by users during policy creation. They must unique within a repository
        # and be under 128 characters in length.
        # Corresponds to the JSON property `cleanupPolicies`
        # @return [Hash<String,Google::Apis::ArtifactregistryV1::CleanupPolicy>]
        attr_accessor :cleanup_policies
      
        # Optional. If true, the cleanup pipeline is prevented from deleting versions in
        # this repository.
        # Corresponds to the JSON property `cleanupPolicyDryRun`
        # @return [Boolean]
        attr_accessor :cleanup_policy_dry_run
        alias_method :cleanup_policy_dry_run?, :cleanup_policy_dry_run
      
        # Output only. The time when the repository was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # The user-provided description of the repository.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Optional. If this is true, an unspecified repo type will be treated as error
        # rather than defaulting to standard.
        # Corresponds to the JSON property `disallowUnspecifiedMode`
        # @return [Boolean]
        attr_accessor :disallow_unspecified_mode
        alias_method :disallow_unspecified_mode?, :disallow_unspecified_mode
      
        # DockerRepositoryConfig is docker related repository details. Provides
        # additional configuration details for repositories of the docker format type.
        # Corresponds to the JSON property `dockerConfig`
        # @return [Google::Apis::ArtifactregistryV1::DockerRepositoryConfig]
        attr_accessor :docker_config
      
        # Optional. The format of packages that are stored in the repository.
        # Corresponds to the JSON property `format`
        # @return [String]
        attr_accessor :format
      
        # The Cloud KMS resource name of the customer managed encryption key that's used
        # to encrypt the contents of the Repository. Has the form: `projects/my-project/
        # locations/my-region/keyRings/my-kr/cryptoKeys/my-key`. This value may not be
        # changed after the Repository has been created.
        # Corresponds to the JSON property `kmsKeyName`
        # @return [String]
        attr_accessor :kms_key_name
      
        # Labels with user-defined metadata. This field may contain up to 64 entries.
        # Label keys and values may be no longer than 63 characters. Label keys must
        # begin with a lowercase letter and may only contain lowercase letters, numeric
        # characters, underscores, and dashes.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # MavenRepositoryConfig is maven related repository details. Provides additional
        # configuration details for repositories of the maven format type.
        # Corresponds to the JSON property `mavenConfig`
        # @return [Google::Apis::ArtifactregistryV1::MavenRepositoryConfig]
        attr_accessor :maven_config
      
        # Optional. The maximum allowed size of the repository in bytes. If set to a
        # positive value, pushes and uploads to the repository will be rejected once the
        # repository size reaches or exceeds this limit. If `0`, no size limit is
        # enforced. Only supported for `STANDARD_REPOSITORY`.
        # Corresponds to the JSON property `maxSizeBytes`
        # @return [Fixnum]
        attr_accessor :max_size_bytes
      
        # Optional. The mode of the repository.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        # The name of the repository, for example: `projects/p1/locations/us-central1/
        # repositories/repo1`. For each location in a project, repository names must be
        # unique.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The platform logs config for a project or a repository.
        # Corresponds to the JSON property `platformLogsConfig`
        # @return [Google::Apis::ArtifactregistryV1::PlatformLogsConfig]
        attr_accessor :platform_logs_config
      
        # Output only. The repository endpoint, for example: `us-docker.pkg.dev/my-proj/
        # my-repo`.
        # Corresponds to the JSON property `registryUri`
        # @return [String]
        attr_accessor :registry_uri
      
        # Remote repository configuration.
        # Corresponds to the JSON property `remoteRepositoryConfig`
        # @return [Google::Apis::ArtifactregistryV1::RemoteRepositoryConfig]
        attr_accessor :remote_repository_config
      
        # Output only. Whether or not this repository satisfies PZI.
        # Corresponds to the JSON property `satisfiesPzi`
        # @return [Boolean]
        attr_accessor :satisfies_pzi
        alias_method :satisfies_pzi?, :satisfies_pzi
      
        # Output only. Whether or not this repository satisfies PZS.
        # Corresponds to the JSON property `satisfiesPzs`
        # @return [Boolean]
        attr_accessor :satisfies_pzs
        alias_method :satisfies_pzs?, :satisfies_pzs
      
        # Output only. The size, in bytes, of all artifact storage in this repository.
        # Repositories that are generally available or in public preview use this to
        # calculate storage costs.
        # Corresponds to the JSON property `sizeBytes`
        # @return [Fixnum]
        attr_accessor :size_bytes
      
        # Output only. The time when the repository was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Virtual repository configuration.
        # Corresponds to the JSON property `virtualRepositoryConfig`
        # @return [Google::Apis::ArtifactregistryV1::VirtualRepositoryConfig]
        attr_accessor :virtual_repository_config
      
        # Config on whether to perform vulnerability scanning for resources in this
        # repository, as well as output fields describing current state.
        # Corresponds to the JSON property `vulnerabilityScanningConfig`
        # @return [Google::Apis::ArtifactregistryV1::VulnerabilityScanningConfig]
        attr_accessor :vulnerability_scanning_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cleanup_policies = args[:cleanup_policies] if args.key?(:cleanup_policies)
          @cleanup_policy_dry_run = args[:cleanup_policy_dry_run] if args.key?(:cleanup_policy_dry_run)
          @create_time = args[:create_time] if args.key?(:create_time)
          @description = args[:description] if args.key?(:description)
          @disallow_unspecified_mode = args[:disallow_unspecified_mode] if args.key?(:disallow_unspecified_mode)
          @docker_config = args[:docker_config] if args.key?(:docker_config)
          @format = args[:format] if args.key?(:format)
          @kms_key_name = args[:kms_key_name] if args.key?(:kms_key_name)
          @labels = args[:labels] if args.key?(:labels)
          @maven_config = args[:maven_config] if args.key?(:maven_config)
          @max_size_bytes = args[:max_size_bytes] if args.key?(:max_size_bytes)
          @mode = args[:mode] if args.key?(:mode)
          @name = args[:name] if args.key?(:name)
          @platform_logs_config = args[:platform_logs_config] if args.key?(:platform_logs_config)
          @registry_uri = args[:registry_uri] if args.key?(:registry_uri)
          @remote_repository_config = args[:remote_repository_config] if args.key?(:remote_repository_config)
          @satisfies_pzi = args[:satisfies_pzi] if args.key?(:satisfies_pzi)
          @satisfies_pzs = args[:satisfies_pzs] if args.key?(:satisfies_pzs)
          @size_bytes = args[:size_bytes] if args.key?(:size_bytes)
          @update_time = args[:update_time] if args.key?(:update_time)
          @virtual_repository_config = args[:virtual_repository_config] if args.key?(:virtual_repository_config)
          @vulnerability_scanning_config = args[:vulnerability_scanning_config] if args.key?(:vulnerability_scanning_config)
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
        # @return [Google::Apis::ArtifactregistryV1::Policy]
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
      
      # Tags point to a version and represent an alternative name that can be used to
      # access the version.
      class Tag
        include Google::Apis::Core::Hashable
      
        # The name of the tag, for example: "projects/p1/locations/us-central1/
        # repositories/repo1/packages/pkg1/tags/tag1". If the package part contains
        # slashes, the slashes are escaped. The tag part can only have characters in [a-
        # zA-Z0-9\-._~:@], anything else must be URL encoded.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The name of the version the tag refers to, for example: `projects/p1/locations/
        # us-central1/repositories/repo1/packages/pkg1/versions/sha256:5243811` If the
        # package or version ID parts contain slashes, the slashes are escaped.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @version = args[:version] if args.key?(:version)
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
      
      # The response to upload an artifact.
      class UploadAptArtifactMediaResponse
        include Google::Apis::Core::Hashable
      
        # This resource represents a long-running operation that is the result of a
        # network API call.
        # Corresponds to the JSON property `operation`
        # @return [Google::Apis::ArtifactregistryV1::Operation]
        attr_accessor :operation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation = args[:operation] if args.key?(:operation)
        end
      end
      
      # The operation metadata for uploading artifacts.
      class UploadAptArtifactMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to upload an artifact.
      class UploadAptArtifactRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The response of the completed artifact upload operation. This response is
      # contained in the Operation and available to users.
      class UploadAptArtifactResponse
        include Google::Apis::Core::Hashable
      
        # The Apt artifacts updated.
        # Corresponds to the JSON property `aptArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::AptArtifact>]
        attr_accessor :apt_artifacts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @apt_artifacts = args[:apt_artifacts] if args.key?(:apt_artifacts)
        end
      end
      
      # The response to upload a generic artifact.
      class UploadFileMediaResponse
        include Google::Apis::Core::Hashable
      
        # This resource represents a long-running operation that is the result of a
        # network API call.
        # Corresponds to the JSON property `operation`
        # @return [Google::Apis::ArtifactregistryV1::Operation]
        attr_accessor :operation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation = args[:operation] if args.key?(:operation)
        end
      end
      
      # The request to upload a file.
      class UploadFileRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The ID of the file. If left empty will default to sha256 digest of
        # the content uploaded.
        # Corresponds to the JSON property `fileId`
        # @return [String]
        attr_accessor :file_id
      
        # Optional. The type of the file to upload. Defaulting to ATTACHMENT if not
        # specified.
        # Corresponds to the JSON property `fileType`
        # @return [String]
        attr_accessor :file_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_id = args[:file_id] if args.key?(:file_id)
          @file_type = args[:file_type] if args.key?(:file_type)
        end
      end
      
      # The response to upload a generic artifact.
      class UploadGenericArtifactMediaResponse
        include Google::Apis::Core::Hashable
      
        # This resource represents a long-running operation that is the result of a
        # network API call.
        # Corresponds to the JSON property `operation`
        # @return [Google::Apis::ArtifactregistryV1::Operation]
        attr_accessor :operation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation = args[:operation] if args.key?(:operation)
        end
      end
      
      # The operation metadata for uploading generic artifacts.
      class UploadGenericArtifactMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to upload a generic artifact. The created GenericArtifact will
      # have the resource name `parent`/genericArtifacts/package_id:version_id. The
      # created file will have the resource name `parent`/files/package_id:version_id:
      # filename.
      class UploadGenericArtifactRequest
        include Google::Apis::Core::Hashable
      
        # The name of the file of the generic artifact to be uploaded. E.g. `example-
        # file.zip` The filename is limited to letters, numbers, and url safe characters,
        # i.e. [a-zA-Z0-9-_.~@].
        # Corresponds to the JSON property `filename`
        # @return [String]
        attr_accessor :filename
      
        # The ID of the package of the generic artifact. If the package does not exist,
        # a new package will be created. The `package_id` should start and end with a
        # letter or number, only contain letters, numbers, hyphens, underscores, and
        # periods, and not exceed 256 characters.
        # Corresponds to the JSON property `packageId`
        # @return [String]
        attr_accessor :package_id
      
        # Optional. Client specified annotations to attach to the version upon creation.
        # This field is only applied if the Version is created during this upload. If
        # the Version already exists and this field is set, the request will fail.
        # Corresponds to the JSON property `versionAnnotations`
        # @return [Hash<String,String>]
        attr_accessor :version_annotations
      
        # The ID of the version of the generic artifact. If the version does not exist,
        # a new version will be created. The version_id must start and end with a letter
        # or number, can only contain lowercase letters, numbers, the following
        # characters [-.+~:], i.e.[a-z0-9-.+~:] and cannot exceed a total of 128
        # characters. Creating a version called `latest` is not allowed.
        # Corresponds to the JSON property `versionId`
        # @return [String]
        attr_accessor :version_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @filename = args[:filename] if args.key?(:filename)
          @package_id = args[:package_id] if args.key?(:package_id)
          @version_annotations = args[:version_annotations] if args.key?(:version_annotations)
          @version_id = args[:version_id] if args.key?(:version_id)
        end
      end
      
      # The response to upload a Go module.
      class UploadGoModuleMediaResponse
        include Google::Apis::Core::Hashable
      
        # This resource represents a long-running operation that is the result of a
        # network API call.
        # Corresponds to the JSON property `operation`
        # @return [Google::Apis::ArtifactregistryV1::Operation]
        attr_accessor :operation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation = args[:operation] if args.key?(:operation)
        end
      end
      
      # The operation metadata for uploading go modules.
      class UploadGoModuleMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to upload a Go module.
      class UploadGoModuleRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The response to upload an artifact.
      class UploadGoogetArtifactMediaResponse
        include Google::Apis::Core::Hashable
      
        # This resource represents a long-running operation that is the result of a
        # network API call.
        # Corresponds to the JSON property `operation`
        # @return [Google::Apis::ArtifactregistryV1::Operation]
        attr_accessor :operation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation = args[:operation] if args.key?(:operation)
        end
      end
      
      # The operation metadata for uploading artifacts.
      class UploadGoogetArtifactMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to upload an artifact.
      class UploadGoogetArtifactRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The response of the completed artifact upload operation. This response is
      # contained in the Operation and available to users.
      class UploadGoogetArtifactResponse
        include Google::Apis::Core::Hashable
      
        # The GooGet artifacts updated.
        # Corresponds to the JSON property `googetArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::GoogetArtifact>]
        attr_accessor :googet_artifacts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @googet_artifacts = args[:googet_artifacts] if args.key?(:googet_artifacts)
        end
      end
      
      # The response to upload an artifact.
      class UploadKfpArtifactMediaResponse
        include Google::Apis::Core::Hashable
      
        # This resource represents a long-running operation that is the result of a
        # network API call.
        # Corresponds to the JSON property `operation`
        # @return [Google::Apis::ArtifactregistryV1::Operation]
        attr_accessor :operation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation = args[:operation] if args.key?(:operation)
        end
      end
      
      # The operation metadata for uploading KFP artifacts.
      class UploadKfpArtifactMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to upload an artifact.
      class UploadKfpArtifactRequest
        include Google::Apis::Core::Hashable
      
        # Description of the package version.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Tags to be created with the version.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # The response to upload an artifact.
      class UploadYumArtifactMediaResponse
        include Google::Apis::Core::Hashable
      
        # This resource represents a long-running operation that is the result of a
        # network API call.
        # Corresponds to the JSON property `operation`
        # @return [Google::Apis::ArtifactregistryV1::Operation]
        attr_accessor :operation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation = args[:operation] if args.key?(:operation)
        end
      end
      
      # The operation metadata for uploading artifacts.
      class UploadYumArtifactMetadata
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The request to upload an artifact.
      class UploadYumArtifactRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # The response of the completed artifact upload operation. This response is
      # contained in the Operation and available to users.
      class UploadYumArtifactResponse
        include Google::Apis::Core::Hashable
      
        # The Yum artifacts updated.
        # Corresponds to the JSON property `yumArtifacts`
        # @return [Array<Google::Apis::ArtifactregistryV1::YumArtifact>]
        attr_accessor :yum_artifacts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @yum_artifacts = args[:yum_artifacts] if args.key?(:yum_artifacts)
        end
      end
      
      # The credentials to access the remote repository.
      class UpstreamCredentials
        include Google::Apis::Core::Hashable
      
        # Username and password credentials.
        # Corresponds to the JSON property `usernamePasswordCredentials`
        # @return [Google::Apis::ArtifactregistryV1::UsernamePasswordCredentials]
        attr_accessor :username_password_credentials
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @username_password_credentials = args[:username_password_credentials] if args.key?(:username_password_credentials)
        end
      end
      
      # Artifact policy configuration for the repository contents.
      class UpstreamPolicy
        include Google::Apis::Core::Hashable
      
        # The user-provided ID of the upstream policy.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Entries with a greater priority value take precedence in the pull order.
        # Corresponds to the JSON property `priority`
        # @return [Fixnum]
        attr_accessor :priority
      
        # A reference to the repository resource, for example: `projects/p1/locations/us-
        # central1/repositories/repo1`.
        # Corresponds to the JSON property `repository`
        # @return [String]
        attr_accessor :repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @priority = args[:priority] if args.key?(:priority)
          @repository = args[:repository] if args.key?(:repository)
        end
      end
      
      # Username and password credentials.
      class UsernamePasswordCredentials
        include Google::Apis::Core::Hashable
      
        # The Secret Manager key version that holds the password to access the remote
        # repository. Must be in the format of `projects/`project`/secrets/`secret`/
        # versions/`version``.
        # Corresponds to the JSON property `passwordSecretVersion`
        # @return [String]
        attr_accessor :password_secret_version
      
        # The username to access the remote repository.
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @password_secret_version = args[:password_secret_version] if args.key?(:password_secret_version)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # The Artifact Registry VPC SC config that apply to a Project.
      class VpcscConfig
        include Google::Apis::Core::Hashable
      
        # The name of the project's VPC SC Config. Always of the form: projects/`
        # projectID`/locations/`location`/vpcscConfig In update request: never set In
        # response: always set
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The project per location VPC SC policy that defines the VPC SC behavior for
        # the Remote Repository (Allow/Deny).
        # Corresponds to the JSON property `vpcscPolicy`
        # @return [String]
        attr_accessor :vpcsc_policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @vpcsc_policy = args[:vpcsc_policy] if args.key?(:vpcsc_policy)
        end
      end
      
      # The body of a version resource. A version resource represents a collection of
      # components, such as files and other data. This may correspond to a version in
      # many package management schemes.
      class Version
        include Google::Apis::Core::Hashable
      
        # Optional. Client specified annotations.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # The time when the version was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Optional. Description of the version, as specified in its metadata.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Output only. Immutable reference for the version, calculated based on the
        # version's content. Currently we only support dirsum_sha256 hash algorithm.
        # Additional hash algorithms may be added in the future.
        # Corresponds to the JSON property `fingerprints`
        # @return [Array<Google::Apis::ArtifactregistryV1::HashProp>]
        attr_accessor :fingerprints
      
        # Output only. Repository-specific Metadata stored against this version. The
        # fields returned are defined by the underlying repository-specific resource.
        # Currently, the resources could be: DockerImage MavenArtifact
        # Corresponds to the JSON property `metadata`
        # @return [Hash<String,Object>]
        attr_accessor :metadata
      
        # The name of the version, for example: `projects/p1/locations/us-central1/
        # repositories/repo1/packages/pkg1/versions/art1`. If the package or version ID
        # parts contain slashes, the slashes are escaped.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. A list of related tags. Will contain up to 100 tags that
        # reference this version.
        # Corresponds to the JSON property `relatedTags`
        # @return [Array<Google::Apis::ArtifactregistryV1::Tag>]
        attr_accessor :related_tags
      
        # The time when the version was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @annotations = args[:annotations] if args.key?(:annotations)
          @create_time = args[:create_time] if args.key?(:create_time)
          @description = args[:description] if args.key?(:description)
          @fingerprints = args[:fingerprints] if args.key?(:fingerprints)
          @metadata = args[:metadata] if args.key?(:metadata)
          @name = args[:name] if args.key?(:name)
          @related_tags = args[:related_tags] if args.key?(:related_tags)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Virtual repository configuration.
      class VirtualRepositoryConfig
        include Google::Apis::Core::Hashable
      
        # Policies that configure the upstream artifacts distributed by the Virtual
        # Repository. Upstream policies cannot be set on a standard repository.
        # Corresponds to the JSON property `upstreamPolicies`
        # @return [Array<Google::Apis::ArtifactregistryV1::UpstreamPolicy>]
        attr_accessor :upstream_policies
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @upstream_policies = args[:upstream_policies] if args.key?(:upstream_policies)
        end
      end
      
      # Config on whether to perform vulnerability scanning for resources in this
      # repository, as well as output fields describing current state.
      class VulnerabilityScanningConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Config for whether this repository has vulnerability scanning
        # disabled. When unset (ENABLEMENT_CONFIG_UNSPECIFIED), this is treated as
        # INHERITED for Docker repositories and DISABLED for non-Docker repositories.
        # Corresponds to the JSON property `enablementConfig`
        # @return [String]
        attr_accessor :enablement_config
      
        # Output only. State of feature enablement, combining repository enablement
        # config and API enablement state.
        # Corresponds to the JSON property `enablementState`
        # @return [String]
        attr_accessor :enablement_state
      
        # Output only. Reason for the repository state.
        # Corresponds to the JSON property `enablementStateReason`
        # @return [String]
        attr_accessor :enablement_state_reason
      
        # Output only. The last time this repository config was enabled.
        # Corresponds to the JSON property `lastEnableTime`
        # @return [String]
        attr_accessor :last_enable_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enablement_config = args[:enablement_config] if args.key?(:enablement_config)
          @enablement_state = args[:enablement_state] if args.key?(:enablement_state)
          @enablement_state_reason = args[:enablement_state_reason] if args.key?(:enablement_state_reason)
          @last_enable_time = args[:last_enable_time] if args.key?(:last_enable_time)
        end
      end
      
      # A detailed representation of a Yum artifact.
      class YumArtifact
        include Google::Apis::Core::Hashable
      
        # Output only. Operating system architecture of the artifact.
        # Corresponds to the JSON property `architecture`
        # @return [String]
        attr_accessor :architecture
      
        # Output only. The Artifact Registry resource name of the artifact.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The yum package name of the artifact.
        # Corresponds to the JSON property `packageName`
        # @return [String]
        attr_accessor :package_name
      
        # Output only. An artifact is a binary or source package.
        # Corresponds to the JSON property `packageType`
        # @return [String]
        attr_accessor :package_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @architecture = args[:architecture] if args.key?(:architecture)
          @name = args[:name] if args.key?(:name)
          @package_name = args[:package_name] if args.key?(:package_name)
          @package_type = args[:package_type] if args.key?(:package_type)
        end
      end
      
      # Configuration for a Yum remote repository.
      class YumRepository
        include Google::Apis::Core::Hashable
      
        # Customer-specified publicly available remote repository.
        # Corresponds to the JSON property `customRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryCustomRepository]
        attr_accessor :custom_repository
      
        # Publicly available Yum repositories constructed from a common repository base
        # and a custom repository path.
        # Corresponds to the JSON property `publicRepository`
        # @return [Google::Apis::ArtifactregistryV1::GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepository]
        attr_accessor :public_repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @custom_repository = args[:custom_repository] if args.key?(:custom_repository)
          @public_repository = args[:public_repository] if args.key?(:public_repository)
        end
      end
    end
  end
end
