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
      
      class ActionErrorTable
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ActionIncrementalLoadMode
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ActionLoadConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ActionSimpleLoadMode
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ActionSqlDefinition
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Assertion
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BigQueryAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BigQueryUnitTest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BigQueryUnitTestAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Binding
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class BranchMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CancelOperationRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CancelWorkflowInvocationRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CancelWorkflowInvocationResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CheckoutWorkspaceBranchRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CodeCompilationConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ColumnDescriptor
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommitAuthor
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommitLogEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommitMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommitRepositoryChangesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommitRepositoryChangesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommitWorkspaceChangesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CommitWorkspaceChangesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CompilationError
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CompilationResult
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CompilationResultAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ComputeRepositoryAccessTokenStatusResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Config
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DataEncryptionState
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DataPreparation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DataPreparationAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Declaration
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeleteBranchRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeleteBranchResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeleteFile
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeleteFolderTreeRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeleteRepositoryLongRunningRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DeleteTeamFolderTreeRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DirectoryEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DirectorySearchResult
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Empty
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EndUserAuthConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EndUserAuthenticationConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ErrorTable
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Expr
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchCurrentWorkspaceBranchResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchFileDiffResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchFileGitStatusesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchGitAheadBehindResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchRemoteBranchesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchRepositoryHistoryResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchWorkspaceBranchesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FetchWorkspaceHistoryResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FileOperation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FileSearchResult
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FilesystemEntryMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Folder
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class FolderContentsEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GcsRepositorySnapshotDestination
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GcsRepositorySnapshotMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GitRemoteSettings
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GraphEdgeTable
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GraphEndpoint
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GraphField
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GraphLabel
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GraphNodeTable
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class IamPolicyOverrideView
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class IncrementalLoadMode
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class IncrementalTableConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InstallNpmPackagesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InstallNpmPackagesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Interval
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class InvocationConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCompilationResultsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLocationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListOperationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListReleaseConfigsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListRepositoriesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListWorkflowConfigsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListWorkflowInvocationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListWorkspacesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LoadConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Location
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MakeDirectoryRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MakeDirectoryResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MoveDirectoryRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MoveDirectoryResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MoveFileRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MoveFileResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MoveFolderRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MoveRepositoryRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Notebook
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NotebookAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class NotebookRuntimeOptions
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OAuthConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Operation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class OperationMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Operations
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PipelineConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Policy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PolicyName
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PrivateResourceMetadata
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PropertyGraph
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PullGitCommitsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PullGitCommitsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PushGitCommitsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class PushGitCommitsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QueryCompilationResultActionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QueryDirectoryContentsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QueryFolderContentsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QueryRepositoryDirectoryContentsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QueryTeamFolderContentsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QueryUserRootContentsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class QueryWorkflowInvocationActionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReadFileResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReadRepositoryFileResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Relation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RelationDescriptor
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ReleaseConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RemoveDirectoryRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RemoveDirectoryResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RemoveFileRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RemoveFileResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Repository
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ResetWorkspaceChangesRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ResetWorkspaceChangesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RootContentsEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ScheduledExecutionRecord
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ScheduledReleaseRecord
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SearchFilesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SearchResult
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SearchTeamFoldersResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SetIamPolicyRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SimpleLoadMode
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SqlDefinition
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SshAuthenticationConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Status
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SyncWorkspaceRefsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SyncWorkspaceRefsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TableUpdateTrigger
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Target
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TeamFolder
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TeamFolderContentsEntry
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TeamFolderSearchResult
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TestIamPermissionsRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TestIamPermissionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TriggerEvaluationRecord
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class UncommittedFileChange
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WorkflowConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WorkflowInvocation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WorkflowInvocationAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WorkflowTrigger
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WorkflowTriggerConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Workspace
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WorkspaceCompilationOverrides
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WriteFile
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WriteFileRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WriteFileResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ActionErrorTable
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :retention_days, as: 'retentionDays'
          property :target, as: 'target', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
        end
      end
      
      class ActionIncrementalLoadMode
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :column, as: 'column'
        end
      end
      
      class ActionLoadConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :append, as: 'append', class: Google::Apis::DataformV1beta1::ActionSimpleLoadMode, decorator: Google::Apis::DataformV1beta1::ActionSimpleLoadMode::Representation
      
          property :maximum, as: 'maximum', class: Google::Apis::DataformV1beta1::ActionIncrementalLoadMode, decorator: Google::Apis::DataformV1beta1::ActionIncrementalLoadMode::Representation
      
          property :replace, as: 'replace', class: Google::Apis::DataformV1beta1::ActionSimpleLoadMode, decorator: Google::Apis::DataformV1beta1::ActionSimpleLoadMode::Representation
      
          property :unique, as: 'unique', class: Google::Apis::DataformV1beta1::ActionIncrementalLoadMode, decorator: Google::Apis::DataformV1beta1::ActionIncrementalLoadMode::Representation
      
        end
      end
      
      class ActionSimpleLoadMode
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class ActionSqlDefinition
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :error_table, as: 'errorTable', class: Google::Apis::DataformV1beta1::ActionErrorTable, decorator: Google::Apis::DataformV1beta1::ActionErrorTable::Representation
      
          property :load_config, as: 'loadConfig', class: Google::Apis::DataformV1beta1::ActionLoadConfig, decorator: Google::Apis::DataformV1beta1::ActionLoadConfig::Representation
      
          property :query, as: 'query'
        end
      end
      
      class Assertion
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :dependency_targets, as: 'dependencyTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :disabled, as: 'disabled'
          property :parent_action, as: 'parentAction', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :relation_descriptor, as: 'relationDescriptor', class: Google::Apis::DataformV1beta1::RelationDescriptor, decorator: Google::Apis::DataformV1beta1::RelationDescriptor::Representation
      
          property :select_query, as: 'selectQuery'
          collection :tags, as: 'tags'
        end
      end
      
      class BigQueryAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :job_id, as: 'jobId'
          property :sql_script, as: 'sqlScript'
        end
      end
      
      class BigQueryUnitTest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :dependency_targets, as: 'dependencyTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :disabled, as: 'disabled'
          property :display_name, as: 'displayName'
          property :expected_output_query, as: 'expectedOutputQuery'
          collection :tags, as: 'tags'
          property :test_query, as: 'testQuery'
        end
      end
      
      class BigQueryUnitTestAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :actual_results_job_id, as: 'actualResultsJobId'
          property :actual_results_sql_script, as: 'actualResultsSqlScript'
          property :expected_results_job_id, as: 'expectedResultsJobId'
          property :expected_results_sql_script, as: 'expectedResultsSqlScript'
          property :total_billed_bytes, :numeric_string => true, as: 'totalBilledBytes'
          property :total_processed_bytes, :numeric_string => true, as: 'totalProcessedBytes'
        end
      end
      
      class Binding
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :condition, as: 'condition', class: Google::Apis::DataformV1beta1::Expr, decorator: Google::Apis::DataformV1beta1::Expr::Representation
      
          collection :members, as: 'members'
          property :role, as: 'role'
        end
      end
      
      class BranchMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :branch_name, as: 'branchName'
          property :last_commit, as: 'lastCommit', class: Google::Apis::DataformV1beta1::CommitLogEntry, decorator: Google::Apis::DataformV1beta1::CommitLogEntry::Representation
      
        end
      end
      
      class CancelOperationRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class CancelWorkflowInvocationRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class CancelWorkflowInvocationResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class CheckoutWorkspaceBranchRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :branch, as: 'branch'
          property :create_if_not_exists, as: 'createIfNotExists'
          property :source_branch, as: 'sourceBranch'
        end
      end
      
      class CodeCompilationConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :assertion_schema, as: 'assertionSchema'
          property :builtin_assertion_name_prefix, as: 'builtinAssertionNamePrefix'
          property :database_suffix, as: 'databaseSuffix'
          property :default_database, as: 'defaultDatabase'
          property :default_location, as: 'defaultLocation'
          property :default_notebook_runtime_options, as: 'defaultNotebookRuntimeOptions', class: Google::Apis::DataformV1beta1::NotebookRuntimeOptions, decorator: Google::Apis::DataformV1beta1::NotebookRuntimeOptions::Representation
      
          property :default_schema, as: 'defaultSchema'
          property :lineage_enabled, as: 'lineageEnabled'
          property :pipeline_config, as: 'pipelineConfig', class: Google::Apis::DataformV1beta1::PipelineConfig, decorator: Google::Apis::DataformV1beta1::PipelineConfig::Representation
      
          property :schema_suffix, as: 'schemaSuffix'
          property :table_prefix, as: 'tablePrefix'
          hash :vars, as: 'vars'
        end
      end
      
      class ColumnDescriptor
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :bigquery_policy_tags, as: 'bigqueryPolicyTags'
          property :description, as: 'description'
          collection :path, as: 'path'
        end
      end
      
      class CommitAuthor
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :email_address, as: 'emailAddress'
          property :name, as: 'name'
        end
      end
      
      class CommitLogEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :author, as: 'author', class: Google::Apis::DataformV1beta1::CommitAuthor, decorator: Google::Apis::DataformV1beta1::CommitAuthor::Representation
      
          property :commit_message, as: 'commitMessage'
          property :commit_sha, as: 'commitSha'
          property :commit_time, as: 'commitTime'
        end
      end
      
      class CommitMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :author, as: 'author', class: Google::Apis::DataformV1beta1::CommitAuthor, decorator: Google::Apis::DataformV1beta1::CommitAuthor::Representation
      
          property :commit_message, as: 'commitMessage'
        end
      end
      
      class CommitRepositoryChangesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :commit_metadata, as: 'commitMetadata', class: Google::Apis::DataformV1beta1::CommitMetadata, decorator: Google::Apis::DataformV1beta1::CommitMetadata::Representation
      
          hash :file_operations, as: 'fileOperations', class: Google::Apis::DataformV1beta1::FileOperation, decorator: Google::Apis::DataformV1beta1::FileOperation::Representation
      
          property :required_head_commit_sha, as: 'requiredHeadCommitSha'
        end
      end
      
      class CommitRepositoryChangesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :commit_sha, as: 'commitSha'
        end
      end
      
      class CommitWorkspaceChangesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :author, as: 'author', class: Google::Apis::DataformV1beta1::CommitAuthor, decorator: Google::Apis::DataformV1beta1::CommitAuthor::Representation
      
          property :commit_message, as: 'commitMessage'
          collection :paths, as: 'paths'
        end
      end
      
      class CommitWorkspaceChangesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class CompilationError
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :action_target, as: 'actionTarget', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :message, as: 'message'
          property :path, as: 'path'
          property :stack, as: 'stack'
        end
      end
      
      class CompilationResult
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :code_compilation_config, as: 'codeCompilationConfig', class: Google::Apis::DataformV1beta1::CodeCompilationConfig, decorator: Google::Apis::DataformV1beta1::CodeCompilationConfig::Representation
      
          collection :compilation_errors, as: 'compilationErrors', class: Google::Apis::DataformV1beta1::CompilationError, decorator: Google::Apis::DataformV1beta1::CompilationError::Representation
      
          property :create_time, as: 'createTime'
          property :data_encryption_state, as: 'dataEncryptionState', class: Google::Apis::DataformV1beta1::DataEncryptionState, decorator: Google::Apis::DataformV1beta1::DataEncryptionState::Representation
      
          property :dataform_core_version, as: 'dataformCoreVersion'
          property :gcs_repository_snapshot_metadata, as: 'gcsRepositorySnapshotMetadata', class: Google::Apis::DataformV1beta1::GcsRepositorySnapshotMetadata, decorator: Google::Apis::DataformV1beta1::GcsRepositorySnapshotMetadata::Representation
      
          property :git_commitish, as: 'gitCommitish'
          property :internal_metadata, as: 'internalMetadata'
          property :name, as: 'name'
          property :private_resource_metadata, as: 'privateResourceMetadata', class: Google::Apis::DataformV1beta1::PrivateResourceMetadata, decorator: Google::Apis::DataformV1beta1::PrivateResourceMetadata::Representation
      
          property :release_config, as: 'releaseConfig'
          property :resolved_git_commit_sha, as: 'resolvedGitCommitSha'
          property :workspace, as: 'workspace'
        end
      end
      
      class CompilationResultAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :assertion, as: 'assertion', class: Google::Apis::DataformV1beta1::Assertion, decorator: Google::Apis::DataformV1beta1::Assertion::Representation
      
          property :bigquery_unit_test, as: 'bigqueryUnitTest', class: Google::Apis::DataformV1beta1::BigQueryUnitTest, decorator: Google::Apis::DataformV1beta1::BigQueryUnitTest::Representation
      
          property :canonical_target, as: 'canonicalTarget', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :data_preparation, as: 'dataPreparation', class: Google::Apis::DataformV1beta1::DataPreparation, decorator: Google::Apis::DataformV1beta1::DataPreparation::Representation
      
          property :declaration, as: 'declaration', class: Google::Apis::DataformV1beta1::Declaration, decorator: Google::Apis::DataformV1beta1::Declaration::Representation
      
          property :file_path, as: 'filePath'
          property :internal_metadata, as: 'internalMetadata'
          property :notebook, as: 'notebook', class: Google::Apis::DataformV1beta1::Notebook, decorator: Google::Apis::DataformV1beta1::Notebook::Representation
      
          property :operations, as: 'operations', class: Google::Apis::DataformV1beta1::Operations, decorator: Google::Apis::DataformV1beta1::Operations::Representation
      
          property :property_graph, as: 'propertyGraph', class: Google::Apis::DataformV1beta1::PropertyGraph, decorator: Google::Apis::DataformV1beta1::PropertyGraph::Representation
      
          property :relation, as: 'relation', class: Google::Apis::DataformV1beta1::Relation, decorator: Google::Apis::DataformV1beta1::Relation::Representation
      
          property :target, as: 'target', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
        end
      end
      
      class ComputeRepositoryAccessTokenStatusResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :token_status, as: 'tokenStatus'
        end
      end
      
      class Config
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :default_kms_key_name, as: 'defaultKmsKeyName'
          property :internal_metadata, as: 'internalMetadata'
          property :name, as: 'name'
        end
      end
      
      class DataEncryptionState
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :kms_key_version_name, as: 'kmsKeyVersionName'
        end
      end
      
      class DataPreparation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contents_sql, as: 'contentsSql', class: Google::Apis::DataformV1beta1::SqlDefinition, decorator: Google::Apis::DataformV1beta1::SqlDefinition::Representation
      
          property :contents_yaml, as: 'contentsYaml'
          collection :dependency_targets, as: 'dependencyTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :disabled, as: 'disabled'
          collection :tags, as: 'tags'
        end
      end
      
      class DataPreparationAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contents_sql, as: 'contentsSql', class: Google::Apis::DataformV1beta1::ActionSqlDefinition, decorator: Google::Apis::DataformV1beta1::ActionSqlDefinition::Representation
      
          property :contents_yaml, as: 'contentsYaml'
          property :generated_sql, as: 'generatedSql'
          property :job_id, as: 'jobId'
        end
      end
      
      class Declaration
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :relation_descriptor, as: 'relationDescriptor', class: Google::Apis::DataformV1beta1::RelationDescriptor, decorator: Google::Apis::DataformV1beta1::RelationDescriptor::Representation
      
        end
      end
      
      class DeleteBranchRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :branch, as: 'branch'
          property :force, as: 'force'
        end
      end
      
      class DeleteBranchResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class DeleteFile
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class DeleteFolderTreeRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :force, as: 'force'
        end
      end
      
      class DeleteRepositoryLongRunningRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :force, as: 'force'
        end
      end
      
      class DeleteTeamFolderTreeRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :force, as: 'force'
        end
      end
      
      class DirectoryEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :directory, as: 'directory'
          property :file, as: 'file'
          property :metadata, as: 'metadata', class: Google::Apis::DataformV1beta1::FilesystemEntryMetadata, decorator: Google::Apis::DataformV1beta1::FilesystemEntryMetadata::Representation
      
        end
      end
      
      class DirectorySearchResult
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :path, as: 'path'
        end
      end
      
      class Empty
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class EndUserAuthConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :oauth_config, as: 'oauthConfig', class: Google::Apis::DataformV1beta1::OAuthConfig, decorator: Google::Apis::DataformV1beta1::OAuthConfig::Representation
      
        end
      end
      
      class EndUserAuthenticationConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :oauth_config, as: 'oauthConfig', class: Google::Apis::DataformV1beta1::OAuthConfig, decorator: Google::Apis::DataformV1beta1::OAuthConfig::Representation
      
          property :user_email, as: 'userEmail'
        end
      end
      
      class ErrorTable
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :retention_days, as: 'retentionDays'
          property :target, as: 'target', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
        end
      end
      
      class Expr
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :description, as: 'description'
          property :expression, as: 'expression'
          property :location, as: 'location'
          property :title, as: 'title'
        end
      end
      
      class FetchCurrentWorkspaceBranchResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :branch_name, as: 'branchName'
        end
      end
      
      class FetchFileDiffResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :formatted_diff, as: 'formattedDiff'
        end
      end
      
      class FetchFileGitStatusesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :uncommitted_file_changes, as: 'uncommittedFileChanges', class: Google::Apis::DataformV1beta1::UncommittedFileChange, decorator: Google::Apis::DataformV1beta1::UncommittedFileChange::Representation
      
        end
      end
      
      class FetchGitAheadBehindResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :commits_ahead, as: 'commitsAhead'
          property :commits_behind, as: 'commitsBehind'
        end
      end
      
      class FetchRemoteBranchesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :branches, as: 'branches'
        end
      end
      
      class FetchRepositoryHistoryResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :commits, as: 'commits', class: Google::Apis::DataformV1beta1::CommitLogEntry, decorator: Google::Apis::DataformV1beta1::CommitLogEntry::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class FetchWorkspaceBranchesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :branches, as: 'branches', class: Google::Apis::DataformV1beta1::BranchMetadata, decorator: Google::Apis::DataformV1beta1::BranchMetadata::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class FetchWorkspaceHistoryResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :commits, as: 'commits', class: Google::Apis::DataformV1beta1::CommitLogEntry, decorator: Google::Apis::DataformV1beta1::CommitLogEntry::Representation
      
          property :next_page_token, as: 'nextPageToken'
          property :reaches_shallow_boundary, as: 'reachesShallowBoundary'
        end
      end
      
      class FileOperation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :delete_file, as: 'deleteFile', class: Google::Apis::DataformV1beta1::DeleteFile, decorator: Google::Apis::DataformV1beta1::DeleteFile::Representation
      
          property :write_file, as: 'writeFile', class: Google::Apis::DataformV1beta1::WriteFile, decorator: Google::Apis::DataformV1beta1::WriteFile::Representation
      
        end
      end
      
      class FileSearchResult
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :path, as: 'path'
        end
      end
      
      class FilesystemEntryMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :size_bytes, :numeric_string => true, as: 'sizeBytes'
          property :update_time, as: 'updateTime'
        end
      end
      
      class Folder
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :containing_folder, as: 'containingFolder'
          property :create_time, as: 'createTime'
          property :creator_iam_principal, as: 'creatorIamPrincipal'
          property :display_name, as: 'displayName'
          property :internal_metadata, as: 'internalMetadata'
          property :name, as: 'name'
          property :team_folder_name, as: 'teamFolderName'
          property :update_time, as: 'updateTime'
        end
      end
      
      class FolderContentsEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :folder, as: 'folder', class: Google::Apis::DataformV1beta1::Folder, decorator: Google::Apis::DataformV1beta1::Folder::Representation
      
          property :repository, as: 'repository', class: Google::Apis::DataformV1beta1::Repository, decorator: Google::Apis::DataformV1beta1::Repository::Representation
      
        end
      end
      
      class GcsRepositorySnapshotDestination
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :repository_snapshot_uri, as: 'repositorySnapshotUri'
        end
      end
      
      class GcsRepositorySnapshotMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :crc32c_checksum, as: 'crc32cChecksum'
          property :generation, :numeric_string => true, as: 'generation'
          property :repository_snapshot_uri, as: 'repositorySnapshotUri'
        end
      end
      
      class GitRemoteSettings
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :account_connector, as: 'accountConnector'
          property :authentication_token_secret_version, as: 'authenticationTokenSecretVersion'
          property :default_branch, as: 'defaultBranch'
          property :effective_default_branch, as: 'effectiveDefaultBranch'
          property :git_repository_link, as: 'gitRepositoryLink'
          property :ssh_authentication_config, as: 'sshAuthenticationConfig', class: Google::Apis::DataformV1beta1::SshAuthenticationConfig, decorator: Google::Apis::DataformV1beta1::SshAuthenticationConfig::Representation
      
          property :token_status, as: 'tokenStatus'
          property :url, as: 'url'
        end
      end
      
      class GraphEdgeTable
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :data_source, as: 'dataSource', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :destination, as: 'destination', class: Google::Apis::DataformV1beta1::GraphEndpoint, decorator: Google::Apis::DataformV1beta1::GraphEndpoint::Representation
      
          property :edge_name, as: 'edgeName'
          collection :keys, as: 'keys'
          collection :labels, as: 'labels', class: Google::Apis::DataformV1beta1::GraphLabel, decorator: Google::Apis::DataformV1beta1::GraphLabel::Representation
      
          property :source, as: 'source', class: Google::Apis::DataformV1beta1::GraphEndpoint, decorator: Google::Apis::DataformV1beta1::GraphEndpoint::Representation
      
        end
      end
      
      class GraphEndpoint
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :edge_columns, as: 'edgeColumns'
          property :node, as: 'node'
          collection :node_columns, as: 'nodeColumns'
        end
      end
      
      class GraphField
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :description, as: 'description'
          property :expression, as: 'expression'
          property :field_name, as: 'fieldName'
          collection :synonyms, as: 'synonyms'
        end
      end
      
      class GraphLabel
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :all_columns, as: 'allColumns'
          property :description, as: 'description'
          collection :excluded_columns, as: 'excludedColumns'
          collection :fields, as: 'fields', class: Google::Apis::DataformV1beta1::GraphField, decorator: Google::Apis::DataformV1beta1::GraphField::Representation
      
          property :is_default, as: 'isDefault'
          property :label_name, as: 'labelName'
          collection :synonyms, as: 'synonyms'
        end
      end
      
      class GraphNodeTable
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :data_source, as: 'dataSource', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          collection :keys, as: 'keys'
          collection :labels, as: 'labels', class: Google::Apis::DataformV1beta1::GraphLabel, decorator: Google::Apis::DataformV1beta1::GraphLabel::Representation
      
          property :node_name, as: 'nodeName'
        end
      end
      
      class IamPolicyOverrideView
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :iam_policy_name, as: 'iamPolicyName', class: Google::Apis::DataformV1beta1::PolicyName, decorator: Google::Apis::DataformV1beta1::PolicyName::Representation
      
          property :is_active, as: 'isActive'
        end
      end
      
      class IncrementalLoadMode
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :column, as: 'column'
        end
      end
      
      class IncrementalTableConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :incremental_post_operations, as: 'incrementalPostOperations'
          collection :incremental_pre_operations, as: 'incrementalPreOperations'
          property :incremental_select_query, as: 'incrementalSelectQuery'
          property :refresh_disabled, as: 'refreshDisabled'
          collection :unique_key_parts, as: 'uniqueKeyParts'
          property :update_partition_filter, as: 'updatePartitionFilter'
        end
      end
      
      class InstallNpmPackagesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :pipeline_config, as: 'pipelineConfig', class: Google::Apis::DataformV1beta1::PipelineConfig, decorator: Google::Apis::DataformV1beta1::PipelineConfig::Representation
      
        end
      end
      
      class InstallNpmPackagesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class Interval
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end_time, as: 'endTime'
          property :start_time, as: 'startTime'
        end
      end
      
      class InvocationConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :concurrent_actions_limit, as: 'concurrentActionsLimit'
          property :effective_lineage_emission_mode, as: 'effectiveLineageEmissionMode'
          property :end_user_auth_config, as: 'endUserAuthConfig', class: Google::Apis::DataformV1beta1::EndUserAuthenticationConfig, decorator: Google::Apis::DataformV1beta1::EndUserAuthenticationConfig::Representation
      
          property :execution_mode, as: 'executionMode'
          property :fully_refresh_incremental_tables_enabled, as: 'fullyRefreshIncrementalTablesEnabled'
          collection :included_tags, as: 'includedTags'
          collection :included_targets, as: 'includedTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :lineage_emission_mode, as: 'lineageEmissionMode'
          property :query_priority, as: 'queryPriority'
          property :service_account, as: 'serviceAccount'
          property :transitive_dependencies_included, as: 'transitiveDependenciesIncluded'
          property :transitive_dependents_included, as: 'transitiveDependentsIncluded'
        end
      end
      
      class ListCompilationResultsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :compilation_results, as: 'compilationResults', class: Google::Apis::DataformV1beta1::CompilationResult, decorator: Google::Apis::DataformV1beta1::CompilationResult::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListLocationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :locations, as: 'locations', class: Google::Apis::DataformV1beta1::Location, decorator: Google::Apis::DataformV1beta1::Location::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListOperationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :operations, as: 'operations', class: Google::Apis::DataformV1beta1::Operation, decorator: Google::Apis::DataformV1beta1::Operation::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListReleaseConfigsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :release_configs, as: 'releaseConfigs', class: Google::Apis::DataformV1beta1::ReleaseConfig, decorator: Google::Apis::DataformV1beta1::ReleaseConfig::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListRepositoriesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :repositories, as: 'repositories', class: Google::Apis::DataformV1beta1::Repository, decorator: Google::Apis::DataformV1beta1::Repository::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListWorkflowConfigsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
          collection :workflow_configs, as: 'workflowConfigs', class: Google::Apis::DataformV1beta1::WorkflowConfig, decorator: Google::Apis::DataformV1beta1::WorkflowConfig::Representation
      
        end
      end
      
      class ListWorkflowInvocationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
          collection :workflow_invocations, as: 'workflowInvocations', class: Google::Apis::DataformV1beta1::WorkflowInvocation, decorator: Google::Apis::DataformV1beta1::WorkflowInvocation::Representation
      
        end
      end
      
      class ListWorkspacesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
          collection :workspaces, as: 'workspaces', class: Google::Apis::DataformV1beta1::Workspace, decorator: Google::Apis::DataformV1beta1::Workspace::Representation
      
        end
      end
      
      class LoadConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :append, as: 'append', class: Google::Apis::DataformV1beta1::SimpleLoadMode, decorator: Google::Apis::DataformV1beta1::SimpleLoadMode::Representation
      
          property :maximum, as: 'maximum', class: Google::Apis::DataformV1beta1::IncrementalLoadMode, decorator: Google::Apis::DataformV1beta1::IncrementalLoadMode::Representation
      
          property :replace, as: 'replace', class: Google::Apis::DataformV1beta1::SimpleLoadMode, decorator: Google::Apis::DataformV1beta1::SimpleLoadMode::Representation
      
          property :unique, as: 'unique', class: Google::Apis::DataformV1beta1::IncrementalLoadMode, decorator: Google::Apis::DataformV1beta1::IncrementalLoadMode::Representation
      
        end
      end
      
      class Location
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :display_name, as: 'displayName'
          hash :labels, as: 'labels'
          property :location_id, as: 'locationId'
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
        end
      end
      
      class MakeDirectoryRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :path, as: 'path'
        end
      end
      
      class MakeDirectoryResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class MoveDirectoryRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :new_path, as: 'newPath'
          property :path, as: 'path'
        end
      end
      
      class MoveDirectoryResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class MoveFileRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :new_path, as: 'newPath'
          property :path, as: 'path'
        end
      end
      
      class MoveFileResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class MoveFolderRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :destination_containing_folder, as: 'destinationContainingFolder'
        end
      end
      
      class MoveRepositoryRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :destination_containing_folder, as: 'destinationContainingFolder'
        end
      end
      
      class Notebook
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contents, as: 'contents'
          collection :dependency_targets, as: 'dependencyTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :disabled, as: 'disabled'
          collection :tags, as: 'tags'
        end
      end
      
      class NotebookAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contents, as: 'contents'
          property :file_path, as: 'filePath'
          property :job_id, as: 'jobId'
        end
      end
      
      class NotebookRuntimeOptions
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :ai_platform_notebook_runtime_template, as: 'aiPlatformNotebookRuntimeTemplate'
          property :gcs_output_bucket, as: 'gcsOutputBucket'
          property :gcs_repository_snapshot_destination, as: 'gcsRepositorySnapshotDestination', class: Google::Apis::DataformV1beta1::GcsRepositorySnapshotDestination, decorator: Google::Apis::DataformV1beta1::GcsRepositorySnapshotDestination::Representation
      
        end
      end
      
      class OAuthConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :additional_oauth_scopes, as: 'additionalOauthScopes'
        end
      end
      
      class Operation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :done, as: 'done'
          property :error, as: 'error', class: Google::Apis::DataformV1beta1::Status, decorator: Google::Apis::DataformV1beta1::Status::Representation
      
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
          hash :response, as: 'response'
        end
      end
      
      class OperationMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :api_version, as: 'apiVersion'
          property :cancel_requested, as: 'cancelRequested'
          property :create_time, as: 'createTime'
          property :end_time, as: 'endTime'
          property :status_detail, as: 'statusDetail'
          property :target, as: 'target'
          property :verb, as: 'verb'
        end
      end
      
      class Operations
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :dependency_targets, as: 'dependencyTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :disabled, as: 'disabled'
          property :has_output, as: 'hasOutput'
          collection :queries, as: 'queries'
          property :relation_descriptor, as: 'relationDescriptor', class: Google::Apis::DataformV1beta1::RelationDescriptor, decorator: Google::Apis::DataformV1beta1::RelationDescriptor::Representation
      
          collection :tags, as: 'tags'
        end
      end
      
      class PipelineConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :path, as: 'path'
          property :pipeline_type, as: 'pipelineType'
        end
      end
      
      class Policy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :bindings, as: 'bindings', class: Google::Apis::DataformV1beta1::Binding, decorator: Google::Apis::DataformV1beta1::Binding::Representation
      
          property :etag, :base64 => true, as: 'etag'
          property :version, as: 'version'
        end
      end
      
      class PolicyName
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :id, as: 'id'
          property :region, as: 'region'
          property :type, as: 'type'
        end
      end
      
      class PrivateResourceMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :user_scoped, as: 'userScoped'
        end
      end
      
      class PropertyGraph
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :dependency_targets, as: 'dependencyTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :description, as: 'description'
          property :disabled, as: 'disabled'
          collection :edges, as: 'edges', class: Google::Apis::DataformV1beta1::GraphEdgeTable, decorator: Google::Apis::DataformV1beta1::GraphEdgeTable::Representation
      
          property :graph_body, as: 'graphBody'
          collection :nodes, as: 'nodes', class: Google::Apis::DataformV1beta1::GraphNodeTable, decorator: Google::Apis::DataformV1beta1::GraphNodeTable::Representation
      
        end
      end
      
      class PullGitCommitsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :author, as: 'author', class: Google::Apis::DataformV1beta1::CommitAuthor, decorator: Google::Apis::DataformV1beta1::CommitAuthor::Representation
      
          property :remote_branch, as: 'remoteBranch'
        end
      end
      
      class PullGitCommitsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class PushGitCommitsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :remote_branch, as: 'remoteBranch'
        end
      end
      
      class PushGitCommitsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class QueryCompilationResultActionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :compilation_result_actions, as: 'compilationResultActions', class: Google::Apis::DataformV1beta1::CompilationResultAction, decorator: Google::Apis::DataformV1beta1::CompilationResultAction::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class QueryDirectoryContentsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :directory_entries, as: 'directoryEntries', class: Google::Apis::DataformV1beta1::DirectoryEntry, decorator: Google::Apis::DataformV1beta1::DirectoryEntry::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class QueryFolderContentsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :entries, as: 'entries', class: Google::Apis::DataformV1beta1::FolderContentsEntry, decorator: Google::Apis::DataformV1beta1::FolderContentsEntry::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class QueryRepositoryDirectoryContentsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :directory_entries, as: 'directoryEntries', class: Google::Apis::DataformV1beta1::DirectoryEntry, decorator: Google::Apis::DataformV1beta1::DirectoryEntry::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class QueryTeamFolderContentsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :entries, as: 'entries', class: Google::Apis::DataformV1beta1::TeamFolderContentsEntry, decorator: Google::Apis::DataformV1beta1::TeamFolderContentsEntry::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class QueryUserRootContentsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :entries, as: 'entries', class: Google::Apis::DataformV1beta1::RootContentsEntry, decorator: Google::Apis::DataformV1beta1::RootContentsEntry::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class QueryWorkflowInvocationActionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :workflow_invocation_actions, as: 'workflowInvocationActions', class: Google::Apis::DataformV1beta1::WorkflowInvocationAction, decorator: Google::Apis::DataformV1beta1::WorkflowInvocationAction::Representation
      
        end
      end
      
      class ReadFileResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :file_contents, :base64 => true, as: 'fileContents'
        end
      end
      
      class ReadRepositoryFileResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contents, :base64 => true, as: 'contents'
        end
      end
      
      class Relation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          hash :additional_options, as: 'additionalOptions'
          collection :cluster_expressions, as: 'clusterExpressions'
          property :connection, as: 'connection'
          collection :dependency_targets, as: 'dependencyTargets', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :disabled, as: 'disabled'
          property :file_format, as: 'fileFormat'
          property :incremental_table_config, as: 'incrementalTableConfig', class: Google::Apis::DataformV1beta1::IncrementalTableConfig, decorator: Google::Apis::DataformV1beta1::IncrementalTableConfig::Representation
      
          property :partition_expiration_days, as: 'partitionExpirationDays'
          property :partition_expression, as: 'partitionExpression'
          collection :post_operations, as: 'postOperations'
          collection :pre_operations, as: 'preOperations'
          property :relation_descriptor, as: 'relationDescriptor', class: Google::Apis::DataformV1beta1::RelationDescriptor, decorator: Google::Apis::DataformV1beta1::RelationDescriptor::Representation
      
          property :relation_type, as: 'relationType'
          property :require_partition_filter, as: 'requirePartitionFilter'
          property :select_query, as: 'selectQuery'
          property :storage_uri, as: 'storageUri'
          property :table_format, as: 'tableFormat'
          collection :tags, as: 'tags'
        end
      end
      
      class RelationDescriptor
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          hash :bigquery_labels, as: 'bigqueryLabels'
          collection :columns, as: 'columns', class: Google::Apis::DataformV1beta1::ColumnDescriptor, decorator: Google::Apis::DataformV1beta1::ColumnDescriptor::Representation
      
          property :description, as: 'description'
        end
      end
      
      class ReleaseConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :code_compilation_config, as: 'codeCompilationConfig', class: Google::Apis::DataformV1beta1::CodeCompilationConfig, decorator: Google::Apis::DataformV1beta1::CodeCompilationConfig::Representation
      
          property :cron_schedule, as: 'cronSchedule'
          property :disabled, as: 'disabled'
          property :git_commitish, as: 'gitCommitish'
          property :internal_metadata, as: 'internalMetadata'
          property :name, as: 'name'
          collection :recent_scheduled_release_records, as: 'recentScheduledReleaseRecords', class: Google::Apis::DataformV1beta1::ScheduledReleaseRecord, decorator: Google::Apis::DataformV1beta1::ScheduledReleaseRecord::Representation
      
          property :release_compilation_result, as: 'releaseCompilationResult'
          property :time_zone, as: 'timeZone'
        end
      end
      
      class RemoveDirectoryRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :path, as: 'path'
        end
      end
      
      class RemoveDirectoryResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class RemoveFileRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :path, as: 'path'
        end
      end
      
      class RemoveFileResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class Repository
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :containing_folder, as: 'containingFolder'
          property :create_time, as: 'createTime'
          property :data_encryption_state, as: 'dataEncryptionState', class: Google::Apis::DataformV1beta1::DataEncryptionState, decorator: Google::Apis::DataformV1beta1::DataEncryptionState::Representation
      
          property :display_name, as: 'displayName'
          property :end_user_auth_config, as: 'endUserAuthConfig', class: Google::Apis::DataformV1beta1::EndUserAuthConfig, decorator: Google::Apis::DataformV1beta1::EndUserAuthConfig::Representation
      
          property :git_remote_settings, as: 'gitRemoteSettings', class: Google::Apis::DataformV1beta1::GitRemoteSettings, decorator: Google::Apis::DataformV1beta1::GitRemoteSettings::Representation
      
          property :internal_metadata, as: 'internalMetadata'
          property :kms_key_name, as: 'kmsKeyName'
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :npmrc_environment_variables_secret_version, as: 'npmrcEnvironmentVariablesSecretVersion'
          property :service_account, as: 'serviceAccount'
          property :set_authenticated_user_admin, as: 'setAuthenticatedUserAdmin'
          property :team_folder_name, as: 'teamFolderName'
          property :workspace_compilation_overrides, as: 'workspaceCompilationOverrides', class: Google::Apis::DataformV1beta1::WorkspaceCompilationOverrides, decorator: Google::Apis::DataformV1beta1::WorkspaceCompilationOverrides::Representation
      
        end
      end
      
      class ResetWorkspaceChangesRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :clean, as: 'clean'
          collection :paths, as: 'paths'
        end
      end
      
      class ResetWorkspaceChangesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class RootContentsEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :folder, as: 'folder', class: Google::Apis::DataformV1beta1::Folder, decorator: Google::Apis::DataformV1beta1::Folder::Representation
      
          property :repository, as: 'repository', class: Google::Apis::DataformV1beta1::Repository, decorator: Google::Apis::DataformV1beta1::Repository::Representation
      
        end
      end
      
      class ScheduledExecutionRecord
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :error_status, as: 'errorStatus', class: Google::Apis::DataformV1beta1::Status, decorator: Google::Apis::DataformV1beta1::Status::Representation
      
          property :execution_time, as: 'executionTime'
          property :workflow_invocation, as: 'workflowInvocation'
        end
      end
      
      class ScheduledReleaseRecord
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :compilation_result, as: 'compilationResult'
          property :error_status, as: 'errorStatus', class: Google::Apis::DataformV1beta1::Status, decorator: Google::Apis::DataformV1beta1::Status::Representation
      
          property :release_time, as: 'releaseTime'
        end
      end
      
      class SearchFilesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :search_results, as: 'searchResults', class: Google::Apis::DataformV1beta1::SearchResult, decorator: Google::Apis::DataformV1beta1::SearchResult::Representation
      
        end
      end
      
      class SearchResult
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :directory, as: 'directory', class: Google::Apis::DataformV1beta1::DirectorySearchResult, decorator: Google::Apis::DataformV1beta1::DirectorySearchResult::Representation
      
          property :file, as: 'file', class: Google::Apis::DataformV1beta1::FileSearchResult, decorator: Google::Apis::DataformV1beta1::FileSearchResult::Representation
      
        end
      end
      
      class SearchTeamFoldersResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :results, as: 'results', class: Google::Apis::DataformV1beta1::TeamFolderSearchResult, decorator: Google::Apis::DataformV1beta1::TeamFolderSearchResult::Representation
      
        end
      end
      
      class SetIamPolicyRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :policy, as: 'policy', class: Google::Apis::DataformV1beta1::Policy, decorator: Google::Apis::DataformV1beta1::Policy::Representation
      
        end
      end
      
      class SimpleLoadMode
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class SqlDefinition
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :error_table, as: 'errorTable', class: Google::Apis::DataformV1beta1::ErrorTable, decorator: Google::Apis::DataformV1beta1::ErrorTable::Representation
      
          property :load, as: 'load', class: Google::Apis::DataformV1beta1::LoadConfig, decorator: Google::Apis::DataformV1beta1::LoadConfig::Representation
      
          property :query, as: 'query'
        end
      end
      
      class SshAuthenticationConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :host_public_key, as: 'hostPublicKey'
          property :user_private_key_secret_version, as: 'userPrivateKeySecretVersion'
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
      
      class SyncWorkspaceRefsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :deepen, as: 'deepen'
          property :remote_branch_name, as: 'remoteBranchName'
        end
      end
      
      class SyncWorkspaceRefsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class TableUpdateTrigger
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :table, as: 'table', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :trigger_update_time, as: 'triggerUpdateTime'
        end
      end
      
      class Target
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :database, as: 'database'
          property :name, as: 'name'
          property :schema, as: 'schema'
        end
      end
      
      class TeamFolder
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :creator_iam_principal, as: 'creatorIamPrincipal'
          property :display_name, as: 'displayName'
          property :internal_metadata, as: 'internalMetadata'
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
        end
      end
      
      class TeamFolderContentsEntry
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :folder, as: 'folder', class: Google::Apis::DataformV1beta1::Folder, decorator: Google::Apis::DataformV1beta1::Folder::Representation
      
          property :repository, as: 'repository', class: Google::Apis::DataformV1beta1::Repository, decorator: Google::Apis::DataformV1beta1::Repository::Representation
      
        end
      end
      
      class TeamFolderSearchResult
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :team_folder, as: 'teamFolder', class: Google::Apis::DataformV1beta1::TeamFolder, decorator: Google::Apis::DataformV1beta1::TeamFolder::Representation
      
        end
      end
      
      class TestIamPermissionsRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :permissions, as: 'permissions'
        end
      end
      
      class TestIamPermissionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :permissions, as: 'permissions'
        end
      end
      
      class TriggerEvaluationRecord
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :evaluation_time, as: 'evaluationTime'
          property :status, as: 'status', class: Google::Apis::DataformV1beta1::Status, decorator: Google::Apis::DataformV1beta1::Status::Representation
      
        end
      end
      
      class UncommittedFileChange
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :path, as: 'path'
          property :state, as: 'state'
        end
      end
      
      class WorkflowConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :cron_schedule, as: 'cronSchedule'
          property :disabled, as: 'disabled'
          property :internal_metadata, as: 'internalMetadata'
          property :invocation_config, as: 'invocationConfig', class: Google::Apis::DataformV1beta1::InvocationConfig, decorator: Google::Apis::DataformV1beta1::InvocationConfig::Representation
      
          property :name, as: 'name'
          collection :recent_scheduled_execution_records, as: 'recentScheduledExecutionRecords', class: Google::Apis::DataformV1beta1::ScheduledExecutionRecord, decorator: Google::Apis::DataformV1beta1::ScheduledExecutionRecord::Representation
      
          property :release_config, as: 'releaseConfig'
          property :time_zone, as: 'timeZone'
          property :update_time, as: 'updateTime'
          property :workflow_trigger_config, as: 'workflowTriggerConfig', class: Google::Apis::DataformV1beta1::WorkflowTriggerConfig, decorator: Google::Apis::DataformV1beta1::WorkflowTriggerConfig::Representation
      
        end
      end
      
      class WorkflowInvocation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :compilation_result, as: 'compilationResult'
          property :data_encryption_state, as: 'dataEncryptionState', class: Google::Apis::DataformV1beta1::DataEncryptionState, decorator: Google::Apis::DataformV1beta1::DataEncryptionState::Representation
      
          property :internal_metadata, as: 'internalMetadata'
          property :invocation_config, as: 'invocationConfig', class: Google::Apis::DataformV1beta1::InvocationConfig, decorator: Google::Apis::DataformV1beta1::InvocationConfig::Representation
      
          property :invocation_timing, as: 'invocationTiming', class: Google::Apis::DataformV1beta1::Interval, decorator: Google::Apis::DataformV1beta1::Interval::Representation
      
          property :name, as: 'name'
          property :pipeline_config, as: 'pipelineConfig', class: Google::Apis::DataformV1beta1::PipelineConfig, decorator: Google::Apis::DataformV1beta1::PipelineConfig::Representation
      
          property :private_resource_metadata, as: 'privateResourceMetadata', class: Google::Apis::DataformV1beta1::PrivateResourceMetadata, decorator: Google::Apis::DataformV1beta1::PrivateResourceMetadata::Representation
      
          property :resolved_compilation_result, as: 'resolvedCompilationResult'
          property :state, as: 'state'
          property :workflow_config, as: 'workflowConfig'
        end
      end
      
      class WorkflowInvocationAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bigquery_action, as: 'bigqueryAction', class: Google::Apis::DataformV1beta1::BigQueryAction, decorator: Google::Apis::DataformV1beta1::BigQueryAction::Representation
      
          property :bigquery_unit_test_action, as: 'bigqueryUnitTestAction', class: Google::Apis::DataformV1beta1::BigQueryUnitTestAction, decorator: Google::Apis::DataformV1beta1::BigQueryUnitTestAction::Representation
      
          property :canonical_target, as: 'canonicalTarget', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
          property :data_preparation_action, as: 'dataPreparationAction', class: Google::Apis::DataformV1beta1::DataPreparationAction, decorator: Google::Apis::DataformV1beta1::DataPreparationAction::Representation
      
          property :failure_reason, as: 'failureReason'
          property :internal_metadata, as: 'internalMetadata'
          property :invocation_timing, as: 'invocationTiming', class: Google::Apis::DataformV1beta1::Interval, decorator: Google::Apis::DataformV1beta1::Interval::Representation
      
          property :notebook_action, as: 'notebookAction', class: Google::Apis::DataformV1beta1::NotebookAction, decorator: Google::Apis::DataformV1beta1::NotebookAction::Representation
      
          property :state, as: 'state'
          property :target, as: 'target', class: Google::Apis::DataformV1beta1::Target, decorator: Google::Apis::DataformV1beta1::Target::Representation
      
        end
      end
      
      class WorkflowTrigger
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :table_update_trigger, as: 'tableUpdateTrigger', class: Google::Apis::DataformV1beta1::TableUpdateTrigger, decorator: Google::Apis::DataformV1beta1::TableUpdateTrigger::Representation
      
        end
      end
      
      class WorkflowTriggerConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :condition, as: 'condition'
          property :last_successful_evaluation_time, as: 'lastSuccessfulEvaluationTime'
          property :max_wait_duration, as: 'maxWaitDuration'
          property :min_execution_duration, as: 'minExecutionDuration'
          collection :recent_trigger_evaluation_records, as: 'recentTriggerEvaluationRecords', class: Google::Apis::DataformV1beta1::TriggerEvaluationRecord, decorator: Google::Apis::DataformV1beta1::TriggerEvaluationRecord::Representation
      
          collection :workflow_triggers, as: 'workflowTriggers', class: Google::Apis::DataformV1beta1::WorkflowTrigger, decorator: Google::Apis::DataformV1beta1::WorkflowTrigger::Representation
      
        end
      end
      
      class Workspace
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :data_encryption_state, as: 'dataEncryptionState', class: Google::Apis::DataformV1beta1::DataEncryptionState, decorator: Google::Apis::DataformV1beta1::DataEncryptionState::Representation
      
          property :depth, as: 'depth'
          property :disable_moves, as: 'disableMoves'
          property :enable_branch_management, as: 'enableBranchManagement'
          property :internal_metadata, as: 'internalMetadata'
          property :name, as: 'name'
          property :original_branch, as: 'originalBranch'
          property :private_resource_metadata, as: 'privateResourceMetadata', class: Google::Apis::DataformV1beta1::PrivateResourceMetadata, decorator: Google::Apis::DataformV1beta1::PrivateResourceMetadata::Representation
      
          property :shallow, as: 'shallow'
        end
      end
      
      class WorkspaceCompilationOverrides
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :default_database, as: 'defaultDatabase'
          property :schema_suffix, as: 'schemaSuffix'
          property :table_prefix, as: 'tablePrefix'
        end
      end
      
      class WriteFile
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contents, :base64 => true, as: 'contents'
        end
      end
      
      class WriteFileRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contents, :base64 => true, as: 'contents'
          property :path, as: 'path'
        end
      end
      
      class WriteFileResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
    end
  end
end
