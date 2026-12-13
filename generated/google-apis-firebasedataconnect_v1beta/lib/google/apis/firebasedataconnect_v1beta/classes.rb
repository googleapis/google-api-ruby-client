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
    module FirebasedataconnectV1beta
      
      # Settings for AlloyDB instance configuration.
      class AlloyDbInstance
        include Google::Apis::Core::Hashable
      
        # Output only. [Output only] The AlloyDB instance edition.
        # Corresponds to the JSON property `edition`
        # @return [String]
        attr_accessor :edition
      
        # Required. Name of the AlloyDB instance, in the format: ``` projects/`project`/
        # locations/`location`/clusters/`cluster`/instances/`instance` ```
        # Corresponds to the JSON property `instance`
        # @return [String]
        attr_accessor :instance
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @edition = args[:edition] if args.key?(:edition)
          @instance = args[:instance] if args.key?(:instance)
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
      
      # Client caching settings of a connector.
      class ClientCache
        include Google::Apis::Core::Hashable
      
        # Optional. A field that, if true, means that responses served by this connector
        # will include entityIds in GraphQL response extensions. This helps the client
        # SDK cache responses in an improved way, known as "normalized caching", if
        # caching is enabled on the client. Each entityId is a stable key based on
        # primary key values. Therefore, this field should only be set to true if the
        # primary keys of accessed tables do not contain sensitive information.
        # Corresponds to the JSON property `entityIdIncluded`
        # @return [Boolean]
        attr_accessor :entity_id_included
        alias_method :entity_id_included?, :entity_id_included
      
        # Optional. A field that, if true, enables stricter validation on the connector
        # source code to make sure the operation response shapes are suitable for client-
        # side caching. This can include additional errors and warnings. For example,
        # using the same alias for different fields is disallowed, as it may cause
        # conflicts or confusion with normalized caching. (This field is off by default
        # for compatibility, but enabling it is highly recommended to catch common
        # caching pitfalls.)
        # Corresponds to the JSON property `strictValidationEnabled`
        # @return [Boolean]
        attr_accessor :strict_validation_enabled
        alias_method :strict_validation_enabled?, :strict_validation_enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @entity_id_included = args[:entity_id_included] if args.key?(:entity_id_included)
          @strict_validation_enabled = args[:strict_validation_enabled] if args.key?(:strict_validation_enabled)
        end
      end
      
      # Settings for CloudSQL instance configuration.
      class CloudSqlInstance
        include Google::Apis::Core::Hashable
      
        # Output only. [Output only] The Cloud SQL instance edition.
        # Corresponds to the JSON property `edition`
        # @return [String]
        attr_accessor :edition
      
        # Required. Name of the CloudSQL instance, in the format: ``` projects/`project`/
        # locations/`location`/instances/`instance` ```
        # Corresponds to the JSON property `instance`
        # @return [String]
        attr_accessor :instance
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @edition = args[:edition] if args.key?(:edition)
          @instance = args[:instance] if args.key?(:instance)
        end
      end
      
      # A chunk of code.
      class CodeChunk
        include Google::Apis::Core::Hashable
      
        # Required. The code content string.
        # Corresponds to the JSON property `code`
        # @return [String]
        attr_accessor :code
      
        # Optional. Specifies the language if we expand support beyond GraphQL (e.g.,
        # SQL or JSON) The standard is BCP-47 language code.
        # Corresponds to the JSON property `languageCode`
        # @return [String]
        attr_accessor :language_code
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code = args[:code] if args.key?(:code)
          @language_code = args[:language_code] if args.key?(:language_code)
        end
      end
      
      # Connector consists of a set of operations, i.e. queries and mutations.
      class Connector
        include Google::Apis::Core::Hashable
      
        # Optional. Stores small amounts of arbitrary data.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # Client caching settings of a connector.
        # Corresponds to the JSON property `clientCache`
        # @return [Google::Apis::FirebasedataconnectV1beta::ClientCache]
        attr_accessor :client_cache
      
        # Output only. [Output only] Create time stamp.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Optional. Mutable human-readable name. 63 character limit.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Output only. This checksum is computed by the server based on the value of
        # other fields, and may be sent on update and delete requests to ensure the
        # client has an up-to-date value before proceeding. [AIP-154](https://google.aip.
        # dev/154)
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Optional. Labels as key value pairs.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Identifier. The relative resource name of the connector, in the format: ```
        # projects/`project`/locations/`location`/services/`service`/connectors/`
        # connector` ```
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. A field that if true, indicates that the system is working to
        # compile and deploy the connector.
        # Corresponds to the JSON property `reconciling`
        # @return [Boolean]
        attr_accessor :reconciling
        alias_method :reconciling?, :reconciling
      
        # Used to represent a set of source files.
        # Corresponds to the JSON property `source`
        # @return [Google::Apis::FirebasedataconnectV1beta::Source]
        attr_accessor :source
      
        # Output only. System-assigned, unique identifier.
        # Corresponds to the JSON property `uid`
        # @return [String]
        attr_accessor :uid
      
        # Output only. [Output only] Update time stamp.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @annotations = args[:annotations] if args.key?(:annotations)
          @client_cache = args[:client_cache] if args.key?(:client_cache)
          @create_time = args[:create_time] if args.key?(:create_time)
          @display_name = args[:display_name] if args.key?(:display_name)
          @etag = args[:etag] if args.key?(:etag)
          @labels = args[:labels] if args.key?(:labels)
          @name = args[:name] if args.key?(:name)
          @reconciling = args[:reconciling] if args.key?(:reconciling)
          @source = args[:source] if args.key?(:source)
          @uid = args[:uid] if args.key?(:uid)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # SQL Connect specific properties for a path under response.data.
      class DataConnectProperties
        include Google::Apis::Core::Hashable
      
        # A single Entity ID. Set if the path points to a single entity.
        # Corresponds to the JSON property `entityId`
        # @return [String]
        attr_accessor :entity_id
      
        # A list of Entity IDs. Set if the path points to an array of entities. An ID is
        # present for each element of the array at the corresponding index.
        # Corresponds to the JSON property `entityIds`
        # @return [Array<String>]
        attr_accessor :entity_ids
      
        # The server-suggested duration before data under path is considered stale.
        # Corresponds to the JSON property `maxAge`
        # @return [String]
        attr_accessor :max_age
      
        # The path under response.data where the rest of the fields apply. Each element
        # may be a string (field name) or number (array index). The root of response.
        # data is denoted by the empty list `[]`.
        # Corresponds to the JSON property `path`
        # @return [Array<Object>]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @entity_id = args[:entity_id] if args.key?(:entity_id)
          @entity_ids = args[:entity_ids] if args.key?(:entity_ids)
          @max_age = args[:max_age] if args.key?(:max_age)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # A data source that backs Firebase SQL Connect services.
      class Datasource
        include Google::Apis::Core::Hashable
      
        # Settings for HTTP GraphQL server webhook.
        # Corresponds to the JSON property `httpGraphql`
        # @return [Google::Apis::FirebasedataconnectV1beta::HttpGraphql]
        attr_accessor :http_graphql
      
        # Settings for PostgreSQL data source.
        # Corresponds to the JSON property `postgresql`
        # @return [Google::Apis::FirebasedataconnectV1beta::PostgreSql]
        attr_accessor :postgresql
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @http_graphql = args[:http_graphql] if args.key?(:http_graphql)
          @postgresql = args[:postgresql] if args.key?(:postgresql)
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
      
      # The ExecuteMutation request to Firebase SQL Connect.
      class ExecuteMutationRequest
        include Google::Apis::Core::Hashable
      
        # Required. The name of the GraphQL operation name. Required because all
        # Connector operations must be named. See https://graphql.org/learn/queries/#
        # operation-name.
        # Corresponds to the JSON property `operationName`
        # @return [String]
        attr_accessor :operation_name
      
        # Optional. Values for GraphQL variables provided in this request.
        # Corresponds to the JSON property `variables`
        # @return [Hash<String,Object>]
        attr_accessor :variables
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation_name = args[:operation_name] if args.key?(:operation_name)
          @variables = args[:variables] if args.key?(:variables)
        end
      end
      
      # The ExecuteMutation response from Firebase SQL Connect.
      class ExecuteMutationResponse
        include Google::Apis::Core::Hashable
      
        # The result of executing the requested operation.
        # Corresponds to the JSON property `data`
        # @return [Hash<String,Object>]
        attr_accessor :data
      
        # Errors of this response.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::GraphqlError>]
        attr_accessor :errors
      
        # GraphqlResponseExtensions contains additional information of `GraphqlResponse`
        # or `ExecuteQueryResponse`.
        # Corresponds to the JSON property `extensions`
        # @return [Google::Apis::FirebasedataconnectV1beta::GraphqlResponseExtensions]
        attr_accessor :extensions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data = args[:data] if args.key?(:data)
          @errors = args[:errors] if args.key?(:errors)
          @extensions = args[:extensions] if args.key?(:extensions)
        end
      end
      
      # The ExecuteQuery request to Firebase SQL Connect.
      class ExecuteQueryRequest
        include Google::Apis::Core::Hashable
      
        # Required. The name of the GraphQL operation name. Required because all
        # Connector operations must be named. See https://graphql.org/learn/queries/#
        # operation-name.
        # Corresponds to the JSON property `operationName`
        # @return [String]
        attr_accessor :operation_name
      
        # Optional. Values for GraphQL variables provided in this request.
        # Corresponds to the JSON property `variables`
        # @return [Hash<String,Object>]
        attr_accessor :variables
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @operation_name = args[:operation_name] if args.key?(:operation_name)
          @variables = args[:variables] if args.key?(:variables)
        end
      end
      
      # The ExecuteQuery response from Firebase SQL Connect.
      class ExecuteQueryResponse
        include Google::Apis::Core::Hashable
      
        # The result of executing the requested operation.
        # Corresponds to the JSON property `data`
        # @return [Hash<String,Object>]
        attr_accessor :data
      
        # Errors of this response.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::GraphqlError>]
        attr_accessor :errors
      
        # GraphqlResponseExtensions contains additional information of `GraphqlResponse`
        # or `ExecuteQueryResponse`.
        # Corresponds to the JSON property `extensions`
        # @return [Google::Apis::FirebasedataconnectV1beta::GraphqlResponseExtensions]
        attr_accessor :extensions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data = args[:data] if args.key?(:data)
          @errors = args[:errors] if args.key?(:errors)
          @extensions = args[:extensions] if args.key?(:extensions)
        end
      end
      
      # Individual files.
      class File
        include Google::Apis::Core::Hashable
      
        # Required. The file's textual content.
        # Corresponds to the JSON property `content`
        # @return [String]
        attr_accessor :content
      
        # Required. The file name including folder path, if applicable. The path should
        # be relative to a local workspace (e.g. dataconnect/(schema|connector)/*.gql)
        # and not an absolute path (e.g. /absolute/path/(schema|connector)/*.gql).
        # Corresponds to the JSON property `path`
        # @return [String]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @content = args[:content] if args.key?(:content)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # Request message for GenerateQuery.
      class GenerateQueryRequest
        include Google::Apis::Core::Hashable
      
        # Required. The natural language description of the desired query. Example: "
        # Find all users who signed up in the last 7 days."
        # Corresponds to the JSON property `prompt`
        # @return [String]
        attr_accessor :prompt
      
        # Optional. The user's locally defined FDC Schema(s). If not defined, the
        # backend will fetch the user's deployed schema.
        # Corresponds to the JSON property `schemas`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Schema>]
        attr_accessor :schemas
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @prompt = args[:prompt] if args.key?(:prompt)
          @schemas = args[:schemas] if args.key?(:schemas)
        end
      end
      
      # Output for streaming generate query requests
      class GenerateQueryResponse
        include Google::Apis::Core::Hashable
      
        # Represents a chunk of content.
        # Corresponds to the JSON property `part`
        # @return [Google::Apis::FirebasedataconnectV1beta::Part]
        attr_accessor :part
      
        # Represents the progress of the server side generation request.
        # Corresponds to the JSON property `status`
        # @return [Google::Apis::FirebasedataconnectV1beta::GenerationStatus]
        attr_accessor :status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @part = args[:part] if args.key?(:part)
          @status = args[:status] if args.key?(:status)
        end
      end
      
      # Request message for GenerateSchema.
      class GenerateSchemaRequest
        include Google::Apis::Core::Hashable
      
        # Required. The natural language description of the data model to generate.
        # Example: "A blog system with Users, Posts, and Comments. Users can have
        # multiple posts."
        # Corresponds to the JSON property `prompt`
        # @return [String]
        attr_accessor :prompt
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @prompt = args[:prompt] if args.key?(:prompt)
        end
      end
      
      # Output for streaming generate schema requests
      class GenerateSchemaResponse
        include Google::Apis::Core::Hashable
      
        # Represents a chunk of content.
        # Corresponds to the JSON property `part`
        # @return [Google::Apis::FirebasedataconnectV1beta::Part]
        attr_accessor :part
      
        # Represents the progress of the server side generation request.
        # Corresponds to the JSON property `status`
        # @return [Google::Apis::FirebasedataconnectV1beta::GenerationStatus]
        attr_accessor :status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @part = args[:part] if args.key?(:part)
          @status = args[:status] if args.key?(:status)
        end
      end
      
      # Represents the progress of the server side generation request.
      class GenerationStatus
        include Google::Apis::Core::Hashable
      
        # Output only. A message providing more details about the state.
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        # Output only. The state of generation.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @message = args[:message] if args.key?(:message)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # GraphqlError conforms to the GraphQL error spec. https://spec.graphql.org/
      # draft/#sec-Errors Firebase SQL Connect API surfaces `GraphqlError` in various
      # APIs: - Upon compile error, `UpdateSchema` and `UpdateConnector` return Code.
      # Invalid_Argument with a list of `GraphqlError` in error details. - Upon query
      # compile error, `ExecuteGraphql`, `ExecuteGraphqlRead` and `IntrospectGraphql`
      # return Code.OK with a list of `GraphqlError` in response body. - Upon query
      # execution error, `ExecuteGraphql`, `ExecuteGraphqlRead`, `ExecuteMutation`, `
      # ExecuteQuery`, `IntrospectGraphql`, `ImpersonateQuery` and `
      # ImpersonateMutation` all return Code.OK with a list of `GraphqlError` in
      # response body.
      class GraphqlError
        include Google::Apis::Core::Hashable
      
        # GraphqlErrorExtensions contains additional information of `GraphqlError`.
        # Corresponds to the JSON property `extensions`
        # @return [Google::Apis::FirebasedataconnectV1beta::GraphqlErrorExtensions]
        attr_accessor :extensions
      
        # The source locations where the error occurred. Locations should help
        # developers and toolings identify the source of error quickly. Included in
        # admin endpoints (`ExecuteGraphql`, `ExecuteGraphqlRead`, `IntrospectGraphql`, `
        # ImpersonateQuery`, `ImpersonateMutation`, `UpdateSchema` and `UpdateConnector`)
        # to reference the provided GraphQL GQL document. Omitted in `ExecuteMutation`
        # and `ExecuteQuery` since the caller shouldn't have access access the
        # underlying GQL source.
        # Corresponds to the JSON property `locations`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::SourceLocation>]
        attr_accessor :locations
      
        # The detailed error message. The message should help developer understand the
        # underlying problem without leaking internal data.
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        # The result field which could not be populated due to error. Clients can use
        # path to identify whether a null result is intentional or caused by a runtime
        # error. It should be a list of string or index from the root of GraphQL query
        # document.
        # Corresponds to the JSON property `path`
        # @return [Array<Object>]
        attr_accessor :path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @extensions = args[:extensions] if args.key?(:extensions)
          @locations = args[:locations] if args.key?(:locations)
          @message = args[:message] if args.key?(:message)
          @path = args[:path] if args.key?(:path)
        end
      end
      
      # GraphqlErrorExtensions contains additional information of `GraphqlError`.
      class GraphqlErrorExtensions
        include Google::Apis::Core::Hashable
      
        # Maps to canonical gRPC codes. If not specified, it represents `Code.INTERNAL`.
        # Corresponds to the JSON property `code`
        # @return [String]
        attr_accessor :code
      
        # More detailed error message to assist debugging. It contains application
        # business logic that are inappropriate to leak publicly. In the emulator, SQL
        # Connect API always includes it to assist local development and debugging. In
        # the backend, ConnectorService always hides it. GraphqlService without
        # impersonation always include it. GraphqlService with impersonation includes it
        # only if explicitly opted-in with `include_debug_details` in `
        # GraphqlRequestExtensions`.
        # Corresponds to the JSON property `debugDetails`
        # @return [String]
        attr_accessor :debug_details
      
        # The source file name where the error occurred. Included only for `UpdateSchema`
        # and `UpdateConnector`, it corresponds to `File.path` of the provided `Source`.
        # Corresponds to the JSON property `file`
        # @return [String]
        attr_accessor :file
      
        # Warning level describes the severity and required action to suppress this
        # warning when Firebase CLI run into it.
        # Corresponds to the JSON property `warningLevel`
        # @return [String]
        attr_accessor :warning_level
      
        # Workarounds provide suggestions to address the compile errors or warnings.
        # Corresponds to the JSON property `workarounds`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Workaround>]
        attr_accessor :workarounds
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code = args[:code] if args.key?(:code)
          @debug_details = args[:debug_details] if args.key?(:debug_details)
          @file = args[:file] if args.key?(:file)
          @warning_level = args[:warning_level] if args.key?(:warning_level)
          @workarounds = args[:workarounds] if args.key?(:workarounds)
        end
      end
      
      # The GraphQL request to Firebase SQL Connect. It strives to match the GraphQL
      # over HTTP spec. https://github.com/graphql/graphql-over-http/blob/main/spec/
      # GraphQLOverHTTP.md#post
      class GraphqlRequest
        include Google::Apis::Core::Hashable
      
        # GraphqlRequestExtensions contains additional information of `GraphqlRequest`.
        # Corresponds to the JSON property `extensions`
        # @return [Google::Apis::FirebasedataconnectV1beta::GraphqlRequestExtensions]
        attr_accessor :extensions
      
        # Optional. The name of the GraphQL operation name. Required only if `query`
        # contains multiple operations. See https://graphql.org/learn/queries/#operation-
        # name.
        # Corresponds to the JSON property `operationName`
        # @return [String]
        attr_accessor :operation_name
      
        # Required. The GraphQL query document source.
        # Corresponds to the JSON property `query`
        # @return [String]
        attr_accessor :query
      
        # Optional. Values for GraphQL variables provided in this request.
        # Corresponds to the JSON property `variables`
        # @return [Hash<String,Object>]
        attr_accessor :variables
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @extensions = args[:extensions] if args.key?(:extensions)
          @operation_name = args[:operation_name] if args.key?(:operation_name)
          @query = args[:query] if args.key?(:query)
          @variables = args[:variables] if args.key?(:variables)
        end
      end
      
      # GraphqlRequestExtensions contains additional information of `GraphqlRequest`.
      class GraphqlRequestExtensions
        include Google::Apis::Core::Hashable
      
        # Impersonation configures the Firebase Auth context to impersonate.
        # Corresponds to the JSON property `impersonate`
        # @return [Google::Apis::FirebasedataconnectV1beta::Impersonation]
        attr_accessor :impersonate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @impersonate = args[:impersonate] if args.key?(:impersonate)
        end
      end
      
      # The GraphQL response from Firebase SQL Connect. It strives to match the
      # GraphQL over HTTP spec. Note: Firebase SQL Connect always responds with `
      # Content-Type: application/json`. https://github.com/graphql/graphql-over-http/
      # blob/main/spec/GraphQLOverHTTP.md#body
      class GraphqlResponse
        include Google::Apis::Core::Hashable
      
        # The result of the execution of the requested operation. If an error was raised
        # before execution begins, the data entry should not be present in the result. (
        # a request error: https://spec.graphql.org/draft/#sec-Errors.Request-Errors) If
        # an error was raised during the execution that prevented a valid response, the
        # data entry in the response should be null. (a field error: https://spec.
        # graphql.org/draft/#sec-Errors.Error-Result-Format)
        # Corresponds to the JSON property `data`
        # @return [Hash<String,Object>]
        attr_accessor :data
      
        # Errors of this response. If the data entry in the response is not present, the
        # errors entry must be present. It conforms to https://spec.graphql.org/draft/#
        # sec-Errors .
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::GraphqlError>]
        attr_accessor :errors
      
        # GraphqlResponseExtensions contains additional information of `GraphqlResponse`
        # or `ExecuteQueryResponse`.
        # Corresponds to the JSON property `extensions`
        # @return [Google::Apis::FirebasedataconnectV1beta::GraphqlResponseExtensions]
        attr_accessor :extensions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data = args[:data] if args.key?(:data)
          @errors = args[:errors] if args.key?(:errors)
          @extensions = args[:extensions] if args.key?(:extensions)
        end
      end
      
      # GraphqlResponseExtensions contains additional information of `GraphqlResponse`
      # or `ExecuteQueryResponse`.
      class GraphqlResponseExtensions
        include Google::Apis::Core::Hashable
      
        # SQL Connect specific GraphQL extension, a list of paths and properties.
        # Corresponds to the JSON property `dataConnect`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::DataConnectProperties>]
        attr_accessor :data_connect
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_connect = args[:data_connect] if args.key?(:data_connect)
        end
      end
      
      # Message that represents an arbitrary HTTP body. It should only be used for
      # payload formats that can't be represented as JSON, such as raw binary or an
      # HTML page. This message can be used both in streaming and non-streaming API
      # methods in the request as well as the response. It can be used as a top-level
      # request field, which is convenient if one wants to extract parameters from
      # either the URL or HTTP template into the request fields and also want access
      # to the raw HTTP body. Example: message GetResourceRequest ` // A unique
      # request id. string request_id = 1; // The raw HTTP body is bound to this field.
      # google.api.HttpBody http_body = 2; ` service ResourceService ` rpc
      # GetResource(GetResourceRequest) returns (google.api.HttpBody); rpc
      # UpdateResource(google.api.HttpBody) returns (google.protobuf.Empty); ` Example
      # with streaming methods: service CaldavService ` rpc GetCalendar(stream google.
      # api.HttpBody) returns (stream google.api.HttpBody); rpc UpdateCalendar(stream
      # google.api.HttpBody) returns (stream google.api.HttpBody); ` Use of this type
      # only changes how the request and response bodies are handled, all other
      # features will continue to work unchanged.
      class HttpBody
        include Google::Apis::Core::Hashable
      
        # The HTTP Content-Type header value specifying the content type of the body.
        # Corresponds to the JSON property `contentType`
        # @return [String]
        attr_accessor :content_type
      
        # The HTTP request/response body as raw binary.
        # Corresponds to the JSON property `data`
        # NOTE: Values are automatically base64 encoded/decoded in the client library.
        # @return [String]
        attr_accessor :data
      
        # Application specific response metadata. Must be set in the first response for
        # streaming APIs.
        # Corresponds to the JSON property `extensions`
        # @return [Array<Hash<String,Object>>]
        attr_accessor :extensions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @content_type = args[:content_type] if args.key?(:content_type)
          @data = args[:data] if args.key?(:data)
          @extensions = args[:extensions] if args.key?(:extensions)
        end
      end
      
      # Settings for HTTP GraphQL server webhook.
      class HttpGraphql
        include Google::Apis::Core::Hashable
      
        # Optional. Timeout duration for the HTTP request.
        # Corresponds to the JSON property `timeout`
        # @return [String]
        attr_accessor :timeout
      
        # Required. The endpoint of the HTTP GraphQL server.
        # Corresponds to the JSON property `uri`
        # @return [String]
        attr_accessor :uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @timeout = args[:timeout] if args.key?(:timeout)
          @uri = args[:uri] if args.key?(:uri)
        end
      end
      
      # The Impersonate request to Firebase SQL Connect.
      class ImpersonateRequest
        include Google::Apis::Core::Hashable
      
        # GraphqlRequestExtensions contains additional information of `GraphqlRequest`.
        # Corresponds to the JSON property `extensions`
        # @return [Google::Apis::FirebasedataconnectV1beta::GraphqlRequestExtensions]
        attr_accessor :extensions
      
        # Required. The name of the GraphQL operation name. Required because all
        # Connector operations must be named. See https://graphql.org/learn/queries/#
        # operation-name.
        # Corresponds to the JSON property `operationName`
        # @return [String]
        attr_accessor :operation_name
      
        # Optional. Values for GraphQL variables provided in this request.
        # Corresponds to the JSON property `variables`
        # @return [Hash<String,Object>]
        attr_accessor :variables
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @extensions = args[:extensions] if args.key?(:extensions)
          @operation_name = args[:operation_name] if args.key?(:operation_name)
          @variables = args[:variables] if args.key?(:variables)
        end
      end
      
      # Impersonation configures the Firebase Auth context to impersonate.
      class Impersonation
        include Google::Apis::Core::Hashable
      
        # Evaluate the auth policy with a customized JWT auth token. Should follow the
        # Firebase Auth token format. https://firebase.google.com/docs/rules/rules-and-
        # auth For example: a verified user may have auth_claims of `"sub": , "
        # email_verified": true`
        # Corresponds to the JSON property `authClaims`
        # @return [Hash<String,Object>]
        attr_accessor :auth_claims
      
        # Optional. If set, include debug details in GraphQL error extensions.
        # Corresponds to the JSON property `includeDebugDetails`
        # @return [Boolean]
        attr_accessor :include_debug_details
        alias_method :include_debug_details?, :include_debug_details
      
        # Evaluate the auth policy as an unauthenticated request. Can only be set to
        # true.
        # Corresponds to the JSON property `unauthenticated`
        # @return [Boolean]
        attr_accessor :unauthenticated
        alias_method :unauthenticated?, :unauthenticated
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auth_claims = args[:auth_claims] if args.key?(:auth_claims)
          @include_debug_details = args[:include_debug_details] if args.key?(:include_debug_details)
          @unauthenticated = args[:unauthenticated] if args.key?(:unauthenticated)
        end
      end
      
      # Message for response to listing Connectors. By default, `connectors.source`
      # will not be included in the response. To specify the fields included in the
      # response, the response field mask can be provided by using the query parameter
      # `$fields` or the header `X-Goog-FieldMask`.
      class ListConnectorsResponse
        include Google::Apis::Core::Hashable
      
        # The list of Connectors.
        # Corresponds to the JSON property `connectors`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Connector>]
        attr_accessor :connectors
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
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
          @connectors = args[:connectors] if args.key?(:connectors)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # The response message for Locations.ListLocations.
      class ListLocationsResponse
        include Google::Apis::Core::Hashable
      
        # A list of locations that matches the specified filter in the request.
        # Corresponds to the JSON property `locations`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Location>]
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
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Operation>]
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
      
      # Message for response to listing Schemas. By default, `schemas.source` will not
      # be included in the response. To specify the fields included in the response,
      # the response field mask can be provided by using the query parameter `$fields`
      # or the header `X-Goog-FieldMask`.
      class ListSchemasResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The list of Schemas.
        # Corresponds to the JSON property `schemas`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Schema>]
        attr_accessor :schemas
      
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
          @schemas = args[:schemas] if args.key?(:schemas)
          @unreachable = args[:unreachable] if args.key?(:unreachable)
        end
      end
      
      # Message for response to listing Services.
      class ListServicesResponse
        include Google::Apis::Core::Hashable
      
        # A token, which can be sent as `page_token` to retrieve the next page. If this
        # field is omitted, there are no subsequent pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # The list of Services.
        # Corresponds to the JSON property `services`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Service>]
        attr_accessor :services
      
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
          @services = args[:services] if args.key?(:services)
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
      
      # Request message for `MigrateSchema`. Next tag: 7
      class MigrateSchemaRequest
        include Google::Apis::Core::Hashable
      
        # Optional. Execution mode controlling DDL execution and ledger recording.
        # Defaults to EXECUTE_AND_RECORD.
        # Corresponds to the JSON property `executionMode`
        # @return [String]
        attr_accessor :execution_mode
      
        # Required. Ordered migration steps from `./sql/migrations/` (or a single ad-hoc
        # step). Backend compares submitted versions against `firebasesql.
        # schema_migrations`: already-applied steps are verified for SQL immutability
        # and skipped, while unapplied steps (`version > MAX(applied_version)`) are
        # executed. All unapplied transactional steps in a single request execute
        # atomically within one database transaction (BEGIN ... COMMIT): either every
        # unapplied step commits and is recorded in the ledger, or the entire request
        # rolls back. An unapplied step containing CREATE INDEX CONCURRENTLY or DROP
        # INDEX CONCURRENTLY cannot be mixed with other unapplied steps and must be the
        # sole unapplied step executed in the request.
        # Corresponds to the JSON property `migrationSteps`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::MigrationStep>]
        attr_accessor :migration_steps
      
        # Optional. When true, runs preflight validation (syntax, applied-step
        # immutability, sequence ordering, CONCURRENTLY isolation, and SAVEPOINT catalog
        # checks) without committing mutations to the database.
        # Corresponds to the JSON property `validateOnly`
        # @return [Boolean]
        attr_accessor :validate_only
        alias_method :validate_only?, :validate_only
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @execution_mode = args[:execution_mode] if args.key?(:execution_mode)
          @migration_steps = args[:migration_steps] if args.key?(:migration_steps)
          @validate_only = args[:validate_only] if args.key?(:validate_only)
        end
      end
      
      # An individual unit of migration work. Next tag: 4
      class MigrationStep
        include Google::Apis::Core::Hashable
      
        # Optional. Descriptive migration label (e.g. "create_accounts_table"). If
        # omitted, defaults to "adhoc".
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. Raw multi-statement SQL script. The backend splits it into
        # individual statements before execution; callers do not pre-split. Required
        # whenever the request executes or records DDL, which is every publicly
        # available execution mode; omitting it returns INVALID_ARGUMENT.
        # Corresponds to the JSON property `sql`
        # @return [String]
        attr_accessor :sql
      
        # Optional. Monotonic 14-digit UTC timestamp (YYYYMMDDHHMMSS), matching the
        # timestamp prefix of the developer's migration filename. Constrained to `^[0-9]`
        # 14`$`. - When specified (file migrations): If `version` is already recorded in
        # `firebasesql.schema_migrations`, the backend verifies that `sql` matches the
        # recorded statements and skips execution. If `version` is unapplied, the
        # backend validates `version > MAX(applied_version)` and records the value
        # unchanged, so the ledger row and the on-disk filename stay identical. - When
        # omitted (Console/ad-hoc): Backend auto-generates a 14-digit UTC timestamp.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @sql = args[:sql] if args.key?(:sql)
          @version = args[:version] if args.key?(:version)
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
        # @return [Google::Apis::FirebasedataconnectV1beta::Status]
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
      
      # Represents the metadata of the long-running operation. Note: This message is
      # auto-generated by CCFE. CCFE's storage, called Resource Metadata Store (RMS),
      # holds metadata about long-running operations (i.e. OperationMetadata) and
      # resources (i.e. ResourceMetadata). OperationMetadata documents the status of
      # the operation. See [CCFE documentation for sidechannel data](https://g3doc.
      # corp.google.com/cloud/control2/g3doc/dev/codelab_extras/sidechannel.md?cl=head#
      # sidechannel-data) and yaqs/4289526912465764352.
      class OperationMetadata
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
      
        # Output only. Identifies whether the user has requested cancellation of the
        # operation. Operations that have been cancelled successfully have Operation.
        # error value with a google.rpc.Status.code of 1, corresponding to `Code.
        # CANCELLED`.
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
          @requested_cancellation = args[:requested_cancellation] if args.key?(:requested_cancellation)
          @status_message = args[:status_message] if args.key?(:status_message)
          @target = args[:target] if args.key?(:target)
          @verb = args[:verb] if args.key?(:verb)
        end
      end
      
      # Represents a chunk of content.
      class Part
        include Google::Apis::Core::Hashable
      
        # A chunk of code.
        # Corresponds to the JSON property `codeChunk`
        # @return [Google::Apis::FirebasedataconnectV1beta::CodeChunk]
        attr_accessor :code_chunk
      
        # A chunk of conversational text.
        # Corresponds to the JSON property `textChunk`
        # @return [Google::Apis::FirebasedataconnectV1beta::TextChunk]
        attr_accessor :text_chunk
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code_chunk = args[:code_chunk] if args.key?(:code_chunk)
          @text_chunk = args[:text_chunk] if args.key?(:text_chunk)
        end
      end
      
      # Settings for PostgreSQL data source.
      class PostgreSql
        include Google::Apis::Core::Hashable
      
        # Settings for AlloyDB instance configuration.
        # Corresponds to the JSON property `alloydb`
        # @return [Google::Apis::FirebasedataconnectV1beta::AlloyDbInstance]
        attr_accessor :alloydb
      
        # Settings for CloudSQL instance configuration.
        # Corresponds to the JSON property `cloudSql`
        # @return [Google::Apis::FirebasedataconnectV1beta::CloudSqlInstance]
        attr_accessor :cloud_sql
      
        # Required. Name of the PostgreSQL database.
        # Corresponds to the JSON property `database`
        # @return [String]
        attr_accessor :database
      
        # Output only. Ephemeral is true if this SQL Connect service is served from
        # temporary in-memory emulation of Postgres. While Cloud SQL is being
        # provisioned, the SQL Connect service provides the ephemeral service to help
        # developers get started. Once the Cloud SQL is provisioned, SQL Connect service
        # will transfer its data on a best-effort basis to the Cloud SQL instance.
        # WARNING: Ephemeral data sources will expire after 24 hour. The data will be
        # lost if they aren't transferred to the Cloud SQL instance. WARNING: When `
        # ephemeral=true`, mutations to the database are not guaranteed to be durably
        # persisted, even if an OK status code is returned. All or parts of the data may
        # be lost or reverted to earlier versions.
        # Corresponds to the JSON property `ephemeral`
        # @return [Boolean]
        attr_accessor :ephemeral
        alias_method :ephemeral?, :ephemeral
      
        # Optional. User-configured PostgreSQL schema. Defaults to "public" if not
        # specified.
        # Corresponds to the JSON property `schema`
        # @return [String]
        attr_accessor :schema
      
        # Optional. Configure how to perform automatic PostgreSQL schema migration
        # before deploying the FDC schema. This is an additive-only operation.
        # Corresponds to the JSON property `schemaMigration`
        # @return [String]
        attr_accessor :schema_migration
      
        # Optional. Configure how much PostgreSQL schema validation to perform against
        # the live database before deploying the FDC schema.
        # Corresponds to the JSON property `schemaValidation`
        # @return [String]
        attr_accessor :schema_validation
      
        # No Postgres data source is linked. If set, don't allow `database` and `
        # schema_validation` to be configured.
        # Corresponds to the JSON property `unlinked`
        # @return [Boolean]
        attr_accessor :unlinked
        alias_method :unlinked?, :unlinked
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alloydb = args[:alloydb] if args.key?(:alloydb)
          @cloud_sql = args[:cloud_sql] if args.key?(:cloud_sql)
          @database = args[:database] if args.key?(:database)
          @ephemeral = args[:ephemeral] if args.key?(:ephemeral)
          @schema = args[:schema] if args.key?(:schema)
          @schema_migration = args[:schema_migration] if args.key?(:schema_migration)
          @schema_validation = args[:schema_validation] if args.key?(:schema_validation)
          @unlinked = args[:unlinked] if args.key?(:unlinked)
        end
      end
      
      # The application schema of a Firebase SQL Connect service.
      class Schema
        include Google::Apis::Core::Hashable
      
        # Optional. Stores small amounts of arbitrary data.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # Output only. [Output only] Create time stamp.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Required. The data sources linked in the schema.
        # Corresponds to the JSON property `datasources`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Datasource>]
        attr_accessor :datasources
      
        # Optional. Mutable human-readable name. 63 character limit.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Output only. This checksum is computed by the server based on the value of
        # other fields, and may be sent on update and delete requests to ensure the
        # client has an up-to-date value before proceeding. [AIP-154](https://google.aip.
        # dev/154)
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Optional. Labels as key value pairs.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Identifier. The relative resource name of the schema, in the format: ```
        # projects/`project`/locations/`location`/services/`service`/schemas/`schema` ```
        # Right now, the only supported schema is "main".
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. A field that if true, indicates that the system is working to
        # compile and deploy the schema.
        # Corresponds to the JSON property `reconciling`
        # @return [Boolean]
        attr_accessor :reconciling
        alias_method :reconciling?, :reconciling
      
        # Used to represent a set of source files.
        # Corresponds to the JSON property `source`
        # @return [Google::Apis::FirebasedataconnectV1beta::Source]
        attr_accessor :source
      
        # Output only. System-assigned, unique identifier.
        # Corresponds to the JSON property `uid`
        # @return [String]
        attr_accessor :uid
      
        # Output only. [Output only] Update time stamp.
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
          @datasources = args[:datasources] if args.key?(:datasources)
          @display_name = args[:display_name] if args.key?(:display_name)
          @etag = args[:etag] if args.key?(:etag)
          @labels = args[:labels] if args.key?(:labels)
          @name = args[:name] if args.key?(:name)
          @reconciling = args[:reconciling] if args.key?(:reconciling)
          @source = args[:source] if args.key?(:source)
          @uid = args[:uid] if args.key?(:uid)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # A Firebase SQL Connect service.
      class Service
        include Google::Apis::Core::Hashable
      
        # Optional. Stores small amounts of arbitrary data.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # Output only. The list of connectors in this service. Connectors returned in
        # this collection are a summary view. Authoritative lifecycle metadata and
        # entity tags are omitted from embedded representations. Call `GetConnector` to
        # retrieve the complete resource.
        # Corresponds to the JSON property `connectors`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Connector>]
        attr_accessor :connectors
      
        # Output only. [Output only] Create time stamp.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Optional. Mutable human-readable name. 63 character limit.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        # Output only. This checksum is computed by the server based on the value of
        # other fields, and may be sent on update and delete requests to ensure the
        # client has an up-to-date value before proceeding. [AIP-154](https://google.aip.
        # dev/154)
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Used to represent a set of source files.
        # Corresponds to the JSON property `graphqlSource`
        # @return [Google::Apis::FirebasedataconnectV1beta::Source]
        attr_accessor :graphql_source
      
        # Optional. Labels as key value pairs.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Identifier. The relative resource name of the Firebase SQL Connect service, in
        # the format: ``` projects/`project`/locations/`location`/services/`service` ```
        # Note that the service ID is specific to Firebase SQL Connect and does not
        # correspond to any of the instance IDs of the underlying data source
        # connections.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Output only. A field that if true, indicates that the system is working update
        # the service.
        # Corresponds to the JSON property `reconciling`
        # @return [Boolean]
        attr_accessor :reconciling
        alias_method :reconciling?, :reconciling
      
        # Optional. The list of schemas in this service. Schemas returned in this
        # collection are a summary view. Authoritative lifecycle metadata and entity
        # tags are omitted from embedded representations. Call `GetSchema` to retrieve
        # the complete resource.
        # Corresponds to the JSON property `schemas`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::Schema>]
        attr_accessor :schemas
      
        # Used to represent a set of source files.
        # Corresponds to the JSON property `source`
        # @return [Google::Apis::FirebasedataconnectV1beta::Source]
        attr_accessor :source
      
        # Used to represent a set of source files.
        # Corresponds to the JSON property `sqlSource`
        # @return [Google::Apis::FirebasedataconnectV1beta::Source]
        attr_accessor :sql_source
      
        # Output only. System-assigned, unique identifier.
        # Corresponds to the JSON property `uid`
        # @return [String]
        attr_accessor :uid
      
        # Output only. [Output only] Update time stamp.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @annotations = args[:annotations] if args.key?(:annotations)
          @connectors = args[:connectors] if args.key?(:connectors)
          @create_time = args[:create_time] if args.key?(:create_time)
          @display_name = args[:display_name] if args.key?(:display_name)
          @etag = args[:etag] if args.key?(:etag)
          @graphql_source = args[:graphql_source] if args.key?(:graphql_source)
          @labels = args[:labels] if args.key?(:labels)
          @name = args[:name] if args.key?(:name)
          @reconciling = args[:reconciling] if args.key?(:reconciling)
          @schemas = args[:schemas] if args.key?(:schemas)
          @source = args[:source] if args.key?(:source)
          @sql_source = args[:sql_source] if args.key?(:sql_source)
          @uid = args[:uid] if args.key?(:uid)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # Used to represent a set of source files.
      class Source
        include Google::Apis::Core::Hashable
      
        # Required. The files that comprise the source set.
        # Corresponds to the JSON property `files`
        # @return [Array<Google::Apis::FirebasedataconnectV1beta::File>]
        attr_accessor :files
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @files = args[:files] if args.key?(:files)
        end
      end
      
      # SourceLocation references a location in a GraphQL source.
      class SourceLocation
        include Google::Apis::Core::Hashable
      
        # Column number starting at 1.
        # Corresponds to the JSON property `column`
        # @return [Fixnum]
        attr_accessor :column
      
        # Line number starting at 1.
        # Corresponds to the JSON property `line`
        # @return [Fixnum]
        attr_accessor :line
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @column = args[:column] if args.key?(:column)
          @line = args[:line] if args.key?(:line)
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
      
      # A chunk of conversational text.
      class TextChunk
        include Google::Apis::Core::Hashable
      
        # Required. The text content string.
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
      
      # Workaround provides suggestions to address errors and warnings.
      class Workaround
        include Google::Apis::Core::Hashable
      
        # Description of this workaround.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Why would this workaround address the error and warning.
        # Corresponds to the JSON property `reason`
        # @return [String]
        attr_accessor :reason
      
        # A suggested code snippet to fix the error and warning.
        # Corresponds to the JSON property `replace`
        # @return [String]
        attr_accessor :replace
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @description = args[:description] if args.key?(:description)
          @reason = args[:reason] if args.key?(:reason)
          @replace = args[:replace] if args.key?(:replace)
        end
      end
    end
  end
end
