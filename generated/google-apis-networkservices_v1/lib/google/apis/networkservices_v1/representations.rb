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
    module NetworkservicesV1
      
      class AgentConnectivityTemplate
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentGateway
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentGatewayAgentGatewayOutputCard
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentGatewayGoogleManaged
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentGatewayNetworkConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentGatewayNetworkConfigDnsPeeringConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentGatewayNetworkConfigEgress
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentGatewaySelfManaged
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuditConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuditLogConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AuthzExtension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Binding
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CancelOperationRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CdnEdgeExtension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class CdnEdgeExtensionTarget
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class DnsPeeringConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EgressNetworkConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EgressNetworkConfigTlsConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Empty
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EndpointMatcher
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EndpointMatcherMetadataLabelMatcher
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EndpointMatcherMetadataLabelMatcherMetadataLabels
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class EndpointPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Expr
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBinding
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingMatchCondition
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingMatchConditionHeaderMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingMatchConditionStringMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingMatchConditionTo
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingMatchConditionToDestination
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingMatchConditionToDestinationHeaderSet
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingTarget
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionBindingTargetScope
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionChain
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionChainExtension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ExtensionChainMatchCondition
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Gateway
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GatewayRouteView
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRoute
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteDestination
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteFaultInjectionPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteFaultInjectionPolicyAbort
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteFaultInjectionPolicyDelay
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteHeaderMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteMethodMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteRetryPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteRouteAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteRouteMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteRouteRule
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class GrpcRouteStatefulSessionAffinityPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRoute
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteCorsPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteDestination
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteFaultInjectionPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteFaultInjectionPolicyAbort
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteFaultInjectionPolicyDelay
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteHeaderMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteHeaderMatchIntegerRange
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteHeaderModifier
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteHttpDirectResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteQueryParameterMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteRedirect
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteRequestMirrorPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteRetryPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteRouteAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteRouteMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteRouteRule
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteStatefulSessionAffinityPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class HttpRouteUrlRewrite
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LbEdgeExtension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LbRouteExtension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LbTrafficExtension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAgentConnectivityTemplatesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAgentGatewaysResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListAuthzExtensionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListCdnEdgeExtensionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListEndpointPoliciesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListExtensionBindingsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListGatewayRouteViewsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListGatewaysResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListGrpcRoutesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListHttpRoutesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLbEdgeExtensionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLbRouteExtensionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLbTrafficExtensionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListLocationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListMeshRouteViewsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListMeshesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListMulticastConsumerAssociationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListMulticastGroupConsumerActivationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListOperationsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListProducerExtensionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListServiceBindingsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListServiceLbPoliciesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListTcpRoutesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListTelemetryPoliciesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListTlsRoutesResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListWasmPluginVersionsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ListWasmPluginsResponse
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Location
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class LoggingConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Mesh
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MeshRouteView
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MulticastConsumerAssociation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MulticastGroupConsumerActivation
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MulticastLogConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class MulticastResourceState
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
      
      class Policy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ProducerExtension
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ProducerExtensionExtensionBehavior
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ProducerExtensionExtensionSettings
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class RetryFilterPerRouteConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ServiceBinding
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ServiceLbPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ServiceLbPolicyAutoCapacityDrain
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ServiceLbPolicyFailoverConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class ServiceLbPolicyIsolationConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class SetIamPolicyRequest
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class Status
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TcpRoute
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TcpRouteRouteAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TcpRouteRouteDestination
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TcpRouteRouteMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TcpRouteRouteRule
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TelemetryPolicy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TelemetryTarget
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
      
      class TlsRoute
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TlsRouteRouteAction
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TlsRouteRouteDestination
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TlsRouteRouteMatch
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TlsRouteRouteRule
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TracingConfiguration
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TracingConfigurationCustomSpanAttribute
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TracingConfigurationParentBasedSampling
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class TrafficPortSelector
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WasmPlugin
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WasmPluginLogConfig
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WasmPluginUsedBy
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WasmPluginVersion
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class WasmPluginVersionDetails
        class Representation < Google::Apis::Core::JsonRepresentation; end
      
        include Google::Apis::Core::JsonObjectSupport
      end
      
      class AgentConnectivityTemplate
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :access_path, as: 'accessPath'
          collection :access_types, as: 'accessTypes'
          property :agent_compute, as: 'agentCompute'
          property :create_time, as: 'createTime'
          property :deployment_model, as: 'deploymentModel'
          property :description, as: 'description'
          property :egress_network_config, as: 'egressNetworkConfig', class: Google::Apis::NetworkservicesV1::EgressNetworkConfig, decorator: Google::Apis::NetworkservicesV1::EgressNetworkConfig::Representation
      
          property :etag, as: 'etag'
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
        end
      end
      
      class AgentGateway
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :agent_connectivity_template, as: 'agentConnectivityTemplate'
          property :agent_gateway_card, as: 'agentGatewayCard', class: Google::Apis::NetworkservicesV1::AgentGatewayAgentGatewayOutputCard, decorator: Google::Apis::NetworkservicesV1::AgentGatewayAgentGatewayOutputCard::Representation
      
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :etag, as: 'etag'
          property :google_managed, as: 'googleManaged', class: Google::Apis::NetworkservicesV1::AgentGatewayGoogleManaged, decorator: Google::Apis::NetworkservicesV1::AgentGatewayGoogleManaged::Representation
      
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :network_config, as: 'networkConfig', class: Google::Apis::NetworkservicesV1::AgentGatewayNetworkConfig, decorator: Google::Apis::NetworkservicesV1::AgentGatewayNetworkConfig::Representation
      
          collection :protocols, as: 'protocols'
          collection :registries, as: 'registries'
          property :self_managed, as: 'selfManaged', class: Google::Apis::NetworkservicesV1::AgentGatewaySelfManaged, decorator: Google::Apis::NetworkservicesV1::AgentGatewaySelfManaged::Representation
      
          property :update_time, as: 'updateTime'
        end
      end
      
      class AgentGatewayAgentGatewayOutputCard
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :mtls_endpoint, as: 'mtlsEndpoint'
          collection :root_certificates, as: 'rootCertificates'
          property :service_extensions_service_account, as: 'serviceExtensionsServiceAccount'
        end
      end
      
      class AgentGatewayGoogleManaged
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :governed_access_path, as: 'governedAccessPath'
        end
      end
      
      class AgentGatewayNetworkConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dns_peering_config, as: 'dnsPeeringConfig', class: Google::Apis::NetworkservicesV1::AgentGatewayNetworkConfigDnsPeeringConfig, decorator: Google::Apis::NetworkservicesV1::AgentGatewayNetworkConfigDnsPeeringConfig::Representation
      
          property :egress, as: 'egress', class: Google::Apis::NetworkservicesV1::AgentGatewayNetworkConfigEgress, decorator: Google::Apis::NetworkservicesV1::AgentGatewayNetworkConfigEgress::Representation
      
        end
      end
      
      class AgentGatewayNetworkConfigDnsPeeringConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :domains, as: 'domains'
          property :target_network, as: 'targetNetwork'
          property :target_project, as: 'targetProject'
        end
      end
      
      class AgentGatewayNetworkConfigEgress
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :network_attachment, as: 'networkAttachment'
        end
      end
      
      class AgentGatewaySelfManaged
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :resource_uri, as: 'resourceUri'
          collection :resource_uris, as: 'resourceUris'
        end
      end
      
      class AuditConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :audit_log_configs, as: 'auditLogConfigs', class: Google::Apis::NetworkservicesV1::AuditLogConfig, decorator: Google::Apis::NetworkservicesV1::AuditLogConfig::Representation
      
          property :service, as: 'service'
        end
      end
      
      class AuditLogConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :exempted_members, as: 'exemptedMembers'
          property :log_type, as: 'logType'
        end
      end
      
      class AuthzExtension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authority, as: 'authority'
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :fail_open, as: 'failOpen'
          collection :forward_attributes, as: 'forwardAttributes'
          collection :forward_headers, as: 'forwardHeaders'
          hash :labels, as: 'labels'
          property :load_balancing_scheme, as: 'loadBalancingScheme'
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
          property :service, as: 'service'
          property :timeout, as: 'timeout'
          property :update_time, as: 'updateTime'
          property :wire_format, as: 'wireFormat'
        end
      end
      
      class Binding
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :condition, as: 'condition', class: Google::Apis::NetworkservicesV1::Expr, decorator: Google::Apis::NetworkservicesV1::Expr::Representation
      
          collection :members, as: 'members'
          property :role, as: 'role'
        end
      end
      
      class CancelOperationRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class CdnEdgeExtension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :extension_chains, as: 'extensionChains', class: Google::Apis::NetworkservicesV1::ExtensionChain, decorator: Google::Apis::NetworkservicesV1::ExtensionChain::Representation
      
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :target, as: 'target', class: Google::Apis::NetworkservicesV1::CdnEdgeExtensionTarget, decorator: Google::Apis::NetworkservicesV1::CdnEdgeExtensionTarget::Representation
      
          property :update_time, as: 'updateTime'
        end
      end
      
      class CdnEdgeExtensionTarget
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :resources, as: 'resources'
        end
      end
      
      class DnsPeeringConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :domain, as: 'domain'
          collection :domains, as: 'domains'
          property :target_network, as: 'targetNetwork'
        end
      end
      
      class EgressNetworkConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :dns_peering_config, as: 'dnsPeeringConfig', class: Google::Apis::NetworkservicesV1::DnsPeeringConfig, decorator: Google::Apis::NetworkservicesV1::DnsPeeringConfig::Representation
      
          property :network_attachment, as: 'networkAttachment'
          property :tls_config, as: 'tlsConfig', class: Google::Apis::NetworkservicesV1::EgressNetworkConfigTlsConfig, decorator: Google::Apis::NetworkservicesV1::EgressNetworkConfigTlsConfig::Representation
      
          property :trust_config, as: 'trustConfig'
          property :vpc_egress, as: 'vpcEgress'
        end
      end
      
      class EgressNetworkConfigTlsConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :additional_roots, as: 'additionalRoots'
          property :trust_config, as: 'trustConfig'
        end
      end
      
      class Empty
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
        end
      end
      
      class EndpointMatcher
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :metadata_label_matcher, as: 'metadataLabelMatcher', class: Google::Apis::NetworkservicesV1::EndpointMatcherMetadataLabelMatcher, decorator: Google::Apis::NetworkservicesV1::EndpointMatcherMetadataLabelMatcher::Representation
      
        end
      end
      
      class EndpointMatcherMetadataLabelMatcher
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :metadata_label_match_criteria, as: 'metadataLabelMatchCriteria'
          collection :metadata_labels, as: 'metadataLabels', class: Google::Apis::NetworkservicesV1::EndpointMatcherMetadataLabelMatcherMetadataLabels, decorator: Google::Apis::NetworkservicesV1::EndpointMatcherMetadataLabelMatcherMetadataLabels::Representation
      
        end
      end
      
      class EndpointMatcherMetadataLabelMatcherMetadataLabels
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :label_name, as: 'labelName'
          property :label_value, as: 'labelValue'
        end
      end
      
      class EndpointPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authorization_policy, as: 'authorizationPolicy'
          property :client_tls_policy, as: 'clientTlsPolicy'
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :endpoint_matcher, as: 'endpointMatcher', class: Google::Apis::NetworkservicesV1::EndpointMatcher, decorator: Google::Apis::NetworkservicesV1::EndpointMatcher::Representation
      
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :server_tls_policy, as: 'serverTlsPolicy'
          property :traffic_port_selector, as: 'trafficPortSelector', class: Google::Apis::NetworkservicesV1::TrafficPortSelector, decorator: Google::Apis::NetworkservicesV1::TrafficPortSelector::Representation
      
          property :type, as: 'type'
          property :update_time, as: 'updateTime'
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
      
      class ExtensionBinding
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :etag, as: 'etag'
          property :fail_open, as: 'failOpen'
          hash :labels, as: 'labels'
          collection :match_conditions, as: 'matchConditions', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchCondition, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchCondition::Representation
      
          property :name, as: 'name'
          property :priority, as: 'priority'
          property :producer_extension, as: 'producerExtension'
          hash :producer_metadata, as: 'producerMetadata'
          property :target, as: 'target', class: Google::Apis::NetworkservicesV1::ExtensionBindingTarget, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingTarget::Representation
      
          property :update_time, as: 'updateTime'
        end
      end
      
      class ExtensionBindingMatchCondition
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :to, as: 'to', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionTo, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionTo::Representation
      
        end
      end
      
      class ExtensionBindingMatchConditionHeaderMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
          property :value, as: 'value', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch::Representation
      
        end
      end
      
      class ExtensionBindingMatchConditionStringMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :contains, as: 'contains'
          property :exact, as: 'exact'
          property :ignore_case, as: 'ignoreCase'
          property :prefix, as: 'prefix'
          property :suffix, as: 'suffix'
        end
      end
      
      class ExtensionBindingMatchConditionTo
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :destination, as: 'destination', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionToDestination, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionToDestination::Representation
      
          property :not_destination, as: 'notDestination', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionToDestination, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionToDestination::Representation
      
        end
      end
      
      class ExtensionBindingMatchConditionToDestination
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :header_set, as: 'headerSet', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionToDestinationHeaderSet, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionToDestinationHeaderSet::Representation
      
          collection :hosts, as: 'hosts', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch::Representation
      
          collection :paths, as: 'paths', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch::Representation
      
          collection :resources, as: 'resources', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionStringMatch::Representation
      
        end
      end
      
      class ExtensionBindingMatchConditionToDestinationHeaderSet
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :headers, as: 'headers', class: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionHeaderMatch, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingMatchConditionHeaderMatch::Representation
      
        end
      end
      
      class ExtensionBindingTarget
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :resources, as: 'resources'
          property :scope, as: 'scope', class: Google::Apis::NetworkservicesV1::ExtensionBindingTargetScope, decorator: Google::Apis::NetworkservicesV1::ExtensionBindingTargetScope::Representation
      
        end
      end
      
      class ExtensionBindingTargetScope
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :parent, as: 'parent'
          collection :resource_types, as: 'resourceTypes'
        end
      end
      
      class ExtensionChain
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :extensions, as: 'extensions', class: Google::Apis::NetworkservicesV1::ExtensionChainExtension, decorator: Google::Apis::NetworkservicesV1::ExtensionChainExtension::Representation
      
          property :match_condition, as: 'matchCondition', class: Google::Apis::NetworkservicesV1::ExtensionChainMatchCondition, decorator: Google::Apis::NetworkservicesV1::ExtensionChainMatchCondition::Representation
      
          property :name, as: 'name'
        end
      end
      
      class ExtensionChainExtension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authority, as: 'authority'
          property :fail_open, as: 'failOpen'
          collection :forward_attributes, as: 'forwardAttributes'
          collection :forward_headers, as: 'forwardHeaders'
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
          property :observability_mode, as: 'observabilityMode'
          property :request_body_send_mode, as: 'requestBodySendMode'
          property :response_body_send_mode, as: 'responseBodySendMode'
          property :service, as: 'service'
          collection :supported_events, as: 'supportedEvents'
          property :timeout, as: 'timeout'
        end
      end
      
      class ExtensionChainMatchCondition
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cel_expression, as: 'celExpression'
        end
      end
      
      class Gateway
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :addresses, as: 'addresses'
          property :all_ports, as: 'allPorts'
          property :allow_global_access, as: 'allowGlobalAccess'
          collection :certificate_urls, as: 'certificateUrls'
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :envoy_headers, as: 'envoyHeaders'
          property :gateway_security_policy, as: 'gatewaySecurityPolicy'
          property :ip_version, as: 'ipVersion'
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :network, as: 'network'
          collection :ports, as: 'ports'
          property :routing_mode, as: 'routingMode'
          property :scope, as: 'scope'
          property :self_link, as: 'selfLink'
          property :server_tls_policy, as: 'serverTlsPolicy'
          property :subnetwork, as: 'subnetwork'
          property :type, as: 'type'
          property :update_time, as: 'updateTime'
        end
      end
      
      class GatewayRouteView
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
          property :route_id, as: 'routeId'
          property :route_location, as: 'routeLocation'
          property :route_project_number, :numeric_string => true, as: 'routeProjectNumber'
          property :route_type, as: 'routeType'
        end
      end
      
      class GrpcRoute
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :gateways, as: 'gateways'
          collection :hostnames, as: 'hostnames'
          hash :labels, as: 'labels'
          collection :meshes, as: 'meshes'
          property :name, as: 'name'
          collection :rules, as: 'rules', class: Google::Apis::NetworkservicesV1::GrpcRouteRouteRule, decorator: Google::Apis::NetworkservicesV1::GrpcRouteRouteRule::Representation
      
          property :self_link, as: 'selfLink'
          property :update_time, as: 'updateTime'
        end
      end
      
      class GrpcRouteDestination
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :service_name, as: 'serviceName'
          property :weight, as: 'weight'
        end
      end
      
      class GrpcRouteFaultInjectionPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :abort, as: 'abort', class: Google::Apis::NetworkservicesV1::GrpcRouteFaultInjectionPolicyAbort, decorator: Google::Apis::NetworkservicesV1::GrpcRouteFaultInjectionPolicyAbort::Representation
      
          property :delay, as: 'delay', class: Google::Apis::NetworkservicesV1::GrpcRouteFaultInjectionPolicyDelay, decorator: Google::Apis::NetworkservicesV1::GrpcRouteFaultInjectionPolicyDelay::Representation
      
        end
      end
      
      class GrpcRouteFaultInjectionPolicyAbort
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :http_status, as: 'httpStatus'
          property :percentage, as: 'percentage'
        end
      end
      
      class GrpcRouteFaultInjectionPolicyDelay
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :fixed_delay, as: 'fixedDelay'
          property :percentage, as: 'percentage'
        end
      end
      
      class GrpcRouteHeaderMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :key, as: 'key'
          property :type, as: 'type'
          property :value, as: 'value'
        end
      end
      
      class GrpcRouteMethodMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :case_sensitive, as: 'caseSensitive'
          property :grpc_method, as: 'grpcMethod'
          property :grpc_service, as: 'grpcService'
          property :type, as: 'type'
        end
      end
      
      class GrpcRouteRetryPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :num_retries, as: 'numRetries'
          collection :retry_conditions, as: 'retryConditions'
        end
      end
      
      class GrpcRouteRouteAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :destinations, as: 'destinations', class: Google::Apis::NetworkservicesV1::GrpcRouteDestination, decorator: Google::Apis::NetworkservicesV1::GrpcRouteDestination::Representation
      
          property :fault_injection_policy, as: 'faultInjectionPolicy', class: Google::Apis::NetworkservicesV1::GrpcRouteFaultInjectionPolicy, decorator: Google::Apis::NetworkservicesV1::GrpcRouteFaultInjectionPolicy::Representation
      
          property :idle_timeout, as: 'idleTimeout'
          property :retry_policy, as: 'retryPolicy', class: Google::Apis::NetworkservicesV1::GrpcRouteRetryPolicy, decorator: Google::Apis::NetworkservicesV1::GrpcRouteRetryPolicy::Representation
      
          property :stateful_session_affinity, as: 'statefulSessionAffinity', class: Google::Apis::NetworkservicesV1::GrpcRouteStatefulSessionAffinityPolicy, decorator: Google::Apis::NetworkservicesV1::GrpcRouteStatefulSessionAffinityPolicy::Representation
      
          property :timeout, as: 'timeout'
        end
      end
      
      class GrpcRouteRouteMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :headers, as: 'headers', class: Google::Apis::NetworkservicesV1::GrpcRouteHeaderMatch, decorator: Google::Apis::NetworkservicesV1::GrpcRouteHeaderMatch::Representation
      
          property :method_prop, as: 'method', class: Google::Apis::NetworkservicesV1::GrpcRouteMethodMatch, decorator: Google::Apis::NetworkservicesV1::GrpcRouteMethodMatch::Representation
      
        end
      end
      
      class GrpcRouteRouteRule
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :action, as: 'action', class: Google::Apis::NetworkservicesV1::GrpcRouteRouteAction, decorator: Google::Apis::NetworkservicesV1::GrpcRouteRouteAction::Representation
      
          collection :matches, as: 'matches', class: Google::Apis::NetworkservicesV1::GrpcRouteRouteMatch, decorator: Google::Apis::NetworkservicesV1::GrpcRouteRouteMatch::Representation
      
        end
      end
      
      class GrpcRouteStatefulSessionAffinityPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cookie_ttl, as: 'cookieTtl'
        end
      end
      
      class HttpRoute
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :gateways, as: 'gateways'
          collection :hostnames, as: 'hostnames'
          hash :labels, as: 'labels'
          collection :meshes, as: 'meshes'
          property :name, as: 'name'
          collection :rules, as: 'rules', class: Google::Apis::NetworkservicesV1::HttpRouteRouteRule, decorator: Google::Apis::NetworkservicesV1::HttpRouteRouteRule::Representation
      
          property :self_link, as: 'selfLink'
          property :update_time, as: 'updateTime'
        end
      end
      
      class HttpRouteCorsPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :allow_credentials, as: 'allowCredentials'
          collection :allow_headers, as: 'allowHeaders'
          collection :allow_methods, as: 'allowMethods'
          collection :allow_origin_regexes, as: 'allowOriginRegexes'
          collection :allow_origins, as: 'allowOrigins'
          property :disabled, as: 'disabled'
          collection :expose_headers, as: 'exposeHeaders'
          property :max_age, as: 'maxAge'
        end
      end
      
      class HttpRouteDestination
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :request_header_modifier, as: 'requestHeaderModifier', class: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier, decorator: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier::Representation
      
          property :response_header_modifier, as: 'responseHeaderModifier', class: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier, decorator: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier::Representation
      
          property :service_name, as: 'serviceName'
          property :weight, as: 'weight'
        end
      end
      
      class HttpRouteFaultInjectionPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :abort, as: 'abort', class: Google::Apis::NetworkservicesV1::HttpRouteFaultInjectionPolicyAbort, decorator: Google::Apis::NetworkservicesV1::HttpRouteFaultInjectionPolicyAbort::Representation
      
          property :delay, as: 'delay', class: Google::Apis::NetworkservicesV1::HttpRouteFaultInjectionPolicyDelay, decorator: Google::Apis::NetworkservicesV1::HttpRouteFaultInjectionPolicyDelay::Representation
      
        end
      end
      
      class HttpRouteFaultInjectionPolicyAbort
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :http_status, as: 'httpStatus'
          property :percentage, as: 'percentage'
        end
      end
      
      class HttpRouteFaultInjectionPolicyDelay
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :fixed_delay, as: 'fixedDelay'
          property :percentage, as: 'percentage'
        end
      end
      
      class HttpRouteHeaderMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :exact_match, as: 'exactMatch'
          property :header, as: 'header'
          property :invert_match, as: 'invertMatch'
          property :prefix_match, as: 'prefixMatch'
          property :present_match, as: 'presentMatch'
          property :range_match, as: 'rangeMatch', class: Google::Apis::NetworkservicesV1::HttpRouteHeaderMatchIntegerRange, decorator: Google::Apis::NetworkservicesV1::HttpRouteHeaderMatchIntegerRange::Representation
      
          property :regex_match, as: 'regexMatch'
          property :suffix_match, as: 'suffixMatch'
        end
      end
      
      class HttpRouteHeaderMatchIntegerRange
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :end, as: 'end'
          property :start, as: 'start'
        end
      end
      
      class HttpRouteHeaderModifier
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          hash :add, as: 'add'
          collection :remove, as: 'remove'
          hash :set, as: 'set'
        end
      end
      
      class HttpRouteHttpDirectResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :bytes_body, :base64 => true, as: 'bytesBody'
          property :status, as: 'status'
          property :string_body, as: 'stringBody'
        end
      end
      
      class HttpRouteQueryParameterMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :exact_match, as: 'exactMatch'
          property :present_match, as: 'presentMatch'
          property :query_parameter, as: 'queryParameter'
          property :regex_match, as: 'regexMatch'
        end
      end
      
      class HttpRouteRedirect
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :host_redirect, as: 'hostRedirect'
          property :https_redirect, as: 'httpsRedirect'
          property :path_redirect, as: 'pathRedirect'
          property :port_redirect, as: 'portRedirect'
          property :prefix_rewrite, as: 'prefixRewrite'
          property :response_code, as: 'responseCode'
          property :strip_query, as: 'stripQuery'
        end
      end
      
      class HttpRouteRequestMirrorPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :destination, as: 'destination', class: Google::Apis::NetworkservicesV1::HttpRouteDestination, decorator: Google::Apis::NetworkservicesV1::HttpRouteDestination::Representation
      
          property :mirror_percent, as: 'mirrorPercent'
        end
      end
      
      class HttpRouteRetryPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :num_retries, as: 'numRetries'
          property :per_try_timeout, as: 'perTryTimeout'
          collection :retry_conditions, as: 'retryConditions'
        end
      end
      
      class HttpRouteRouteAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cors_policy, as: 'corsPolicy', class: Google::Apis::NetworkservicesV1::HttpRouteCorsPolicy, decorator: Google::Apis::NetworkservicesV1::HttpRouteCorsPolicy::Representation
      
          collection :destinations, as: 'destinations', class: Google::Apis::NetworkservicesV1::HttpRouteDestination, decorator: Google::Apis::NetworkservicesV1::HttpRouteDestination::Representation
      
          property :direct_response, as: 'directResponse', class: Google::Apis::NetworkservicesV1::HttpRouteHttpDirectResponse, decorator: Google::Apis::NetworkservicesV1::HttpRouteHttpDirectResponse::Representation
      
          property :fault_injection_policy, as: 'faultInjectionPolicy', class: Google::Apis::NetworkservicesV1::HttpRouteFaultInjectionPolicy, decorator: Google::Apis::NetworkservicesV1::HttpRouteFaultInjectionPolicy::Representation
      
          property :idle_timeout, as: 'idleTimeout'
          property :redirect, as: 'redirect', class: Google::Apis::NetworkservicesV1::HttpRouteRedirect, decorator: Google::Apis::NetworkservicesV1::HttpRouteRedirect::Representation
      
          property :request_header_modifier, as: 'requestHeaderModifier', class: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier, decorator: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier::Representation
      
          property :request_mirror_policy, as: 'requestMirrorPolicy', class: Google::Apis::NetworkservicesV1::HttpRouteRequestMirrorPolicy, decorator: Google::Apis::NetworkservicesV1::HttpRouteRequestMirrorPolicy::Representation
      
          property :response_header_modifier, as: 'responseHeaderModifier', class: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier, decorator: Google::Apis::NetworkservicesV1::HttpRouteHeaderModifier::Representation
      
          property :retry_policy, as: 'retryPolicy', class: Google::Apis::NetworkservicesV1::HttpRouteRetryPolicy, decorator: Google::Apis::NetworkservicesV1::HttpRouteRetryPolicy::Representation
      
          property :stateful_session_affinity, as: 'statefulSessionAffinity', class: Google::Apis::NetworkservicesV1::HttpRouteStatefulSessionAffinityPolicy, decorator: Google::Apis::NetworkservicesV1::HttpRouteStatefulSessionAffinityPolicy::Representation
      
          property :timeout, as: 'timeout'
          property :url_rewrite, as: 'urlRewrite', class: Google::Apis::NetworkservicesV1::HttpRouteUrlRewrite, decorator: Google::Apis::NetworkservicesV1::HttpRouteUrlRewrite::Representation
      
        end
      end
      
      class HttpRouteRouteMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :full_path_match, as: 'fullPathMatch'
          collection :headers, as: 'headers', class: Google::Apis::NetworkservicesV1::HttpRouteHeaderMatch, decorator: Google::Apis::NetworkservicesV1::HttpRouteHeaderMatch::Representation
      
          property :ignore_case, as: 'ignoreCase'
          property :prefix_match, as: 'prefixMatch'
          collection :query_parameters, as: 'queryParameters', class: Google::Apis::NetworkservicesV1::HttpRouteQueryParameterMatch, decorator: Google::Apis::NetworkservicesV1::HttpRouteQueryParameterMatch::Representation
      
          property :regex_match, as: 'regexMatch'
        end
      end
      
      class HttpRouteRouteRule
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :action, as: 'action', class: Google::Apis::NetworkservicesV1::HttpRouteRouteAction, decorator: Google::Apis::NetworkservicesV1::HttpRouteRouteAction::Representation
      
          collection :matches, as: 'matches', class: Google::Apis::NetworkservicesV1::HttpRouteRouteMatch, decorator: Google::Apis::NetworkservicesV1::HttpRouteRouteMatch::Representation
      
        end
      end
      
      class HttpRouteStatefulSessionAffinityPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :cookie_ttl, as: 'cookieTtl'
        end
      end
      
      class HttpRouteUrlRewrite
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :host_rewrite, as: 'hostRewrite'
          property :path_prefix_rewrite, as: 'pathPrefixRewrite'
        end
      end
      
      class LbEdgeExtension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :extension_chains, as: 'extensionChains', class: Google::Apis::NetworkservicesV1::ExtensionChain, decorator: Google::Apis::NetworkservicesV1::ExtensionChain::Representation
      
          collection :forwarding_rules, as: 'forwardingRules'
          hash :labels, as: 'labels'
          property :load_balancing_scheme, as: 'loadBalancingScheme'
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
        end
      end
      
      class LbRouteExtension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :extension_chains, as: 'extensionChains', class: Google::Apis::NetworkservicesV1::ExtensionChain, decorator: Google::Apis::NetworkservicesV1::ExtensionChain::Representation
      
          collection :forwarding_rules, as: 'forwardingRules'
          hash :labels, as: 'labels'
          property :load_balancing_scheme, as: 'loadBalancingScheme'
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
        end
      end
      
      class LbTrafficExtension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :extension_chains, as: 'extensionChains', class: Google::Apis::NetworkservicesV1::ExtensionChain, decorator: Google::Apis::NetworkservicesV1::ExtensionChain::Representation
      
          collection :forwarding_rules, as: 'forwardingRules'
          hash :labels, as: 'labels'
          property :load_balancing_scheme, as: 'loadBalancingScheme'
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
        end
      end
      
      class ListAgentConnectivityTemplatesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :agent_connectivity_templates, as: 'agentConnectivityTemplates', class: Google::Apis::NetworkservicesV1::AgentConnectivityTemplate, decorator: Google::Apis::NetworkservicesV1::AgentConnectivityTemplate::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListAgentGatewaysResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :agent_gateways, as: 'agentGateways', class: Google::Apis::NetworkservicesV1::AgentGateway, decorator: Google::Apis::NetworkservicesV1::AgentGateway::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListAuthzExtensionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :authz_extensions, as: 'authzExtensions', class: Google::Apis::NetworkservicesV1::AuthzExtension, decorator: Google::Apis::NetworkservicesV1::AuthzExtension::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListCdnEdgeExtensionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :cdn_edge_extensions, as: 'cdnEdgeExtensions', class: Google::Apis::NetworkservicesV1::CdnEdgeExtension, decorator: Google::Apis::NetworkservicesV1::CdnEdgeExtension::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListEndpointPoliciesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :endpoint_policies, as: 'endpointPolicies', class: Google::Apis::NetworkservicesV1::EndpointPolicy, decorator: Google::Apis::NetworkservicesV1::EndpointPolicy::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListExtensionBindingsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :extension_bindings, as: 'extensionBindings', class: Google::Apis::NetworkservicesV1::ExtensionBinding, decorator: Google::Apis::NetworkservicesV1::ExtensionBinding::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListGatewayRouteViewsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :gateway_route_views, as: 'gatewayRouteViews', class: Google::Apis::NetworkservicesV1::GatewayRouteView, decorator: Google::Apis::NetworkservicesV1::GatewayRouteView::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListGatewaysResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :gateways, as: 'gateways', class: Google::Apis::NetworkservicesV1::Gateway, decorator: Google::Apis::NetworkservicesV1::Gateway::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListGrpcRoutesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :grpc_routes, as: 'grpcRoutes', class: Google::Apis::NetworkservicesV1::GrpcRoute, decorator: Google::Apis::NetworkservicesV1::GrpcRoute::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListHttpRoutesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :http_routes, as: 'httpRoutes', class: Google::Apis::NetworkservicesV1::HttpRoute, decorator: Google::Apis::NetworkservicesV1::HttpRoute::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListLbEdgeExtensionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :lb_edge_extensions, as: 'lbEdgeExtensions', class: Google::Apis::NetworkservicesV1::LbEdgeExtension, decorator: Google::Apis::NetworkservicesV1::LbEdgeExtension::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListLbRouteExtensionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :lb_route_extensions, as: 'lbRouteExtensions', class: Google::Apis::NetworkservicesV1::LbRouteExtension, decorator: Google::Apis::NetworkservicesV1::LbRouteExtension::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListLbTrafficExtensionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :lb_traffic_extensions, as: 'lbTrafficExtensions', class: Google::Apis::NetworkservicesV1::LbTrafficExtension, decorator: Google::Apis::NetworkservicesV1::LbTrafficExtension::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListLocationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :locations, as: 'locations', class: Google::Apis::NetworkservicesV1::Location, decorator: Google::Apis::NetworkservicesV1::Location::Representation
      
          property :next_page_token, as: 'nextPageToken'
        end
      end
      
      class ListMeshRouteViewsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :mesh_route_views, as: 'meshRouteViews', class: Google::Apis::NetworkservicesV1::MeshRouteView, decorator: Google::Apis::NetworkservicesV1::MeshRouteView::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListMeshesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :meshes, as: 'meshes', class: Google::Apis::NetworkservicesV1::Mesh, decorator: Google::Apis::NetworkservicesV1::Mesh::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListMulticastConsumerAssociationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :multicast_consumer_associations, as: 'multicastConsumerAssociations', class: Google::Apis::NetworkservicesV1::MulticastConsumerAssociation, decorator: Google::Apis::NetworkservicesV1::MulticastConsumerAssociation::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListMulticastGroupConsumerActivationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :multicast_group_consumer_activations, as: 'multicastGroupConsumerActivations', class: Google::Apis::NetworkservicesV1::MulticastGroupConsumerActivation, decorator: Google::Apis::NetworkservicesV1::MulticastGroupConsumerActivation::Representation
      
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListOperationsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :operations, as: 'operations', class: Google::Apis::NetworkservicesV1::Operation, decorator: Google::Apis::NetworkservicesV1::Operation::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListProducerExtensionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :producer_extensions, as: 'producerExtensions', class: Google::Apis::NetworkservicesV1::ProducerExtension, decorator: Google::Apis::NetworkservicesV1::ProducerExtension::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListServiceBindingsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :service_bindings, as: 'serviceBindings', class: Google::Apis::NetworkservicesV1::ServiceBinding, decorator: Google::Apis::NetworkservicesV1::ServiceBinding::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListServiceLbPoliciesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :service_lb_policies, as: 'serviceLbPolicies', class: Google::Apis::NetworkservicesV1::ServiceLbPolicy, decorator: Google::Apis::NetworkservicesV1::ServiceLbPolicy::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListTcpRoutesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :tcp_routes, as: 'tcpRoutes', class: Google::Apis::NetworkservicesV1::TcpRoute, decorator: Google::Apis::NetworkservicesV1::TcpRoute::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListTelemetryPoliciesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :telemetry_policies, as: 'telemetryPolicies', class: Google::Apis::NetworkservicesV1::TelemetryPolicy, decorator: Google::Apis::NetworkservicesV1::TelemetryPolicy::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListTlsRoutesResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :tls_routes, as: 'tlsRoutes', class: Google::Apis::NetworkservicesV1::TlsRoute, decorator: Google::Apis::NetworkservicesV1::TlsRoute::Representation
      
          collection :unreachable, as: 'unreachable'
        end
      end
      
      class ListWasmPluginVersionsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
          collection :wasm_plugin_versions, as: 'wasmPluginVersions', class: Google::Apis::NetworkservicesV1::WasmPluginVersion, decorator: Google::Apis::NetworkservicesV1::WasmPluginVersion::Representation
      
        end
      end
      
      class ListWasmPluginsResponse
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :next_page_token, as: 'nextPageToken'
          collection :unreachable, as: 'unreachable'
          collection :wasm_plugins, as: 'wasmPlugins', class: Google::Apis::NetworkservicesV1::WasmPlugin, decorator: Google::Apis::NetworkservicesV1::WasmPlugin::Representation
      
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
      
      class LoggingConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :log_severity, as: 'logSeverity'
        end
      end
      
      class Mesh
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :envoy_headers, as: 'envoyHeaders'
          property :interception_port, as: 'interceptionPort'
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :self_link, as: 'selfLink'
          property :update_time, as: 'updateTime'
        end
      end
      
      class MeshRouteView
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
          property :route_id, as: 'routeId'
          property :route_location, as: 'routeLocation'
          property :route_project_number, :numeric_string => true, as: 'routeProjectNumber'
          property :route_type, as: 'routeType'
        end
      end
      
      class MulticastConsumerAssociation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          hash :labels, as: 'labels'
          property :multicast_domain_activation, as: 'multicastDomainActivation'
          property :name, as: 'name'
          property :network, as: 'network'
          property :placement_policy, as: 'placementPolicy'
          property :resource_state, as: 'resourceState'
          property :state, as: 'state', class: Google::Apis::NetworkservicesV1::MulticastResourceState, decorator: Google::Apis::NetworkservicesV1::MulticastResourceState::Representation
      
          property :unique_id, as: 'uniqueId'
          property :update_time, as: 'updateTime'
        end
      end
      
      class MulticastGroupConsumerActivation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          hash :labels, as: 'labels'
          property :log_config, as: 'logConfig', class: Google::Apis::NetworkservicesV1::MulticastLogConfig, decorator: Google::Apis::NetworkservicesV1::MulticastLogConfig::Representation
      
          property :multicast_consumer_association, as: 'multicastConsumerAssociation'
          property :multicast_group_range_activation, as: 'multicastGroupRangeActivation'
          property :name, as: 'name'
          property :resource_state, as: 'resourceState'
          property :state, as: 'state', class: Google::Apis::NetworkservicesV1::MulticastResourceState, decorator: Google::Apis::NetworkservicesV1::MulticastResourceState::Representation
      
          property :unique_id, as: 'uniqueId'
          property :update_time, as: 'updateTime'
        end
      end
      
      class MulticastLogConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :enabled, as: 'enabled'
        end
      end
      
      class MulticastResourceState
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :state, as: 'state'
        end
      end
      
      class Operation
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :done, as: 'done'
          property :error, as: 'error', class: Google::Apis::NetworkservicesV1::Status, decorator: Google::Apis::NetworkservicesV1::Status::Representation
      
          hash :metadata, as: 'metadata'
          property :name, as: 'name'
          hash :response, as: 'response'
        end
      end
      
      class OperationMetadata
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :api_version, as: 'apiVersion'
          property :create_time, as: 'createTime'
          property :end_time, as: 'endTime'
          property :requested_cancellation, as: 'requestedCancellation'
          property :status_message, as: 'statusMessage'
          property :target, as: 'target'
          property :verb, as: 'verb'
        end
      end
      
      class Policy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :audit_configs, as: 'auditConfigs', class: Google::Apis::NetworkservicesV1::AuditConfig, decorator: Google::Apis::NetworkservicesV1::AuditConfig::Representation
      
          collection :bindings, as: 'bindings', class: Google::Apis::NetworkservicesV1::Binding, decorator: Google::Apis::NetworkservicesV1::Binding::Representation
      
          property :etag, :base64 => true, as: 'etag'
          property :version, as: 'version'
        end
      end
      
      class ProducerExtension
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :etag, as: 'etag'
          property :extension_settings, as: 'extensionSettings', class: Google::Apis::NetworkservicesV1::ProducerExtensionExtensionSettings, decorator: Google::Apis::NetworkservicesV1::ProducerExtensionExtensionSettings::Representation
      
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :phase, as: 'phase'
          property :update_time, as: 'updateTime'
        end
      end
      
      class ProducerExtensionExtensionBehavior
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :request_body_action, as: 'requestBodyAction'
          property :response_body_action, as: 'responseBodyAction'
        end
      end
      
      class ProducerExtensionExtensionSettings
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :authority, as: 'authority'
          property :extension_behavior, as: 'extensionBehavior', class: Google::Apis::NetworkservicesV1::ProducerExtensionExtensionBehavior, decorator: Google::Apis::NetworkservicesV1::ProducerExtensionExtensionBehavior::Representation
      
          property :observability_mode, as: 'observabilityMode'
          property :service, as: 'service'
          collection :supported_events, as: 'supportedEvents'
        end
      end
      
      class RetryFilterPerRouteConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :crypto_key_name, as: 'cryptoKeyName'
        end
      end
      
      class ServiceBinding
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :service, as: 'service'
          property :service_id, as: 'serviceId'
          property :update_time, as: 'updateTime'
        end
      end
      
      class ServiceLbPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :auto_capacity_drain, as: 'autoCapacityDrain', class: Google::Apis::NetworkservicesV1::ServiceLbPolicyAutoCapacityDrain, decorator: Google::Apis::NetworkservicesV1::ServiceLbPolicyAutoCapacityDrain::Representation
      
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :failover_config, as: 'failoverConfig', class: Google::Apis::NetworkservicesV1::ServiceLbPolicyFailoverConfig, decorator: Google::Apis::NetworkservicesV1::ServiceLbPolicyFailoverConfig::Representation
      
          property :isolation_config, as: 'isolationConfig', class: Google::Apis::NetworkservicesV1::ServiceLbPolicyIsolationConfig, decorator: Google::Apis::NetworkservicesV1::ServiceLbPolicyIsolationConfig::Representation
      
          hash :labels, as: 'labels'
          property :load_balancing_algorithm, as: 'loadBalancingAlgorithm'
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
        end
      end
      
      class ServiceLbPolicyAutoCapacityDrain
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :enable, as: 'enable'
        end
      end
      
      class ServiceLbPolicyFailoverConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :failover_health_threshold, as: 'failoverHealthThreshold'
        end
      end
      
      class ServiceLbPolicyIsolationConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :isolation_granularity, as: 'isolationGranularity'
          property :isolation_mode, as: 'isolationMode'
        end
      end
      
      class SetIamPolicyRequest
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :policy, as: 'policy', class: Google::Apis::NetworkservicesV1::Policy, decorator: Google::Apis::NetworkservicesV1::Policy::Representation
      
          property :update_mask, as: 'updateMask'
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
      
      class TcpRoute
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :gateways, as: 'gateways'
          hash :labels, as: 'labels'
          collection :meshes, as: 'meshes'
          property :name, as: 'name'
          collection :rules, as: 'rules', class: Google::Apis::NetworkservicesV1::TcpRouteRouteRule, decorator: Google::Apis::NetworkservicesV1::TcpRouteRouteRule::Representation
      
          property :self_link, as: 'selfLink'
          property :update_time, as: 'updateTime'
        end
      end
      
      class TcpRouteRouteAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :destinations, as: 'destinations', class: Google::Apis::NetworkservicesV1::TcpRouteRouteDestination, decorator: Google::Apis::NetworkservicesV1::TcpRouteRouteDestination::Representation
      
          property :idle_timeout, as: 'idleTimeout'
          property :original_destination, as: 'originalDestination'
        end
      end
      
      class TcpRouteRouteDestination
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :service_name, as: 'serviceName'
          property :weight, as: 'weight'
        end
      end
      
      class TcpRouteRouteMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :address, as: 'address'
          property :port, as: 'port'
        end
      end
      
      class TcpRouteRouteRule
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :action, as: 'action', class: Google::Apis::NetworkservicesV1::TcpRouteRouteAction, decorator: Google::Apis::NetworkservicesV1::TcpRouteRouteAction::Representation
      
          collection :matches, as: 'matches', class: Google::Apis::NetworkservicesV1::TcpRouteRouteMatch, decorator: Google::Apis::NetworkservicesV1::TcpRouteRouteMatch::Representation
      
        end
      end
      
      class TelemetryPolicy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          hash :annotations, as: 'annotations'
          property :create_time, as: 'createTime'
          property :delete_time, as: 'deleteTime'
          property :display_name, as: 'displayName'
          property :etag, as: 'etag'
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :reconciling, as: 'reconciling'
          property :telemetry_target, as: 'telemetryTarget', class: Google::Apis::NetworkservicesV1::TelemetryTarget, decorator: Google::Apis::NetworkservicesV1::TelemetryTarget::Representation
      
          property :tracing_configuration, as: 'tracingConfiguration', class: Google::Apis::NetworkservicesV1::TracingConfiguration, decorator: Google::Apis::NetworkservicesV1::TracingConfiguration::Representation
      
          property :uid, as: 'uid'
          property :update_time, as: 'updateTime'
        end
      end
      
      class TelemetryTarget
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :resources, as: 'resources'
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
      
      class TlsRoute
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          collection :gateways, as: 'gateways'
          hash :labels, as: 'labels'
          collection :meshes, as: 'meshes'
          property :name, as: 'name'
          collection :rules, as: 'rules', class: Google::Apis::NetworkservicesV1::TlsRouteRouteRule, decorator: Google::Apis::NetworkservicesV1::TlsRouteRouteRule::Representation
      
          property :self_link, as: 'selfLink'
          collection :target_proxies, as: 'targetProxies'
          property :update_time, as: 'updateTime'
        end
      end
      
      class TlsRouteRouteAction
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :destinations, as: 'destinations', class: Google::Apis::NetworkservicesV1::TlsRouteRouteDestination, decorator: Google::Apis::NetworkservicesV1::TlsRouteRouteDestination::Representation
      
          property :idle_timeout, as: 'idleTimeout'
        end
      end
      
      class TlsRouteRouteDestination
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :service_name, as: 'serviceName'
          property :weight, as: 'weight'
        end
      end
      
      class TlsRouteRouteMatch
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :alpn, as: 'alpn'
          collection :sni_host, as: 'sniHost'
        end
      end
      
      class TlsRouteRouteRule
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :action, as: 'action', class: Google::Apis::NetworkservicesV1::TlsRouteRouteAction, decorator: Google::Apis::NetworkservicesV1::TlsRouteRouteAction::Representation
      
          collection :matches, as: 'matches', class: Google::Apis::NetworkservicesV1::TlsRouteRouteMatch, decorator: Google::Apis::NetworkservicesV1::TlsRouteRouteMatch::Representation
      
        end
      end
      
      class TracingConfiguration
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :custom_span_attributes, as: 'customSpanAttributes', class: Google::Apis::NetworkservicesV1::TracingConfigurationCustomSpanAttribute, decorator: Google::Apis::NetworkservicesV1::TracingConfigurationCustomSpanAttribute::Representation
      
          property :parent_based_sampling, as: 'parentBasedSampling', class: Google::Apis::NetworkservicesV1::TracingConfigurationParentBasedSampling, decorator: Google::Apis::NetworkservicesV1::TracingConfigurationParentBasedSampling::Representation
      
          property :sampling_rate, as: 'samplingRate'
        end
      end
      
      class TracingConfigurationCustomSpanAttribute
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :attribute_name, as: 'attributeName'
          property :from_header_value, as: 'fromHeaderValue'
          property :literal_value, as: 'literalValue'
        end
      end
      
      class TracingConfigurationParentBasedSampling
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :enabled, as: 'enabled'
          property :sampling_rate, as: 'samplingRate'
        end
      end
      
      class TrafficPortSelector
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          collection :ports, as: 'ports'
        end
      end
      
      class WasmPlugin
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :kms_key_name, as: 'kmsKeyName'
          property :kms_key_version, as: 'kmsKeyVersion'
          hash :labels, as: 'labels'
          property :log_config, as: 'logConfig', class: Google::Apis::NetworkservicesV1::WasmPluginLogConfig, decorator: Google::Apis::NetworkservicesV1::WasmPluginLogConfig::Representation
      
          property :main_version_id, as: 'mainVersionId'
          property :name, as: 'name'
          property :update_time, as: 'updateTime'
          collection :used_by, as: 'usedBy', class: Google::Apis::NetworkservicesV1::WasmPluginUsedBy, decorator: Google::Apis::NetworkservicesV1::WasmPluginUsedBy::Representation
      
          hash :versions, as: 'versions', class: Google::Apis::NetworkservicesV1::WasmPluginVersionDetails, decorator: Google::Apis::NetworkservicesV1::WasmPluginVersionDetails::Representation
      
        end
      end
      
      class WasmPluginLogConfig
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :enable, as: 'enable'
          property :min_log_level, as: 'minLogLevel'
          property :sample_rate, as: 'sampleRate'
        end
      end
      
      class WasmPluginUsedBy
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :name, as: 'name'
        end
      end
      
      class WasmPluginVersion
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :image_digest, as: 'imageDigest'
          property :image_uri, as: 'imageUri'
          hash :labels, as: 'labels'
          property :name, as: 'name'
          property :plugin_config_data, :base64 => true, as: 'pluginConfigData'
          property :plugin_config_digest, as: 'pluginConfigDigest'
          property :plugin_config_uri, as: 'pluginConfigUri'
          property :update_time, as: 'updateTime'
        end
      end
      
      class WasmPluginVersionDetails
        # @private
        class Representation < Google::Apis::Core::JsonRepresentation
          property :create_time, as: 'createTime'
          property :description, as: 'description'
          property :image_digest, as: 'imageDigest'
          property :image_uri, as: 'imageUri'
          hash :labels, as: 'labels'
          property :plugin_config_data, :base64 => true, as: 'pluginConfigData'
          property :plugin_config_digest, as: 'pluginConfigDigest'
          property :plugin_config_uri, as: 'pluginConfigUri'
          property :update_time, as: 'updateTime'
        end
      end
    end
  end
end
