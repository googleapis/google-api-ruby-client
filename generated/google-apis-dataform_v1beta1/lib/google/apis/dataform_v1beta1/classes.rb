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
    module DataformV1beta1
      
      # Error table information, used to write error data into a BigQuery table.
      class ActionErrorTable
        include Google::Apis::Core::Hashable
      
        # Error table partition expiration in days. Only positive values are allowed.
        # Corresponds to the JSON property `retentionDays`
        # @return [Fixnum]
        attr_accessor :retention_days
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `target`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :target
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @retention_days = args[:retention_days] if args.key?(:retention_days)
          @target = args[:target] if args.key?(:target)
        end
      end
      
      # Load definition for incremental load modes
      class ActionIncrementalLoadMode
        include Google::Apis::Core::Hashable
      
        # Column name for incremental load modes
        # Corresponds to the JSON property `column`
        # @return [String]
        attr_accessor :column
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
        end
      end
      
      # Simplified load configuration for actions
      class ActionLoadConfig
        include Google::Apis::Core::Hashable
      
        # Simple load definition
        # Corresponds to the JSON property `append`
        # @return [Google::Apis::DataformV1beta1::ActionSimpleLoadMode]
        attr_accessor :append
      
        # Load definition for incremental load modes
        # Corresponds to the JSON property `maximum`
        # @return [Google::Apis::DataformV1beta1::ActionIncrementalLoadMode]
        attr_accessor :maximum
      
        # Simple load definition
        # Corresponds to the JSON property `replace`
        # @return [Google::Apis::DataformV1beta1::ActionSimpleLoadMode]
        attr_accessor :replace
      
        # Load definition for incremental load modes
        # Corresponds to the JSON property `unique`
        # @return [Google::Apis::DataformV1beta1::ActionIncrementalLoadMode]
        attr_accessor :unique
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @append = args[:append] if args.key?(:append)
          @maximum = args[:maximum] if args.key?(:maximum)
          @replace = args[:replace] if args.key?(:replace)
          @unique = args[:unique] if args.key?(:unique)
        end
      end
      
      # Simple load definition
      class ActionSimpleLoadMode
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Definition of a SQL Data Preparation
      class ActionSqlDefinition
        include Google::Apis::Core::Hashable
      
        # Error table information, used to write error data into a BigQuery table.
        # Corresponds to the JSON property `errorTable`
        # @return [Google::Apis::DataformV1beta1::ActionErrorTable]
        attr_accessor :error_table
      
        # Simplified load configuration for actions
        # Corresponds to the JSON property `loadConfig`
        # @return [Google::Apis::DataformV1beta1::ActionLoadConfig]
        attr_accessor :load_config
      
        # The SQL query representing the data preparation steps. Formatted as a Pipe SQL
        # query statement.
        # Corresponds to the JSON property `query`
        # @return [String]
        attr_accessor :query
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error_table = args[:error_table] if args.key?(:error_table)
          @load_config = args[:load_config] if args.key?(:load_config)
          @query = args[:query] if args.key?(:query)
        end
      end
      
      # Represents an assertion upon a SQL query which is required return zero rows.
      class Assertion
        include Google::Apis::Core::Hashable
      
        # A list of actions that this action depends on.
        # Corresponds to the JSON property `dependencyTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :dependency_targets
      
        # Whether this action is disabled (i.e. should not be run).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `parentAction`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :parent_action
      
        # Describes a relation and its columns.
        # Corresponds to the JSON property `relationDescriptor`
        # @return [Google::Apis::DataformV1beta1::RelationDescriptor]
        attr_accessor :relation_descriptor
      
        # The SELECT query which must return zero rows in order for this assertion to
        # succeed.
        # Corresponds to the JSON property `selectQuery`
        # @return [String]
        attr_accessor :select_query
      
        # Arbitrary, user-defined tags on this action.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dependency_targets = args[:dependency_targets] if args.key?(:dependency_targets)
          @disabled = args[:disabled] if args.key?(:disabled)
          @parent_action = args[:parent_action] if args.key?(:parent_action)
          @relation_descriptor = args[:relation_descriptor] if args.key?(:relation_descriptor)
          @select_query = args[:select_query] if args.key?(:select_query)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # Represents a workflow action that will run against BigQuery.
      class BigQueryAction
        include Google::Apis::Core::Hashable
      
        # Output only. The ID of the BigQuery job that executed the SQL in sql_script.
        # Only set once the job has started to run.
        # Corresponds to the JSON property `jobId`
        # @return [String]
        attr_accessor :job_id
      
        # Output only. The generated BigQuery SQL script that will be executed.
        # Corresponds to the JSON property `sqlScript`
        # @return [String]
        attr_accessor :sql_script
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @job_id = args[:job_id] if args.key?(:job_id)
          @sql_script = args[:sql_script] if args.key?(:sql_script)
        end
      end
      
      # Represents a BigQuery unit test.
      class BigQueryUnitTest
        include Google::Apis::Core::Hashable
      
        # A list of actions that this action depends on.
        # Corresponds to the JSON property `dependencyTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :dependency_targets
      
        # Whether this action is disabled (i.e. should not be run).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # The name of the unit test.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Expected output query to compare against the test query.
        # Corresponds to the JSON property `expectedOutputQuery`
        # @return [String]
        attr_accessor :expected_output_query
      
        # Arbitrary, user-defined tags on this action.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        # Test query to execute.
        # Corresponds to the JSON property `testQuery`
        # @return [String]
        attr_accessor :test_query
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dependency_targets = args[:dependency_targets] if args.key?(:dependency_targets)
          @disabled = args[:disabled] if args.key?(:disabled)
          @display_name = args[:display_name] if args.key?(:display_name)
          @expected_output_query = args[:expected_output_query] if args.key?(:expected_output_query)
          @tags = args[:tags] if args.key?(:tags)
          @test_query = args[:test_query] if args.key?(:test_query)
        end
      end
      
      # Represents a workflow action that will run a BigQuery unit test.
      class BigQueryUnitTestAction
        include Google::Apis::Core::Hashable
      
        # Output only. Job ID for the actual results.
        # Corresponds to the JSON property `actualResultsJobId`
        # @return [String]
        attr_accessor :actual_results_job_id
      
        # Output only. SQL script for the actual results.
        # Corresponds to the JSON property `actualResultsSqlScript`
        # @return [String]
        attr_accessor :actual_results_sql_script
      
        # Output only. Job ID for the expected results.
        # Corresponds to the JSON property `expectedResultsJobId`
        # @return [String]
        attr_accessor :expected_results_job_id
      
        # Output only. SQL script for the expected results.
        # Corresponds to the JSON property `expectedResultsSqlScript`
        # @return [String]
        attr_accessor :expected_results_sql_script
      
        # Output only. Total bytes billed for this action. Combined total for actual and
        # expected jobs.
        # Corresponds to the JSON property `totalBilledBytes`
        # @return [Fixnum]
        attr_accessor :total_billed_bytes
      
        # Output only. Total bytes processed for this action. Combined total for actual
        # and expected jobs.
        # Corresponds to the JSON property `totalProcessedBytes`
        # @return [Fixnum]
        attr_accessor :total_processed_bytes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @actual_results_job_id = args[:actual_results_job_id] if args.key?(:actual_results_job_id)
          @actual_results_sql_script = args[:actual_results_sql_script] if args.key?(:actual_results_sql_script)
          @expected_results_job_id = args[:expected_results_job_id] if args.key?(:expected_results_job_id)
          @expected_results_sql_script = args[:expected_results_sql_script] if args.key?(:expected_results_sql_script)
          @total_billed_bytes = args[:total_billed_bytes] if args.key?(:total_billed_bytes)
          @total_processed_bytes = args[:total_processed_bytes] if args.key?(:total_processed_bytes)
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
        # @return [Google::Apis::DataformV1beta1::Expr]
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
      
      # Contains metadata about a branch.
      class BranchMetadata
        include Google::Apis::Core::Hashable
      
        # The branch name.
        # Corresponds to the JSON property `branchName`
        # @return [String]
        attr_accessor :branch_name
      
        # Represents a single commit log.
        # Corresponds to the JSON property `lastCommit`
        # @return [Google::Apis::DataformV1beta1::CommitLogEntry]
        attr_accessor :last_commit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @branch_name = args[:branch_name] if args.key?(:branch_name)
          @last_commit = args[:last_commit] if args.key?(:last_commit)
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
      
      # `CancelWorkflowInvocation` request message.
      class CancelWorkflowInvocationRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `CancelWorkflowInvocation` response message.
      class CancelWorkflowInvocationResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `CheckoutWorkspaceBranch` request message.
      class CheckoutWorkspaceBranchRequest
        include Google::Apis::Core::Hashable
      
        # Required. The name of the branch in the Git repository to which the workspace
        # should be checked out.
        # Corresponds to the JSON property `branch`
        # @return [String]
        attr_accessor :branch
      
        # Optional. If set to true and the branch does not exist, it will be created.
        # Otherwise, an error will be thrown.
        # Corresponds to the JSON property `createIfNotExists`
        # @return [Boolean]
        attr_accessor :create_if_not_exists
        alias_method :create_if_not_exists?, :create_if_not_exists
      
        # Optional. The name of the branch in the Git repository from which the new
        # branch should be created. If left unset, the workspace's current branch name
        # will be used. Accepts only branch names from FetchWorkspaceBranches response,
        # and can only be set if `create_if_not_exists` is true. Oherwise, an error will
        # be thrown.
        # Corresponds to the JSON property `sourceBranch`
        # @return [String]
        attr_accessor :source_branch
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @branch = args[:branch] if args.key?(:branch)
          @create_if_not_exists = args[:create_if_not_exists] if args.key?(:create_if_not_exists)
          @source_branch = args[:source_branch] if args.key?(:source_branch)
        end
      end
      
      # Configures various aspects of Dataform code compilation.
      class CodeCompilationConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The default schema (BigQuery dataset ID) for assertions.
        # Corresponds to the JSON property `assertionSchema`
        # @return [String]
        attr_accessor :assertion_schema
      
        # Optional. The prefix to prepend to built-in assertion names.
        # Corresponds to the JSON property `builtinAssertionNamePrefix`
        # @return [String]
        attr_accessor :builtin_assertion_name_prefix
      
        # Optional. The suffix that should be appended to all database (Google Cloud
        # project ID) names.
        # Corresponds to the JSON property `databaseSuffix`
        # @return [String]
        attr_accessor :database_suffix
      
        # Optional. The default database (Google Cloud project ID).
        # Corresponds to the JSON property `defaultDatabase`
        # @return [String]
        attr_accessor :default_database
      
        # Optional. The default BigQuery location to use. Defaults to "US". See the
        # BigQuery docs for a full list of locations: https://cloud.google.com/bigquery/
        # docs/locations.
        # Corresponds to the JSON property `defaultLocation`
        # @return [String]
        attr_accessor :default_location
      
        # Configures various aspects of Dataform notebook runtime.
        # Corresponds to the JSON property `defaultNotebookRuntimeOptions`
        # @return [Google::Apis::DataformV1beta1::NotebookRuntimeOptions]
        attr_accessor :default_notebook_runtime_options
      
        # Optional. The default schema (BigQuery dataset ID).
        # Corresponds to the JSON property `defaultSchema`
        # @return [String]
        attr_accessor :default_schema
      
        # Output only. Whether OpenLineage events are emitted for actions in this
        # workflow. Reflects the `lineage.enabled` setting from `workflow_settings.yaml`.
        # Corresponds to the JSON property `lineageEnabled`
        # @return [Boolean]
        attr_accessor :lineage_enabled
        alias_method :lineage_enabled?, :lineage_enabled
      
        # Defines the pipeline type and path within the Git repository.
        # Corresponds to the JSON property `pipelineConfig`
        # @return [Google::Apis::DataformV1beta1::PipelineConfig]
        attr_accessor :pipeline_config
      
        # Optional. The suffix that should be appended to all schema (BigQuery dataset
        # ID) names.
        # Corresponds to the JSON property `schemaSuffix`
        # @return [String]
        attr_accessor :schema_suffix
      
        # Optional. The prefix that should be prepended to all table names.
        # Corresponds to the JSON property `tablePrefix`
        # @return [String]
        attr_accessor :table_prefix
      
        # Optional. User-defined variables that are made available to project code
        # during compilation.
        # Corresponds to the JSON property `vars`
        # @return [Hash<String,String>]
        attr_accessor :vars
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @assertion_schema = args[:assertion_schema] if args.key?(:assertion_schema)
          @builtin_assertion_name_prefix = args[:builtin_assertion_name_prefix] if args.key?(:builtin_assertion_name_prefix)
          @database_suffix = args[:database_suffix] if args.key?(:database_suffix)
          @default_database = args[:default_database] if args.key?(:default_database)
          @default_location = args[:default_location] if args.key?(:default_location)
          @default_notebook_runtime_options = args[:default_notebook_runtime_options] if args.key?(:default_notebook_runtime_options)
          @default_schema = args[:default_schema] if args.key?(:default_schema)
          @lineage_enabled = args[:lineage_enabled] if args.key?(:lineage_enabled)
          @pipeline_config = args[:pipeline_config] if args.key?(:pipeline_config)
          @schema_suffix = args[:schema_suffix] if args.key?(:schema_suffix)
          @table_prefix = args[:table_prefix] if args.key?(:table_prefix)
          @vars = args[:vars] if args.key?(:vars)
        end
      end
      
      # Describes a column.
      class ColumnDescriptor
        include Google::Apis::Core::Hashable
      
        # A list of BigQuery policy tags that will be applied to the column.
        # Corresponds to the JSON property `bigqueryPolicyTags`
        # @return [Array<String>]
        attr_accessor :bigquery_policy_tags
      
        # A textual description of the column.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # The identifier for the column. Each entry in `path` represents one level of
        # nesting.
        # Corresponds to the JSON property `path`
        # @return [Array<String>]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bigquery_policy_tags = args[:bigquery_policy_tags] if args.key?(:bigquery_policy_tags)
          @description = args[:description] if args.key?(:description)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # Represents the author of a Git commit.
      class CommitAuthor
        include Google::Apis::Core::Hashable
      
        # Required. The commit author's email address.
        # Corresponds to the JSON property `emailAddress`
        # @return [String]
        attr_accessor :email_address
      
        # Required. The commit author's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @email_address = args[:email_address] if args.key?(:email_address)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Represents a single commit log.
      class CommitLogEntry
        include Google::Apis::Core::Hashable
      
        # Represents the author of a Git commit.
        # Corresponds to the JSON property `author`
        # @return [Google::Apis::DataformV1beta1::CommitAuthor]
        attr_accessor :author
      
        # The commit message for this commit log entry.
        # Corresponds to the JSON property `commitMessage`
        # @return [String]
        attr_accessor :commit_message
      
        # The commit SHA for this commit log entry.
        # Corresponds to the JSON property `commitSha`
        # @return [String]
        attr_accessor :commit_sha
      
        # Commit timestamp.
        # Corresponds to the JSON property `commitTime`
        # @return [String]
        attr_accessor :commit_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @author = args[:author] if args.key?(:author)
          @commit_message = args[:commit_message] if args.key?(:commit_message)
          @commit_sha = args[:commit_sha] if args.key?(:commit_sha)
          @commit_time = args[:commit_time] if args.key?(:commit_time)
        end
      end
      
      # Represents a Dataform Git commit.
      class CommitMetadata
        include Google::Apis::Core::Hashable
      
        # Represents the author of a Git commit.
        # Corresponds to the JSON property `author`
        # @return [Google::Apis::DataformV1beta1::CommitAuthor]
        attr_accessor :author
      
        # Optional. The commit's message.
        # Corresponds to the JSON property `commitMessage`
        # @return [String]
        attr_accessor :commit_message
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @author = args[:author] if args.key?(:author)
          @commit_message = args[:commit_message] if args.key?(:commit_message)
        end
      end
      
      # `CommitRepositoryChanges` request message.
      class CommitRepositoryChangesRequest
        include Google::Apis::Core::Hashable
      
        # Represents a Dataform Git commit.
        # Corresponds to the JSON property `commitMetadata`
        # @return [Google::Apis::DataformV1beta1::CommitMetadata]
        attr_accessor :commit_metadata
      
        # Optional. A map to the path of the file to the operation. The path is the full
        # file path including filename, from repository root.
        # Corresponds to the JSON property `fileOperations`
        # @return [Hash<String,Google::Apis::DataformV1beta1::FileOperation>]
        attr_accessor :file_operations
      
        # Optional. The commit SHA which must be the repository's current HEAD before
        # applying this commit; otherwise this request will fail. If unset, no
        # validation on the current HEAD commit SHA is performed.
        # Corresponds to the JSON property `requiredHeadCommitSha`
        # @return [String]
        attr_accessor :required_head_commit_sha
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @commit_metadata = args[:commit_metadata] if args.key?(:commit_metadata)
          @file_operations = args[:file_operations] if args.key?(:file_operations)
          @required_head_commit_sha = args[:required_head_commit_sha] if args.key?(:required_head_commit_sha)
        end
      end
      
      # `CommitRepositoryChanges` response message.
      class CommitRepositoryChangesResponse
        include Google::Apis::Core::Hashable
      
        # The commit SHA of the current commit.
        # Corresponds to the JSON property `commitSha`
        # @return [String]
        attr_accessor :commit_sha
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @commit_sha = args[:commit_sha] if args.key?(:commit_sha)
        end
      end
      
      # `CommitWorkspaceChanges` request message.
      class CommitWorkspaceChangesRequest
        include Google::Apis::Core::Hashable
      
        # Represents the author of a Git commit.
        # Corresponds to the JSON property `author`
        # @return [Google::Apis::DataformV1beta1::CommitAuthor]
        attr_accessor :author
      
        # Optional. The commit's message.
        # Corresponds to the JSON property `commitMessage`
        # @return [String]
        attr_accessor :commit_message
      
        # Optional. Full file paths to commit including filename, rooted at workspace
        # root. If left empty, all files will be committed.
        # Corresponds to the JSON property `paths`
        # @return [Array<String>]
        attr_accessor :paths
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @author = args[:author] if args.key?(:author)
          @commit_message = args[:commit_message] if args.key?(:commit_message)
          @paths = args[:paths] if args.key?(:paths)
        end
      end
      
      # `CommitWorkspaceChanges` response message.
      class CommitWorkspaceChangesResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # An error encountered when attempting to compile a Dataform project.
      class CompilationError
        include Google::Apis::Core::Hashable
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `actionTarget`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :action_target
      
        # Output only. The error's top level message.
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        # Output only. The path of the file where this error occurred, if available,
        # relative to the project root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        # Output only. The error's full stack trace.
        # Corresponds to the JSON property `stack`
        # @return [String]
        attr_accessor :stack
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @action_target = args[:action_target] if args.key?(:action_target)
          @message = args[:message] if args.key?(:message)
          @path = args[:path] if args.key?(:path)
          @stack = args[:stack] if args.key?(:stack)
        end
      end
      
      # Represents the result of compiling a Dataform project.
      class CompilationResult
        include Google::Apis::Core::Hashable
      
        # Configures various aspects of Dataform code compilation.
        # Corresponds to the JSON property `codeCompilationConfig`
        # @return [Google::Apis::DataformV1beta1::CodeCompilationConfig]
        attr_accessor :code_compilation_config
      
        # Output only. Errors encountered during project compilation.
        # Corresponds to the JSON property `compilationErrors`
        # @return [Array<Google::Apis::DataformV1beta1::CompilationError>]
        attr_accessor :compilation_errors
      
        # Output only. The timestamp of when the compilation result was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Describes encryption state of a resource.
        # Corresponds to the JSON property `dataEncryptionState`
        # @return [Google::Apis::DataformV1beta1::DataEncryptionState]
        attr_accessor :data_encryption_state
      
        # Output only. The version of `@dataform/core` that was used for compilation.
        # Corresponds to the JSON property `dataformCoreVersion`
        # @return [String]
        attr_accessor :dataform_core_version
      
        # Metadata about a repository snapshot stored in Google Cloud Storage.
        # Corresponds to the JSON property `gcsRepositorySnapshotMetadata`
        # @return [Google::Apis::DataformV1beta1::GcsRepositorySnapshotMetadata]
        attr_accessor :gcs_repository_snapshot_metadata
      
        # Immutable. Git commit/tag/branch name at which the repository should be
        # compiled. Must exist in the remote repository. Examples: - a commit SHA: `
        # 12ade345` - a tag: `tag1` - a branch name: `branch1`
        # Corresponds to the JSON property `gitCommitish`
        # @return [String]
        attr_accessor :git_commitish
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Output only. The compilation result's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Metadata used to identify if a resource is user scoped.
        # Corresponds to the JSON property `privateResourceMetadata`
        # @return [Google::Apis::DataformV1beta1::PrivateResourceMetadata]
        attr_accessor :private_resource_metadata
      
        # Immutable. The name of the release config to compile. Must be in the format `
        # projects/*/locations/*/repositories/*/releaseConfigs/*`.
        # Corresponds to the JSON property `releaseConfig`
        # @return [String]
        attr_accessor :release_config
      
        # Output only. The fully resolved Git commit SHA of the code that was compiled.
        # Not set for compilation results whose source is a workspace.
        # Corresponds to the JSON property `resolvedGitCommitSha`
        # @return [String]
        attr_accessor :resolved_git_commit_sha
      
        # Immutable. The name of the workspace to compile. Must be in the format `
        # projects/*/locations/*/repositories/*/workspaces/*`.
        # Corresponds to the JSON property `workspace`
        # @return [String]
        attr_accessor :workspace
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code_compilation_config = args[:code_compilation_config] if args.key?(:code_compilation_config)
          @compilation_errors = args[:compilation_errors] if args.key?(:compilation_errors)
          @create_time = args[:create_time] if args.key?(:create_time)
          @data_encryption_state = args[:data_encryption_state] if args.key?(:data_encryption_state)
          @dataform_core_version = args[:dataform_core_version] if args.key?(:dataform_core_version)
          @gcs_repository_snapshot_metadata = args[:gcs_repository_snapshot_metadata] if args.key?(:gcs_repository_snapshot_metadata)
          @git_commitish = args[:git_commitish] if args.key?(:git_commitish)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @name = args[:name] if args.key?(:name)
          @private_resource_metadata = args[:private_resource_metadata] if args.key?(:private_resource_metadata)
          @release_config = args[:release_config] if args.key?(:release_config)
          @resolved_git_commit_sha = args[:resolved_git_commit_sha] if args.key?(:resolved_git_commit_sha)
          @workspace = args[:workspace] if args.key?(:workspace)
        end
      end
      
      # Represents a single Dataform action in a compilation result.
      class CompilationResultAction
        include Google::Apis::Core::Hashable
      
        # Represents an assertion upon a SQL query which is required return zero rows.
        # Corresponds to the JSON property `assertion`
        # @return [Google::Apis::DataformV1beta1::Assertion]
        attr_accessor :assertion
      
        # Represents a BigQuery unit test.
        # Corresponds to the JSON property `bigqueryUnitTest`
        # @return [Google::Apis::DataformV1beta1::BigQueryUnitTest]
        attr_accessor :bigquery_unit_test
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `canonicalTarget`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :canonical_target
      
        # Defines a compiled Data Preparation entity
        # Corresponds to the JSON property `dataPreparation`
        # @return [Google::Apis::DataformV1beta1::DataPreparation]
        attr_accessor :data_preparation
      
        # Represents a relation which is not managed by Dataform but which may be
        # referenced by Dataform actions.
        # Corresponds to the JSON property `declaration`
        # @return [Google::Apis::DataformV1beta1::Declaration]
        attr_accessor :declaration
      
        # The full path including filename in which this action is located, relative to
        # the workspace root.
        # Corresponds to the JSON property `filePath`
        # @return [String]
        attr_accessor :file_path
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Represents a notebook.
        # Corresponds to the JSON property `notebook`
        # @return [Google::Apis::DataformV1beta1::Notebook]
        attr_accessor :notebook
      
        # Represents a list of arbitrary database operations.
        # Corresponds to the JSON property `operations`
        # @return [Google::Apis::DataformV1beta1::Operations]
        attr_accessor :operations
      
        # Represents a BigQuery property graph action. Defines a graph schema over one
        # or more source tables (node tables) joined by relationship tables (edge tables)
        # , rendered as a CREATE PROPERTY GRAPH DDL statement.
        # Corresponds to the JSON property `propertyGraph`
        # @return [Google::Apis::DataformV1beta1::PropertyGraph]
        attr_accessor :property_graph
      
        # Represents a database relation.
        # Corresponds to the JSON property `relation`
        # @return [Google::Apis::DataformV1beta1::Relation]
        attr_accessor :relation
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `target`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :target
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @assertion = args[:assertion] if args.key?(:assertion)
          @bigquery_unit_test = args[:bigquery_unit_test] if args.key?(:bigquery_unit_test)
          @canonical_target = args[:canonical_target] if args.key?(:canonical_target)
          @data_preparation = args[:data_preparation] if args.key?(:data_preparation)
          @declaration = args[:declaration] if args.key?(:declaration)
          @file_path = args[:file_path] if args.key?(:file_path)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @notebook = args[:notebook] if args.key?(:notebook)
          @operations = args[:operations] if args.key?(:operations)
          @property_graph = args[:property_graph] if args.key?(:property_graph)
          @relation = args[:relation] if args.key?(:relation)
          @target = args[:target] if args.key?(:target)
        end
      end
      
      # `ComputeRepositoryAccessTokenStatus` response message.
      class ComputeRepositoryAccessTokenStatusResponse
        include Google::Apis::Core::Hashable
      
        # Indicates the status of the Git access token.
        # Corresponds to the JSON property `tokenStatus`
        # @return [String]
        attr_accessor :token_status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @token_status = args[:token_status] if args.key?(:token_status)
        end
      end
      
      # Config for all repositories in a given project and location.
      class Config
        include Google::Apis::Core::Hashable
      
        # Optional. The default KMS key that is used if no encryption key is provided
        # when a repository is created.
        # Corresponds to the JSON property `defaultKmsKeyName`
        # @return [String]
        attr_accessor :default_kms_key_name
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Identifier. The config name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @default_kms_key_name = args[:default_kms_key_name] if args.key?(:default_kms_key_name)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @name = args[:name] if args.key?(:name)
        end
      end
      
      # Describes encryption state of a resource.
      class DataEncryptionState
        include Google::Apis::Core::Hashable
      
        # Required. The KMS key version name with which data of a resource is encrypted.
        # Corresponds to the JSON property `kmsKeyVersionName`
        # @return [String]
        attr_accessor :kms_key_version_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @kms_key_version_name = args[:kms_key_version_name] if args.key?(:kms_key_version_name)
        end
      end
      
      # Defines a compiled Data Preparation entity
      class DataPreparation
        include Google::Apis::Core::Hashable
      
        # Definition of a SQL Data Preparation
        # Corresponds to the JSON property `contentsSql`
        # @return [Google::Apis::DataformV1beta1::SqlDefinition]
        attr_accessor :contents_sql
      
        # The data preparation definition, stored as a YAML string.
        # Corresponds to the JSON property `contentsYaml`
        # @return [String]
        attr_accessor :contents_yaml
      
        # A list of actions that this action depends on.
        # Corresponds to the JSON property `dependencyTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :dependency_targets
      
        # Whether this action is disabled (i.e. should not be run).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Arbitrary, user-defined tags on this action.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contents_sql = args[:contents_sql] if args.key?(:contents_sql)
          @contents_yaml = args[:contents_yaml] if args.key?(:contents_yaml)
          @dependency_targets = args[:dependency_targets] if args.key?(:dependency_targets)
          @disabled = args[:disabled] if args.key?(:disabled)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # Represents a workflow action that will run a Data Preparation.
      class DataPreparationAction
        include Google::Apis::Core::Hashable
      
        # Definition of a SQL Data Preparation
        # Corresponds to the JSON property `contentsSql`
        # @return [Google::Apis::DataformV1beta1::ActionSqlDefinition]
        attr_accessor :contents_sql
      
        # Output only. YAML representing the contents of the data preparation. Can be
        # used to show the customer what the input was to their workflow.
        # Corresponds to the JSON property `contentsYaml`
        # @return [String]
        attr_accessor :contents_yaml
      
        # Output only. The generated BigQuery SQL script that will be executed. For
        # reference only.
        # Corresponds to the JSON property `generatedSql`
        # @return [String]
        attr_accessor :generated_sql
      
        # Output only. The ID of the BigQuery job that executed the SQL in sql_script.
        # Only set once the job has started to run.
        # Corresponds to the JSON property `jobId`
        # @return [String]
        attr_accessor :job_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contents_sql = args[:contents_sql] if args.key?(:contents_sql)
          @contents_yaml = args[:contents_yaml] if args.key?(:contents_yaml)
          @generated_sql = args[:generated_sql] if args.key?(:generated_sql)
          @job_id = args[:job_id] if args.key?(:job_id)
        end
      end
      
      # Represents a relation which is not managed by Dataform but which may be
      # referenced by Dataform actions.
      class Declaration
        include Google::Apis::Core::Hashable
      
        # Describes a relation and its columns.
        # Corresponds to the JSON property `relationDescriptor`
        # @return [Google::Apis::DataformV1beta1::RelationDescriptor]
        attr_accessor :relation_descriptor
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @relation_descriptor = args[:relation_descriptor] if args.key?(:relation_descriptor)
        end
      end
      
      # `DeleteBranch` request message.
      class DeleteBranchRequest
        include Google::Apis::Core::Hashable
      
        # Required. The name of the branch in the Git repository to delete.
        # Corresponds to the JSON property `branch`
        # @return [String]
        attr_accessor :branch
      
        # Optional. If set to true, any non-pushed commits on the branch will be deleted.
        # Upstream branch name will be the same as the branch to delete.
        # Corresponds to the JSON property `force`
        # @return [Boolean]
        attr_accessor :force
        alias_method :force?, :force
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @branch = args[:branch] if args.key?(:branch)
          @force = args[:force] if args.key?(:force)
        end
      end
      
      # `DeleteBranch` response message.
      class DeleteBranchResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents the delete file operation.
      class DeleteFile
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `DeleteFolderTree` request message.
      class DeleteFolderTreeRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If `false` (default): The operation will fail if any Repository
        # within the folder hierarchy has associated Release Configs or Workflow Configs.
        # If `true`: The operation will attempt to delete everything, including any
        # Release Configs and Workflow Configs linked to Repositories within the folder
        # hierarchy. This permanently removes schedules and resources.
        # Corresponds to the JSON property `force`
        # @return [Boolean]
        attr_accessor :force
        alias_method :force?, :force
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @force = args[:force] if args.key?(:force)
        end
      end
      
      # `DeleteRepositoryLongRunning` request message.
      class DeleteRepositoryLongRunningRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If set to true, child resources of this repository (compilation
        # results and workflow invocations) will also be deleted. Otherwise, the request
        # will only succeed if the repository has no child resources. **Note:** *This
        # flag doesn't support deletion of workspaces, release configs or workflow
        # configs. If any of such resources exists in the repository, the request will
        # fail.*
        # Corresponds to the JSON property `force`
        # @return [Boolean]
        attr_accessor :force
        alias_method :force?, :force
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @force = args[:force] if args.key?(:force)
        end
      end
      
      # `DeleteTeamFolderTree` request message.
      class DeleteTeamFolderTreeRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If `false` (default): The operation will fail if any Repository
        # within the folder hierarchy has associated Release Configs or Workflow Configs.
        # If `true`: The operation will attempt to delete everything, including any
        # Release Configs and Workflow Configs linked to Repositories within the folder
        # hierarchy. This permanently removes schedules and resources.
        # Corresponds to the JSON property `force`
        # @return [Boolean]
        attr_accessor :force
        alias_method :force?, :force
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @force = args[:force] if args.key?(:force)
        end
      end
      
      # Represents a single entry in a directory.
      class DirectoryEntry
        include Google::Apis::Core::Hashable
      
        # A child directory in the directory. The path is returned including the full
        # folder structure from the root.
        # Corresponds to the JSON property `directory`
        # @return [String]
        attr_accessor :directory
      
        # A file in the directory. The path is returned including the full folder
        # structure from the root.
        # Corresponds to the JSON property `file`
        # @return [String]
        attr_accessor :file
      
        # Represents metadata for a single entry in a filesystem.
        # Corresponds to the JSON property `metadata`
        # @return [Google::Apis::DataformV1beta1::FilesystemEntryMetadata]
        attr_accessor :metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @directory = args[:directory] if args.key?(:directory)
          @file = args[:file] if args.key?(:file)
          @metadata = args[:metadata] if args.key?(:metadata)
        end
      end
      
      # Client-facing representation of a directory entry in search results.
      class DirectorySearchResult
        include Google::Apis::Core::Hashable
      
        # File system path relative to the workspace root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @path = args[:path] if args.key?(:path)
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
      
      # Includes configuration options for repository end user authentication.
      class EndUserAuthConfig
        include Google::Apis::Core::Hashable
      
        # OAuth configuration for end user authentication.
        # Corresponds to the JSON property `oauthConfig`
        # @return [Google::Apis::DataformV1beta1::OAuthConfig]
        attr_accessor :oauth_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @oauth_config = args[:oauth_config] if args.key?(:oauth_config)
        end
      end
      
      # Includes configuration options for end user authentication.
      class EndUserAuthenticationConfig
        include Google::Apis::Core::Hashable
      
        # OAuth configuration for end user authentication.
        # Corresponds to the JSON property `oauthConfig`
        # @return [Google::Apis::DataformV1beta1::OAuthConfig]
        attr_accessor :oauth_config
      
        # Output only. Email address of the user to run workflow invocations under.
        # Corresponds to the JSON property `userEmail`
        # @return [String]
        attr_accessor :user_email
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @oauth_config = args[:oauth_config] if args.key?(:oauth_config)
          @user_email = args[:user_email] if args.key?(:user_email)
        end
      end
      
      # Error table information, used to write error data into a BigQuery table.
      class ErrorTable
        include Google::Apis::Core::Hashable
      
        # Error table partition expiration in days. Only positive values are allowed.
        # Corresponds to the JSON property `retentionDays`
        # @return [Fixnum]
        attr_accessor :retention_days
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `target`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :target
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @retention_days = args[:retention_days] if args.key?(:retention_days)
          @target = args[:target] if args.key?(:target)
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
      
      # Response message for `FetchCurrentWorkspaceBranch` method.
      class FetchCurrentWorkspaceBranchResponse
        include Google::Apis::Core::Hashable
      
        # The name of the current branch for the workspace.
        # Corresponds to the JSON property `branchName`
        # @return [String]
        attr_accessor :branch_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @branch_name = args[:branch_name] if args.key?(:branch_name)
        end
      end
      
      # `FetchFileDiff` response message.
      class FetchFileDiffResponse
        include Google::Apis::Core::Hashable
      
        # The raw formatted Git diff for the file.
        # Corresponds to the JSON property `formattedDiff`
        # @return [String]
        attr_accessor :formatted_diff
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @formatted_diff = args[:formatted_diff] if args.key?(:formatted_diff)
        end
      end
      
      # `FetchFileGitStatuses` response message.
      class FetchFileGitStatusesResponse
        include Google::Apis::Core::Hashable
      
        # A list of all files which have uncommitted Git changes. There will only be a
        # single entry for any given file.
        # Corresponds to the JSON property `uncommittedFileChanges`
        # @return [Array<Google::Apis::DataformV1beta1::UncommittedFileChange>]
        attr_accessor :uncommitted_file_changes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @uncommitted_file_changes = args[:uncommitted_file_changes] if args.key?(:uncommitted_file_changes)
        end
      end
      
      # `FetchGitAheadBehind` response message.
      class FetchGitAheadBehindResponse
        include Google::Apis::Core::Hashable
      
        # The number of commits in the remote branch that are not in the workspace.
        # Corresponds to the JSON property `commitsAhead`
        # @return [Fixnum]
        attr_accessor :commits_ahead
      
        # The number of commits in the workspace that are not in the remote branch.
        # Corresponds to the JSON property `commitsBehind`
        # @return [Fixnum]
        attr_accessor :commits_behind
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @commits_ahead = args[:commits_ahead] if args.key?(:commits_ahead)
          @commits_behind = args[:commits_behind] if args.key?(:commits_behind)
        end
      end
      
      # `FetchRemoteBranches` response message.
      class FetchRemoteBranchesResponse
        include Google::Apis::Core::Hashable
      
        # The remote repository's branch names.
        # Corresponds to the JSON property `branches`
        # @return [Array<String>]
        attr_accessor :branches
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @branches = args[:branches] if args.key?(:branches)
        end
      end
      
      # `FetchRepositoryHistory` response message.
      class FetchRepositoryHistoryResponse
        include Google::Apis::Core::Hashable
      
        # A list of commit logs, ordered by 'git log' default order.
        # Corresponds to the JSON property `commits`
        # @return [Array<Google::Apis::DataformV1beta1::CommitLogEntry>]
        attr_accessor :commits
      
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
          @commits = args[:commits] if args.key?(:commits)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # Response message for `FetchWorkspaceBranches` method.
      class FetchWorkspaceBranchesResponse
        include Google::Apis::Core::Hashable
      
        # The branches in the workspace.
        # Corresponds to the JSON property `branches`
        # @return [Array<Google::Apis::DataformV1beta1::BranchMetadata>]
        attr_accessor :branches
      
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
          @branches = args[:branches] if args.key?(:branches)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # `FetchWorkspaceHistory` response message.
      class FetchWorkspaceHistoryResponse
        include Google::Apis::Core::Hashable
      
        # A list of commit logs, ordered by 'git log' default order.
        # Corresponds to the JSON property `commits`
        # @return [Array<Google::Apis::DataformV1beta1::CommitLogEntry>]
        attr_accessor :commits
      
        # Optional. A token, which can be sent as `page_token` to retrieve the next page.
        # If this field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Whether this response reaches the shallow boundary of the repository.
        # Corresponds to the JSON property `reachesShallowBoundary`
        # @return [Boolean]
        attr_accessor :reaches_shallow_boundary
        alias_method :reaches_shallow_boundary?, :reaches_shallow_boundary
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @commits = args[:commits] if args.key?(:commits)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @reaches_shallow_boundary = args[:reaches_shallow_boundary] if args.key?(:reaches_shallow_boundary)
        end
      end
      
      # Represents a single file operation to the repository.
      class FileOperation
        include Google::Apis::Core::Hashable
      
        # Represents the delete file operation.
        # Corresponds to the JSON property `deleteFile`
        # @return [Google::Apis::DataformV1beta1::DeleteFile]
        attr_accessor :delete_file
      
        # Represents the write file operation (for files added or modified).
        # Corresponds to the JSON property `writeFile`
        # @return [Google::Apis::DataformV1beta1::WriteFile]
        attr_accessor :write_file
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @delete_file = args[:delete_file] if args.key?(:delete_file)
          @write_file = args[:write_file] if args.key?(:write_file)
        end
      end
      
      # Client-facing representation of a file entry in search results.
      class FileSearchResult
        include Google::Apis::Core::Hashable
      
        # File system path relative to the file tree root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # Represents metadata for a single entry in a filesystem.
      class FilesystemEntryMetadata
        include Google::Apis::Core::Hashable
      
        # Output only. Provides the size of the entry in bytes. For directories, this
        # will be 0.
        # Corresponds to the JSON property `sizeBytes`
        # @return [Fixnum]
        attr_accessor :size_bytes
      
        # Output only. Represents the time of the last modification of the entry.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @size_bytes = args[:size_bytes] if args.key?(:size_bytes)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Represents a Dataform Folder. This is a resource that is used to organize
      # Files and other Folders and provide hierarchical access controls.
      class Folder
        include Google::Apis::Core::Hashable
      
        # Optional. The containing Folder resource name. This should take the format:
        # projects/`project`/locations/`location`/folders/`folder`, projects/`project`/
        # locations/`location`/teamFolders/`teamFolder`, or just "" if this is a root
        # Folder. This field can only be updated through MoveFolder.
        # Corresponds to the JSON property `containingFolder`
        # @return [String]
        attr_accessor :containing_folder
      
        # Output only. The timestamp of when the Folder was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. The IAM principal identifier of the creator of the Folder.
        # Corresponds to the JSON property `creatorIamPrincipal`
        # @return [String]
        attr_accessor :creator_iam_principal
      
        # Required. The Folder's user-friendly name.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Identifier. The Folder's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The resource name of the TeamFolder that this Folder is
        # associated with. This should take the format: projects/`project`/locations/`
        # location`/teamFolders/`teamFolder`. If this is not set, the Folder is not
        # associated with a TeamFolder and is a UserFolder.
        # Corresponds to the JSON property `teamFolderName`
        # @return [String]
        attr_accessor :team_folder_name
      
        # Output only. The timestamp of when the Folder was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @containing_folder = args[:containing_folder] if args.key?(:containing_folder)
          @create_time = args[:create_time] if args.key?(:create_time)
          @creator_iam_principal = args[:creator_iam_principal] if args.key?(:creator_iam_principal)
          @display_name = args[:display_name] if args.key?(:display_name)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @name = args[:name] if args.key?(:name)
          @team_folder_name = args[:team_folder_name] if args.key?(:team_folder_name)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Represents a single content entry.
      class FolderContentsEntry
        include Google::Apis::Core::Hashable
      
        # Represents a Dataform Folder. This is a resource that is used to organize
        # Files and other Folders and provide hierarchical access controls.
        # Corresponds to the JSON property `folder`
        # @return [Google::Apis::DataformV1beta1::Folder]
        attr_accessor :folder
      
        # Represents a Dataform Git repository.
        # Corresponds to the JSON property `repository`
        # @return [Google::Apis::DataformV1beta1::Repository]
        attr_accessor :repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @folder = args[:folder] if args.key?(:folder)
          @repository = args[:repository] if args.key?(:repository)
        end
      end
      
      # Configures the destination for a repository snapshot.
      class GcsRepositorySnapshotDestination
        include Google::Apis::Core::Hashable
      
        # Optional. The Google Cloud Storage destination to upload the repository
        # snapshot to. Format: `gs://bucket-name/path/`.
        # Corresponds to the JSON property `repositorySnapshotUri`
        # @return [String]
        attr_accessor :repository_snapshot_uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @repository_snapshot_uri = args[:repository_snapshot_uri] if args.key?(:repository_snapshot_uri)
        end
      end
      
      # Metadata about a repository snapshot stored in Google Cloud Storage.
      class GcsRepositorySnapshotMetadata
        include Google::Apis::Core::Hashable
      
        # Output only. The crc32c checksum of the repository snapshot, big-endian base64
        # encoded.
        # Corresponds to the JSON property `crc32cChecksum`
        # @return [String]
        attr_accessor :crc32c_checksum
      
        # Output only. The generation number of the Cloud Storage object. See https://
        # cloud.google.com/storage/docs/metadata#generation-number.
        # Corresponds to the JSON property `generation`
        # @return [Fixnum]
        attr_accessor :generation
      
        # Output only. The Google Cloud Storage URI of the repository snapshot.
        # Corresponds to the JSON property `repositorySnapshotUri`
        # @return [String]
        attr_accessor :repository_snapshot_uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @crc32c_checksum = args[:crc32c_checksum] if args.key?(:crc32c_checksum)
          @generation = args[:generation] if args.key?(:generation)
          @repository_snapshot_uri = args[:repository_snapshot_uri] if args.key?(:repository_snapshot_uri)
        end
      end
      
      # Controls Git remote configuration for a repository.
      class GitRemoteSettings
        include Google::Apis::Core::Hashable
      
        # Optional. Resource name for the Account Connector used for personal
        # authentication. Must be in the format `projects/*/locations/*/
        # accountConnectors/*`
        # Corresponds to the JSON property `accountConnector`
        # @return [String]
        attr_accessor :account_connector
      
        # Optional. The name of the Secret Manager secret version to use as an
        # authentication token for Git operations. Must be in the format `projects/*/
        # secrets/*/versions/*`.
        # Corresponds to the JSON property `authenticationTokenSecretVersion`
        # @return [String]
        attr_accessor :authentication_token_secret_version
      
        # Optional. The Git remote's default branch name. If not set, `main` will be
        # used.
        # Corresponds to the JSON property `defaultBranch`
        # @return [String]
        attr_accessor :default_branch
      
        # Output only. The Git remote's effective default branch name. This is the
        # default branch name of the Git remote if it is set, otherwise it is `main`.
        # Corresponds to the JSON property `effectiveDefaultBranch`
        # @return [String]
        attr_accessor :effective_default_branch
      
        # Optional. Resource name for the `GitRepositoryLink` used for machine
        # credentials. Must be in the format `projects/*/locations/*/connections/*/
        # gitRepositoryLinks/*`
        # Corresponds to the JSON property `gitRepositoryLink`
        # @return [String]
        attr_accessor :git_repository_link
      
        # Configures fields for performing SSH authentication.
        # Corresponds to the JSON property `sshAuthenticationConfig`
        # @return [Google::Apis::DataformV1beta1::SshAuthenticationConfig]
        attr_accessor :ssh_authentication_config
      
        # Output only. Deprecated: The field does not contain any token status
        # information. Instead use https://cloud.google.com/dataform/reference/rest/
        # v1beta1/projects.locations.repositories/computeAccessTokenStatus
        # Corresponds to the JSON property `tokenStatus`
        # @return [String]
        attr_accessor :token_status
      
        # Required. The Git remote's URL.
        # Corresponds to the JSON property `url`
        # @return [String]
        attr_accessor :url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @account_connector = args[:account_connector] if args.key?(:account_connector)
          @authentication_token_secret_version = args[:authentication_token_secret_version] if args.key?(:authentication_token_secret_version)
          @default_branch = args[:default_branch] if args.key?(:default_branch)
          @effective_default_branch = args[:effective_default_branch] if args.key?(:effective_default_branch)
          @git_repository_link = args[:git_repository_link] if args.key?(:git_repository_link)
          @ssh_authentication_config = args[:ssh_authentication_config] if args.key?(:ssh_authentication_config)
          @token_status = args[:token_status] if args.key?(:token_status)
          @url = args[:url] if args.key?(:url)
        end
      end
      
      # An edge table entry in the property graph schema.
      class GraphEdgeTable
        include Google::Apis::Core::Hashable
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `dataSource`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :data_source
      
        # Join specification linking an edge table to a node table.
        # Corresponds to the JSON property `destination`
        # @return [Google::Apis::DataformV1beta1::GraphEndpoint]
        attr_accessor :destination
      
        # Edge table name.
        # Corresponds to the JSON property `edgeName`
        # @return [String]
        attr_accessor :edge_name
      
        # Key columns.
        # Corresponds to the JSON property `keys`
        # @return [Array<String>]
        attr_accessor :keys
      
        # Attached labels.
        # Corresponds to the JSON property `labels`
        # @return [Array<Google::Apis::DataformV1beta1::GraphLabel>]
        attr_accessor :labels
      
        # Join specification linking an edge table to a node table.
        # Corresponds to the JSON property `source`
        # @return [Google::Apis::DataformV1beta1::GraphEndpoint]
        attr_accessor :source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_source = args[:data_source] if args.key?(:data_source)
          @destination = args[:destination] if args.key?(:destination)
          @edge_name = args[:edge_name] if args.key?(:edge_name)
          @keys = args[:keys] if args.key?(:keys)
          @labels = args[:labels] if args.key?(:labels)
          @source = args[:source] if args.key?(:source)
        end
      end
      
      # Join specification linking an edge table to a node table.
      class GraphEndpoint
        include Google::Apis::Core::Hashable
      
        # Join columns on the edge table.
        # Corresponds to the JSON property `edgeColumns`
        # @return [Array<String>]
        attr_accessor :edge_columns
      
        # Referenced node table name.
        # Corresponds to the JSON property `node`
        # @return [String]
        attr_accessor :node
      
        # Join columns on the node table.
        # Corresponds to the JSON property `nodeColumns`
        # @return [Array<String>]
        attr_accessor :node_columns
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @edge_columns = args[:edge_columns] if args.key?(:edge_columns)
          @node = args[:node] if args.key?(:node)
          @node_columns = args[:node_columns] if args.key?(:node_columns)
        end
      end
      
      # A field exposed by a label.
      class GraphField
        include Google::Apis::Core::Hashable
      
        # Human-readable description of the field.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Optional SQL expression. If empty, maps to a source column.
        # Corresponds to the JSON property `expression`
        # @return [String]
        attr_accessor :expression
      
        # Field name.
        # Corresponds to the JSON property `fieldName`
        # @return [String]
        attr_accessor :field_name
      
        # Alternative names for the field.
        # Corresponds to the JSON property `synonyms`
        # @return [Array<String>]
        attr_accessor :synonyms
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @expression = args[:expression] if args.key?(:expression)
          @field_name = args[:field_name] if args.key?(:field_name)
          @synonyms = args[:synonyms] if args.key?(:synonyms)
        end
      end
      
      # A label attached to a node table or edge table.
      class GraphLabel
        include Google::Apis::Core::Hashable
      
        # If true, expose all source columns as fields.
        # Corresponds to the JSON property `allColumns`
        # @return [Boolean]
        attr_accessor :all_columns
        alias_method :all_columns?, :all_columns
      
        # Human-readable description of the label.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Columns to exclude when all_columns is true.
        # Corresponds to the JSON property `excludedColumns`
        # @return [Array<String>]
        attr_accessor :excluded_columns
      
        # Fields exposed by this label.
        # Corresponds to the JSON property `fields`
        # @return [Array<Google::Apis::DataformV1beta1::GraphField>]
        attr_accessor :fields
      
        # Whether this is the default label for its container.
        # Corresponds to the JSON property `isDefault`
        # @return [Boolean]
        attr_accessor :is_default
        alias_method :is_default?, :is_default
      
        # Label name.
        # Corresponds to the JSON property `labelName`
        # @return [String]
        attr_accessor :label_name
      
        # Alternative names for the label.
        # Corresponds to the JSON property `synonyms`
        # @return [Array<String>]
        attr_accessor :synonyms
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @all_columns = args[:all_columns] if args.key?(:all_columns)
          @description = args[:description] if args.key?(:description)
          @excluded_columns = args[:excluded_columns] if args.key?(:excluded_columns)
          @fields = args[:fields] if args.key?(:fields)
          @is_default = args[:is_default] if args.key?(:is_default)
          @label_name = args[:label_name] if args.key?(:label_name)
          @synonyms = args[:synonyms] if args.key?(:synonyms)
        end
      end
      
      # A node table entry in the property graph schema.
      class GraphNodeTable
        include Google::Apis::Core::Hashable
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `dataSource`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :data_source
      
        # Key columns.
        # Corresponds to the JSON property `keys`
        # @return [Array<String>]
        attr_accessor :keys
      
        # Attached labels.
        # Corresponds to the JSON property `labels`
        # @return [Array<Google::Apis::DataformV1beta1::GraphLabel>]
        attr_accessor :labels
      
        # Node table name.
        # Corresponds to the JSON property `nodeName`
        # @return [String]
        attr_accessor :node_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_source = args[:data_source] if args.key?(:data_source)
          @keys = args[:keys] if args.key?(:keys)
          @labels = args[:labels] if args.key?(:labels)
          @node_name = args[:node_name] if args.key?(:node_name)
        end
      end
      
      # Contains metadata about the IAM policy override for a given Dataform resource.
      # If is_active is true, this the policy encoded in iam_policy_name is the source
      # of truth for this resource. Will be provided in internal ESV2 views for:
      # Workspaces, Repositories, Folders, TeamFolders.
      class IamPolicyOverrideView
        include Google::Apis::Core::Hashable
      
        # An internal name for an IAM policy, based on the resource to which the policy
        # applies. Not to be confused with a resource's external full resource name. For
        # more information on this distinction, see go/iam-full-resource-names.
        # Corresponds to the JSON property `iamPolicyName`
        # @return [Google::Apis::DataformV1beta1::PolicyName]
        attr_accessor :iam_policy_name
      
        # Whether the IAM policy encoded in this view is active.
        # Corresponds to the JSON property `isActive`
        # @return [Boolean]
        attr_accessor :is_active
        alias_method :is_active?, :is_active
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @iam_policy_name = args[:iam_policy_name] if args.key?(:iam_policy_name)
          @is_active = args[:is_active] if args.key?(:is_active)
        end
      end
      
      # Load definition for incremental load modes
      class IncrementalLoadMode
        include Google::Apis::Core::Hashable
      
        # Column name for incremental load modes
        # Corresponds to the JSON property `column`
        # @return [String]
        attr_accessor :column
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
        end
      end
      
      # Contains settings for relations of type `INCREMENTAL_TABLE`.
      class IncrementalTableConfig
        include Google::Apis::Core::Hashable
      
        # SQL statements to be executed after inserting new rows into the relation.
        # Corresponds to the JSON property `incrementalPostOperations`
        # @return [Array<String>]
        attr_accessor :incremental_post_operations
      
        # SQL statements to be executed before inserting new rows into the relation.
        # Corresponds to the JSON property `incrementalPreOperations`
        # @return [Array<String>]
        attr_accessor :incremental_pre_operations
      
        # The SELECT query which returns rows which should be inserted into the relation
        # if it already exists and is not being refreshed.
        # Corresponds to the JSON property `incrementalSelectQuery`
        # @return [String]
        attr_accessor :incremental_select_query
      
        # Whether this table should be protected from being refreshed.
        # Corresponds to the JSON property `refreshDisabled`
        # @return [Boolean]
        attr_accessor :refresh_disabled
        alias_method :refresh_disabled?, :refresh_disabled
      
        # A set of columns or SQL expressions used to define row uniqueness. If any
        # duplicates are discovered (as defined by `unique_key_parts`), only the newly
        # selected rows (as defined by `incremental_select_query`) will be included in
        # the relation.
        # Corresponds to the JSON property `uniqueKeyParts`
        # @return [Array<String>]
        attr_accessor :unique_key_parts
      
        # A SQL expression conditional used to limit the set of existing rows considered
        # for a merge operation (see `unique_key_parts` for more information).
        # Corresponds to the JSON property `updatePartitionFilter`
        # @return [String]
        attr_accessor :update_partition_filter
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @incremental_post_operations = args[:incremental_post_operations] if args.key?(:incremental_post_operations)
          @incremental_pre_operations = args[:incremental_pre_operations] if args.key?(:incremental_pre_operations)
          @incremental_select_query = args[:incremental_select_query] if args.key?(:incremental_select_query)
          @refresh_disabled = args[:refresh_disabled] if args.key?(:refresh_disabled)
          @unique_key_parts = args[:unique_key_parts] if args.key?(:unique_key_parts)
          @update_partition_filter = args[:update_partition_filter] if args.key?(:update_partition_filter)
        end
      end
      
      # `InstallNpmPackages` request message.
      class InstallNpmPackagesRequest
        include Google::Apis::Core::Hashable
      
        # Defines the pipeline type and path within the Git repository.
        # Corresponds to the JSON property `pipelineConfig`
        # @return [Google::Apis::DataformV1beta1::PipelineConfig]
        attr_accessor :pipeline_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @pipeline_config = args[:pipeline_config] if args.key?(:pipeline_config)
        end
      end
      
      # `InstallNpmPackages` response message.
      class InstallNpmPackagesResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents a time interval, encoded as a Timestamp start (inclusive) and a
      # Timestamp end (exclusive). The start must be less than or equal to the end.
      # When the start equals the end, the interval is empty (matches no time). When
      # both start and end are unspecified, the interval matches any time.
      class Interval
        include Google::Apis::Core::Hashable
      
        # Optional. Exclusive end of the interval. If specified, a Timestamp matching
        # this interval will have to be before the end.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Optional. Inclusive start of the interval. If specified, a Timestamp matching
        # this interval will have to be the same or after the start.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_time = args[:end_time] if args.key?(:end_time)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # Includes various configuration options for a workflow invocation. If both `
      # included_targets` and `included_tags` are unset, all actions will be included.
      class InvocationConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Maximum number of actions that can be executed concurrently.
        # Corresponds to the JSON property `concurrentActionsLimit`
        # @return [Fixnum]
        attr_accessor :concurrent_actions_limit
      
        # Output only. Indicates whether OpenLineage events are emitted for actions in
        # this workflow invocation. Reflects the resolved emission state (from `
        # workflow_settings.yaml` and `lineage_emission_mode`).
        # Corresponds to the JSON property `effectiveLineageEmissionMode`
        # @return [String]
        attr_accessor :effective_lineage_emission_mode
      
        # Includes configuration options for end user authentication.
        # Corresponds to the JSON property `endUserAuthConfig`
        # @return [Google::Apis::DataformV1beta1::EndUserAuthenticationConfig]
        attr_accessor :end_user_auth_config
      
        # Optional. Specifies the execution mode for the workflow invocation.
        # Corresponds to the JSON property `executionMode`
        # @return [String]
        attr_accessor :execution_mode
      
        # Optional. When set to true, any incremental tables will be fully refreshed.
        # Corresponds to the JSON property `fullyRefreshIncrementalTablesEnabled`
        # @return [Boolean]
        attr_accessor :fully_refresh_incremental_tables_enabled
        alias_method :fully_refresh_incremental_tables_enabled?, :fully_refresh_incremental_tables_enabled
      
        # Optional. The set of tags to include.
        # Corresponds to the JSON property `includedTags`
        # @return [Array<String>]
        attr_accessor :included_tags
      
        # Optional. The set of action identifiers to include.
        # Corresponds to the JSON property `includedTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :included_targets
      
        # Optional. Override for OpenLineage emission (set on an invocation or a
        # WorkflowConfig).
        # Corresponds to the JSON property `lineageEmissionMode`
        # @return [String]
        attr_accessor :lineage_emission_mode
      
        # Optional. Specifies the priority for query execution in BigQuery. More
        # information can be found at https://cloud.google.com/bigquery/docs/running-
        # queries#queries.
        # Corresponds to the JSON property `queryPriority`
        # @return [String]
        attr_accessor :query_priority
      
        # Optional. The service account to run workflow invocations under.
        # Corresponds to the JSON property `serviceAccount`
        # @return [String]
        attr_accessor :service_account
      
        # Optional. When set to true, transitive dependencies of included actions will
        # be executed.
        # Corresponds to the JSON property `transitiveDependenciesIncluded`
        # @return [Boolean]
        attr_accessor :transitive_dependencies_included
        alias_method :transitive_dependencies_included?, :transitive_dependencies_included
      
        # Optional. When set to true, transitive dependents of included actions will be
        # executed.
        # Corresponds to the JSON property `transitiveDependentsIncluded`
        # @return [Boolean]
        attr_accessor :transitive_dependents_included
        alias_method :transitive_dependents_included?, :transitive_dependents_included
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @concurrent_actions_limit = args[:concurrent_actions_limit] if args.key?(:concurrent_actions_limit)
          @effective_lineage_emission_mode = args[:effective_lineage_emission_mode] if args.key?(:effective_lineage_emission_mode)
          @end_user_auth_config = args[:end_user_auth_config] if args.key?(:end_user_auth_config)
          @execution_mode = args[:execution_mode] if args.key?(:execution_mode)
          @fully_refresh_incremental_tables_enabled = args[:fully_refresh_incremental_tables_enabled] if args.key?(:fully_refresh_incremental_tables_enabled)
          @included_tags = args[:included_tags] if args.key?(:included_tags)
          @included_targets = args[:included_targets] if args.key?(:included_targets)
          @lineage_emission_mode = args[:lineage_emission_mode] if args.key?(:lineage_emission_mode)
          @query_priority = args[:query_priority] if args.key?(:query_priority)
          @service_account = args[:service_account] if args.key?(:service_account)
          @transitive_dependencies_included = args[:transitive_dependencies_included] if args.key?(:transitive_dependencies_included)
          @transitive_dependents_included = args[:transitive_dependents_included] if args.key?(:transitive_dependents_included)
        end
      end
      
      # `ListCompilationResults` response message.
      class ListCompilationResultsResponse
        include Google::Apis::Core::Hashable
      
        # List of compilation results.
        # Corresponds to the JSON property `compilationResults`
        # @return [Array<Google::Apis::DataformV1beta1::CompilationResult>]
        attr_accessor :compilation_results
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Locations which could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @compilation_results = args[:compilation_results] if args.key?(:compilation_results)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # The response message for Locations.ListLocations.
      class ListLocationsResponse
        include Google::Apis::Core::Hashable
      
        # A list of locations that matches the specified filter in the request.
        # Corresponds to the JSON property `locations`
        # @return [Array<Google::Apis::DataformV1beta1::Location>]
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
        # @return [Array<Google::Apis::DataformV1beta1::Operation>]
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
      
      # `ListReleaseConfigs` response message.
      class ListReleaseConfigsResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # List of release configs.
        # Corresponds to the JSON property `releaseConfigs`
        # @return [Array<Google::Apis::DataformV1beta1::ReleaseConfig>]
        attr_accessor :release_configs
      
        # Locations which could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @release_configs = args[:release_configs] if args.key?(:release_configs)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # `ListRepositories` response message.
      class ListRepositoriesResponse
        include Google::Apis::Core::Hashable
      
        # A token which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # List of repositories.
        # Corresponds to the JSON property `repositories`
        # @return [Array<Google::Apis::DataformV1beta1::Repository>]
        attr_accessor :repositories
      
        # Locations which could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @repositories = args[:repositories] if args.key?(:repositories)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # `ListWorkflowConfigs` response message.
      class ListWorkflowConfigsResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Locations which could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        # List of workflow configs.
        # Corresponds to the JSON property `workflowConfigs`
        # @return [Array<Google::Apis::DataformV1beta1::WorkflowConfig>]
        attr_accessor :workflow_configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
          @workflow_configs = args[:workflow_configs] if args.key?(:workflow_configs)
        end
      end
      
      # `ListWorkflowInvocations` response message.
      class ListWorkflowInvocationsResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Locations which could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        # List of workflow invocations.
        # Corresponds to the JSON property `workflowInvocations`
        # @return [Array<Google::Apis::DataformV1beta1::WorkflowInvocation>]
        attr_accessor :workflow_invocations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
          @workflow_invocations = args[:workflow_invocations] if args.key?(:workflow_invocations)
        end
      end
      
      # `ListWorkspaces` response message.
      class ListWorkspacesResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # Locations which could not be reached.
        # Corresponds to the JSON property `unreachable`
        # @return [Array<String>]
        attr_accessor :unreachable
      
        # List of workspaces.
        # Corresponds to the JSON property `workspaces`
        # @return [Array<Google::Apis::DataformV1beta1::Workspace>]
        attr_accessor :workspaces
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
          @workspaces = args[:workspaces] if args.key?(:workspaces)
        end
      end
      
      # Simplified load configuration for actions
      class LoadConfig
        include Google::Apis::Core::Hashable
      
        # Simple load definition
        # Corresponds to the JSON property `append`
        # @return [Google::Apis::DataformV1beta1::SimpleLoadMode]
        attr_accessor :append
      
        # Load definition for incremental load modes
        # Corresponds to the JSON property `maximum`
        # @return [Google::Apis::DataformV1beta1::IncrementalLoadMode]
        attr_accessor :maximum
      
        # Simple load definition
        # Corresponds to the JSON property `replace`
        # @return [Google::Apis::DataformV1beta1::SimpleLoadMode]
        attr_accessor :replace
      
        # Load definition for incremental load modes
        # Corresponds to the JSON property `unique`
        # @return [Google::Apis::DataformV1beta1::IncrementalLoadMode]
        attr_accessor :unique
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @append = args[:append] if args.key?(:append)
          @maximum = args[:maximum] if args.key?(:maximum)
          @replace = args[:replace] if args.key?(:replace)
          @unique = args[:unique] if args.key?(:unique)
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
      
      # `MakeDirectory` request message.
      class MakeDirectoryRequest
        include Google::Apis::Core::Hashable
      
        # Required. The directory's full path including directory name, relative to the
        # workspace root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # `MakeDirectory` response message.
      class MakeDirectoryResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `MoveDirectory` request message.
      class MoveDirectoryRequest
        include Google::Apis::Core::Hashable
      
        # Required. The new path for the directory including directory name, rooted at
        # workspace root.
        # Corresponds to the JSON property `newPath`
        # @return [String]
        attr_accessor :new_path
      
        # Required. The directory's full path including directory name, relative to the
        # workspace root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_path = args[:new_path] if args.key?(:new_path)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # `MoveDirectory` response message.
      class MoveDirectoryResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `MoveFile` request message.
      class MoveFileRequest
        include Google::Apis::Core::Hashable
      
        # Required. The file's new path including filename, relative to the workspace
        # root.
        # Corresponds to the JSON property `newPath`
        # @return [String]
        attr_accessor :new_path
      
        # Required. The file's full path including filename, relative to the workspace
        # root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @new_path = args[:new_path] if args.key?(:new_path)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # `MoveFile` response message.
      class MoveFileResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `MoveFolder` request message.
      class MoveFolderRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The name of the Folder, TeamFolder, or root location to move the
        # Folder to. Can be in the format of: "" to move into the root User folder, `
        # projects/*/locations/*/folders/*`, `projects/*/locations/*/teamFolders/*`
        # Corresponds to the JSON property `destinationContainingFolder`
        # @return [String]
        attr_accessor :destination_containing_folder
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @destination_containing_folder = args[:destination_containing_folder] if args.key?(:destination_containing_folder)
        end
      end
      
      # `MoveRepository` request message.
      class MoveRepositoryRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The name of the Folder, TeamFolder, or root location to move the
        # repository to. Can be in the format of: "" to move into the root User folder, `
        # projects/*/locations/*/folders/*`, `projects/*/locations/*/teamFolders/*`
        # Corresponds to the JSON property `destinationContainingFolder`
        # @return [String]
        attr_accessor :destination_containing_folder
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @destination_containing_folder = args[:destination_containing_folder] if args.key?(:destination_containing_folder)
        end
      end
      
      # Represents a notebook.
      class Notebook
        include Google::Apis::Core::Hashable
      
        # The contents of the notebook.
        # Corresponds to the JSON property `contents`
        # @return [String]
        attr_accessor :contents
      
        # A list of actions that this action depends on.
        # Corresponds to the JSON property `dependencyTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :dependency_targets
      
        # Whether this action is disabled (i.e. should not be run).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Arbitrary, user-defined tags on this action.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contents = args[:contents] if args.key?(:contents)
          @dependency_targets = args[:dependency_targets] if args.key?(:dependency_targets)
          @disabled = args[:disabled] if args.key?(:disabled)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # Represents a workflow action that will run against a Notebook runtime.
      class NotebookAction
        include Google::Apis::Core::Hashable
      
        # Output only. The code contents of a Notebook to be run.
        # Corresponds to the JSON property `contents`
        # @return [String]
        attr_accessor :contents
      
        # Output only. The path to the notebook file in the repository.
        # Corresponds to the JSON property `filePath`
        # @return [String]
        attr_accessor :file_path
      
        # Output only. The ID of the Gemini Enterprise Agent Platform job that executed
        # the notebook in contents and also the ID used for the outputs created in
        # Google Cloud Storage buckets. Only set once the job has started to run.
        # Corresponds to the JSON property `jobId`
        # @return [String]
        attr_accessor :job_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contents = args[:contents] if args.key?(:contents)
          @file_path = args[:file_path] if args.key?(:file_path)
          @job_id = args[:job_id] if args.key?(:job_id)
        end
      end
      
      # Configures various aspects of Dataform notebook runtime.
      class NotebookRuntimeOptions
        include Google::Apis::Core::Hashable
      
        # Optional. The resource name of the [Colab runtime template] (https://cloud.
        # google.com/colab/docs/runtimes), from which a runtime is created for notebook
        # executions. If not specified, a runtime is created with Colab's default
        # specifications.
        # Corresponds to the JSON property `aiPlatformNotebookRuntimeTemplate`
        # @return [String]
        attr_accessor :ai_platform_notebook_runtime_template
      
        # Optional. The Google Cloud Storage location to upload the result to. Format: `
        # gs://bucket-name`.
        # Corresponds to the JSON property `gcsOutputBucket`
        # @return [String]
        attr_accessor :gcs_output_bucket
      
        # Configures the destination for a repository snapshot.
        # Corresponds to the JSON property `gcsRepositorySnapshotDestination`
        # @return [Google::Apis::DataformV1beta1::GcsRepositorySnapshotDestination]
        attr_accessor :gcs_repository_snapshot_destination
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ai_platform_notebook_runtime_template = args[:ai_platform_notebook_runtime_template] if args.key?(:ai_platform_notebook_runtime_template)
          @gcs_output_bucket = args[:gcs_output_bucket] if args.key?(:gcs_output_bucket)
          @gcs_repository_snapshot_destination = args[:gcs_repository_snapshot_destination] if args.key?(:gcs_repository_snapshot_destination)
        end
      end
      
      # OAuth configuration for end user authentication.
      class OAuthConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Additional OAuth scopes to use for BigQuery executions. Scopes
        # always in use: `https://www.googleapis.com/auth/bigquery`
        # Corresponds to the JSON property `additionalOauthScopes`
        # @return [Array<String>]
        attr_accessor :additional_oauth_scopes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @additional_oauth_scopes = args[:additional_oauth_scopes] if args.key?(:additional_oauth_scopes)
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
        # @return [Google::Apis::DataformV1beta1::Status]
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
      
        # Output only. API version used to start the operation.
        # Corresponds to the JSON property `apiVersion`
        # @return [String]
        attr_accessor :api_version
      
        # Output only. Identifies whether the user has requested cancellation of the
        # operation. Operations that have been cancelled successfully have google.
        # longrunning.Operation.error value with a google.rpc.Status.code of `1`,
        # corresponding to `Code.CANCELLED`.
        # Corresponds to the JSON property `cancelRequested`
        # @return [Boolean]
        attr_accessor :cancel_requested
        alias_method :cancel_requested?, :cancel_requested
      
        # Output only. The time the operation was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. The time the operation finished running.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Output only. Human-readable status of the operation, if any.
        # Corresponds to the JSON property `statusDetail`
        # @return [String]
        attr_accessor :status_detail
      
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
          @cancel_requested = args[:cancel_requested] if args.key?(:cancel_requested)
          @create_time = args[:create_time] if args.key?(:create_time)
          @end_time = args[:end_time] if args.key?(:end_time)
          @status_detail = args[:status_detail] if args.key?(:status_detail)
          @target = args[:target] if args.key?(:target)
          @verb = args[:verb] if args.key?(:verb)
        end
      end
      
      # Represents a list of arbitrary database operations.
      class Operations
        include Google::Apis::Core::Hashable
      
        # A list of actions that this action depends on.
        # Corresponds to the JSON property `dependencyTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :dependency_targets
      
        # Whether this action is disabled (i.e. should not be run).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Whether these operations produce an output relation.
        # Corresponds to the JSON property `hasOutput`
        # @return [Boolean]
        attr_accessor :has_output
        alias_method :has_output?, :has_output
      
        # A list of arbitrary SQL statements that will be executed without alteration.
        # Corresponds to the JSON property `queries`
        # @return [Array<String>]
        attr_accessor :queries
      
        # Describes a relation and its columns.
        # Corresponds to the JSON property `relationDescriptor`
        # @return [Google::Apis::DataformV1beta1::RelationDescriptor]
        attr_accessor :relation_descriptor
      
        # Arbitrary, user-defined tags on this action.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dependency_targets = args[:dependency_targets] if args.key?(:dependency_targets)
          @disabled = args[:disabled] if args.key?(:disabled)
          @has_output = args[:has_output] if args.key?(:has_output)
          @queries = args[:queries] if args.key?(:queries)
          @relation_descriptor = args[:relation_descriptor] if args.key?(:relation_descriptor)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # Defines the pipeline type and path within the Git repository.
      class PipelineConfig
        include Google::Apis::Core::Hashable
      
        # Required. The relative path within the Git repository where the pipeline is
        # defined. For example, for a Dataform pipeline, it is a path to the folder
        # where `workflow_settings.yaml` or `dataform.json` is located.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        # Required. The type of the pipeline.
        # Corresponds to the JSON property `pipelineType`
        # @return [String]
        attr_accessor :pipeline_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @path = args[:path] if args.key?(:path)
          @pipeline_type = args[:pipeline_type] if args.key?(:pipeline_type)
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
        # @return [Array<Google::Apis::DataformV1beta1::Binding>]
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
      
      # An internal name for an IAM policy, based on the resource to which the policy
      # applies. Not to be confused with a resource's external full resource name. For
      # more information on this distinction, see go/iam-full-resource-names.
      class PolicyName
        include Google::Apis::Core::Hashable
      
        # Identifies an instance of the type. ID format varies by type. The ID format is
        # defined in the IAM .service file that defines the type, either in path_mapping
        # or in a comment.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # For Cloud IAM: The location of the Policy. Must be empty or "global" for
        # Policies owned by global IAM. Must name a region from prodspec/cloud-iam-
        # cloudspec for Regional IAM Policies, see go/iam-faq#where-is-iam-currently-
        # deployed. For Local IAM: This field should be set to "local".
        # Corresponds to the JSON property `region`
        # @return [String]
        attr_accessor :region
      
        # Resource type. Types are defined in IAM's .service files. Valid values for
        # type might be 'storage_buckets', 'compute_instances', '
        # resourcemanager_customers', 'billing_accounts', etc.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @id = args[:id] if args.key?(:id)
          @region = args[:region] if args.key?(:region)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Metadata used to identify if a resource is user scoped.
      class PrivateResourceMetadata
        include Google::Apis::Core::Hashable
      
        # Output only. If true, this resource is user-scoped, meaning it is either a
        # workspace or sourced from a workspace.
        # Corresponds to the JSON property `userScoped`
        # @return [Boolean]
        attr_accessor :user_scoped
        alias_method :user_scoped?, :user_scoped
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @user_scoped = args[:user_scoped] if args.key?(:user_scoped)
        end
      end
      
      # Represents a BigQuery property graph action. Defines a graph schema over one
      # or more source tables (node tables) joined by relationship tables (edge tables)
      # , rendered as a CREATE PROPERTY GRAPH DDL statement.
      class PropertyGraph
        include Google::Apis::Core::Hashable
      
        # A list of actions that this action depends on.
        # Corresponds to the JSON property `dependencyTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :dependency_targets
      
        # Human-readable description of the property graph.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Whether this action is disabled (i.e. should not be run).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Edge tables in the property graph.
        # Corresponds to the JSON property `edges`
        # @return [Array<Google::Apis::DataformV1beta1::GraphEdgeTable>]
        attr_accessor :edges
      
        # Rendered CREATE PROPERTY GRAPH DDL body.
        # Corresponds to the JSON property `graphBody`
        # @return [String]
        attr_accessor :graph_body
      
        # Node tables in the property graph.
        # Corresponds to the JSON property `nodes`
        # @return [Array<Google::Apis::DataformV1beta1::GraphNodeTable>]
        attr_accessor :nodes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dependency_targets = args[:dependency_targets] if args.key?(:dependency_targets)
          @description = args[:description] if args.key?(:description)
          @disabled = args[:disabled] if args.key?(:disabled)
          @edges = args[:edges] if args.key?(:edges)
          @graph_body = args[:graph_body] if args.key?(:graph_body)
          @nodes = args[:nodes] if args.key?(:nodes)
        end
      end
      
      # `PullGitCommits` request message.
      class PullGitCommitsRequest
        include Google::Apis::Core::Hashable
      
        # Represents the author of a Git commit.
        # Corresponds to the JSON property `author`
        # @return [Google::Apis::DataformV1beta1::CommitAuthor]
        attr_accessor :author
      
        # Optional. The name of the branch in the Git remote from which to pull commits.
        # If left unset, the repository's default branch name will be used.
        # Corresponds to the JSON property `remoteBranch`
        # @return [String]
        attr_accessor :remote_branch
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @author = args[:author] if args.key?(:author)
          @remote_branch = args[:remote_branch] if args.key?(:remote_branch)
        end
      end
      
      # `PullGitCommits` response message.
      class PullGitCommitsResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `PushGitCommits` request message.
      class PushGitCommitsRequest
        include Google::Apis::Core::Hashable
      
        # Optional. The name of the branch in the Git remote to which commits should be
        # pushed. If left unset, the repository's default branch name will be used.
        # Corresponds to the JSON property `remoteBranch`
        # @return [String]
        attr_accessor :remote_branch
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @remote_branch = args[:remote_branch] if args.key?(:remote_branch)
        end
      end
      
      # `PushGitCommits` response message.
      class PushGitCommitsResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `QueryCompilationResultActions` response message.
      class QueryCompilationResultActionsResponse
        include Google::Apis::Core::Hashable
      
        # List of compilation result actions.
        # Corresponds to the JSON property `compilationResultActions`
        # @return [Array<Google::Apis::DataformV1beta1::CompilationResultAction>]
        attr_accessor :compilation_result_actions
      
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
          @compilation_result_actions = args[:compilation_result_actions] if args.key?(:compilation_result_actions)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # `QueryDirectoryContents` response message.
      class QueryDirectoryContentsResponse
        include Google::Apis::Core::Hashable
      
        # List of entries in the directory.
        # Corresponds to the JSON property `directoryEntries`
        # @return [Array<Google::Apis::DataformV1beta1::DirectoryEntry>]
        attr_accessor :directory_entries
      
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
          @directory_entries = args[:directory_entries] if args.key?(:directory_entries)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # `QueryFolderContents` response message.
      class QueryFolderContentsResponse
        include Google::Apis::Core::Hashable
      
        # List of entries in the folder.
        # Corresponds to the JSON property `entries`
        # @return [Array<Google::Apis::DataformV1beta1::FolderContentsEntry>]
        attr_accessor :entries
      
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
          @entries = args[:entries] if args.key?(:entries)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # `QueryRepositoryDirectoryContents` response message.
      class QueryRepositoryDirectoryContentsResponse
        include Google::Apis::Core::Hashable
      
        # List of entries in the directory.
        # Corresponds to the JSON property `directoryEntries`
        # @return [Array<Google::Apis::DataformV1beta1::DirectoryEntry>]
        attr_accessor :directory_entries
      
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
          @directory_entries = args[:directory_entries] if args.key?(:directory_entries)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # `QueryTeamFolderContents` response message.
      class QueryTeamFolderContentsResponse
        include Google::Apis::Core::Hashable
      
        # List of entries in the TeamFolder.
        # Corresponds to the JSON property `entries`
        # @return [Array<Google::Apis::DataformV1beta1::TeamFolderContentsEntry>]
        attr_accessor :entries
      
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
          @entries = args[:entries] if args.key?(:entries)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # `QueryUserRootContents` response message.
      class QueryUserRootContentsResponse
        include Google::Apis::Core::Hashable
      
        # List of entries in the folder.
        # Corresponds to the JSON property `entries`
        # @return [Array<Google::Apis::DataformV1beta1::RootContentsEntry>]
        attr_accessor :entries
      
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
          @entries = args[:entries] if args.key?(:entries)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # `QueryWorkflowInvocationActions` response message.
      class QueryWorkflowInvocationActionsResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # List of workflow invocation actions.
        # Corresponds to the JSON property `workflowInvocationActions`
        # @return [Array<Google::Apis::DataformV1beta1::WorkflowInvocationAction>]
        attr_accessor :workflow_invocation_actions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @workflow_invocation_actions = args[:workflow_invocation_actions] if args.key?(:workflow_invocation_actions)
        end
      end
      
      # `ReadFile` response message.
      class ReadFileResponse
        include Google::Apis::Core::Hashable
      
        # The file's contents.
        # Corresponds to the JSON property `fileContents`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :file_contents
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @file_contents = args[:file_contents] if args.key?(:file_contents)
        end
      end
      
      # `ReadRepositoryFile` response message.
      class ReadRepositoryFileResponse
        include Google::Apis::Core::Hashable
      
        # The file's contents.
        # Corresponds to the JSON property `contents`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :contents
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contents = args[:contents] if args.key?(:contents)
        end
      end
      
      # Represents a database relation.
      class Relation
        include Google::Apis::Core::Hashable
      
        # Additional options that will be provided as key/value pairs into the options
        # clause of a create table/view statement. See https://cloud.google.com/bigquery/
        # docs/reference/standard-sql/data-definition-language for more information on
        # which options are supported.
        # Corresponds to the JSON property `additionalOptions`
        # @return [Hash<String,String>]
        attr_accessor :additional_options
      
        # A list of columns or SQL expressions used to cluster the table.
        # Corresponds to the JSON property `clusterExpressions`
        # @return [Array<String>]
        attr_accessor :cluster_expressions
      
        # Optional. The connection specifying the credentials to be used to read and
        # write to external storage, such as Cloud Storage. The connection can have the
        # form ``project`.`location`.`connection_id`` or `projects/`project`/locations/`
        # location`/connections/`connection_id``, or be set to DEFAULT.
        # Corresponds to the JSON property `connection`
        # @return [String]
        attr_accessor :connection
      
        # A list of actions that this action depends on.
        # Corresponds to the JSON property `dependencyTargets`
        # @return [Array<Google::Apis::DataformV1beta1::Target>]
        attr_accessor :dependency_targets
      
        # Whether this action is disabled (i.e. should not be run).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Optional. The file format for the BigQuery table.
        # Corresponds to the JSON property `fileFormat`
        # @return [String]
        attr_accessor :file_format
      
        # Contains settings for relations of type `INCREMENTAL_TABLE`.
        # Corresponds to the JSON property `incrementalTableConfig`
        # @return [Google::Apis::DataformV1beta1::IncrementalTableConfig]
        attr_accessor :incremental_table_config
      
        # Sets the partition expiration in days.
        # Corresponds to the JSON property `partitionExpirationDays`
        # @return [Fixnum]
        attr_accessor :partition_expiration_days
      
        # The SQL expression used to partition the relation.
        # Corresponds to the JSON property `partitionExpression`
        # @return [String]
        attr_accessor :partition_expression
      
        # SQL statements to be executed after creating the relation.
        # Corresponds to the JSON property `postOperations`
        # @return [Array<String>]
        attr_accessor :post_operations
      
        # SQL statements to be executed before creating the relation.
        # Corresponds to the JSON property `preOperations`
        # @return [Array<String>]
        attr_accessor :pre_operations
      
        # Describes a relation and its columns.
        # Corresponds to the JSON property `relationDescriptor`
        # @return [Google::Apis::DataformV1beta1::RelationDescriptor]
        attr_accessor :relation_descriptor
      
        # The type of this relation.
        # Corresponds to the JSON property `relationType`
        # @return [String]
        attr_accessor :relation_type
      
        # Specifies whether queries on this table must include a predicate filter that
        # filters on the partitioning column.
        # Corresponds to the JSON property `requirePartitionFilter`
        # @return [Boolean]
        attr_accessor :require_partition_filter
        alias_method :require_partition_filter?, :require_partition_filter
      
        # The SELECT query which returns rows which this relation should contain.
        # Corresponds to the JSON property `selectQuery`
        # @return [String]
        attr_accessor :select_query
      
        # Optional. The fully qualified location prefix of the external folder where
        # table data is stored. The URI should be in the format `gs://bucket/
        # path_to_table/`.
        # Corresponds to the JSON property `storageUri`
        # @return [String]
        attr_accessor :storage_uri
      
        # Optional. The table format for the BigQuery table.
        # Corresponds to the JSON property `tableFormat`
        # @return [String]
        attr_accessor :table_format
      
        # Arbitrary, user-defined tags on this action.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @additional_options = args[:additional_options] if args.key?(:additional_options)
          @cluster_expressions = args[:cluster_expressions] if args.key?(:cluster_expressions)
          @connection = args[:connection] if args.key?(:connection)
          @dependency_targets = args[:dependency_targets] if args.key?(:dependency_targets)
          @disabled = args[:disabled] if args.key?(:disabled)
          @file_format = args[:file_format] if args.key?(:file_format)
          @incremental_table_config = args[:incremental_table_config] if args.key?(:incremental_table_config)
          @partition_expiration_days = args[:partition_expiration_days] if args.key?(:partition_expiration_days)
          @partition_expression = args[:partition_expression] if args.key?(:partition_expression)
          @post_operations = args[:post_operations] if args.key?(:post_operations)
          @pre_operations = args[:pre_operations] if args.key?(:pre_operations)
          @relation_descriptor = args[:relation_descriptor] if args.key?(:relation_descriptor)
          @relation_type = args[:relation_type] if args.key?(:relation_type)
          @require_partition_filter = args[:require_partition_filter] if args.key?(:require_partition_filter)
          @select_query = args[:select_query] if args.key?(:select_query)
          @storage_uri = args[:storage_uri] if args.key?(:storage_uri)
          @table_format = args[:table_format] if args.key?(:table_format)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # Describes a relation and its columns.
      class RelationDescriptor
        include Google::Apis::Core::Hashable
      
        # A set of BigQuery labels that should be applied to the relation.
        # Corresponds to the JSON property `bigqueryLabels`
        # @return [Hash<String,String>]
        attr_accessor :bigquery_labels
      
        # A list of descriptions of columns within the relation.
        # Corresponds to the JSON property `columns`
        # @return [Array<Google::Apis::DataformV1beta1::ColumnDescriptor>]
        attr_accessor :columns
      
        # A text description of the relation.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bigquery_labels = args[:bigquery_labels] if args.key?(:bigquery_labels)
          @columns = args[:columns] if args.key?(:columns)
          @description = args[:description] if args.key?(:description)
        end
      end
      
      # Represents a Dataform release configuration.
      class ReleaseConfig
        include Google::Apis::Core::Hashable
      
        # Configures various aspects of Dataform code compilation.
        # Corresponds to the JSON property `codeCompilationConfig`
        # @return [Google::Apis::DataformV1beta1::CodeCompilationConfig]
        attr_accessor :code_compilation_config
      
        # Optional. Optional schedule (in cron format) for automatic creation of
        # compilation results.
        # Corresponds to the JSON property `cronSchedule`
        # @return [String]
        attr_accessor :cron_schedule
      
        # Optional. Disables automatic creation of compilation results.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Required. Git commit/tag/branch name at which the repository should be
        # compiled. Must exist in the remote repository. Examples: - a commit SHA: `
        # 12ade345` - a tag: `tag1` - a branch name: `branch1`
        # Corresponds to the JSON property `gitCommitish`
        # @return [String]
        attr_accessor :git_commitish
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Identifier. The release config's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. Records of the 10 most recent scheduled release attempts, ordered
        # in descending order of `release_time`. Updated whenever automatic creation of
        # a compilation result is triggered by cron_schedule.
        # Corresponds to the JSON property `recentScheduledReleaseRecords`
        # @return [Array<Google::Apis::DataformV1beta1::ScheduledReleaseRecord>]
        attr_accessor :recent_scheduled_release_records
      
        # Optional. The name of the currently released compilation result for this
        # release config. This value is updated when a compilation result is
        # automatically created from this release config (using cron_schedule), or when
        # this resource is updated by API call (perhaps to roll back to an earlier
        # release). The compilation result must have been created using this release
        # config. Must be in the format `projects/*/locations/*/repositories/*/
        # compilationResults/*`.
        # Corresponds to the JSON property `releaseCompilationResult`
        # @return [String]
        attr_accessor :release_compilation_result
      
        # Optional. Specifies the time zone to be used when interpreting cron_schedule.
        # Must be a time zone name from the [time zone database](https://en.wikipedia.
        # org/wiki/List_of_tz_database_time_zones). If left unspecified, the default is `
        # UTC`.
        # Corresponds to the JSON property `timeZone`
        # @return [String]
        attr_accessor :time_zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code_compilation_config = args[:code_compilation_config] if args.key?(:code_compilation_config)
          @cron_schedule = args[:cron_schedule] if args.key?(:cron_schedule)
          @disabled = args[:disabled] if args.key?(:disabled)
          @git_commitish = args[:git_commitish] if args.key?(:git_commitish)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @name = args[:name] if args.key?(:name)
          @recent_scheduled_release_records = args[:recent_scheduled_release_records] if args.key?(:recent_scheduled_release_records)
          @release_compilation_result = args[:release_compilation_result] if args.key?(:release_compilation_result)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
        end
      end
      
      # `RemoveDirectory` request message.
      class RemoveDirectoryRequest
        include Google::Apis::Core::Hashable
      
        # Required. The directory's full path including directory name, relative to the
        # workspace root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # `RemoveDirectory` response message.
      class RemoveDirectoryResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # `RemoveFile` request message.
      class RemoveFileRequest
        include Google::Apis::Core::Hashable
      
        # Required. The file's full path including filename, relative to the workspace
        # root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # `RemoveFile` response message.
      class RemoveFileResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents a Dataform Git repository.
      class Repository
        include Google::Apis::Core::Hashable
      
        # Optional. The name of the containing folder of the repository. The field is
        # immutable and it can be modified via a MoveRepository operation. Format: `
        # projects/*/locations/*/folders/*`. or `projects/*/locations/*/teamFolders/*`.
        # Corresponds to the JSON property `containingFolder`
        # @return [String]
        attr_accessor :containing_folder
      
        # Output only. The timestamp of when the repository was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Describes encryption state of a resource.
        # Corresponds to the JSON property `dataEncryptionState`
        # @return [Google::Apis::DataformV1beta1::DataEncryptionState]
        attr_accessor :data_encryption_state
      
        # Optional. The repository's user-friendly name.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Includes configuration options for repository end user authentication.
        # Corresponds to the JSON property `endUserAuthConfig`
        # @return [Google::Apis::DataformV1beta1::EndUserAuthConfig]
        attr_accessor :end_user_auth_config
      
        # Controls Git remote configuration for a repository.
        # Corresponds to the JSON property `gitRemoteSettings`
        # @return [Google::Apis::DataformV1beta1::GitRemoteSettings]
        attr_accessor :git_remote_settings
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Optional. The reference to a KMS encryption key. If provided, it will be used
        # to encrypt user data in the repository and all child resources. It is not
        # possible to add or update the encryption key after the repository is created.
        # Example: `projects/`kms_project`/locations/`location`/keyRings/`key_location`/
        # cryptoKeys/`key``
        # Corresponds to the JSON property `kmsKeyName`
        # @return [String]
        attr_accessor :kms_key_name
      
        # Optional. Repository user labels.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Identifier. The repository's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. The name of the Secret Manager secret version to be used to
        # interpolate variables into the .npmrc file for package installation operations.
        # Must be in the format `projects/*/secrets/*/versions/*`. The file itself must
        # be in a JSON format.
        # Corresponds to the JSON property `npmrcEnvironmentVariablesSecretVersion`
        # @return [String]
        attr_accessor :npmrc_environment_variables_secret_version
      
        # Optional. The service account to run workflow invocations under.
        # Corresponds to the JSON property `serviceAccount`
        # @return [String]
        attr_accessor :service_account
      
        # Optional. Input only. If set to true, the authenticated user will be granted
        # the roles/dataform.admin role on the created repository. To modify access to
        # the created repository later apply setIamPolicy from https://cloud.google.com/
        # dataform/reference/rest#rest-resource:-v1beta1.projects.locations.repositories
        # Corresponds to the JSON property `setAuthenticatedUserAdmin`
        # @return [Boolean]
        attr_accessor :set_authenticated_user_admin
        alias_method :set_authenticated_user_admin?, :set_authenticated_user_admin
      
        # Output only. The resource name of the TeamFolder that this Repository is
        # associated with. This should take the format: projects/`project`/locations/`
        # location`/teamFolders/`teamFolder`. If this is not set, the Repository is not
        # associated with a TeamFolder.
        # Corresponds to the JSON property `teamFolderName`
        # @return [String]
        attr_accessor :team_folder_name
      
        # Configures workspace compilation overrides for a repository. Primarily used by
        # the UI (`console.cloud.google.com`). `schema_suffix` and `table_prefix` can
        # have a special expression - `$`workspaceName``, which refers to the workspace
        # name from which the compilation results will be created. API callers are
        # expected to resolve the expression in these overrides and provide them
        # explicitly in `code_compilation_config` (https://cloud.google.com/dataform/
        # reference/rest/v1beta1/projects.locations.repositories.compilationResults#
        # codecompilationconfig) when creating workspace-scoped compilation results.
        # Corresponds to the JSON property `workspaceCompilationOverrides`
        # @return [Google::Apis::DataformV1beta1::WorkspaceCompilationOverrides]
        attr_accessor :workspace_compilation_overrides
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @containing_folder = args[:containing_folder] if args.key?(:containing_folder)
          @create_time = args[:create_time] if args.key?(:create_time)
          @data_encryption_state = args[:data_encryption_state] if args.key?(:data_encryption_state)
          @display_name = args[:display_name] if args.key?(:display_name)
          @end_user_auth_config = args[:end_user_auth_config] if args.key?(:end_user_auth_config)
          @git_remote_settings = args[:git_remote_settings] if args.key?(:git_remote_settings)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @kms_key_name = args[:kms_key_name] if args.key?(:kms_key_name)
          @labels = args[:labels] if args.key?(:labels)
          @name = args[:name] if args.key?(:name)
          @npmrc_environment_variables_secret_version = args[:npmrc_environment_variables_secret_version] if args.key?(:npmrc_environment_variables_secret_version)
          @service_account = args[:service_account] if args.key?(:service_account)
          @set_authenticated_user_admin = args[:set_authenticated_user_admin] if args.key?(:set_authenticated_user_admin)
          @team_folder_name = args[:team_folder_name] if args.key?(:team_folder_name)
          @workspace_compilation_overrides = args[:workspace_compilation_overrides] if args.key?(:workspace_compilation_overrides)
        end
      end
      
      # `ResetWorkspaceChanges` request message.
      class ResetWorkspaceChangesRequest
        include Google::Apis::Core::Hashable
      
        # Optional. If set to true, untracked files will be deleted.
        # Corresponds to the JSON property `clean`
        # @return [Boolean]
        attr_accessor :clean
        alias_method :clean?, :clean
      
        # Optional. Full file paths to reset back to their committed state including
        # filename, rooted at workspace root. If left empty, all files will be reset.
        # Corresponds to the JSON property `paths`
        # @return [Array<String>]
        attr_accessor :paths
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @clean = args[:clean] if args.key?(:clean)
          @paths = args[:paths] if args.key?(:paths)
        end
      end
      
      # `ResetWorkspaceChanges` response message.
      class ResetWorkspaceChangesResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents a single content entry.
      class RootContentsEntry
        include Google::Apis::Core::Hashable
      
        # Represents a Dataform Folder. This is a resource that is used to organize
        # Files and other Folders and provide hierarchical access controls.
        # Corresponds to the JSON property `folder`
        # @return [Google::Apis::DataformV1beta1::Folder]
        attr_accessor :folder
      
        # Represents a Dataform Git repository.
        # Corresponds to the JSON property `repository`
        # @return [Google::Apis::DataformV1beta1::Repository]
        attr_accessor :repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @folder = args[:folder] if args.key?(:folder)
          @repository = args[:repository] if args.key?(:repository)
        end
      end
      
      # A record of an attempt to create a workflow invocation for this workflow
      # config.
      class ScheduledExecutionRecord
        include Google::Apis::Core::Hashable
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `errorStatus`
        # @return [Google::Apis::DataformV1beta1::Status]
        attr_accessor :error_status
      
        # Output only. The timestamp of this execution attempt.
        # Corresponds to the JSON property `executionTime`
        # @return [String]
        attr_accessor :execution_time
      
        # The name of the created workflow invocation, if one was successfully created.
        # Must be in the format `projects/*/locations/*/repositories/*/
        # workflowInvocations/*`.
        # Corresponds to the JSON property `workflowInvocation`
        # @return [String]
        attr_accessor :workflow_invocation
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error_status = args[:error_status] if args.key?(:error_status)
          @execution_time = args[:execution_time] if args.key?(:execution_time)
          @workflow_invocation = args[:workflow_invocation] if args.key?(:workflow_invocation)
        end
      end
      
      # A record of an attempt to create a compilation result for this release config.
      class ScheduledReleaseRecord
        include Google::Apis::Core::Hashable
      
        # The name of the created compilation result, if one was successfully created.
        # Must be in the format `projects/*/locations/*/repositories/*/
        # compilationResults/*`.
        # Corresponds to the JSON property `compilationResult`
        # @return [String]
        attr_accessor :compilation_result
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `errorStatus`
        # @return [Google::Apis::DataformV1beta1::Status]
        attr_accessor :error_status
      
        # Output only. The timestamp of this release attempt.
        # Corresponds to the JSON property `releaseTime`
        # @return [String]
        attr_accessor :release_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @compilation_result = args[:compilation_result] if args.key?(:compilation_result)
          @error_status = args[:error_status] if args.key?(:error_status)
          @release_time = args[:release_time] if args.key?(:release_time)
        end
      end
      
      # Client-facing representation of a file search response.
      class SearchFilesResponse
        include Google::Apis::Core::Hashable
      
        # Optional. A token, which can be sent as `page_token` to retrieve the next page.
        # If this field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # List of matched results.
        # Corresponds to the JSON property `searchResults`
        # @return [Array<Google::Apis::DataformV1beta1::SearchResult>]
        attr_accessor :search_results
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @search_results = args[:search_results] if args.key?(:search_results)
        end
      end
      
      # Client-facing representation of a search result entry.
      class SearchResult
        include Google::Apis::Core::Hashable
      
        # Client-facing representation of a directory entry in search results.
        # Corresponds to the JSON property `directory`
        # @return [Google::Apis::DataformV1beta1::DirectorySearchResult]
        attr_accessor :directory
      
        # Client-facing representation of a file entry in search results.
        # Corresponds to the JSON property `file`
        # @return [Google::Apis::DataformV1beta1::FileSearchResult]
        attr_accessor :file
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @directory = args[:directory] if args.key?(:directory)
          @file = args[:file] if args.key?(:file)
        end
      end
      
      # `SearchTeamFolders` response message.
      class SearchTeamFoldersResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # List of TeamFolders that match the search query.
        # Corresponds to the JSON property `results`
        # @return [Array<Google::Apis::DataformV1beta1::TeamFolderSearchResult>]
        attr_accessor :results
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @results = args[:results] if args.key?(:results)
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
        # @return [Google::Apis::DataformV1beta1::Policy]
        attr_accessor :policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy = args[:policy] if args.key?(:policy)
        end
      end
      
      # Simple load definition
      class SimpleLoadMode
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Definition of a SQL Data Preparation
      class SqlDefinition
        include Google::Apis::Core::Hashable
      
        # Error table information, used to write error data into a BigQuery table.
        # Corresponds to the JSON property `errorTable`
        # @return [Google::Apis::DataformV1beta1::ErrorTable]
        attr_accessor :error_table
      
        # Simplified load configuration for actions
        # Corresponds to the JSON property `load`
        # @return [Google::Apis::DataformV1beta1::LoadConfig]
        attr_accessor :load
      
        # The SQL query representing the data preparation steps. Formatted as a Pipe SQL
        # query statement.
        # Corresponds to the JSON property `query`
        # @return [String]
        attr_accessor :query
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error_table = args[:error_table] if args.key?(:error_table)
          @load = args[:load] if args.key?(:load)
          @query = args[:query] if args.key?(:query)
        end
      end
      
      # Configures fields for performing SSH authentication.
      class SshAuthenticationConfig
        include Google::Apis::Core::Hashable
      
        # Required. Content of a public SSH key to verify an identity of a remote Git
        # host.
        # Corresponds to the JSON property `hostPublicKey`
        # @return [String]
        attr_accessor :host_public_key
      
        # Required. The name of the Secret Manager secret version to use as a ssh
        # private key for Git operations. Must be in the format `projects/*/secrets/*/
        # versions/*`.
        # Corresponds to the JSON property `userPrivateKeySecretVersion`
        # @return [String]
        attr_accessor :user_private_key_secret_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @host_public_key = args[:host_public_key] if args.key?(:host_public_key)
          @user_private_key_secret_version = args[:user_private_key_secret_version] if args.key?(:user_private_key_secret_version)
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
      
      # `SyncWorkspaceRefs` request message.
      class SyncWorkspaceRefsRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Can be used to deepen the commit history of shallow clones. Git
        # documentation: https://git-scm.com/docs/git-fetch#Documentation/git-fetch.txt--
        # -deependepth
        # Corresponds to the JSON property `deepen`
        # @return [Fixnum]
        attr_accessor :deepen
      
        # Optional. The name of the branch in the Git remote to which the refs should be
        # fetched for. If left unset, all remote branches will be fetched.
        # Corresponds to the JSON property `remoteBranchName`
        # @return [String]
        attr_accessor :remote_branch_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @deepen = args[:deepen] if args.key?(:deepen)
          @remote_branch_name = args[:remote_branch_name] if args.key?(:remote_branch_name)
        end
      end
      
      # `SyncWorkspaceRefs` response message.
      class SyncWorkspaceRefsResponse
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Represents a table update trigger configuration.
      class TableUpdateTrigger
        include Google::Apis::Core::Hashable
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `table`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :table
      
        # Output only. The modification time of this table that resulted in an
        # invocation of the workflow. This would be updated by the triggering service
        # after a successful workflow invocation.
        # Corresponds to the JSON property `triggerUpdateTime`
        # @return [String]
        attr_accessor :trigger_update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @table = args[:table] if args.key?(:table)
          @trigger_update_time = args[:trigger_update_time] if args.key?(:trigger_update_time)
        end
      end
      
      # Represents an action identifier. If the action writes output, the output will
      # be written to the referenced database object.
      class Target
        include Google::Apis::Core::Hashable
      
        # Optional. The action's database (Google Cloud project ID) .
        # Corresponds to the JSON property `database`
        # @return [String]
        attr_accessor :database
      
        # Optional. The action's name, within `database` and `schema`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. The action's schema (BigQuery dataset ID), within `database`.
        # Corresponds to the JSON property `schema`
        # @return [String]
        attr_accessor :schema
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @database = args[:database] if args.key?(:database)
          @name = args[:name] if args.key?(:name)
          @schema = args[:schema] if args.key?(:schema)
        end
      end
      
      # Represents a Dataform TeamFolder. This is a resource that sits at the project
      # level and is used to organize Repositories and Folders with hierarchical
      # access controls. They provide a team context and stricter access controls.
      class TeamFolder
        include Google::Apis::Core::Hashable
      
        # Output only. The timestamp of when the TeamFolder was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. The IAM principal identifier of the creator of the TeamFolder.
        # Corresponds to the JSON property `creatorIamPrincipal`
        # @return [String]
        attr_accessor :creator_iam_principal
      
        # Required. The TeamFolder's user-friendly name.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Identifier. The TeamFolder's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. The timestamp of when the TeamFolder was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @creator_iam_principal = args[:creator_iam_principal] if args.key?(:creator_iam_principal)
          @display_name = args[:display_name] if args.key?(:display_name)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @name = args[:name] if args.key?(:name)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Represents a single content entry.
      class TeamFolderContentsEntry
        include Google::Apis::Core::Hashable
      
        # Represents a Dataform Folder. This is a resource that is used to organize
        # Files and other Folders and provide hierarchical access controls.
        # Corresponds to the JSON property `folder`
        # @return [Google::Apis::DataformV1beta1::Folder]
        attr_accessor :folder
      
        # Represents a Dataform Git repository.
        # Corresponds to the JSON property `repository`
        # @return [Google::Apis::DataformV1beta1::Repository]
        attr_accessor :repository
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @folder = args[:folder] if args.key?(:folder)
          @repository = args[:repository] if args.key?(:repository)
        end
      end
      
      # Represents a single content entry.
      class TeamFolderSearchResult
        include Google::Apis::Core::Hashable
      
        # Represents a Dataform TeamFolder. This is a resource that sits at the project
        # level and is used to organize Repositories and Folders with hierarchical
        # access controls. They provide a team context and stricter access controls.
        # Corresponds to the JSON property `teamFolder`
        # @return [Google::Apis::DataformV1beta1::TeamFolder]
        attr_accessor :team_folder
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @team_folder = args[:team_folder] if args.key?(:team_folder)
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
      
      # A record of an attempt to evaluate trigger conditions.
      class TriggerEvaluationRecord
        include Google::Apis::Core::Hashable
      
        # Output only. The timestamp of this trigger evaluation attempt.
        # Corresponds to the JSON property `evaluationTime`
        # @return [String]
        attr_accessor :evaluation_time
      
        # The `Status` type defines a logical error model that is suitable for different
        # programming environments, including REST APIs and RPC APIs. It is used by [
        # gRPC](https://github.com/grpc). Each `Status` message contains three pieces of
        # data: error code, error message, and error details. You can find out more
        # about this error model and how to work with it in the [API Design Guide](https:
        # //cloud.google.com/apis/design/errors).
        # Corresponds to the JSON property `status`
        # @return [Google::Apis::DataformV1beta1::Status]
        attr_accessor :status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @evaluation_time = args[:evaluation_time] if args.key?(:evaluation_time)
          @status = args[:status] if args.key?(:status)
        end
      end
      
      # Represents the Git state of a file with uncommitted changes.
      class UncommittedFileChange
        include Google::Apis::Core::Hashable
      
        # The file's full path including filename, relative to the workspace root.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        # Output only. Indicates the status of the file.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @path = args[:path] if args.key?(:path)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # Represents a Dataform workflow configuration.
      class WorkflowConfig
        include Google::Apis::Core::Hashable
      
        # Output only. The timestamp of when the WorkflowConfig was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Optional. Optional schedule (in cron format) for automatic execution of this
        # workflow config.
        # Corresponds to the JSON property `cronSchedule`
        # @return [String]
        attr_accessor :cron_schedule
      
        # Optional. Disables automatic creation of workflow invocations.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Includes various configuration options for a workflow invocation. If both `
        # included_targets` and `included_tags` are unset, all actions will be included.
        # Corresponds to the JSON property `invocationConfig`
        # @return [Google::Apis::DataformV1beta1::InvocationConfig]
        attr_accessor :invocation_config
      
        # Identifier. The workflow config's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. Records of the 10 most recent scheduled execution attempts,
        # ordered in descending order of `execution_time`. Updated whenever automatic
        # creation of a workflow invocation is triggered by cron_schedule.
        # Corresponds to the JSON property `recentScheduledExecutionRecords`
        # @return [Array<Google::Apis::DataformV1beta1::ScheduledExecutionRecord>]
        attr_accessor :recent_scheduled_execution_records
      
        # Required. The name of the release config whose release_compilation_result
        # should be executed. Must be in the format `projects/*/locations/*/repositories/
        # */releaseConfigs/*`.
        # Corresponds to the JSON property `releaseConfig`
        # @return [String]
        attr_accessor :release_config
      
        # Optional. Specifies the time zone to be used when interpreting cron_schedule.
        # Must be a time zone name from the [time zone database](https://en.wikipedia.
        # org/wiki/List_of_tz_database_time_zones). If left unspecified, the default is `
        # UTC`.
        # Corresponds to the JSON property `timeZone`
        # @return [String]
        attr_accessor :time_zone
      
        # Output only. The timestamp of when the WorkflowConfig was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        # Represents a trigger configuration for a workflow.
        # Corresponds to the JSON property `workflowTriggerConfig`
        # @return [Google::Apis::DataformV1beta1::WorkflowTriggerConfig]
        attr_accessor :workflow_trigger_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @cron_schedule = args[:cron_schedule] if args.key?(:cron_schedule)
          @disabled = args[:disabled] if args.key?(:disabled)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @invocation_config = args[:invocation_config] if args.key?(:invocation_config)
          @name = args[:name] if args.key?(:name)
          @recent_scheduled_execution_records = args[:recent_scheduled_execution_records] if args.key?(:recent_scheduled_execution_records)
          @release_config = args[:release_config] if args.key?(:release_config)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
          @update_time = args[:update_time] if args.key?(:update_time)
          @workflow_trigger_config = args[:workflow_trigger_config] if args.key?(:workflow_trigger_config)
        end
      end
      
      # Represents a single invocation of a compilation result.
      class WorkflowInvocation
        include Google::Apis::Core::Hashable
      
        # Immutable. The name of the compilation result to use for this invocation. Must
        # be in the format `projects/*/locations/*/repositories/*/compilationResults/*`.
        # Corresponds to the JSON property `compilationResult`
        # @return [String]
        attr_accessor :compilation_result
      
        # Describes encryption state of a resource.
        # Corresponds to the JSON property `dataEncryptionState`
        # @return [Google::Apis::DataformV1beta1::DataEncryptionState]
        attr_accessor :data_encryption_state
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Includes various configuration options for a workflow invocation. If both `
        # included_targets` and `included_tags` are unset, all actions will be included.
        # Corresponds to the JSON property `invocationConfig`
        # @return [Google::Apis::DataformV1beta1::InvocationConfig]
        attr_accessor :invocation_config
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `invocationTiming`
        # @return [Google::Apis::DataformV1beta1::Interval]
        attr_accessor :invocation_timing
      
        # Output only. The workflow invocation's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Defines the pipeline type and path within the Git repository.
        # Corresponds to the JSON property `pipelineConfig`
        # @return [Google::Apis::DataformV1beta1::PipelineConfig]
        attr_accessor :pipeline_config
      
        # Metadata used to identify if a resource is user scoped.
        # Corresponds to the JSON property `privateResourceMetadata`
        # @return [Google::Apis::DataformV1beta1::PrivateResourceMetadata]
        attr_accessor :private_resource_metadata
      
        # Output only. The resolved compilation result that was used to create this
        # invocation. Will be in the format `projects/*/locations/*/repositories/*/
        # compilationResults/*`.
        # Corresponds to the JSON property `resolvedCompilationResult`
        # @return [String]
        attr_accessor :resolved_compilation_result
      
        # Output only. This workflow invocation's current state.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Immutable. The name of the workflow config to invoke. Must be in the format `
        # projects/*/locations/*/repositories/*/workflowConfigs/*`.
        # Corresponds to the JSON property `workflowConfig`
        # @return [String]
        attr_accessor :workflow_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @compilation_result = args[:compilation_result] if args.key?(:compilation_result)
          @data_encryption_state = args[:data_encryption_state] if args.key?(:data_encryption_state)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @invocation_config = args[:invocation_config] if args.key?(:invocation_config)
          @invocation_timing = args[:invocation_timing] if args.key?(:invocation_timing)
          @name = args[:name] if args.key?(:name)
          @pipeline_config = args[:pipeline_config] if args.key?(:pipeline_config)
          @private_resource_metadata = args[:private_resource_metadata] if args.key?(:private_resource_metadata)
          @resolved_compilation_result = args[:resolved_compilation_result] if args.key?(:resolved_compilation_result)
          @state = args[:state] if args.key?(:state)
          @workflow_config = args[:workflow_config] if args.key?(:workflow_config)
        end
      end
      
      # Represents a single action in a workflow invocation.
      class WorkflowInvocationAction
        include Google::Apis::Core::Hashable
      
        # Represents a workflow action that will run against BigQuery.
        # Corresponds to the JSON property `bigqueryAction`
        # @return [Google::Apis::DataformV1beta1::BigQueryAction]
        attr_accessor :bigquery_action
      
        # Represents a workflow action that will run a BigQuery unit test.
        # Corresponds to the JSON property `bigqueryUnitTestAction`
        # @return [Google::Apis::DataformV1beta1::BigQueryUnitTestAction]
        attr_accessor :bigquery_unit_test_action
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `canonicalTarget`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :canonical_target
      
        # Represents a workflow action that will run a Data Preparation.
        # Corresponds to the JSON property `dataPreparationAction`
        # @return [Google::Apis::DataformV1beta1::DataPreparationAction]
        attr_accessor :data_preparation_action
      
        # Output only. If and only if action's state is FAILED a failure reason is set.
        # Corresponds to the JSON property `failureReason`
        # @return [String]
        attr_accessor :failure_reason
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Represents a time interval, encoded as a Timestamp start (inclusive) and a
        # Timestamp end (exclusive). The start must be less than or equal to the end.
        # When the start equals the end, the interval is empty (matches no time). When
        # both start and end are unspecified, the interval matches any time.
        # Corresponds to the JSON property `invocationTiming`
        # @return [Google::Apis::DataformV1beta1::Interval]
        attr_accessor :invocation_timing
      
        # Represents a workflow action that will run against a Notebook runtime.
        # Corresponds to the JSON property `notebookAction`
        # @return [Google::Apis::DataformV1beta1::NotebookAction]
        attr_accessor :notebook_action
      
        # Output only. This action's current state.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # Represents an action identifier. If the action writes output, the output will
        # be written to the referenced database object.
        # Corresponds to the JSON property `target`
        # @return [Google::Apis::DataformV1beta1::Target]
        attr_accessor :target
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bigquery_action = args[:bigquery_action] if args.key?(:bigquery_action)
          @bigquery_unit_test_action = args[:bigquery_unit_test_action] if args.key?(:bigquery_unit_test_action)
          @canonical_target = args[:canonical_target] if args.key?(:canonical_target)
          @data_preparation_action = args[:data_preparation_action] if args.key?(:data_preparation_action)
          @failure_reason = args[:failure_reason] if args.key?(:failure_reason)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @invocation_timing = args[:invocation_timing] if args.key?(:invocation_timing)
          @notebook_action = args[:notebook_action] if args.key?(:notebook_action)
          @state = args[:state] if args.key?(:state)
          @target = args[:target] if args.key?(:target)
        end
      end
      
      # The trigger definition to invoke a workflow.
      class WorkflowTrigger
        include Google::Apis::Core::Hashable
      
        # Represents a table update trigger configuration.
        # Corresponds to the JSON property `tableUpdateTrigger`
        # @return [Google::Apis::DataformV1beta1::TableUpdateTrigger]
        attr_accessor :table_update_trigger
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @table_update_trigger = args[:table_update_trigger] if args.key?(:table_update_trigger)
        end
      end
      
      # Represents a trigger configuration for a workflow.
      class WorkflowTriggerConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The condition to use when triggering the workflow.
        # Corresponds to the JSON property `condition`
        # @return [String]
        attr_accessor :condition
      
        # Output only. The timestamp of the last successful trigger evaluation.
        # Corresponds to the JSON property `lastSuccessfulEvaluationTime`
        # @return [String]
        attr_accessor :last_successful_evaluation_time
      
        # Optional. The effective maximum wait time duration for the trigger condition
        # to be met. If not specified, the workflow won't be triggered until conditions
        # are met.
        # Corresponds to the JSON property `maxWaitDuration`
        # @return [String]
        attr_accessor :max_wait_duration
      
        # Optional. Minimum duration between two consecutive executions. If not
        # specified, the workflow will be executed every time trigger conditions are met
        # and there is no ongoing workflow execution.
        # Corresponds to the JSON property `minExecutionDuration`
        # @return [String]
        attr_accessor :min_execution_duration
      
        # Output only. Records of the 10 most recent trigger evaluations, ordered in
        # descending order of `evaluation_time`. Updated whenever the service evaluates
        # the trigger conditions (via polling or upon receiving a push event).
        # Corresponds to the JSON property `recentTriggerEvaluationRecords`
        # @return [Array<Google::Apis::DataformV1beta1::TriggerEvaluationRecord>]
        attr_accessor :recent_trigger_evaluation_records
      
        # Required. The trigger definitions to invoke a workflow.
        # Corresponds to the JSON property `workflowTriggers`
        # @return [Array<Google::Apis::DataformV1beta1::WorkflowTrigger>]
        attr_accessor :workflow_triggers
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @condition = args[:condition] if args.key?(:condition)
          @last_successful_evaluation_time = args[:last_successful_evaluation_time] if args.key?(:last_successful_evaluation_time)
          @max_wait_duration = args[:max_wait_duration] if args.key?(:max_wait_duration)
          @min_execution_duration = args[:min_execution_duration] if args.key?(:min_execution_duration)
          @recent_trigger_evaluation_records = args[:recent_trigger_evaluation_records] if args.key?(:recent_trigger_evaluation_records)
          @workflow_triggers = args[:workflow_triggers] if args.key?(:workflow_triggers)
        end
      end
      
      # Represents a Dataform Git workspace.
      class Workspace
        include Google::Apis::Core::Hashable
      
        # Output only. The timestamp of when the workspace was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Describes encryption state of a resource.
        # Corresponds to the JSON property `dataEncryptionState`
        # @return [Google::Apis::DataformV1beta1::DataEncryptionState]
        attr_accessor :data_encryption_state
      
        # Optional. Input only. Immutable. The maximum depth of the Git repository to
        # checkout for this workspace. If defined and greater than 0, the Git repository
        # will be created as a shallow clone with the given depth, otherwise a full
        # clone will be performed. This field is available only for GitHub, GitLab and
        # 1p repositories with enabled branch management.
        # Corresponds to the JSON property `depth`
        # @return [Fixnum]
        attr_accessor :depth
      
        # Optional. If set to true, workspaces will not be moved if its linked
        # Repository is moved. Instead, it will be deleted.
        # Corresponds to the JSON property `disableMoves`
        # @return [Boolean]
        attr_accessor :disable_moves
        alias_method :disable_moves?, :disable_moves
      
        # Immutable. Controls the enablement of branch checkout for the workspace. When
        # set to True, the workspace will be allowed to checkout branches.
        # Corresponds to the JSON property `enableBranchManagement`
        # @return [Boolean]
        attr_accessor :enable_branch_management
        alias_method :enable_branch_management?, :enable_branch_management
      
        # Output only. All the metadata information that is used internally to serve the
        # resource. For example: timestamps, flags, status fields, etc. The format of
        # this field is a JSON string.
        # Corresponds to the JSON property `internalMetadata`
        # @return [String]
        attr_accessor :internal_metadata
      
        # Identifier. The workspace's name.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. Input only. Immutable. The name of the default upstream branch for
        # all pull/push operations in the remote repository for this workspace. If empty,
        # the HEAD branch from repository will be used.
        # Corresponds to the JSON property `originalBranch`
        # @return [String]
        attr_accessor :original_branch
      
        # Metadata used to identify if a resource is user scoped.
        # Corresponds to the JSON property `privateResourceMetadata`
        # @return [Google::Apis::DataformV1beta1::PrivateResourceMetadata]
        attr_accessor :private_resource_metadata
      
        # Output only. If set to true, the workspace was created as a shallow clone.
        # Will be set to true if the depth field is set to a value greater than 0,
        # otherwise it will be set to false.
        # Corresponds to the JSON property `shallow`
        # @return [Boolean]
        attr_accessor :shallow
        alias_method :shallow?, :shallow
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @create_time = args[:create_time] if args.key?(:create_time)
          @data_encryption_state = args[:data_encryption_state] if args.key?(:data_encryption_state)
          @depth = args[:depth] if args.key?(:depth)
          @disable_moves = args[:disable_moves] if args.key?(:disable_moves)
          @enable_branch_management = args[:enable_branch_management] if args.key?(:enable_branch_management)
          @internal_metadata = args[:internal_metadata] if args.key?(:internal_metadata)
          @name = args[:name] if args.key?(:name)
          @original_branch = args[:original_branch] if args.key?(:original_branch)
          @private_resource_metadata = args[:private_resource_metadata] if args.key?(:private_resource_metadata)
          @shallow = args[:shallow] if args.key?(:shallow)
        end
      end
      
      # Configures workspace compilation overrides for a repository. Primarily used by
      # the UI (`console.cloud.google.com`). `schema_suffix` and `table_prefix` can
      # have a special expression - `$`workspaceName``, which refers to the workspace
      # name from which the compilation results will be created. API callers are
      # expected to resolve the expression in these overrides and provide them
      # explicitly in `code_compilation_config` (https://cloud.google.com/dataform/
      # reference/rest/v1beta1/projects.locations.repositories.compilationResults#
      # codecompilationconfig) when creating workspace-scoped compilation results.
      class WorkspaceCompilationOverrides
        include Google::Apis::Core::Hashable
      
        # Optional. The default database (Google Cloud project ID).
        # Corresponds to the JSON property `defaultDatabase`
        # @return [String]
        attr_accessor :default_database
      
        # Optional. The suffix that should be appended to all schema (BigQuery dataset
        # ID) names.
        # Corresponds to the JSON property `schemaSuffix`
        # @return [String]
        attr_accessor :schema_suffix
      
        # Optional. The prefix that should be prepended to all table names.
        # Corresponds to the JSON property `tablePrefix`
        # @return [String]
        attr_accessor :table_prefix
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @default_database = args[:default_database] if args.key?(:default_database)
          @schema_suffix = args[:schema_suffix] if args.key?(:schema_suffix)
          @table_prefix = args[:table_prefix] if args.key?(:table_prefix)
        end
      end
      
      # Represents the write file operation (for files added or modified).
      class WriteFile
        include Google::Apis::Core::Hashable
      
        # The file's contents.
        # Corresponds to the JSON property `contents`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :contents
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contents = args[:contents] if args.key?(:contents)
        end
      end
      
      # `WriteFile` request message.
      class WriteFileRequest
        include Google::Apis::Core::Hashable
      
        # Required. The file's contents.
        # Corresponds to the JSON property `contents`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :contents
      
        # Required. The file.
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contents = args[:contents] if args.key?(:contents)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # `WriteFile` response message.
      class WriteFileResponse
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
