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

require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'
require 'google/apis/core/hashable'
require 'google/apis/errors'

module Google
  module Apis
    module NetworkmanagementV1
      # Network Management API
      #
      # The Network Management API provides a collection of network performance
      #  monitoring and diagnostic capabilities.
      #
      # @example
      #    require 'google/apis/networkmanagement_v1'
      #
      #    Networkmanagement = Google::Apis::NetworkmanagementV1 # Alias the module
      #    service = Networkmanagement::NetworkManagementService.new
      #
      # @see https://cloud.google.com/
      class NetworkManagementService < Google::Apis::Core::BaseService
        DEFAULT_ENDPOINT_TEMPLATE = "https://networkmanagement.$UNIVERSE_DOMAIN$/"

        # @return [String]
        #  API key. Your API key identifies your project and provides you with API access,
        #  quota, and reports. Required unless you provide an OAuth 2.0 token.
        attr_accessor :key

        # @return [String]
        #  Available to use for quota purposes for server-side applications. Can be any
        #  arbitrary string assigned to a user, but should not exceed 40 characters.
        attr_accessor :quota_user

        def initialize
          super(DEFAULT_ENDPOINT_TEMPLATE, '',
                client_name: 'google-apis-networkmanagement_v1',
                client_version: Google::Apis::NetworkmanagementV1::GEM_VERSION)
          @batch_path = 'batch'
        end
        
        # Gets information about a location.
        # @param [String] name
        #   Resource name for the location.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Location] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Location]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_organization_location(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Location::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Location
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists information about the supported locations for this service. This method
        # lists locations based on the resource scope provided in the
        # ListLocationsRequest.name field: * **Global locations**: If `name` is empty,
        # the method lists the public locations available to all projects. * **Project-
        # specific locations**: If `name` follows the format `projects/`project``, the
        # method lists locations visible to that specific project. This includes public,
        # private, or other project-specific locations enabled for the project. For gRPC
        # and client library implementations, the resource name is passed as the `name`
        # field. For direct service calls, the resource name is incorporated into the
        # request path based on the specific service implementation and version.
        # @param [String] name
        #   The resource that owns the locations collection, if applicable.
        # @param [Array<String>, String] extra_location_types
        #   Optional. Do not use this field unless explicitly documented otherwise. This
        #   is primarily for internal usage.
        # @param [String] filter
        #   A filter to narrow down results to a preferred subset. The filtering language
        #   accepts strings like `"displayName=tokyo"`, and is documented in more detail
        #   in [AIP-160](https://google.aip.dev/160).
        # @param [Fixnum] page_size
        #   The maximum number of results to return. If not set, the service selects a
        #   default.
        # @param [String] page_token
        #   A page token received from the `next_page_token` field in the response. Send
        #   that page token to receive the subsequent page.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListLocationsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListLocationsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_organization_locations(name, extra_location_types: nil, filter: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}/locations', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListLocationsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListLocationsResponse
          command.params['name'] = name unless name.nil?
          command.query['extraLocationTypes'] = extra_location_types unless extra_location_types.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Starts asynchronous cancellation on a long-running operation. The server makes
        # a best effort to cancel the operation, but success is not guaranteed. If the
        # server doesn't support this method, it returns `google.rpc.Code.UNIMPLEMENTED`.
        # Clients can use Operations.GetOperation or other methods to check whether the
        # cancellation succeeded or whether the operation completed despite cancellation.
        # On successful cancellation, the operation is not deleted; instead, it becomes
        # an operation with an Operation.error value with a google.rpc.Status.code of `1`
        # , corresponding to `Code.CANCELLED`.
        # @param [String] name
        #   The name of the operation resource to be cancelled.
        # @param [Google::Apis::NetworkmanagementV1::CancelOperationRequest] cancel_operation_request_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Empty] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Empty]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def cancel_organization_location_global_operation(name, cancel_operation_request_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+name}:cancel', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::CancelOperationRequest::Representation
          command.request_object = cancel_operation_request_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Empty::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Empty
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a long-running operation. This method indicates that the client is no
        # longer interested in the operation result. It does not cancel the operation.
        # If the server doesn't support this method, it returns `google.rpc.Code.
        # UNIMPLEMENTED`.
        # @param [String] name
        #   The name of the operation resource to be deleted.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Empty] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Empty]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_organization_location_global_operation(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Empty::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Empty
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the latest state of a long-running operation. Clients can use this method
        # to poll the operation result at intervals as recommended by the API service.
        # @param [String] name
        #   The name of the operation resource.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_organization_location_global_operation(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists operations that match the specified filter in the request. If the server
        # doesn't support this method, it returns `UNIMPLEMENTED`.
        # @param [String] name
        #   The name of the operation's parent resource.
        # @param [String] filter
        #   The standard list filter.
        # @param [Fixnum] page_size
        #   The standard list page size.
        # @param [String] page_token
        #   The standard list page token.
        # @param [Boolean] return_partial_success
        #   When set to `true`, operations that are reachable are returned as normal, and
        #   those that are unreachable are returned in the ListOperationsResponse.
        #   unreachable field. This can only be `true` when reading across collections.
        #   For example, when `parent` is set to `"projects/example/locations/-"`. This
        #   field is not supported by default and will result in an `UNIMPLEMENTED` error
        #   if set unless explicitly documented otherwise in service or product specific
        #   documentation.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListOperationsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListOperationsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_organization_location_global_operations(name, filter: nil, page_size: nil, page_token: nil, return_partial_success: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}/operations', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListOperationsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListOperationsResponse
          command.params['name'] = name unless name.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['returnPartialSuccess'] = return_partial_success unless return_partial_success.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a new `VpcFlowLogsConfig`. If a configuration with the exact same
        # settings already exists (even if the ID is different), the creation fails.
        # Notes: 1. Creating a configuration with `state=DISABLED` will fail 2. The
        # following fields are not considered as settings for the purpose of the check
        # mentioned above, therefore - creating another configuration with the same
        # fields but different values for the following fields will fail as well: * name
        # * create_time * update_time * labels * description
        # @param [String] parent
        #   Required. The parent resource of the VpcFlowLogsConfig to create, in one of
        #   the following formats: - For project-level resources: `projects/`project_id`/
        #   locations/global` - For organization-level resources: `organizations/`
        #   organization_id`/locations/global`
        # @param [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig] vpc_flow_logs_config_object
        # @param [String] vpc_flow_logs_config_id
        #   Required. ID of the `VpcFlowLogsConfig`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def create_organization_location_vpc_flow_logs_config(parent, vpc_flow_logs_config_object = nil, vpc_flow_logs_config_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+parent}/vpcFlowLogsConfigs', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig::Representation
          command.request_object = vpc_flow_logs_config_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['parent'] = parent unless parent.nil?
          command.query['vpcFlowLogsConfigId'] = vpc_flow_logs_config_id unless vpc_flow_logs_config_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a specific `VpcFlowLogsConfig`.
        # @param [String] name
        #   Required. The resource name of the VpcFlowLogsConfig, in one of the following
        #   formats: - For a project-level resource: `projects/`project_id`/locations/
        #   global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id`` - For an organization-
        #   level resource: `organizations/`organization_id`/locations/global/
        #   vpcFlowLogsConfigs/`vpc_flow_logs_config_id``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_organization_location_vpc_flow_logs_config(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the details of a specific `VpcFlowLogsConfig`.
        # @param [String] name
        #   Required. The resource name of the VpcFlowLogsConfig, in one of the following
        #   formats: - For project-level resources: `projects/`project_id`/locations/
        #   global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id`` - For organization-level
        #   resources: `organizations/`organization_id`/locations/global/
        #   vpcFlowLogsConfigs/`vpc_flow_logs_config_id``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_organization_location_vpc_flow_logs_config(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists all `VpcFlowLogsConfigs` in a given organization.
        # @param [String] parent
        #   Required. The parent resource of the VpcFlowLogsConfig, in one of the
        #   following formats: - For project-level resources: `projects/`project_id`/
        #   locations/global` - For organization-level resources: `organizations/`
        #   organization_id`/locations/global`
        # @param [String] filter
        #   Optional. Lists the `VpcFlowLogsConfigs` that match the filter expression. A
        #   filter expression must use the supported [CEL logic operators] (https://cloud.
        #   google.com/vpc/docs/about-flow-logs-records#supported_cel_logic_operators).
        # @param [String] order_by
        #   Optional. Field to use to sort the list.
        # @param [Fixnum] page_size
        #   Optional. Number of `VpcFlowLogsConfigs` to return.
        # @param [String] page_token
        #   Optional. Page token from an earlier query, as returned in `next_page_token`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_organization_location_vpc_flow_logs_configs(parent, filter: nil, order_by: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/vpcFlowLogsConfigs', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['orderBy'] = order_by unless order_by.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates an existing `VpcFlowLogsConfig`. If a configuration with the exact
        # same settings already exists (even if the ID is different), the creation fails.
        # Notes: 1. Updating a configuration with `state=DISABLED` will fail 2. The
        # following fields are not considered as settings for the purpose of the check
        # mentioned above, therefore - updating another configuration with the same
        # fields but different values for the following fields will fail as well: * name
        # * create_time * update_time * labels * description
        # @param [String] name
        #   Identifier. Unique name of the configuration. The name can have one of the
        #   following forms: - For project-level configurations: `projects/`project_id`/
        #   locations/global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id`` - For
        #   organization-level configurations: `organizations/`organization_id`/locations/
        #   global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id``
        # @param [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig] vpc_flow_logs_config_object
        # @param [String] update_mask
        #   Required. Mask of fields to update. At least one path must be supplied in this
        #   field. For example, to change the state of the configuration to ENABLED,
        #   specify `update_mask` = `"state"`, and the `vpc_flow_logs_config` would be: `
        #   vpc_flow_logs_config = ` name = "projects/my-project/locations/global/
        #   vpcFlowLogsConfigs/my-config" state = "ENABLED" ``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def patch_organization_location_vpc_flow_logs_config(name, vpc_flow_logs_config_object = nil, update_mask: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:patch, 'v1/{+name}', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig::Representation
          command.request_object = vpc_flow_logs_config_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['updateMask'] = update_mask unless update_mask.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets information about a location.
        # @param [String] name
        #   Resource name for the location.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Location] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Location]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Location::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Location
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists information about the supported locations for this service. This method
        # lists locations based on the resource scope provided in the
        # ListLocationsRequest.name field: * **Global locations**: If `name` is empty,
        # the method lists the public locations available to all projects. * **Project-
        # specific locations**: If `name` follows the format `projects/`project``, the
        # method lists locations visible to that specific project. This includes public,
        # private, or other project-specific locations enabled for the project. For gRPC
        # and client library implementations, the resource name is passed as the `name`
        # field. For direct service calls, the resource name is incorporated into the
        # request path based on the specific service implementation and version.
        # @param [String] name
        #   The resource that owns the locations collection, if applicable.
        # @param [Array<String>, String] extra_location_types
        #   Optional. Do not use this field unless explicitly documented otherwise. This
        #   is primarily for internal usage.
        # @param [String] filter
        #   A filter to narrow down results to a preferred subset. The filtering language
        #   accepts strings like `"displayName=tokyo"`, and is documented in more detail
        #   in [AIP-160](https://google.aip.dev/160).
        # @param [Fixnum] page_size
        #   The maximum number of results to return. If not set, the service selects a
        #   default.
        # @param [String] page_token
        #   A page token received from the `next_page_token` field in the response. Send
        #   that page token to receive the subsequent page.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListLocationsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListLocationsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_locations(name, extra_location_types: nil, filter: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}/locations', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListLocationsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListLocationsResponse
          command.params['name'] = name unless name.nil?
          command.query['extraLocationTypes'] = extra_location_types unless extra_location_types.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a new Connectivity Test. After you create a test, the reachability
        # analysis is performed as part of the long running operation, which completes
        # when the analysis completes. If the endpoint specifications in `
        # ConnectivityTest` are invalid (for example, containing non-existent resources
        # in the network, or you don't have read permissions to the network
        # configurations of listed projects), then the reachability result returns a
        # value of `UNKNOWN`. If the endpoint specifications in `ConnectivityTest` are
        # incomplete, the reachability result returns a value of `AMBIGUOUS`. For more
        # information, see the Connectivity Test documentation.
        # @param [String] parent
        #   Required. The parent resource of the Connectivity Test to create: `projects/`
        #   project_id`/locations/global`
        # @param [Google::Apis::NetworkmanagementV1::ConnectivityTest] connectivity_test_object
        # @param [String] test_id
        #   Required. The logical name of the Connectivity Test in your project with the
        #   following restrictions: * Must contain only lowercase letters, numbers, and
        #   hyphens. * Must start with a letter. * Must be between 1-40 characters. * Must
        #   end with a number or a letter. * Must be unique within the customer project
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def create_project_location_global_connectivity_test(parent, connectivity_test_object = nil, test_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+parent}/connectivityTests', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::ConnectivityTest::Representation
          command.request_object = connectivity_test_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['parent'] = parent unless parent.nil?
          command.query['testId'] = test_id unless test_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a specific `ConnectivityTest`.
        # @param [String] name
        #   Required. Connectivity Test resource name using the form: `projects/`
        #   project_id`/locations/global/connectivityTests/`test_id``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_project_location_global_connectivity_test(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the details of a specific Connectivity Test.
        # @param [String] name
        #   Required. `ConnectivityTest` resource name using the form: `projects/`
        #   project_id`/locations/global/connectivityTests/`test_id``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ConnectivityTest] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ConnectivityTest]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_global_connectivity_test(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ConnectivityTest::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ConnectivityTest
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the access control policy for a resource. Returns an empty policy if the
        # resource exists and does not have a policy set.
        # @param [String] resource
        #   REQUIRED: The resource for which the policy is being requested. See [Resource
        #   names](https://cloud.google.com/apis/design/resource_names) for the
        #   appropriate value for this field.
        # @param [Fixnum] options_requested_policy_version
        #   Optional. The maximum policy version that will be used to format the policy.
        #   Valid values are 0, 1, and 3. Requests specifying an invalid value will be
        #   rejected. Requests for policies with any conditional role bindings must
        #   specify version 3. Policies with no conditional role bindings may specify any
        #   valid value or leave the field unset. The policy in the response might use the
        #   policy version that you specified, or it might use a lower policy version. For
        #   example, if you specify version 3, but the policy has no conditional role
        #   bindings, the response uses version 1. To learn which resources support
        #   conditions in their IAM policies, see the [IAM documentation](https://cloud.
        #   google.com/iam/help/conditions/resource-policies).
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Policy] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Policy]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_global_connectivity_test_iam_policy(resource, options_requested_policy_version: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+resource}:getIamPolicy', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Policy::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Policy
          command.params['resource'] = resource unless resource.nil?
          command.query['options.requestedPolicyVersion'] = options_requested_policy_version unless options_requested_policy_version.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists all Connectivity Tests owned by a project.
        # @param [String] parent
        #   Required. The parent resource of the Connectivity Tests: `projects/`project_id`
        #   /locations/global`
        # @param [String] filter
        #   Optional. Lists the `ConnectivityTests` that match the filter expression. A
        #   filter expression filters the resources listed in the response. The expression
        #   must be of the form ` ` where operators: `<`, `>`, `<=`, `>=`, `!=`, `=`, `:`
        #   are supported (colon `:` represents a HAS operator which is roughly synonymous
        #   with equality). can refer to a proto or JSON field, or a synthetic field.
        #   Field names can be camelCase or snake_case. Examples: - Filter by name: name =
        #   "projects/proj-1/locations/global/connectivityTests/test-1 - Filter by labels:
        #   - Resources that have a key called `foo` labels.foo:* - Resources that have a
        #   key called `foo` whose value is `bar` labels.foo = bar
        # @param [String] order_by
        #   Optional. Field to use to sort the list.
        # @param [Fixnum] page_size
        #   Optional. Number of `ConnectivityTests` to return.
        # @param [String] page_token
        #   Optional. Page token from an earlier query, as returned in `next_page_token`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListConnectivityTestsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListConnectivityTestsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_location_global_connectivity_tests(parent, filter: nil, order_by: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/connectivityTests', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListConnectivityTestsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListConnectivityTestsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['orderBy'] = order_by unless order_by.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates the configuration of an existing `ConnectivityTest`. After you update
        # a test, the reachability analysis is performed as part of the long running
        # operation, which completes when the analysis completes. The Reachability state
        # in the test resource is updated with the new result. If the endpoint
        # specifications in `ConnectivityTest` are invalid (for example, they contain
        # non-existent resources in the network, or the user does not have read
        # permissions to the network configurations of listed projects), then the
        # reachability result returns a value of `UNKNOWN`. If the endpoint
        # specifications in `ConnectivityTest` are incomplete, the reachability result
        # returns a value of `AMBIGUOUS`. See the documentation in `ConnectivityTest`
        # for more details.
        # @param [String] name
        #   Identifier. Unique name of the resource using the form: `projects/`project_id`/
        #   locations/global/connectivityTests/`test_id``
        # @param [Google::Apis::NetworkmanagementV1::ConnectivityTest] connectivity_test_object
        # @param [String] update_mask
        #   Required. Mask of fields to update. At least one path must be supplied in this
        #   field.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def patch_project_location_global_connectivity_test(name, connectivity_test_object = nil, update_mask: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:patch, 'v1/{+name}', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::ConnectivityTest::Representation
          command.request_object = connectivity_test_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['updateMask'] = update_mask unless update_mask.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Rerun an existing `ConnectivityTest`. After the user triggers the rerun, the
        # reachability analysis is performed as part of the long running operation,
        # which completes when the analysis completes. Even though the test
        # configuration remains the same, the reachability result may change due to
        # underlying network configuration changes. If the endpoint specifications in `
        # ConnectivityTest` become invalid (for example, specified resources are deleted
        # in the network, or you lost read permissions to the network configurations of
        # listed projects), then the reachability result returns a value of `UNKNOWN`.
        # @param [String] name
        #   Required. Connectivity Test resource name using the form: `projects/`
        #   project_id`/locations/global/connectivityTests/`test_id``
        # @param [Google::Apis::NetworkmanagementV1::RerunConnectivityTestRequest] rerun_connectivity_test_request_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def rerun_connectivity_test(name, rerun_connectivity_test_request_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+name}:rerun', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::RerunConnectivityTestRequest::Representation
          command.request_object = rerun_connectivity_test_request_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Sets the access control policy on the specified resource. Replaces any
        # existing policy. Can return `NOT_FOUND`, `INVALID_ARGUMENT`, and `
        # PERMISSION_DENIED` errors.
        # @param [String] resource
        #   REQUIRED: The resource for which the policy is being specified. See [Resource
        #   names](https://cloud.google.com/apis/design/resource_names) for the
        #   appropriate value for this field.
        # @param [Google::Apis::NetworkmanagementV1::SetIamPolicyRequest] set_iam_policy_request_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Policy] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Policy]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def set_connectivity_test_iam_policy(resource, set_iam_policy_request_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+resource}:setIamPolicy', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::SetIamPolicyRequest::Representation
          command.request_object = set_iam_policy_request_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Policy::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Policy
          command.params['resource'] = resource unless resource.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Returns permissions that a caller has on the specified resource. If the
        # resource does not exist, this will return an empty set of permissions, not a `
        # NOT_FOUND` error. Note: This operation is designed to be used for building
        # permission-aware UIs and command-line tools, not for authorization checking.
        # This operation may "fail open" without warning.
        # @param [String] resource
        #   REQUIRED: The resource for which the policy detail is being requested. See [
        #   Resource names](https://cloud.google.com/apis/design/resource_names) for the
        #   appropriate value for this field.
        # @param [Google::Apis::NetworkmanagementV1::TestIamPermissionsRequest] test_iam_permissions_request_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::TestIamPermissionsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::TestIamPermissionsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def test_connectivity_test_iam_permissions(resource, test_iam_permissions_request_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+resource}:testIamPermissions', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::TestIamPermissionsRequest::Representation
          command.request_object = test_iam_permissions_request_object
          command.response_representation = Google::Apis::NetworkmanagementV1::TestIamPermissionsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::TestIamPermissionsResponse
          command.params['resource'] = resource unless resource.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Starts asynchronous cancellation on a long-running operation. The server makes
        # a best effort to cancel the operation, but success is not guaranteed. If the
        # server doesn't support this method, it returns `google.rpc.Code.UNIMPLEMENTED`.
        # Clients can use Operations.GetOperation or other methods to check whether the
        # cancellation succeeded or whether the operation completed despite cancellation.
        # On successful cancellation, the operation is not deleted; instead, it becomes
        # an operation with an Operation.error value with a google.rpc.Status.code of `1`
        # , corresponding to `Code.CANCELLED`.
        # @param [String] name
        #   The name of the operation resource to be cancelled.
        # @param [Google::Apis::NetworkmanagementV1::CancelOperationRequest] cancel_operation_request_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Empty] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Empty]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def cancel_operation(name, cancel_operation_request_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+name}:cancel', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::CancelOperationRequest::Representation
          command.request_object = cancel_operation_request_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Empty::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Empty
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a long-running operation. This method indicates that the client is no
        # longer interested in the operation result. It does not cancel the operation.
        # If the server doesn't support this method, it returns `google.rpc.Code.
        # UNIMPLEMENTED`.
        # @param [String] name
        #   The name of the operation resource to be deleted.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Empty] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Empty]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_project_location_global_operation(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Empty::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Empty
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the latest state of a long-running operation. Clients can use this method
        # to poll the operation result at intervals as recommended by the API service.
        # @param [String] name
        #   The name of the operation resource.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_global_operation(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists operations that match the specified filter in the request. If the server
        # doesn't support this method, it returns `UNIMPLEMENTED`.
        # @param [String] name
        #   The name of the operation's parent resource.
        # @param [String] filter
        #   The standard list filter.
        # @param [Fixnum] page_size
        #   The standard list page size.
        # @param [String] page_token
        #   The standard list page token.
        # @param [Boolean] return_partial_success
        #   When set to `true`, operations that are reachable are returned as normal, and
        #   those that are unreachable are returned in the ListOperationsResponse.
        #   unreachable field. This can only be `true` when reading across collections.
        #   For example, when `parent` is set to `"projects/example/locations/-"`. This
        #   field is not supported by default and will result in an `UNIMPLEMENTED` error
        #   if set unless explicitly documented otherwise in service or product specific
        #   documentation.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListOperationsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListOperationsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_location_global_operations(name, filter: nil, page_size: nil, page_token: nil, return_partial_success: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}/operations', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListOperationsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListOperationsResponse
          command.params['name'] = name unless name.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['returnPartialSuccess'] = return_partial_success unless return_partial_success.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a NetworkMonitoringProvider resource.
        # @param [String] parent
        #   Required. Parent value for CreateNetworkMonitoringProviderRequest. Format:
        #   projects/`project`/locations/`location`
        # @param [Google::Apis::NetworkmanagementV1::NetworkMonitoringProvider] network_monitoring_provider_object
        # @param [String] network_monitoring_provider_id
        #   Required. The ID to use for the NetworkMonitoringProvider resource, which will
        #   become the final component of the NetworkMonitoringProvider resource's name.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def create_project_location_network_monitoring_provider(parent, network_monitoring_provider_object = nil, network_monitoring_provider_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+parent}/networkMonitoringProviders', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::NetworkMonitoringProvider::Representation
          command.request_object = network_monitoring_provider_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['parent'] = parent unless parent.nil?
          command.query['networkMonitoringProviderId'] = network_monitoring_provider_id unless network_monitoring_provider_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a NetworkMonitoringProvider resource and all of its child resources.
        # @param [String] name
        #   Required. Name of the resource. Format: projects/`project`/locations/`location`
        #   /networkMonitoringProviders/`network_monitoring_provider`
        # @param [Boolean] force
        #   Optional. If set to true, any nested MonitoringPoints, NetworkPaths and
        #   WebPaths resources from this NetworkMonitoringProvider will also be deleted.
        #   Otherwise, the request will only work if there are no nested resources.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_project_location_network_monitoring_provider(name, force: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['force'] = force unless force.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Generates Monitoring Point configuration of a NetworkMonitoringProvider
        # resource.
        # @param [String] name
        #   Required. Name of the resource. Format: projects/`project`/locations/`location`
        #   /networkMonitoringProviders/`network_monitoring_provider`
        # @param [Boolean] private_connectivity_enabled
        #   Optional. For Google Cloud MPs, this field indicates whether the Monitoring
        #   Point is deployed in a Private Service Connect deployment. Not used for non-
        #   Google Cloud MPs.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::GenerateMonitoringPointConfigResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::GenerateMonitoringPointConfigResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def generate_project_location_network_monitoring_provider_monitoring_point_config(name, private_connectivity_enabled: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}:generateMonitoringPointConfig', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::GenerateMonitoringPointConfigResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::GenerateMonitoringPointConfigResponse
          command.params['name'] = name unless name.nil?
          command.query['privateConnectivityEnabled'] = private_connectivity_enabled unless private_connectivity_enabled.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Generates a provider access token for a given Google access token. Provider
        # access token is a short-lived token that is used to access resources in the
        # provider's platform.
        # @param [String] name
        #   Required. Name of the resource. Format: projects/`project`/locations/`location`
        #   /networkMonitoringProviders/`network_monitoring_provider`
        # @param [String] gcp_access_token
        #   Required. Google access token.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::GenerateProviderAccessTokenResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::GenerateProviderAccessTokenResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def generate_project_location_network_monitoring_provider_provider_access_token(name, gcp_access_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}:generateProviderAccessToken', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::GenerateProviderAccessTokenResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::GenerateProviderAccessTokenResponse
          command.params['name'] = name unless name.nil?
          command.query['gcpAccessToken'] = gcp_access_token unless gcp_access_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the NetworkMonitoringProvider resource.
        # @param [String] name
        #   Required. Name of the resource. Format: `projects/`project`/locations/`
        #   location`/networkMonitoringProviders/`network_monitoring_provider``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::NetworkMonitoringProvider] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::NetworkMonitoringProvider]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_network_monitoring_provider(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::NetworkMonitoringProvider::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::NetworkMonitoringProvider
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists NetworkMonitoringProviders for a given project and location.
        # @param [String] parent
        #   Required. Parent value for ListNetworkMonitoringProvidersRequest. Format: `
        #   projects/`project`/locations/`location``
        # @param [Fixnum] page_size
        #   Optional. The maximum number of monitoring points to return. The service may
        #   return fewer than this value. If unspecified, at most 20 monitoring points
        #   will be returned. The maximum value is 1000; values above 1000 will be coerced
        #   to 1000.
        # @param [String] page_token
        #   Optional. A page token, received from a previous `ListMonitoringPoints` call.
        #   Provide this to retrieve the subsequent page. When paginating, all other
        #   parameters provided to `ListMonitoringPoints` must match the call that
        #   provided the page token.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListNetworkMonitoringProvidersResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListNetworkMonitoringProvidersResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_location_network_monitoring_providers(parent, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/networkMonitoringProviders', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListNetworkMonitoringProvidersResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListNetworkMonitoringProvidersResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Downloads an install script for MonitoringPoints for a given network
        # monitoring provider.
        # @param [String] parent
        #   Required. Parent value for DownloadInstallScriptRequest. Format: projects/`
        #   project`/locations/`location`/networkMonitoringProviders/`
        #   network_monitoring_provider`
        # @param [String] _password
        #   Optional. Password for logging into the MonitoringPoint.
        # @param [String] cloud_deployment_type
        #   Optional. Specifies the deployment type for Cloud Monitoring Points. Supported
        #   values: `TERRAFORM` for `GCE_VM`; `BICEP` or `TERRAFORM` for `AZURE_VM`; and `
        #   CLOUD_FORMATION` or `TERRAFORM` for `AWS_EC2`. If unspecified, defaults to `
        #   TERRAFORM`, `BICEP`, and `CLOUD_FORMATION`, respectively. Leave it unspecified
        #   for other types.
        # @param [String] hostname
        #   Required. The hostname of the MonitoringPoint, for example `test-vm`. Must
        #   contain only ASCII letters, digits, and hyphens. When `monitoring_point_type`
        #   is `GCE_VM`, it must also be 1-40 characters long, start with a lowercase
        #   letter, end with a lowercase letter or digit, and contain no uppercase letters.
        # @param [String] monitoring_point_type
        #   Required. The type of the monitoring point.
        # @param [String] ntp_server_address
        #   Optional. Network Time Protocol a user can configure. If the user omits the
        #   field, the default is either NTP servers provided in the DHCP lease or a set
        #   of well-known NTP servers pre-configured on the monitoring point. This field
        #   can be an IP address or FQDN.
        # @param [String] ntp_server_secondary_address
        #   Optional. Second NTP server.
        # @param [Boolean] private_connectivity_enabled
        #   Optional. Whether the MonitoringPoint connects to the provider through private
        #   connectivity, such as Private Service Connect. If `true`, the package for a `
        #   GCE_VM`, `AZURE_VM`, or `AWS_EC2` MonitoringPoint uses the private endpoints
        #   of the provider; otherwise, it uses the public endpoints. Not used for other
        #   types.
        # @param [String] static_ip_address_dns_server_address
        #   Required. DNS server.
        # @param [String] static_ip_address_dns_server_secondary_address
        #   Optional. Second DNS server.
        # @param [String] static_ip_address_domain
        #   Optional. Domain name of the MonitoringPoint.
        # @param [String] static_ip_address_gateway_address
        #   Required. Gateway IP address. Example: "100.80.40.1".
        # @param [String] static_ip_address_ip_address
        #   Required. IP address of the MonitoringPoint.
        # @param [String] static_ip_address_netmask
        #   Optional. Networkmask and CIDR range. Example: "255.255.255.0/24"
        # @param [String] time_zone_id
        #   IANA Time Zone Database time zone. For example "America/New_York".
        # @param [String] time_zone_version
        #   Optional. IANA Time Zone Database version number. For example "2019a".
        # @param [Boolean] use_dhcp
        #   Optional. Dynamic Host Configuration Protocol, is a network management
        #   protocol that automatically assigns IP addresses and other network
        #   configuration parameters to devices connecting to a network.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::HttpBody] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::HttpBody]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def download_project_location_network_monitoring_provider_monitoring_point_install_script(parent, _password: nil, cloud_deployment_type: nil, hostname: nil, monitoring_point_type: nil, ntp_server_address: nil, ntp_server_secondary_address: nil, private_connectivity_enabled: nil, static_ip_address_dns_server_address: nil, static_ip_address_dns_server_secondary_address: nil, static_ip_address_domain: nil, static_ip_address_gateway_address: nil, static_ip_address_ip_address: nil, static_ip_address_netmask: nil, time_zone_id: nil, time_zone_version: nil, use_dhcp: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/monitoringPoints:downloadInstallScript', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::HttpBody::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::HttpBody
          command.params['parent'] = parent unless parent.nil?
          command.query['_password'] = _password unless _password.nil?
          command.query['cloudDeploymentType'] = cloud_deployment_type unless cloud_deployment_type.nil?
          command.query['hostname'] = hostname unless hostname.nil?
          command.query['monitoringPointType'] = monitoring_point_type unless monitoring_point_type.nil?
          command.query['ntpServerAddress'] = ntp_server_address unless ntp_server_address.nil?
          command.query['ntpServerSecondaryAddress'] = ntp_server_secondary_address unless ntp_server_secondary_address.nil?
          command.query['privateConnectivityEnabled'] = private_connectivity_enabled unless private_connectivity_enabled.nil?
          command.query['staticIpAddress.dnsServerAddress'] = static_ip_address_dns_server_address unless static_ip_address_dns_server_address.nil?
          command.query['staticIpAddress.dnsServerSecondaryAddress'] = static_ip_address_dns_server_secondary_address unless static_ip_address_dns_server_secondary_address.nil?
          command.query['staticIpAddress.domain'] = static_ip_address_domain unless static_ip_address_domain.nil?
          command.query['staticIpAddress.gatewayAddress'] = static_ip_address_gateway_address unless static_ip_address_gateway_address.nil?
          command.query['staticIpAddress.ipAddress'] = static_ip_address_ip_address unless static_ip_address_ip_address.nil?
          command.query['staticIpAddress.netmask'] = static_ip_address_netmask unless static_ip_address_netmask.nil?
          command.query['timeZone.id'] = time_zone_id unless time_zone_id.nil?
          command.query['timeZone.version'] = time_zone_version unless time_zone_version.nil?
          command.query['useDhcp'] = use_dhcp unless use_dhcp.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Downloads an install script for recreating a specific MonitoringPoint with the
        # same GUID. The returned file depends on how the MonitoringPoint is deployed: *
        # Docker or Podman container: a tar.gz file with Docker Compose files. * Helm: a
        # tar.gz file with Helm chart values files. * Compute Engine VM: a zip file with
        # a Terraform package. * Azure VM: a zip file with an Azure Bicep package (
        # default) or a Terraform package. * AWS EC2 instance: a zip file with an AWS
        # CloudFormation package (default) or a Terraform package. A MonitoringPoint
        # whose `deployment_type` is `DOCKER`, `PODMAN`, or `HELM` gets a container or
        # Helm package, even if it runs in a cloud. Otherwise, `host.cloud_provider` (`
        # GCP`, `Azure`, or `AWS`) determines whether it is a Compute Engine VM, Azure
        # VM, or AWS EC2 instance. Other MonitoringPoints can't be recreated. Only
        # MonitoringPoints whose `connection_status` isn't `ONLINE` can be recreated;
        # otherwise, the request fails with `FAILED_PRECONDITION`. Before you deploy the
        # recreated package, delete or stop the original container or Helm release, or
        # delete the original VM, so that only one deployment connects with the GUID.
        # The package of a Compute Engine VM, Azure VM, or AWS EC2 instance names its
        # cloud resources after the hostname, which can't change.
        # @param [String] name
        #   Required. Resource name of the MonitoringPoint. Format: projects/`project`/
        #   locations/`location`/networkMonitoringProviders/`network_monitoring_provider`/
        #   monitoringPoints/`monitoring_point`
        # @param [String] cloud_deployment_type
        #   Optional. Specifies the deployment type for recreating a Compute Engine VM,
        #   Azure VM, or AWS EC2 instance. Supported values: `TERRAFORM` for Compute
        #   Engine VMs; `BICEP` or `TERRAFORM` for Azure VMs; and `CLOUD_FORMATION` or `
        #   TERRAFORM` for AWS EC2 instances. If unspecified, defaults to `TERRAFORM`, `
        #   BICEP`, and `CLOUD_FORMATION`, respectively. Must be unspecified for container
        #   and Helm MonitoringPoints.
        # @param [String] hostname
        #   Optional. The hostname for the recreated MonitoringPoint, for example `test-vm`
        #   . * Container or Helm MonitoringPoint: it keeps the existing hostname unless
        #   you set a new one. A new hostname must contain only ASCII letters, digits, and
        #   hyphens, and start with a letter or digit. It's required if the existing
        #   hostname can't be used in the package. * Compute Engine VM, Azure VM, or AWS
        #   EC2 instance: it always keeps the existing hostname, like its GUID. A
        #   different hostname fails with `INVALID_ARGUMENT`.
        # @param [Boolean] private_connectivity_enabled
        #   Optional. Whether the MonitoringPoint connects to the provider through private
        #   connectivity, such as Private Service Connect. If `true`, the package for a
        #   Compute Engine VM, Azure VM, or AWS EC2 instance uses the private endpoints of
        #   the provider; otherwise, it uses the public endpoints. It isn't taken from the
        #   existing MonitoringPoint, so set it again if that MonitoringPoint uses private
        #   connectivity. Ignored for container and Helm MonitoringPoints, whose packages
        #   have files for both the public and the private endpoints.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::HttpBody] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::HttpBody]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def download_project_location_network_monitoring_provider_monitoring_point_recreate_install_script(name, cloud_deployment_type: nil, hostname: nil, private_connectivity_enabled: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}:downloadRecreateInstallScript', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::HttpBody::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::HttpBody
          command.params['name'] = name unless name.nil?
          command.query['cloudDeploymentType'] = cloud_deployment_type unless cloud_deployment_type.nil?
          command.query['hostname'] = hostname unless hostname.nil?
          command.query['privateConnectivityEnabled'] = private_connectivity_enabled unless private_connectivity_enabled.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Downloads the server connect configuration for a given network monitoring
        # provider.
        # @param [String] parent
        #   Required. Parent value for DownloadServerConnectConfigRequest. Format:
        #   projects/`project`/locations/`location`/networkMonitoringProviders/`
        #   network_monitoring_provider`
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::HttpBody] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::HttpBody]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def download_project_location_network_monitoring_provider_monitoring_point_server_connect_config(parent, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/monitoringPoints:downloadServerConnectConfig', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::HttpBody::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::HttpBody
          command.params['parent'] = parent unless parent.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the MonitoringPoint resource.
        # @param [String] name
        #   Required. Name of the resource. Format: projects/`project`/locations/`location`
        #   /networkMonitoringProviders/`network_monitoring_provider`/monitoringPoints/`
        #   monitoring_point`
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::MonitoringPoint] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::MonitoringPoint]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_network_monitoring_provider_monitoring_point(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::MonitoringPoint::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::MonitoringPoint
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists MonitoringPoints for a given network monitoring provider.
        # @param [String] parent
        #   Required. Parent value for ListMonitoringPointsRequest. Format: projects/`
        #   project`/locations/`location`/networkMonitoringProviders/`
        #   network_monitoring_provider`
        # @param [Fixnum] page_size
        #   Optional. The maximum number of monitoring points to return. The service may
        #   return fewer than this value. If unspecified, at most 20 monitoring points
        #   will be returned. The maximum value is 1000; values above 1000 will be coerced
        #   to 1000.
        # @param [String] page_token
        #   Optional. A page token, received from a previous `ListMonitoringPoints` call.
        #   Provide this to retrieve the subsequent page. When paginating, all other
        #   parameters provided to `ListMonitoringPoints` must match the call that
        #   provided the page token.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListMonitoringPointsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListMonitoringPointsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_location_network_monitoring_provider_monitoring_points(parent, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/monitoringPoints', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListMonitoringPointsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListMonitoringPointsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the NetworkPath resource.
        # @param [String] name
        #   Required. Name of the resource. Format: projects/`project`/locations/`location`
        #   /networkMonitoringProviders/`network_monitoring_provider`/networkPaths/`
        #   network_path`
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::NetworkPath] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::NetworkPath]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_network_monitoring_provider_network_path(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::NetworkPath::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::NetworkPath
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists NetworkPaths for a given network monitoring provider.
        # @param [String] parent
        #   Required. Parent value for ListNetworkPathsRequest. Format: projects/`project`/
        #   locations/`location`/networkMonitoringProviders/`network_monitoring_provider`
        # @param [Fixnum] page_size
        #   Optional. The maximum number of network paths to return. The service may
        #   return fewer than this value. If unspecified, at most 20 network pathswill be
        #   returned. The maximum value is 1000; values above 1000 will be coerced to 1000.
        # @param [String] page_token
        #   Optional. A page token, received from a previous `ListNetworkPaths` call.
        #   Provide this to retrieve the subsequent page. When paginating, all other
        #   parameters provided to `ListNetworkPaths` must match the call that provided
        #   the page token.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListNetworkPathsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListNetworkPathsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_location_network_monitoring_provider_network_paths(parent, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/networkPaths', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListNetworkPathsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListNetworkPathsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the WebPath resource.
        # @param [String] name
        #   Required. Name of the resource.. Format: projects/`project`/locations/`
        #   location`/networkMonitoringProviders/`network_monitoring_provider`/webPaths/`
        #   web_path`
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::WebPath] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::WebPath]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_network_monitoring_provider_web_path(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::WebPath::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::WebPath
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists WebPaths for a given network monitoring provider.
        # @param [String] parent
        #   Required. Parent value for ListWebPathsRequest. Format: projects/`project`/
        #   locations/`location`/networkMonitoringProviders/`network_monitoring_provider`
        # @param [Fixnum] page_size
        #   Optional. The maximum number of web paths to return. The service may return
        #   fewer than this value. If unspecified, at most 20 web paths will be returned.
        #   The maximum value is 1000; values above 1000 will be coerced to 1000.
        # @param [String] page_token
        #   Optional. A page token, received from a previous `ListWebPaths` call. Provide
        #   this to retrieve the subsequent page. When paginating, all other parameters
        #   provided to `ListWebPaths` must match the call that provided the page token.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListWebPathsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListWebPathsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_location_network_monitoring_provider_web_paths(parent, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/webPaths', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListWebPathsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListWebPathsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Creates a new `VpcFlowLogsConfig`. If a configuration with the exact same
        # settings already exists (even if the ID is different), the creation fails.
        # Notes: 1. Creating a configuration with `state=DISABLED` will fail 2. The
        # following fields are not considered as settings for the purpose of the check
        # mentioned above, therefore - creating another configuration with the same
        # fields but different values for the following fields will fail as well: * name
        # * create_time * update_time * labels * description
        # @param [String] parent
        #   Required. The parent resource of the VpcFlowLogsConfig to create, in one of
        #   the following formats: - For project-level resources: `projects/`project_id`/
        #   locations/global` - For organization-level resources: `organizations/`
        #   organization_id`/locations/global`
        # @param [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig] vpc_flow_logs_config_object
        # @param [String] vpc_flow_logs_config_id
        #   Required. ID of the `VpcFlowLogsConfig`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def create_project_location_vpc_flow_logs_config(parent, vpc_flow_logs_config_object = nil, vpc_flow_logs_config_id: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v1/{+parent}/vpcFlowLogsConfigs', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig::Representation
          command.request_object = vpc_flow_logs_config_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['parent'] = parent unless parent.nil?
          command.query['vpcFlowLogsConfigId'] = vpc_flow_logs_config_id unless vpc_flow_logs_config_id.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Deletes a specific `VpcFlowLogsConfig`.
        # @param [String] name
        #   Required. The resource name of the VpcFlowLogsConfig, in one of the following
        #   formats: - For a project-level resource: `projects/`project_id`/locations/
        #   global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id`` - For an organization-
        #   level resource: `organizations/`organization_id`/locations/global/
        #   vpcFlowLogsConfigs/`vpc_flow_logs_config_id``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def delete_project_location_vpc_flow_logs_config(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:delete, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Gets the details of a specific `VpcFlowLogsConfig`.
        # @param [String] name
        #   Required. The resource name of the VpcFlowLogsConfig, in one of the following
        #   formats: - For project-level resources: `projects/`project_id`/locations/
        #   global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id`` - For organization-level
        #   resources: `organizations/`organization_id`/locations/global/
        #   vpcFlowLogsConfigs/`vpc_flow_logs_config_id``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def get_project_location_vpc_flow_logs_config(name, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+name}', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig
          command.params['name'] = name unless name.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Lists all `VpcFlowLogsConfigs` in a given project.
        # @param [String] parent
        #   Required. The parent resource of the VpcFlowLogsConfig, in one of the
        #   following formats: - For project-level resources: `projects/`project_id`/
        #   locations/global` - For organization-level resources: `organizations/`
        #   organization_id`/locations/global`
        # @param [String] filter
        #   Optional. Lists the `VpcFlowLogsConfigs` that match the filter expression. A
        #   filter expression must use the supported [CEL logic operators] (https://cloud.
        #   google.com/vpc/docs/about-flow-logs-records#supported_cel_logic_operators).
        # @param [String] order_by
        #   Optional. Field to use to sort the list.
        # @param [Fixnum] page_size
        #   Optional. Number of `VpcFlowLogsConfigs` to return.
        # @param [String] page_token
        #   Optional. Page token from an earlier query, as returned in `next_page_token`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def list_project_location_vpc_flow_logs_configs(parent, filter: nil, order_by: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/vpcFlowLogsConfigs', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ListVpcFlowLogsConfigsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['orderBy'] = order_by unless order_by.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # Updates an existing `VpcFlowLogsConfig`. If a configuration with the exact
        # same settings already exists (even if the ID is different), the creation fails.
        # Notes: 1. Updating a configuration with `state=DISABLED` will fail. 2. The
        # following fields are not considered as settings for the purpose of the check
        # mentioned above, therefore - updating another configuration with the same
        # fields but different values for the following fields will fail as well: * name
        # * create_time * update_time * labels * description
        # @param [String] name
        #   Identifier. Unique name of the configuration. The name can have one of the
        #   following forms: - For project-level configurations: `projects/`project_id`/
        #   locations/global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id`` - For
        #   organization-level configurations: `organizations/`organization_id`/locations/
        #   global/vpcFlowLogsConfigs/`vpc_flow_logs_config_id``
        # @param [Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig] vpc_flow_logs_config_object
        # @param [String] update_mask
        #   Required. Mask of fields to update. At least one path must be supplied in this
        #   field. For example, to change the state of the configuration to ENABLED,
        #   specify `update_mask` = `"state"`, and the `vpc_flow_logs_config` would be: `
        #   vpc_flow_logs_config = ` name = "projects/my-project/locations/global/
        #   vpcFlowLogsConfigs/my-config" state = "ENABLED" ``
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::Operation] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::Operation]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def patch_project_location_vpc_flow_logs_config(name, vpc_flow_logs_config_object = nil, update_mask: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:patch, 'v1/{+name}', options)
          command.request_representation = Google::Apis::NetworkmanagementV1::VpcFlowLogsConfig::Representation
          command.request_object = vpc_flow_logs_config_object
          command.response_representation = Google::Apis::NetworkmanagementV1::Operation::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::Operation
          command.params['name'] = name unless name.nil?
          command.query['updateMask'] = update_mask unless update_mask.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # QueryOrgVpcFlowLogsConfigs returns a list of all organization-level VPC Flow
        # Logs configurations applicable to the specified project.
        # @param [String] parent
        #   Required. The parent resource of the VpcFlowLogsConfig, specified in the
        #   following format: `projects/`project_id`/locations/global`
        # @param [String] filter
        #   Optional. Lists the `VpcFlowLogsConfigs` that match the filter expression. A
        #   filter expression must use the supported [CEL logic operators] (https://cloud.
        #   google.com/vpc/docs/about-flow-logs-records#supported_cel_logic_operators).
        # @param [Fixnum] page_size
        #   Optional. Number of `VpcFlowLogsConfigs` to return.
        # @param [String] page_token
        #   Optional. Page token from an earlier query, as returned in `next_page_token`.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::QueryOrgVpcFlowLogsConfigsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::QueryOrgVpcFlowLogsConfigsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def query_project_location_vpc_flow_logs_config_org_vpc_flow_logs_configs(parent, filter: nil, page_size: nil, page_token: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/vpcFlowLogsConfigs:queryOrgVpcFlowLogsConfigs', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::QueryOrgVpcFlowLogsConfigsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::QueryOrgVpcFlowLogsConfigsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end
        
        # ShowEffectiveFlowLogsConfigs returns a list of all VPC Flow Logs
        # configurations applicable to a specified resource.
        # @param [String] parent
        #   Required. The parent resource of the VpcFlowLogsConfig, specified in the
        #   following format: `projects/`project_id`/locations/global`
        # @param [String] filter
        #   Optional. Lists the `EffectiveVpcFlowLogsConfigs` that match the filter
        #   expression. A filter expression must use the supported [CEL logic operators] (
        #   https://cloud.google.com/vpc/docs/about-flow-logs-records#
        #   supported_cel_logic_operators).
        # @param [Fixnum] page_size
        #   Optional. Number of `EffectiveVpcFlowLogsConfigs` to return. Default is 30.
        # @param [String] page_token
        #   Optional. Page token from an earlier query, as returned in `next_page_token`.
        # @param [String] resource
        #   Required. The resource to get the effective VPC Flow Logs configuration for.
        #   The resource must belong to the same project as the parent. The resource must
        #   be a network, subnetwork, interconnect attachment, VPN tunnel, or a project.
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::NetworkmanagementV1::ShowEffectiveFlowLogsConfigsResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::NetworkmanagementV1::ShowEffectiveFlowLogsConfigsResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def show_project_location_vpc_flow_logs_config_effective_flow_logs_configs(parent, filter: nil, page_size: nil, page_token: nil, resource: nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:get, 'v1/{+parent}/vpcFlowLogsConfigs:showEffectiveFlowLogsConfigs', options)
          command.response_representation = Google::Apis::NetworkmanagementV1::ShowEffectiveFlowLogsConfigsResponse::Representation
          command.response_class = Google::Apis::NetworkmanagementV1::ShowEffectiveFlowLogsConfigsResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['filter'] = filter unless filter.nil?
          command.query['pageSize'] = page_size unless page_size.nil?
          command.query['pageToken'] = page_token unless page_token.nil?
          command.query['resource'] = resource unless resource.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end

        protected

        def apply_command_defaults(command)
          command.query['key'] = key unless key.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
        end
      end
    end
  end
end
