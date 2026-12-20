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
    module ContainerV1beta1
      
      # Settings for automatic network configuration based on machine type.
      class AcceleratorAutoConfig
        include Google::Apis::Core::Hashable
      
        # Optional. If true, automatically creates non-shareable VPCs for MRDMA. Not
        # supported for bare-metal RDMA machine types, which require a pre-created MRDMA
        # VPC in mrdma_network. For other MRDMA machine types, either provide
        # mrdma_network or set auto_create_local_mrdma_network to true.
        # Corresponds to the JSON property `autoCreateLocalMrdmaNetwork`
        # @return [Boolean]
        attr_accessor :auto_create_local_mrdma_network
        alias_method :auto_create_local_mrdma_network?, :auto_create_local_mrdma_network
      
        # Optional. Whether to place all Host NICs in the default network of the cluster.
        # Corresponds to the JSON property `hostNicSameVpc`
        # @return [Boolean]
        attr_accessor :host_nic_same_vpc
        alias_method :host_nic_same_vpc?, :host_nic_same_vpc
      
        # Optional. The target machine type (e.g., "a3-highgpu-8g").
        # Corresponds to the JSON property `machineType`
        # @return [String]
        attr_accessor :machine_type
      
        # Optional. Existing Compute Engine VPC to be used by all MRDMA NICs. Bare-metal
        # RDMA machine types require a pre-created MRDMA VPC configured with a roce-
        # metal network profile. For other MRDMA machine types, either provide
        # mrdma_network or set auto_create_local_mrdma_network to true.
        # Corresponds to the JSON property `mrdmaNetwork`
        # @return [String]
        attr_accessor :mrdma_network
      
        # Optional. Compute Engine Network Profile for MRDMA accelerator NICs.
        # Corresponds to the JSON property `mrdmaNetworkProfile`
        # @return [String]
        attr_accessor :mrdma_network_profile
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_create_local_mrdma_network = args[:auto_create_local_mrdma_network] if args.key?(:auto_create_local_mrdma_network)
          @host_nic_same_vpc = args[:host_nic_same_vpc] if args.key?(:host_nic_same_vpc)
          @machine_type = args[:machine_type] if args.key?(:machine_type)
          @mrdma_network = args[:mrdma_network] if args.key?(:mrdma_network)
          @mrdma_network_profile = args[:mrdma_network_profile] if args.key?(:mrdma_network_profile)
        end
      end
      
      # AcceleratorConfig represents a Hardware Accelerator request.
      class AcceleratorConfig
        include Google::Apis::Core::Hashable
      
        # The number of the accelerator cards exposed to an instance.
        # Corresponds to the JSON property `acceleratorCount`
        # @return [Fixnum]
        attr_accessor :accelerator_count
      
        # The accelerator type resource name. List of supported accelerators [here](
        # https://cloud.google.com/compute/docs/gpus)
        # Corresponds to the JSON property `acceleratorType`
        # @return [String]
        attr_accessor :accelerator_type
      
        # GPUDriverInstallationConfig specifies the version of GPU driver to be auto
        # installed.
        # Corresponds to the JSON property `gpuDriverInstallationConfig`
        # @return [Google::Apis::ContainerV1beta1::GpuDriverInstallationConfig]
        attr_accessor :gpu_driver_installation_config
      
        # Size of partitions to create on the GPU. Valid values are described in the
        # NVIDIA [mig user guide](https://docs.nvidia.com/datacenter/tesla/mig-user-
        # guide/#partitioning).
        # Corresponds to the JSON property `gpuPartitionSize`
        # @return [String]
        attr_accessor :gpu_partition_size
      
        # GPUSharingConfig represents the GPU sharing configuration for Hardware
        # Accelerators.
        # Corresponds to the JSON property `gpuSharingConfig`
        # @return [Google::Apis::ContainerV1beta1::GpuSharingConfig]
        attr_accessor :gpu_sharing_config
      
        # The number of time-shared GPU resources to expose for each physical GPU.
        # Corresponds to the JSON property `maxTimeSharedClientsPerGpu`
        # @return [Fixnum]
        attr_accessor :max_time_shared_clients_per_gpu
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accelerator_count = args[:accelerator_count] if args.key?(:accelerator_count)
          @accelerator_type = args[:accelerator_type] if args.key?(:accelerator_type)
          @gpu_driver_installation_config = args[:gpu_driver_installation_config] if args.key?(:gpu_driver_installation_config)
          @gpu_partition_size = args[:gpu_partition_size] if args.key?(:gpu_partition_size)
          @gpu_sharing_config = args[:gpu_sharing_config] if args.key?(:gpu_sharing_config)
          @max_time_shared_clients_per_gpu = args[:max_time_shared_clients_per_gpu] if args.key?(:max_time_shared_clients_per_gpu)
        end
      end
      
      # Represents a network configuration profile for accelerator-optimized VMs,
      # enabling features like multi-NIC, RDMA, etc. This resource is currently
      # associated with a single GKE cluster.
      class AcceleratorNetworkProfile
        include Google::Apis::Core::Hashable
      
        # Optional. Annotations for client tools to store arbitrary metadata.
        # Corresponds to the JSON property `annotations`
        # @return [Hash<String,String>]
        attr_accessor :annotations
      
        # Settings for automatic network configuration based on machine type.
        # Corresponds to the JSON property `autoConfig`
        # @return [Google::Apis::ContainerV1beta1::AcceleratorAutoConfig]
        attr_accessor :auto_config
      
        # Optional. Immutable. The name of the GKE cluster this profile is associated
        # with.
        # Corresponds to the JSON property `cluster`
        # @return [String]
        attr_accessor :cluster
      
        # Output only. [Output Only] Timestamp when this resource was created.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Optional. A human-readable description of the profile. Maximum length is 256
        # characters.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Output only. [Output Only] A human-readable message indicating details about
        # the current state. This field is only used to save the reason why the resource
        # is in a failed state.
        # Corresponds to the JSON property `errorMessage`
        # @return [String]
        attr_accessor :error_message
      
        # Output only. A server-assigned unique identifier for this resource.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # Optional. Labels for organizing and filtering resources.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Output only. [Output Only] The current lifecycle state of this profile.
        # Corresponds to the JSON property `lifecycleState`
        # @return [String]
        attr_accessor :lifecycle_state
      
        # Optional. The maximum number of nodes that may use this profile. Guides the
        # sizing of underlying network resources like subnets. If not specified,
        # defaults to 65,536.
        # Corresponds to the JSON property `maxNodeCount`
        # @return [Fixnum]
        attr_accessor :max_node_count
      
        # Identifier. The resource name of the AcceleratorNetworkProfile. The identifier
        # component (the final part of the name) must be unique within the specified
        # location. Format: projects/`project`/locations/`location`/
        # acceleratorNetworkProfiles/`accelerator_network_profile`
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. The list of network configurations that matches the NIC of the node
        # VM.
        # Corresponds to the JSON property `nicConfigs`
        # @return [Array<Google::Apis::ContainerV1beta1::NicConfig>]
        attr_accessor :nic_configs
      
        # Optional. Immutable. Compute zones in which the profile's RDMA network fabric
        # resources are provisioned. Required when creating a profile for an RDMA
        # machine type in a regional `location`; rejected for machine types that do not
        # support RDMA.
        # Corresponds to the JSON property `rdmaLocations`
        # @return [Array<String>]
        attr_accessor :rdma_locations
      
        # Output only. [Output Only] Timestamp when this resource was last updated.
        # Corresponds to the JSON property `updateTime`
        # @return [String]
        attr_accessor :update_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @annotations = args[:annotations] if args.key?(:annotations)
          @auto_config = args[:auto_config] if args.key?(:auto_config)
          @cluster = args[:cluster] if args.key?(:cluster)
          @create_time = args[:create_time] if args.key?(:create_time)
          @description = args[:description] if args.key?(:description)
          @error_message = args[:error_message] if args.key?(:error_message)
          @id = args[:id] if args.key?(:id)
          @labels = args[:labels] if args.key?(:labels)
          @lifecycle_state = args[:lifecycle_state] if args.key?(:lifecycle_state)
          @max_node_count = args[:max_node_count] if args.key?(:max_node_count)
          @name = args[:name] if args.key?(:name)
          @nic_configs = args[:nic_configs] if args.key?(:nic_configs)
          @rdma_locations = args[:rdma_locations] if args.key?(:rdma_locations)
          @update_time = args[:update_time] if args.key?(:update_time)
        end
      end
      
      # AccurateTimeConfig contains configuration for the accurate time
      # synchronization feature.
      class AccurateTimeConfig
        include Google::Apis::Core::Hashable
      
        # Enables enhanced time synchronization using PTP-KVM.
        # Corresponds to the JSON property `enablePtpKvmTimeSync`
        # @return [Boolean]
        attr_accessor :enable_ptp_kvm_time_sync
        alias_method :enable_ptp_kvm_time_sync?, :enable_ptp_kvm_time_sync
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_ptp_kvm_time_sync = args[:enable_ptp_kvm_time_sync] if args.key?(:enable_ptp_kvm_time_sync)
        end
      end
      
      # AdditionalIPRangesConfig is the configuration for individual additional
      # subnetwork attached to the cluster
      class AdditionalIpRangesConfig
        include Google::Apis::Core::Hashable
      
        # List of secondary ranges names within this subnetwork that can be used for pod
        # IPs. Example1: gke-pod-range1 Example2: gke-pod-range1,gke-pod-range2
        # Corresponds to the JSON property `podIpv4RangeNames`
        # @return [Array<String>]
        attr_accessor :pod_ipv4_range_names
      
        # Draining status of the additional subnet.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # Name of the subnetwork. This can be the full path of the subnetwork or just
        # the name. Example1: my-subnet Example2: projects/gke-project/regions/us-
        # central1/subnetworks/my-subnet
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @pod_ipv4_range_names = args[:pod_ipv4_range_names] if args.key?(:pod_ipv4_range_names)
          @status = args[:status] if args.key?(:status)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
        end
      end
      
      # AdditionalNodeNetworkConfig is the configuration for additional node networks
      # within the NodeNetworkConfig message
      class AdditionalNodeNetworkConfig
        include Google::Apis::Core::Hashable
      
        # Name of the VPC where the additional interface belongs
        # Corresponds to the JSON property `network`
        # @return [String]
        attr_accessor :network
      
        # Optional. Additional NIC stack type, configured by the client.
        # Corresponds to the JSON property `stackType`
        # @return [String]
        attr_accessor :stack_type
      
        # Name of the subnetwork where the additional interface belongs
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @network = args[:network] if args.key?(:network)
          @stack_type = args[:stack_type] if args.key?(:stack_type)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
        end
      end
      
      # AdditionalPodNetworkConfig is the configuration for additional pod networks
      # within the NodeNetworkConfig message
      class AdditionalPodNetworkConfig
        include Google::Apis::Core::Hashable
      
        # Constraints applied to pods.
        # Corresponds to the JSON property `maxPodsPerNode`
        # @return [Google::Apis::ContainerV1beta1::MaxPodsConstraint]
        attr_accessor :max_pods_per_node
      
        # The name of the network attachment for pods to communicate to; cannot be
        # specified along with subnetwork or secondary_pod_range.
        # Corresponds to the JSON property `networkAttachment`
        # @return [String]
        attr_accessor :network_attachment
      
        # The name of the secondary range on the subnet which provides IP address for
        # this pod range.
        # Corresponds to the JSON property `secondaryPodRange`
        # @return [String]
        attr_accessor :secondary_pod_range
      
        # Name of the subnetwork where the additional pod network belongs.
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_pods_per_node = args[:max_pods_per_node] if args.key?(:max_pods_per_node)
          @network_attachment = args[:network_attachment] if args.key?(:network_attachment)
          @secondary_pod_range = args[:secondary_pod_range] if args.key?(:secondary_pod_range)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
        end
      end
      
      # AdditionalPodRangesConfig is the configuration for additional pod secondary
      # ranges supporting the ClusterUpdate message.
      class AdditionalPodRangesConfig
        include Google::Apis::Core::Hashable
      
        # Output only. Information for additional pod range.
        # Corresponds to the JSON property `podRangeInfo`
        # @return [Array<Google::Apis::ContainerV1beta1::RangeInfo>]
        attr_accessor :pod_range_info
      
        # Name for pod secondary ipv4 range which has the actual range defined ahead.
        # Corresponds to the JSON property `podRangeNames`
        # @return [Array<String>]
        attr_accessor :pod_range_names
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @pod_range_info = args[:pod_range_info] if args.key?(:pod_range_info)
          @pod_range_names = args[:pod_range_names] if args.key?(:pod_range_names)
        end
      end
      
      # Configuration for the addons that can be automatically spun up in the cluster,
      # enabling additional functionality.
      class AddonsConfig
        include Google::Apis::Core::Hashable
      
        # Configuration for the AgentSandbox addon.
        # Corresponds to the JSON property `agentSandboxConfig`
        # @return [Google::Apis::ContainerV1beta1::AgentSandboxConfig]
        attr_accessor :agent_sandbox_config
      
        # Configuration options for the Cloud Run feature.
        # Corresponds to the JSON property `cloudRunConfig`
        # @return [Google::Apis::ContainerV1beta1::CloudRunConfig]
        attr_accessor :cloud_run_config
      
        # Configuration options for the Config Connector add-on.
        # Corresponds to the JSON property `configConnectorConfig`
        # @return [Google::Apis::ContainerV1beta1::ConfigConnectorConfig]
        attr_accessor :config_connector_config
      
        # Configuration for NodeLocal DNSCache
        # Corresponds to the JSON property `dnsCacheConfig`
        # @return [Google::Apis::ContainerV1beta1::DnsCacheConfig]
        attr_accessor :dns_cache_config
      
        # Configuration for the Compute Engine PD CSI driver.
        # Corresponds to the JSON property `gcePersistentDiskCsiDriverConfig`
        # @return [Google::Apis::ContainerV1beta1::GcePersistentDiskCsiDriverConfig]
        attr_accessor :gce_persistent_disk_csi_driver_config
      
        # Configuration for the Filestore CSI driver.
        # Corresponds to the JSON property `gcpFilestoreCsiDriverConfig`
        # @return [Google::Apis::ContainerV1beta1::GcpFilestoreCsiDriverConfig]
        attr_accessor :gcp_filestore_csi_driver_config
      
        # Configuration for the Cloud Storage Fuse CSI driver.
        # Corresponds to the JSON property `gcsFuseCsiDriverConfig`
        # @return [Google::Apis::ContainerV1beta1::GcsFuseCsiDriverConfig]
        attr_accessor :gcs_fuse_csi_driver_config
      
        # Configuration for the Backup for GKE Agent.
        # Corresponds to the JSON property `gkeBackupAgentConfig`
        # @return [Google::Apis::ContainerV1beta1::GkeBackupAgentConfig]
        attr_accessor :gke_backup_agent_config
      
        # Configuration for the High Scale Checkpointing.
        # Corresponds to the JSON property `highScaleCheckpointingConfig`
        # @return [Google::Apis::ContainerV1beta1::HighScaleCheckpointingConfig]
        attr_accessor :high_scale_checkpointing_config
      
        # Configuration options for the horizontal pod autoscaling feature, which
        # increases or decreases the number of replica pods a replication controller has
        # based on the resource usage of the existing pods.
        # Corresponds to the JSON property `horizontalPodAutoscaling`
        # @return [Google::Apis::ContainerV1beta1::HorizontalPodAutoscaling]
        attr_accessor :horizontal_pod_autoscaling
      
        # Configuration options for the HTTP (L7) load balancing controller addon, which
        # makes it easy to set up HTTP load balancers for services in a cluster.
        # Corresponds to the JSON property `httpLoadBalancing`
        # @return [Google::Apis::ContainerV1beta1::HttpLoadBalancing]
        attr_accessor :http_load_balancing
      
        # Configuration options for Istio addon.
        # Corresponds to the JSON property `istioConfig`
        # @return [Google::Apis::ContainerV1beta1::IstioConfig]
        attr_accessor :istio_config
      
        # Configuration options for the KALM addon.
        # Corresponds to the JSON property `kalmConfig`
        # @return [Google::Apis::ContainerV1beta1::KalmConfig]
        attr_accessor :kalm_config
      
        # Configuration for the Kubernetes Dashboard.
        # Corresponds to the JSON property `kubernetesDashboard`
        # @return [Google::Apis::ContainerV1beta1::KubernetesDashboard]
        attr_accessor :kubernetes_dashboard
      
        # Configuration for the Lustre CSI driver.
        # Corresponds to the JSON property `lustreCsiDriverConfig`
        # @return [Google::Apis::ContainerV1beta1::LustreCsiDriverConfig]
        attr_accessor :lustre_csi_driver_config
      
        # Configuration for NetworkPolicy. This only tracks whether the addon is enabled
        # or not on the Master, it does not track whether network policy is enabled for
        # the nodes.
        # Corresponds to the JSON property `networkPolicyConfig`
        # @return [Google::Apis::ContainerV1beta1::NetworkPolicyConfig]
        attr_accessor :network_policy_config
      
        # Configuration for the GKE Node Readiness Controller.
        # Corresponds to the JSON property `nodeReadinessConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeReadinessConfig]
        attr_accessor :node_readiness_config
      
        # Deprecated: The Parallelstore CSI driver is no longer supported. Configuration
        # for the Cloud Storage Parallelstore CSI driver.
        # Corresponds to the JSON property `parallelstoreCsiDriverConfig`
        # @return [Google::Apis::ContainerV1beta1::ParallelstoreCsiDriverConfig]
        attr_accessor :parallelstore_csi_driver_config
      
        # PodSnapshotConfig is the configuration for GKE Pod Snapshots feature.
        # Corresponds to the JSON property `podSnapshotConfig`
        # @return [Google::Apis::ContainerV1beta1::PodSnapshotConfig]
        attr_accessor :pod_snapshot_config
      
        # Configuration options for the Ray Operator add-on.
        # Corresponds to the JSON property `rayOperatorConfig`
        # @return [Google::Apis::ContainerV1beta1::RayOperatorConfig]
        attr_accessor :ray_operator_config
      
        # Configuration for the Slice Controller.
        # Corresponds to the JSON property `sliceControllerConfig`
        # @return [Google::Apis::ContainerV1beta1::SliceControllerConfig]
        attr_accessor :slice_controller_config
      
        # Configuration for the Slurm Operator.
        # Corresponds to the JSON property `slurmOperatorConfig`
        # @return [Google::Apis::ContainerV1beta1::SlurmOperatorConfig]
        attr_accessor :slurm_operator_config
      
        # Configuration for the Stateful HA add-on.
        # Corresponds to the JSON property `statefulHaConfig`
        # @return [Google::Apis::ContainerV1beta1::StatefulHaConfig]
        attr_accessor :stateful_ha_config
      
        # Configuration for the Wiz Sensor add-on.
        # Corresponds to the JSON property `wizSensorConfig`
        # @return [Google::Apis::ContainerV1beta1::WizSensorConfig]
        attr_accessor :wiz_sensor_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @agent_sandbox_config = args[:agent_sandbox_config] if args.key?(:agent_sandbox_config)
          @cloud_run_config = args[:cloud_run_config] if args.key?(:cloud_run_config)
          @config_connector_config = args[:config_connector_config] if args.key?(:config_connector_config)
          @dns_cache_config = args[:dns_cache_config] if args.key?(:dns_cache_config)
          @gce_persistent_disk_csi_driver_config = args[:gce_persistent_disk_csi_driver_config] if args.key?(:gce_persistent_disk_csi_driver_config)
          @gcp_filestore_csi_driver_config = args[:gcp_filestore_csi_driver_config] if args.key?(:gcp_filestore_csi_driver_config)
          @gcs_fuse_csi_driver_config = args[:gcs_fuse_csi_driver_config] if args.key?(:gcs_fuse_csi_driver_config)
          @gke_backup_agent_config = args[:gke_backup_agent_config] if args.key?(:gke_backup_agent_config)
          @high_scale_checkpointing_config = args[:high_scale_checkpointing_config] if args.key?(:high_scale_checkpointing_config)
          @horizontal_pod_autoscaling = args[:horizontal_pod_autoscaling] if args.key?(:horizontal_pod_autoscaling)
          @http_load_balancing = args[:http_load_balancing] if args.key?(:http_load_balancing)
          @istio_config = args[:istio_config] if args.key?(:istio_config)
          @kalm_config = args[:kalm_config] if args.key?(:kalm_config)
          @kubernetes_dashboard = args[:kubernetes_dashboard] if args.key?(:kubernetes_dashboard)
          @lustre_csi_driver_config = args[:lustre_csi_driver_config] if args.key?(:lustre_csi_driver_config)
          @network_policy_config = args[:network_policy_config] if args.key?(:network_policy_config)
          @node_readiness_config = args[:node_readiness_config] if args.key?(:node_readiness_config)
          @parallelstore_csi_driver_config = args[:parallelstore_csi_driver_config] if args.key?(:parallelstore_csi_driver_config)
          @pod_snapshot_config = args[:pod_snapshot_config] if args.key?(:pod_snapshot_config)
          @ray_operator_config = args[:ray_operator_config] if args.key?(:ray_operator_config)
          @slice_controller_config = args[:slice_controller_config] if args.key?(:slice_controller_config)
          @slurm_operator_config = args[:slurm_operator_config] if args.key?(:slurm_operator_config)
          @stateful_ha_config = args[:stateful_ha_config] if args.key?(:stateful_ha_config)
          @wiz_sensor_config = args[:wiz_sensor_config] if args.key?(:wiz_sensor_config)
        end
      end
      
      # AdvancedDatapathObservabilityConfig specifies configuration of observability
      # features of advanced datapath.
      class AdvancedDatapathObservabilityConfig
        include Google::Apis::Core::Hashable
      
        # Expose flow metrics on nodes
        # Corresponds to the JSON property `enableMetrics`
        # @return [Boolean]
        attr_accessor :enable_metrics
        alias_method :enable_metrics?, :enable_metrics
      
        # Enable Relay component
        # Corresponds to the JSON property `enableRelay`
        # @return [Boolean]
        attr_accessor :enable_relay
        alias_method :enable_relay?, :enable_relay
      
        # Method used to make Relay available
        # Corresponds to the JSON property `relayMode`
        # @return [String]
        attr_accessor :relay_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_metrics = args[:enable_metrics] if args.key?(:enable_metrics)
          @enable_relay = args[:enable_relay] if args.key?(:enable_relay)
          @relay_mode = args[:relay_mode] if args.key?(:relay_mode)
        end
      end
      
      # Specifies options for controlling advanced machine features.
      class AdvancedMachineFeatures
        include Google::Apis::Core::Hashable
      
        # Whether or not to enable nested virtualization (defaults to false).
        # Corresponds to the JSON property `enableNestedVirtualization`
        # @return [Boolean]
        attr_accessor :enable_nested_virtualization
        alias_method :enable_nested_virtualization?, :enable_nested_virtualization
      
        # Type of Performance Monitoring Unit (PMU) requested on node pool instances. If
        # unset, PMU will not be available to the node.
        # Corresponds to the JSON property `performanceMonitoringUnit`
        # @return [String]
        attr_accessor :performance_monitoring_unit
      
        # The number of threads per physical core. To disable simultaneous
        # multithreading (SMT) set this to 1. If unset, the maximum number of threads
        # supported per core by the underlying processor is assumed.
        # Corresponds to the JSON property `threadsPerCore`
        # @return [Fixnum]
        attr_accessor :threads_per_core
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_nested_virtualization = args[:enable_nested_virtualization] if args.key?(:enable_nested_virtualization)
          @performance_monitoring_unit = args[:performance_monitoring_unit] if args.key?(:performance_monitoring_unit)
          @threads_per_core = args[:threads_per_core] if args.key?(:threads_per_core)
        end
      end
      
      # Configuration for the AgentSandbox addon.
      class AgentSandboxConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Whether AgentSandbox is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # AmbientNetworkingConfig contains the desired config of Ambient Networking on
      # this cluster.
      class AmbientNetworkingConfig
        include Google::Apis::Core::Hashable
      
        # Optional. If true, enable ambient networking for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # AnonymousAuthenticationConfig defines the settings needed to limit endpoints
      # that allow anonymous authentication.
      class AnonymousAuthenticationConfig
        include Google::Apis::Core::Hashable
      
        # Defines the mode of limiting anonymous access in the cluster.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mode = args[:mode] if args.key?(:mode)
        end
      end
      
      # Configuration for returning group information from authenticators.
      class AuthenticatorGroupsConfig
        include Google::Apis::Core::Hashable
      
        # Whether this cluster should return group membership lookups during
        # authentication using a group of security groups.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # The name of the security group-of-groups to be used. Only relevant if enabled =
        # true.
        # Corresponds to the JSON property `securityGroup`
        # @return [String]
        attr_accessor :security_group
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @security_group = args[:security_group] if args.key?(:security_group)
        end
      end
      
      # AutoIpamConfig contains all information related to Auto IPAM
      class AutoIpamConfig
        include Google::Apis::Core::Hashable
      
        # The flag that enables Auto IPAM on this cluster
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # AutoMonitoringConfig defines the configuration for GKE Workload Auto-
      # Monitoring.
      class AutoMonitoringConfig
        include Google::Apis::Core::Hashable
      
        # Scope for GKE Workload Auto-Monitoring.
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # AutoUpgradeOptions defines the set of options for the user to control how the
      # Auto Upgrades will proceed.
      class AutoUpgradeOptions
        include Google::Apis::Core::Hashable
      
        # Output only. This field is set when upgrades are about to commence with the
        # approximate start time for the upgrades, in [RFC3339](https://www.ietf.org/rfc/
        # rfc3339.txt) text format.
        # Corresponds to the JSON property `autoUpgradeStartTime`
        # @return [String]
        attr_accessor :auto_upgrade_start_time
      
        # Output only. This field is set when upgrades are about to commence with the
        # description of the upgrade.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_upgrade_start_time = args[:auto_upgrade_start_time] if args.key?(:auto_upgrade_start_time)
          @description = args[:description] if args.key?(:description)
        end
      end
      
      # Autopilot is the configuration for Autopilot settings on the cluster.
      class Autopilot
        include Google::Apis::Core::Hashable
      
        # ClusterPolicyConfig stores the configuration for cluster wide policies.
        # Corresponds to the JSON property `clusterPolicyConfig`
        # @return [Google::Apis::ContainerV1beta1::ClusterPolicyConfig]
        attr_accessor :cluster_policy_config
      
        # AutopilotConversionStatus represents conversion status.
        # Corresponds to the JSON property `conversionStatus`
        # @return [Google::Apis::ContainerV1beta1::AutopilotConversionStatus]
        attr_accessor :conversion_status
      
        # Enable Autopilot
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # PrivilegedAdmissionConfig stores the list of authorized allowlist paths for
        # the cluster.
        # Corresponds to the JSON property `privilegedAdmissionConfig`
        # @return [Google::Apis::ContainerV1beta1::PrivilegedAdmissionConfig]
        attr_accessor :privileged_admission_config
      
        # WorkloadPolicyConfig is the configuration related to GCW workload policy
        # Corresponds to the JSON property `workloadPolicyConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadPolicyConfig]
        attr_accessor :workload_policy_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_policy_config = args[:cluster_policy_config] if args.key?(:cluster_policy_config)
          @conversion_status = args[:conversion_status] if args.key?(:conversion_status)
          @enabled = args[:enabled] if args.key?(:enabled)
          @privileged_admission_config = args[:privileged_admission_config] if args.key?(:privileged_admission_config)
          @workload_policy_config = args[:workload_policy_config] if args.key?(:workload_policy_config)
        end
      end
      
      # AutopilotCompatibilityIssue contains information about a specific
      # compatibility issue with Autopilot mode.
      class AutopilotCompatibilityIssue
        include Google::Apis::Core::Hashable
      
        # The constraint type of the issue.
        # Corresponds to the JSON property `constraintType`
        # @return [String]
        attr_accessor :constraint_type
      
        # The description of the issue.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # A URL to a public documentation, which addresses resolving this issue.
        # Corresponds to the JSON property `documentationUrl`
        # @return [String]
        attr_accessor :documentation_url
      
        # The incompatibility type of this issue.
        # Corresponds to the JSON property `incompatibilityType`
        # @return [String]
        attr_accessor :incompatibility_type
      
        # The last time when this issue was observed.
        # Corresponds to the JSON property `lastObservation`
        # @return [String]
        attr_accessor :last_observation
      
        # The name of the resources which are subject to this issue.
        # Corresponds to the JSON property `subjects`
        # @return [Array<String>]
        attr_accessor :subjects
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @constraint_type = args[:constraint_type] if args.key?(:constraint_type)
          @description = args[:description] if args.key?(:description)
          @documentation_url = args[:documentation_url] if args.key?(:documentation_url)
          @incompatibility_type = args[:incompatibility_type] if args.key?(:incompatibility_type)
          @last_observation = args[:last_observation] if args.key?(:last_observation)
          @subjects = args[:subjects] if args.key?(:subjects)
        end
      end
      
      # AutopilotConfig contains configuration of autopilot feature for this node pool.
      class AutopilotConfig
        include Google::Apis::Core::Hashable
      
        # Denotes that nodes belonging to this node pool are Autopilot nodes.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # AutopilotConversionStatus represents conversion status.
      class AutopilotConversionStatus
        include Google::Apis::Core::Hashable
      
        # Output only. The current state of the conversion.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # AutoprovisioningNodePoolDefaults contains defaults for a node pool created by
      # NAP.
      class AutoprovisioningNodePoolDefaults
        include Google::Apis::Core::Hashable
      
        # The Customer Managed Encryption Key used to encrypt the boot disk attached to
        # each node in the node pool. This should be of the form projects/[
        # KEY_PROJECT_ID]/locations/[LOCATION]/keyRings/[RING_NAME]/cryptoKeys/[KEY_NAME]
        # . For more information about protecting resources with Cloud KMS Keys please
        # see: https://cloud.google.com/compute/docs/disks/customer-managed-encryption
        # Corresponds to the JSON property `bootDiskKmsKey`
        # @return [String]
        attr_accessor :boot_disk_kms_key
      
        # Size of the disk attached to each node, specified in GB. The smallest allowed
        # disk size is 15 GB for node pools running GKE versions 1.36.3-gke.1480000 or
        # later. Or, for earlier versions, the smallest allowed disk size is 12 GB. If
        # unspecified, the default disk size is 100GB.
        # Corresponds to the JSON property `diskSizeGb`
        # @return [Fixnum]
        attr_accessor :disk_size_gb
      
        # Type of the disk attached to each node (e.g. 'pd-standard', 'pd-ssd' or 'pd-
        # balanced') If unspecified, the default disk type is 'pd-standard'
        # Corresponds to the JSON property `diskType`
        # @return [String]
        attr_accessor :disk_type
      
        # The image type to use for NAP created node. Please see https://cloud.google.
        # com/kubernetes-engine/docs/concepts/node-images for available image types.
        # Corresponds to the JSON property `imageType`
        # @return [String]
        attr_accessor :image_type
      
        # DEPRECATED. Use NodePoolAutoConfig.NodeKubeletConfig instead.
        # Corresponds to the JSON property `insecureKubeletReadonlyPortEnabled`
        # @return [Boolean]
        attr_accessor :insecure_kubelet_readonly_port_enabled
        alias_method :insecure_kubelet_readonly_port_enabled?, :insecure_kubelet_readonly_port_enabled
      
        # NodeManagement defines the set of node management services turned on for the
        # node pool.
        # Corresponds to the JSON property `management`
        # @return [Google::Apis::ContainerV1beta1::NodeManagement]
        attr_accessor :management
      
        # Deprecated. Minimum CPU platform to be used for NAP created node pools. The
        # instance may be scheduled on the specified or newer CPU platform. Applicable
        # values are the friendly names of CPU platforms, such as minCpuPlatform: Intel
        # Haswell or minCpuPlatform: Intel Sandy Bridge. For more information, read [how
        # to specify min CPU platform](https://cloud.google.com/compute/docs/instances/
        # specify-min-cpu-platform). This field is deprecated, min_cpu_platform should
        # be specified using `cloud.google.com/requested-min-cpu-platform` label
        # selector on the pod. To unset the min cpu platform field pass "automatic" as
        # field value.
        # Corresponds to the JSON property `minCpuPlatform`
        # @return [String]
        attr_accessor :min_cpu_platform
      
        # The set of Google API scopes to be made available on all of the node VMs under
        # the "default" service account. The following scopes are recommended, but not
        # required, and by default are not included: * `https://www.googleapis.com/auth/
        # compute` is required for mounting persistent storage on your nodes. * `https://
        # www.googleapis.com/auth/devstorage.read_only` is required for communicating
        # with **gcr.io** (the [Artifact Registry](https://cloud.google.com/artifact-
        # registry/)). If unspecified, no scopes are added, unless Cloud Logging or
        # Cloud Monitoring are enabled, in which case their required scopes will be
        # added.
        # Corresponds to the JSON property `oauthScopes`
        # @return [Array<String>]
        attr_accessor :oauth_scopes
      
        # The Google Cloud Platform Service Account to be used by the node VMs. Specify
        # the email address of the Service Account; otherwise, if no Service Account is
        # specified, the "default" service account is used.
        # Corresponds to the JSON property `serviceAccount`
        # @return [String]
        attr_accessor :service_account
      
        # A set of Shielded Instance options.
        # Corresponds to the JSON property `shieldedInstanceConfig`
        # @return [Google::Apis::ContainerV1beta1::ShieldedInstanceConfig]
        attr_accessor :shielded_instance_config
      
        # These upgrade settings control the level of parallelism and the level of
        # disruption caused by an upgrade. maxUnavailable controls the number of nodes
        # that can be simultaneously unavailable. maxSurge controls the number of
        # additional nodes that can be added to the node pool temporarily for the time
        # of the upgrade to increase the number of available nodes. (maxUnavailable +
        # maxSurge) determines the level of parallelism (how many nodes are being
        # upgraded at the same time). Note: upgrades inevitably introduce some
        # disruption since workloads need to be moved from old nodes to new, upgraded
        # ones. Even if maxUnavailable=0, this holds true. (Disruption stays within the
        # limits of PodDisruptionBudget, if it is configured.) Consider a hypothetical
        # node pool with 5 nodes having maxSurge=2, maxUnavailable=1. This means the
        # upgrade process upgrades 3 nodes simultaneously. It creates 2 additional (
        # upgraded) nodes, then it brings down 3 old (not yet upgraded) nodes at the
        # same time. This ensures that there are always at least 4 nodes available.
        # These upgrade settings configure the upgrade strategy for the node pool. Use
        # strategy to switch between the strategies applied to the node pool. If the
        # strategy is SURGE, use max_surge and max_unavailable to control the level of
        # parallelism and the level of disruption caused by upgrade. 1. maxSurge
        # controls the number of additional nodes that can be added to the node pool
        # temporarily for the time of the upgrade to increase the number of available
        # nodes. 2. maxUnavailable controls the number of nodes that can be
        # simultaneously unavailable. 3. (maxUnavailable + maxSurge) determines the
        # level of parallelism (how many nodes are being upgraded at the same time). If
        # the strategy is BLUE_GREEN, use blue_green_settings to configure the blue-
        # green upgrade related settings. 1. standard_rollout_policy is the default
        # policy. The policy is used to control the way blue pool gets drained. The
        # draining is executed in the batch mode. The batch size could be specified as
        # either percentage of the node pool size or the number of nodes.
        # batch_soak_duration is the soak time after each batch gets drained. 2.
        # node_pool_soak_duration is the soak time after all blue nodes are drained.
        # After this period, the blue pool nodes will be deleted.
        # Corresponds to the JSON property `upgradeSettings`
        # @return [Google::Apis::ContainerV1beta1::UpgradeSettings]
        attr_accessor :upgrade_settings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @boot_disk_kms_key = args[:boot_disk_kms_key] if args.key?(:boot_disk_kms_key)
          @disk_size_gb = args[:disk_size_gb] if args.key?(:disk_size_gb)
          @disk_type = args[:disk_type] if args.key?(:disk_type)
          @image_type = args[:image_type] if args.key?(:image_type)
          @insecure_kubelet_readonly_port_enabled = args[:insecure_kubelet_readonly_port_enabled] if args.key?(:insecure_kubelet_readonly_port_enabled)
          @management = args[:management] if args.key?(:management)
          @min_cpu_platform = args[:min_cpu_platform] if args.key?(:min_cpu_platform)
          @oauth_scopes = args[:oauth_scopes] if args.key?(:oauth_scopes)
          @service_account = args[:service_account] if args.key?(:service_account)
          @shielded_instance_config = args[:shielded_instance_config] if args.key?(:shielded_instance_config)
          @upgrade_settings = args[:upgrade_settings] if args.key?(:upgrade_settings)
        end
      end
      
      # AutoprovisioningRestrictionConfig configures restrictions related to
      # autoprovisioning settings.
      class AutoprovisioningRestrictionConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Contains the list of service accounts allowed for autoprovisioned
        # node pools / Custom ComputeClasses.
        # Corresponds to the JSON property `authorizedServiceAccounts`
        # @return [Array<String>]
        attr_accessor :authorized_service_accounts
      
        # Optional. Controls whether service account validation checks are enforced for
        # autoprovisioning.
        # Corresponds to the JSON property `serviceAccountPermissionCheck`
        # @return [String]
        attr_accessor :service_account_permission_check
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @authorized_service_accounts = args[:authorized_service_accounts] if args.key?(:authorized_service_accounts)
          @service_account_permission_check = args[:service_account_permission_check] if args.key?(:service_account_permission_check)
        end
      end
      
      # Autoscaled rollout policy utilizes the cluster autoscaler during blue-green
      # upgrade to scale both the blue and green pools.
      class AutoscaledRolloutPolicy
        include Google::Apis::Core::Hashable
      
        # Optional. Time to wait after cordoning the blue pool before draining the nodes.
        # Defaults to 3 days. The value can be set between 0 and 7 days, inclusive.
        # Corresponds to the JSON property `waitForDrainDuration`
        # @return [String]
        attr_accessor :wait_for_drain_duration
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @wait_for_drain_duration = args[:wait_for_drain_duration] if args.key?(:wait_for_drain_duration)
        end
      end
      
      # Deprecated.
      class AvailableVersion
        include Google::Apis::Core::Hashable
      
        # Reason for availability.
        # Corresponds to the JSON property `reason`
        # @return [String]
        attr_accessor :reason
      
        # Kubernetes version.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @reason = args[:reason] if args.key?(:reason)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # Best effort provisioning.
      class BestEffortProvisioning
        include Google::Apis::Core::Hashable
      
        # When this is enabled, cluster/node pool creations will ignore non-fatal errors
        # like stockout to best provision as many nodes as possible right now and
        # eventually bring up all target number of nodes
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Minimum number of nodes to be provisioned to be considered as succeeded, and
        # the rest of nodes will be provisioned gradually and eventually when stockout
        # issue has been resolved.
        # Corresponds to the JSON property `minProvisionNodes`
        # @return [Fixnum]
        attr_accessor :min_provision_nodes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @min_provision_nodes = args[:min_provision_nodes] if args.key?(:min_provision_nodes)
        end
      end
      
      # Parameters for using BigQuery as the destination of resource usage export.
      class BigQueryDestination
        include Google::Apis::Core::Hashable
      
        # The ID of a BigQuery Dataset.
        # Corresponds to the JSON property `datasetId`
        # @return [String]
        attr_accessor :dataset_id
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dataset_id = args[:dataset_id] if args.key?(:dataset_id)
        end
      end
      
      # Configuration for Binary Authorization.
      class BinaryAuthorization
        include Google::Apis::Core::Hashable
      
        # This field is deprecated. Leave this unset and instead configure
        # BinaryAuthorization using evaluation_mode. If evaluation_mode is set to
        # anything other than EVALUATION_MODE_UNSPECIFIED, this field is ignored.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Mode of operation for binauthz policy evaluation. If unspecified, defaults to
        # DISABLED.
        # Corresponds to the JSON property `evaluationMode`
        # @return [String]
        attr_accessor :evaluation_mode
      
        # Optional. Binauthz policies that apply to this cluster.
        # Corresponds to the JSON property `policyBindings`
        # @return [Array<Google::Apis::ContainerV1beta1::PolicyBinding>]
        attr_accessor :policy_bindings
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @evaluation_mode = args[:evaluation_mode] if args.key?(:evaluation_mode)
          @policy_bindings = args[:policy_bindings] if args.key?(:policy_bindings)
        end
      end
      
      # Information relevant to blue-green upgrade.
      class BlueGreenInfo
        include Google::Apis::Core::Hashable
      
        # The resource URLs of the [managed instance groups] (/compute/docs/instance-
        # groups/creating-groups-of-managed-instances) associated with blue pool.
        # Corresponds to the JSON property `blueInstanceGroupUrls`
        # @return [Array<String>]
        attr_accessor :blue_instance_group_urls
      
        # Time to start deleting blue pool to complete blue-green upgrade, in [RFC3339](
        # https://www.ietf.org/rfc/rfc3339.txt) text format.
        # Corresponds to the JSON property `bluePoolDeletionStartTime`
        # @return [String]
        attr_accessor :blue_pool_deletion_start_time
      
        # The resource URLs of the [managed instance groups] (/compute/docs/instance-
        # groups/creating-groups-of-managed-instances) associated with green pool.
        # Corresponds to the JSON property `greenInstanceGroupUrls`
        # @return [Array<String>]
        attr_accessor :green_instance_group_urls
      
        # Version of green pool.
        # Corresponds to the JSON property `greenPoolVersion`
        # @return [String]
        attr_accessor :green_pool_version
      
        # Current blue-green upgrade phase.
        # Corresponds to the JSON property `phase`
        # @return [String]
        attr_accessor :phase
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @blue_instance_group_urls = args[:blue_instance_group_urls] if args.key?(:blue_instance_group_urls)
          @blue_pool_deletion_start_time = args[:blue_pool_deletion_start_time] if args.key?(:blue_pool_deletion_start_time)
          @green_instance_group_urls = args[:green_instance_group_urls] if args.key?(:green_instance_group_urls)
          @green_pool_version = args[:green_pool_version] if args.key?(:green_pool_version)
          @phase = args[:phase] if args.key?(:phase)
        end
      end
      
      # Settings for blue-green upgrade.
      class BlueGreenSettings
        include Google::Apis::Core::Hashable
      
        # Autoscaled rollout policy utilizes the cluster autoscaler during blue-green
        # upgrade to scale both the blue and green pools.
        # Corresponds to the JSON property `autoscaledRolloutPolicy`
        # @return [Google::Apis::ContainerV1beta1::AutoscaledRolloutPolicy]
        attr_accessor :autoscaled_rollout_policy
      
        # Time needed after draining entire blue pool. After this period, blue pool will
        # be cleaned up.
        # Corresponds to the JSON property `nodePoolSoakDuration`
        # @return [String]
        attr_accessor :node_pool_soak_duration
      
        # Standard rollout policy is the default policy for blue-green.
        # Corresponds to the JSON property `standardRolloutPolicy`
        # @return [Google::Apis::ContainerV1beta1::StandardRolloutPolicy]
        attr_accessor :standard_rollout_policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @autoscaled_rollout_policy = args[:autoscaled_rollout_policy] if args.key?(:autoscaled_rollout_policy)
          @node_pool_soak_duration = args[:node_pool_soak_duration] if args.key?(:node_pool_soak_duration)
          @standard_rollout_policy = args[:standard_rollout_policy] if args.key?(:standard_rollout_policy)
        end
      end
      
      # BootDisk specifies the boot disk configuration for node pools.
      class BootDisk
        include Google::Apis::Core::Hashable
      
        # Disk type of the boot disk. (i.e. Hyperdisk-Balanced, PD-Balanced, etc.)
        # Corresponds to the JSON property `diskType`
        # @return [String]
        attr_accessor :disk_type
      
        # For Hyperdisk-Balanced only, the provisioned IOPS config value.
        # Corresponds to the JSON property `provisionedIops`
        # @return [Fixnum]
        attr_accessor :provisioned_iops
      
        # For Hyperdisk-Balanced only, the provisioned throughput config value.
        # Corresponds to the JSON property `provisionedThroughput`
        # @return [Fixnum]
        attr_accessor :provisioned_throughput
      
        # Disk size in GB. Replaces NodeConfig.disk_size_gb
        # Corresponds to the JSON property `sizeGb`
        # @return [Fixnum]
        attr_accessor :size_gb
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disk_type = args[:disk_type] if args.key?(:disk_type)
          @provisioned_iops = args[:provisioned_iops] if args.key?(:provisioned_iops)
          @provisioned_throughput = args[:provisioned_throughput] if args.key?(:provisioned_throughput)
          @size_gb = args[:size_gb] if args.key?(:size_gb)
        end
      end
      
      # Swap on the node's boot disk.
      class BootDiskProfile
        include Google::Apis::Core::Hashable
      
        # Specifies the size of the swap space in gibibytes (GiB).
        # Corresponds to the JSON property `swapSizeGib`
        # @return [Fixnum]
        attr_accessor :swap_size_gib
      
        # Specifies the size of the swap space as a percentage of the boot disk size.
        # Corresponds to the JSON property `swapSizePercent`
        # @return [Fixnum]
        attr_accessor :swap_size_percent
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @swap_size_gib = args[:swap_size_gib] if args.key?(:swap_size_gib)
          @swap_size_percent = args[:swap_size_percent] if args.key?(:swap_size_percent)
        end
      end
      
      # CancelOperationRequest cancels a single operation.
      class CancelOperationRequest
        include Google::Apis::Core::Hashable
      
        # The name (project, location, operation id) of the operation to cancel.
        # Specified in the format `projects/*/locations/*/operations/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The server-assigned `name` of the operation. This field has been
        # deprecated and replaced by the name field.
        # Corresponds to the JSON property `operationId`
        # @return [String]
        attr_accessor :operation_id
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the operation resides. This field
        # has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @operation_id = args[:operation_id] if args.key?(:operation_id)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # CertificateAuthorityDomainConfig configures one or more fully qualified domain
      # names (FQDN) to a specific certificate.
      class CertificateAuthorityDomainConfig
        include Google::Apis::Core::Hashable
      
        # List of fully qualified domain names (FQDN). Specifying port is supported.
        # Wildcards are NOT supported. Examples: - `my.customdomain.com` - `10.0.1.2:
        # 5000`
        # Corresponds to the JSON property `fqdns`
        # @return [Array<String>]
        attr_accessor :fqdns
      
        # GCPSecretManagerCertificateConfig configures a secret from [Secret Manager](
        # https://cloud.google.com/secret-manager).
        # Corresponds to the JSON property `gcpSecretManagerCertificateConfig`
        # @return [Google::Apis::ContainerV1beta1::GcpSecretManagerCertificateConfig]
        attr_accessor :gcp_secret_manager_certificate_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @fqdns = args[:fqdns] if args.key?(:fqdns)
          @gcp_secret_manager_certificate_config = args[:gcp_secret_manager_certificate_config] if args.key?(:gcp_secret_manager_certificate_config)
        end
      end
      
      # CertificateConfig configures certificate for the registry.
      class CertificateConfig
        include Google::Apis::Core::Hashable
      
        # The URI configures a secret from [Secret Manager](https://cloud.google.com/
        # secret-manager) in the format "projects/$PROJECT_ID/secrets/$SECRET_NAME/
        # versions/$VERSION" for global secret or "projects/$PROJECT_ID/locations/$
        # REGION/secrets/$SECRET_NAME/versions/$VERSION" for regional secret. Version
        # can be fixed (e.g. "2") or "latest"
        # Corresponds to the JSON property `gcpSecretManagerSecretUri`
        # @return [String]
        attr_accessor :gcp_secret_manager_secret_uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gcp_secret_manager_secret_uri = args[:gcp_secret_manager_secret_uri] if args.key?(:gcp_secret_manager_secret_uri)
        end
      end
      
      # CertificateConfigPair configures pairs of certificates, which is used for
      # client certificate and key pairs under a registry.
      class CertificateConfigPair
        include Google::Apis::Core::Hashable
      
        # CertificateConfig configures certificate for the registry.
        # Corresponds to the JSON property `cert`
        # @return [Google::Apis::ContainerV1beta1::CertificateConfig]
        attr_accessor :cert
      
        # CertificateConfig configures certificate for the registry.
        # Corresponds to the JSON property `key`
        # @return [Google::Apis::ContainerV1beta1::CertificateConfig]
        attr_accessor :key
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cert = args[:cert] if args.key?(:cert)
          @key = args[:key] if args.key?(:key)
        end
      end
      
      # CheckAutopilotCompatibilityResponse has a list of compatibility issues.
      class CheckAutopilotCompatibilityResponse
        include Google::Apis::Core::Hashable
      
        # The list of issues for the given operation.
        # Corresponds to the JSON property `issues`
        # @return [Array<Google::Apis::ContainerV1beta1::AutopilotCompatibilityIssue>]
        attr_accessor :issues
      
        # The summary of the autopilot compatibility response.
        # Corresponds to the JSON property `summary`
        # @return [String]
        attr_accessor :summary
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @issues = args[:issues] if args.key?(:issues)
          @summary = args[:summary] if args.key?(:summary)
        end
      end
      
      # CidrBlock contains an optional name and one CIDR block.
      class CidrBlock
        include Google::Apis::Core::Hashable
      
        # cidr_block must be specified in CIDR notation.
        # Corresponds to the JSON property `cidrBlock`
        # @return [String]
        attr_accessor :cidr_block
      
        # display_name is an optional field for users to identify CIDR blocks.
        # Corresponds to the JSON property `displayName`
        # @return [String]
        attr_accessor :display_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cidr_block = args[:cidr_block] if args.key?(:cidr_block)
          @display_name = args[:display_name] if args.key?(:display_name)
        end
      end
      
      # Configuration for client certificates on the cluster.
      class ClientCertificateConfig
        include Google::Apis::Core::Hashable
      
        # Issue a client certificate.
        # Corresponds to the JSON property `issueClientCertificate`
        # @return [Boolean]
        attr_accessor :issue_client_certificate
        alias_method :issue_client_certificate?, :issue_client_certificate
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @issue_client_certificate = args[:issue_client_certificate] if args.key?(:issue_client_certificate)
        end
      end
      
      # Configuration options for the Cloud Run feature.
      class CloudRunConfig
        include Google::Apis::Core::Hashable
      
        # Whether Cloud Run addon is enabled for this cluster.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        # Which load balancer type is installed for Cloud Run.
        # Corresponds to the JSON property `loadBalancerType`
        # @return [String]
        attr_accessor :load_balancer_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disabled = args[:disabled] if args.key?(:disabled)
          @load_balancer_type = args[:load_balancer_type] if args.key?(:load_balancer_type)
        end
      end
      
      # A Google Kubernetes Engine cluster.
      class Cluster
        include Google::Apis::Core::Hashable
      
        # Configuration for the addons that can be automatically spun up in the cluster,
        # enabling additional functionality.
        # Corresponds to the JSON property `addonsConfig`
        # @return [Google::Apis::ContainerV1beta1::AddonsConfig]
        attr_accessor :addons_config
      
        # The list of user specified Kubernetes feature gates. Each string represents
        # the activation status of a feature gate (e.g. "featureX=true" or "featureX=
        # false")
        # Corresponds to the JSON property `alphaClusterFeatureGates`
        # @return [Array<String>]
        attr_accessor :alpha_cluster_feature_gates
      
        # AnonymousAuthenticationConfig defines the settings needed to limit endpoints
        # that allow anonymous authentication.
        # Corresponds to the JSON property `anonymousAuthenticationConfig`
        # @return [Google::Apis::ContainerV1beta1::AnonymousAuthenticationConfig]
        attr_accessor :anonymous_authentication_config
      
        # Configuration for returning group information from authenticators.
        # Corresponds to the JSON property `authenticatorGroupsConfig`
        # @return [Google::Apis::ContainerV1beta1::AuthenticatorGroupsConfig]
        attr_accessor :authenticator_groups_config
      
        # Autopilot is the configuration for Autopilot settings on the cluster.
        # Corresponds to the JSON property `autopilot`
        # @return [Google::Apis::ContainerV1beta1::Autopilot]
        attr_accessor :autopilot
      
        # ClusterAutoscaling contains global, per-cluster information required by
        # Cluster Autoscaler to automatically adjust the size of the cluster and create/
        # delete node pools based on the current needs.
        # Corresponds to the JSON property `autoscaling`
        # @return [Google::Apis::ContainerV1beta1::ClusterAutoscaling]
        attr_accessor :autoscaling
      
        # Configuration for Binary Authorization.
        # Corresponds to the JSON property `binaryAuthorization`
        # @return [Google::Apis::ContainerV1beta1::BinaryAuthorization]
        attr_accessor :binary_authorization
      
        # The IP address range of the container pods in this cluster, in [CIDR](https://
        # en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.
        # 0/14`). Leave blank to have one automatically chosen or specify a `/14` block
        # in `10.0.0.0/8`.
        # Corresponds to the JSON property `clusterIpv4Cidr`
        # @return [String]
        attr_accessor :cluster_ipv4_cidr
      
        # Telemetry integration for the cluster.
        # Corresponds to the JSON property `clusterTelemetry`
        # @return [Google::Apis::ContainerV1beta1::ClusterTelemetry]
        attr_accessor :cluster_telemetry
      
        # Deprecated: Compliance Posture is no longer supported. For more details, see
        # https://cloud.google.com/kubernetes-engine/docs/deprecations/posture-
        # management-deprecation. CompliancePostureConfig defines the settings needed to
        # enable/disable features for the Compliance Posture.
        # Corresponds to the JSON property `compliancePostureConfig`
        # @return [Google::Apis::ContainerV1beta1::CompliancePostureConfig]
        attr_accessor :compliance_posture_config
      
        # Which conditions caused the current cluster state.
        # Corresponds to the JSON property `conditions`
        # @return [Array<Google::Apis::ContainerV1beta1::StatusCondition>]
        attr_accessor :conditions
      
        # ConfidentialNodes is configuration for the confidential nodes feature, which
        # makes nodes run on confidential VMs.
        # Corresponds to the JSON property `confidentialNodes`
        # @return [Google::Apis::ContainerV1beta1::ConfidentialNodes]
        attr_accessor :confidential_nodes
      
        # ControlPlaneEgress defines the settings needed to enable control plane egress
        # control.
        # Corresponds to the JSON property `controlPlaneEgress`
        # @return [Google::Apis::ContainerV1beta1::ControlPlaneEgress]
        attr_accessor :control_plane_egress
      
        # Configuration for all of the cluster's control plane endpoints.
        # Corresponds to the JSON property `controlPlaneEndpointsConfig`
        # @return [Google::Apis::ContainerV1beta1::ControlPlaneEndpointsConfig]
        attr_accessor :control_plane_endpoints_config
      
        # Configuration for fine-grained cost allocation feature.
        # Corresponds to the JSON property `costManagementConfig`
        # @return [Google::Apis::ContainerV1beta1::CostManagementConfig]
        attr_accessor :cost_management_config
      
        # Output only. The time the cluster was created, in [RFC3339](https://www.ietf.
        # org/rfc/rfc3339.txt) text format.
        # Corresponds to the JSON property `createTime`
        # @return [String]
        attr_accessor :create_time
      
        # Output only. The current emulated version of the master endpoint. The version
        # is in minor version format, e.g. 1.30. No value or empty string means the
        # cluster has no emulated version.
        # Corresponds to the JSON property `currentEmulatedVersion`
        # @return [String]
        attr_accessor :current_emulated_version
      
        # Output only. The current software version of the master endpoint.
        # Corresponds to the JSON property `currentMasterVersion`
        # @return [String]
        attr_accessor :current_master_version
      
        # Output only. The number of nodes currently in the cluster. Deprecated. Call
        # Kubernetes API directly to retrieve node information.
        # Corresponds to the JSON property `currentNodeCount`
        # @return [Fixnum]
        attr_accessor :current_node_count
      
        # Output only. Deprecated, use [NodePool.version](https://cloud.google.com/
        # kubernetes-engine/docs/reference/rest/v1beta1/projects.locations.clusters.
        # nodePools) instead. The current version of the node software components. If
        # they are currently at multiple versions because they're in the process of
        # being upgraded, this reflects the minimum version of all nodes.
        # Corresponds to the JSON property `currentNodeVersion`
        # @return [String]
        attr_accessor :current_node_version
      
        # Configuration of etcd encryption.
        # Corresponds to the JSON property `databaseEncryption`
        # @return [Google::Apis::ContainerV1beta1::DatabaseEncryption]
        attr_accessor :database_encryption
      
        # Constraints applied to pods.
        # Corresponds to the JSON property `defaultMaxPodsConstraint`
        # @return [Google::Apis::ContainerV1beta1::MaxPodsConstraint]
        attr_accessor :default_max_pods_constraint
      
        # An optional description of this cluster.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # Kubernetes open source beta apis enabled on the cluster.
        # Corresponds to the JSON property `enableK8sBetaApis`
        # @return [Google::Apis::ContainerV1beta1::K8sBetaApiConfig]
        attr_accessor :enable_k8s_beta_apis
      
        # Kubernetes alpha features are enabled on this cluster. This includes alpha API
        # groups (e.g. v1beta1) and features that may not be production ready in the
        # kubernetes version of the master and nodes. The cluster has no SLA for uptime
        # and master/node upgrades are disabled. Alpha enabled clusters are
        # automatically deleted thirty days after creation.
        # Corresponds to the JSON property `enableKubernetesAlpha`
        # @return [Boolean]
        attr_accessor :enable_kubernetes_alpha
        alias_method :enable_kubernetes_alpha?, :enable_kubernetes_alpha
      
        # Enable the ability to use Cloud TPUs in this cluster. This field is deprecated,
        # use tpu_config.enabled instead. This field is deprecated due to the
        # deprecation of 2VM TPU. The end of life date for 2VM TPU is 2025-04-25.
        # Corresponds to the JSON property `enableTpu`
        # @return [Boolean]
        attr_accessor :enable_tpu
        alias_method :enable_tpu?, :enable_tpu
      
        # Output only. The IP address of this cluster's master endpoint. The endpoint
        # can be accessed from the internet at `https://username:password@endpoint/`.
        # See the `masterAuth` property of this resource for username and password
        # information.
        # Corresponds to the JSON property `endpoint`
        # @return [String]
        attr_accessor :endpoint
      
        # EnterpriseConfig is the cluster enterprise configuration. Deprecated: GKE
        # Enterprise features are now available without an Enterprise tier.
        # Corresponds to the JSON property `enterpriseConfig`
        # @return [Google::Apis::ContainerV1beta1::EnterpriseConfig]
        attr_accessor :enterprise_config
      
        # This checksum is computed by the server based on the value of cluster fields,
        # and may be sent on update requests to ensure the client has an up-to-date
        # value before proceeding.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Output only. The time the cluster will be automatically deleted in [RFC3339](
        # https://www.ietf.org/rfc/rfc3339.txt) text format.
        # Corresponds to the JSON property `expireTime`
        # @return [String]
        attr_accessor :expire_time
      
        # Fleet is the fleet configuration for the cluster.
        # Corresponds to the JSON property `fleet`
        # @return [Google::Apis::ContainerV1beta1::Fleet]
        attr_accessor :fleet
      
        # GkeAutoUpgradeConfig is the configuration for GKE auto upgrades.
        # Corresponds to the JSON property `gkeAutoUpgradeConfig`
        # @return [Google::Apis::ContainerV1beta1::GkeAutoUpgradeConfig]
        attr_accessor :gke_auto_upgrade_config
      
        # Output only. Unique id for the cluster.
        # Corresponds to the JSON property `id`
        # @return [String]
        attr_accessor :id
      
        # IdentityServiceConfig is configuration for Identity Service which allows
        # customers to use external identity providers with the K8S API
        # Corresponds to the JSON property `identityServiceConfig`
        # @return [Google::Apis::ContainerV1beta1::IdentityServiceConfig]
        attr_accessor :identity_service_config
      
        # The initial Kubernetes version for this cluster. Valid versions are those
        # found in validMasterVersions returned by getServerConfig. The version can be
        # upgraded over time; such upgrades are reflected in currentMasterVersion and
        # currentNodeVersion. Users may specify either explicit versions offered by
        # Kubernetes Engine or version aliases, which have the following behavior: - "
        # latest": picks the highest valid Kubernetes version - "1.X": picks the highest
        # valid patch+gke.N patch in the 1.X version - "1.X.Y": picks the highest valid
        # gke.N patch in the 1.X.Y version - "1.X.Y-gke.N": picks an explicit Kubernetes
        # version - "","-": picks the default Kubernetes version
        # Corresponds to the JSON property `initialClusterVersion`
        # @return [String]
        attr_accessor :initial_cluster_version
      
        # The number of nodes to create in this cluster. You must ensure that your
        # Compute Engine [resource quota](https://cloud.google.com/compute/quotas) is
        # sufficient for this number of instances. You must also have available firewall
        # and routes quota. For requests, this field should only be used in lieu of a "
        # node_pool" object, since this configuration (along with the "node_config")
        # will be used to create a "NodePool" object with an auto-generated name. Do not
        # use this and a node_pool at the same time. If this field is unset or 0 and no "
        # node_pool" is specified, the cluster is created without any node pool on GKE
        # versions that support it. On earlier versions, the request is rejected with an
        # INVALID_ARGUMENT error. This field is deprecated, use node_pool.
        # initial_node_count instead.
        # Corresponds to the JSON property `initialNodeCount`
        # @return [Fixnum]
        attr_accessor :initial_node_count
      
        # Output only. Deprecated. Use node_pools.instance_group_urls.
        # Corresponds to the JSON property `instanceGroupUrls`
        # @return [Array<String>]
        attr_accessor :instance_group_urls
      
        # Configuration for controlling how IPs are allocated in the cluster.
        # Corresponds to the JSON property `ipAllocationPolicy`
        # @return [Google::Apis::ContainerV1beta1::IpAllocationPolicy]
        attr_accessor :ip_allocation_policy
      
        # The fingerprint of the set of labels for this cluster.
        # Corresponds to the JSON property `labelFingerprint`
        # @return [String]
        attr_accessor :label_fingerprint
      
        # Configuration for the legacy Attribute Based Access Control authorization mode.
        # Corresponds to the JSON property `legacyAbac`
        # @return [Google::Apis::ContainerV1beta1::LegacyAbac]
        attr_accessor :legacy_abac
      
        # Output only. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/regions-zones/regions-zones#available) or [region](https://
        # cloud.google.com/compute/docs/regions-zones/regions-zones#available) in which
        # the cluster resides.
        # Corresponds to the JSON property `location`
        # @return [String]
        attr_accessor :location
      
        # The list of Google Compute Engine [zones](https://cloud.google.com/compute/
        # docs/zones#available) in which the cluster's nodes should be located. This
        # field provides a default value if [NodePool.Locations](https://cloud.google.
        # com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.
        # nodePools#NodePool.FIELDS.locations) are not specified during node pool
        # creation. Warning: changing cluster locations will update the [NodePool.
        # Locations](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/
        # projects.locations.clusters.nodePools#NodePool.FIELDS.locations) of all node
        # pools and will result in nodes being added and/or removed.
        # Corresponds to the JSON property `locations`
        # @return [Array<String>]
        attr_accessor :locations
      
        # LoggingConfig is cluster logging configuration.
        # Corresponds to the JSON property `loggingConfig`
        # @return [Google::Apis::ContainerV1beta1::LoggingConfig]
        attr_accessor :logging_config
      
        # The logging service the cluster should use to write logs. Currently available
        # options: * `logging.googleapis.com/kubernetes` - The Cloud Logging service
        # with a Kubernetes-native resource model * `logging.googleapis.com` - The
        # legacy Cloud Logging service (no longer available as of GKE 1.15). * `none` -
        # no logs will be exported from the cluster. If left as an empty string,`logging.
        # googleapis.com/kubernetes` will be used for GKE 1.14+ or `logging.googleapis.
        # com` for earlier versions.
        # Corresponds to the JSON property `loggingService`
        # @return [String]
        attr_accessor :logging_service
      
        # MaintenancePolicy defines the maintenance policy to be used for the cluster.
        # Corresponds to the JSON property `maintenancePolicy`
        # @return [Google::Apis::ContainerV1beta1::MaintenancePolicy]
        attr_accessor :maintenance_policy
      
        # ManagedMachineLearningDiagnosticsConfig is the configuration for the GKE
        # Managed Machine Learning Diagnostics pipeline.
        # Corresponds to the JSON property `managedMachineLearningDiagnosticsConfig`
        # @return [Google::Apis::ContainerV1beta1::ManagedMachineLearningDiagnosticsConfig]
        attr_accessor :managed_machine_learning_diagnostics_config
      
        # ManagedOpenTelemetryConfig is the configuration for the GKE Managed
        # OpenTelemetry pipeline.
        # Corresponds to the JSON property `managedOpentelemetryConfig`
        # @return [Google::Apis::ContainerV1beta1::ManagedOpenTelemetryConfig]
        attr_accessor :managed_opentelemetry_config
      
        # Master is the configuration for components on master.
        # Corresponds to the JSON property `master`
        # @return [Google::Apis::ContainerV1beta1::Master]
        attr_accessor :master
      
        # The authentication information for accessing the master endpoint.
        # Authentication can be done using HTTP basic auth or using client certificates.
        # Corresponds to the JSON property `masterAuth`
        # @return [Google::Apis::ContainerV1beta1::MasterAuth]
        attr_accessor :master_auth
      
        # Configuration options for the master authorized networks feature. Enabled
        # master authorized networks will disallow all external traffic to access
        # Kubernetes master through HTTPS except traffic from the given CIDR blocks,
        # Google Compute Engine Public IPs and Google Prod IPs.
        # Corresponds to the JSON property `masterAuthorizedNetworksConfig`
        # @return [Google::Apis::ContainerV1beta1::MasterAuthorizedNetworksConfig]
        attr_accessor :master_authorized_networks_config
      
        # The IP prefix in CIDR notation to use for the hosted master network. This
        # prefix will be used for assigning private IP addresses to the master or set of
        # masters, as well as the ILB VIP. This field is deprecated, use
        # private_cluster_config.master_ipv4_cidr_block instead.
        # Corresponds to the JSON property `masterIpv4CidrBlock`
        # @return [String]
        attr_accessor :master_ipv4_cidr_block
      
        # Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
        # Corresponds to the JSON property `meshCertificates`
        # @return [Google::Apis::ContainerV1beta1::MeshCertificates]
        attr_accessor :mesh_certificates
      
        # MonitoringConfig is cluster monitoring configuration.
        # Corresponds to the JSON property `monitoringConfig`
        # @return [Google::Apis::ContainerV1beta1::MonitoringConfig]
        attr_accessor :monitoring_config
      
        # The monitoring service the cluster should use to write metrics. Currently
        # available options: * `monitoring.googleapis.com/kubernetes` - The Cloud
        # Monitoring service with a Kubernetes-native resource model * `monitoring.
        # googleapis.com` - The legacy Cloud Monitoring service (no longer available as
        # of GKE 1.15). * `none` - No metrics will be exported from the cluster. If left
        # as an empty string,`monitoring.googleapis.com/kubernetes` will be used for GKE
        # 1.14+ or `monitoring.googleapis.com` for earlier versions.
        # Corresponds to the JSON property `monitoringService`
        # @return [String]
        attr_accessor :monitoring_service
      
        # The name of this cluster. The name must be unique within this project and
        # location (e.g. zone or region), and can be up to 40 characters with the
        # following restrictions: * Lowercase letters, numbers, and hyphens only. * Must
        # start with a letter. * Must end with a number or a letter.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The name of the Google Compute Engine [network](https://cloud.google.com/
        # compute/docs/networks-and-firewalls#networks) to which the cluster is
        # connected. If left unspecified, the `default` network will be used. On output
        # this shows the network ID instead of the name.
        # Corresponds to the JSON property `network`
        # @return [String]
        attr_accessor :network
      
        # NetworkConfig reports the relative names of network & subnetwork.
        # Corresponds to the JSON property `networkConfig`
        # @return [Google::Apis::ContainerV1beta1::NetworkConfig]
        attr_accessor :network_config
      
        # Configuration options for the NetworkPolicy feature. https://kubernetes.io/
        # docs/concepts/services-networking/networkpolicies/
        # Corresponds to the JSON property `networkPolicy`
        # @return [Google::Apis::ContainerV1beta1::NetworkPolicy]
        attr_accessor :network_policy
      
        # Parameters that describe the nodes in a cluster. GKE Autopilot clusters do not
        # recognize parameters in `NodeConfig`. Use AutoprovisioningNodePoolDefaults
        # instead.
        # Corresponds to the JSON property `nodeConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeConfig]
        attr_accessor :node_config
      
        # NodeCreationConfig defines the settings of node creation mode.
        # Corresponds to the JSON property `nodeCreationConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeCreationConfig]
        attr_accessor :node_creation_config
      
        # Output only. The size of the address space on each node for hosting containers.
        # This is provisioned from within the `container_ipv4_cidr` range. This field
        # will only be set when cluster is in route-based network mode.
        # Corresponds to the JSON property `nodeIpv4CidrSize`
        # @return [Fixnum]
        attr_accessor :node_ipv4_cidr_size
      
        # node pool configs that apply to all auto-provisioned node pools in autopilot
        # clusters and node auto-provisioning enabled clusters
        # Corresponds to the JSON property `nodePoolAutoConfig`
        # @return [Google::Apis::ContainerV1beta1::NodePoolAutoConfig]
        attr_accessor :node_pool_auto_config
      
        # Subset of Nodepool message that has defaults.
        # Corresponds to the JSON property `nodePoolDefaults`
        # @return [Google::Apis::ContainerV1beta1::NodePoolDefaults]
        attr_accessor :node_pool_defaults
      
        # NodePoolUpgradeConcurrencyConfig is the configuration for the node pool auto
        # upgrade concurrency.
        # Corresponds to the JSON property `nodePoolUpgradeConcurrencyConfig`
        # @return [Google::Apis::ContainerV1beta1::NodePoolUpgradeConcurrencyConfig]
        attr_accessor :node_pool_upgrade_concurrency_config
      
        # The node pools associated with this cluster. This field should not be set if "
        # node_config" or "initial_node_count" are specified. This list can be empty,
        # for example for a cluster created without a node pool (see "initial_node_count"
        # ).
        # Corresponds to the JSON property `nodePools`
        # @return [Array<Google::Apis::ContainerV1beta1::NodePool>]
        attr_accessor :node_pools
      
        # NotificationConfig is the configuration of notifications.
        # Corresponds to the JSON property `notificationConfig`
        # @return [Google::Apis::ContainerV1beta1::NotificationConfig]
        attr_accessor :notification_config
      
        # ParentProductConfig is the configuration of the parent product of the cluster.
        # This field is used by Google internal products that are built on top of a GKE
        # cluster and take the ownership of the cluster.
        # Corresponds to the JSON property `parentProductConfig`
        # @return [Google::Apis::ContainerV1beta1::ParentProductConfig]
        attr_accessor :parent_product_config
      
        # PodAutoscaling is used for configuration of parameters for workload
        # autoscaling.
        # Corresponds to the JSON property `podAutoscaling`
        # @return [Google::Apis::ContainerV1beta1::PodAutoscaling]
        attr_accessor :pod_autoscaling
      
        # Configuration for the PodSecurityPolicy feature.
        # Corresponds to the JSON property `podSecurityPolicyConfig`
        # @return [Google::Apis::ContainerV1beta1::PodSecurityPolicyConfig]
        attr_accessor :pod_security_policy_config
      
        # If this is a private cluster setup. Private clusters are clusters that, by
        # default have no external IP addresses on the nodes and where nodes and the
        # master communicate over private IP addresses. This field is deprecated, use
        # private_cluster_config.enable_private_nodes instead.
        # Corresponds to the JSON property `privateCluster`
        # @return [Boolean]
        attr_accessor :private_cluster
        alias_method :private_cluster?, :private_cluster
      
        # Configuration options for private clusters.
        # Corresponds to the JSON property `privateClusterConfig`
        # @return [Google::Apis::ContainerV1beta1::PrivateClusterConfig]
        attr_accessor :private_cluster_config
      
        # ProtectConfig defines the flags needed to enable/disable features for the
        # Protect API.
        # Corresponds to the JSON property `protectConfig`
        # @return [Google::Apis::ContainerV1beta1::ProtectConfig]
        attr_accessor :protect_config
      
        # RBACBindingConfig allows user to restrict ClusterRoleBindings an RoleBindings
        # that can be created.
        # Corresponds to the JSON property `rbacBindingConfig`
        # @return [Google::Apis::ContainerV1beta1::RbacBindingConfig]
        attr_accessor :rbac_binding_config
      
        # ReleaseChannel indicates which release channel a cluster is subscribed to.
        # Release channels are arranged in order of risk. When a cluster is subscribed
        # to a release channel, Google maintains both the master version and the node
        # version. Node auto-upgrade defaults to true and cannot be disabled.
        # Corresponds to the JSON property `releaseChannel`
        # @return [Google::Apis::ContainerV1beta1::ReleaseChannel]
        attr_accessor :release_channel
      
        # The resource labels for the cluster to use to annotate any related Google
        # Compute Engine resources.
        # Corresponds to the JSON property `resourceLabels`
        # @return [Hash<String,String>]
        attr_accessor :resource_labels
      
        # Configuration for exporting cluster resource usages.
        # Corresponds to the JSON property `resourceUsageExportConfig`
        # @return [Google::Apis::ContainerV1beta1::ResourceUsageExportConfig]
        attr_accessor :resource_usage_export_config
      
        # RollbackSafeUpgrade is the configuration for the rollback safe upgrade.
        # Corresponds to the JSON property `rollbackSafeUpgrade`
        # @return [Google::Apis::ContainerV1beta1::RollbackSafeUpgrade]
        attr_accessor :rollback_safe_upgrade
      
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
      
        # Configuration for scheduled upgrades on the cluster.
        # Corresponds to the JSON property `scheduleUpgradeConfig`
        # @return [Google::Apis::ContainerV1beta1::ScheduleUpgradeConfig]
        attr_accessor :schedule_upgrade_config
      
        # SecretManagerConfig is config for secret manager enablement.
        # Corresponds to the JSON property `secretManagerConfig`
        # @return [Google::Apis::ContainerV1beta1::SecretManagerConfig]
        attr_accessor :secret_manager_config
      
        # Configuration for sync Secret Manager secrets as k8s secrets.
        # Corresponds to the JSON property `secretSyncConfig`
        # @return [Google::Apis::ContainerV1beta1::SecretSyncConfig]
        attr_accessor :secret_sync_config
      
        # SecurityPostureConfig defines the flags needed to enable/disable features for
        # the Security Posture API.
        # Corresponds to the JSON property `securityPostureConfig`
        # @return [Google::Apis::ContainerV1beta1::SecurityPostureConfig]
        attr_accessor :security_posture_config
      
        # Output only. Server-defined URL for the resource.
        # Corresponds to the JSON property `selfLink`
        # @return [String]
        attr_accessor :self_link
      
        # Output only. The IP address range of the Kubernetes services in this cluster,
        # in [CIDR](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing)
        # notation (e.g. `1.2.3.4/29`). Service addresses are typically put in the last `
        # /16` from the container CIDR.
        # Corresponds to the JSON property `servicesIpv4Cidr`
        # @return [String]
        attr_accessor :services_ipv4_cidr
      
        # Configuration of Shielded Nodes feature.
        # Corresponds to the JSON property `shieldedNodes`
        # @return [Google::Apis::ContainerV1beta1::ShieldedNodes]
        attr_accessor :shielded_nodes
      
        # Output only. The current status of this cluster.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # Output only. Deprecated. Use conditions instead. Additional information about
        # the current status of this cluster, if available.
        # Corresponds to the JSON property `statusMessage`
        # @return [String]
        attr_accessor :status_message
      
        # The name of the Google Compute Engine [subnetwork](https://cloud.google.com/
        # compute/docs/subnetworks) to which the cluster is connected. On output this
        # shows the subnetwork ID instead of the name.
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        # Optional. The cluster-level default node version to be used for newly created
        # node pools where the node version is not explicitly specified. The node
        # version is also used to reconcile existing node pools to this version.
        # Corresponds to the JSON property `targetNodeVersion`
        # @return [String]
        attr_accessor :target_node_version
      
        # Configuration for Cloud TPU. This message is deprecated due to the deprecation
        # of 2VM TPU. The end of life date for 2VM TPU is 2025-04-25.
        # Corresponds to the JSON property `tpuConfig`
        # @return [Google::Apis::ContainerV1beta1::TpuConfig]
        attr_accessor :tpu_config
      
        # Output only. The IP address range of the Cloud TPUs in this cluster, in [CIDR](
        # https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing) notation (e.g. `
        # 1.2.3.4/29`). This field is deprecated due to the deprecation of 2VM TPU. The
        # end of life date for 2VM TPU is 2025-04-25.
        # Corresponds to the JSON property `tpuIpv4CidrBlock`
        # @return [String]
        attr_accessor :tpu_ipv4_cidr_block
      
        # UserManagedKeysConfig holds the resource address to Keys which are used for
        # signing certs and token that are used for communication within cluster.
        # Corresponds to the JSON property `userManagedKeysConfig`
        # @return [Google::Apis::ContainerV1beta1::UserManagedKeysConfig]
        attr_accessor :user_managed_keys_config
      
        # VerticalPodAutoscaling contains global, per-cluster information required by
        # Vertical Pod Autoscaler to automatically adjust the resources of pods
        # controlled by it.
        # Corresponds to the JSON property `verticalPodAutoscaling`
        # @return [Google::Apis::ContainerV1beta1::VerticalPodAutoscaling]
        attr_accessor :vertical_pod_autoscaling
      
        # Configuration for direct-path (via ALTS) with workload identity. This feature
        # is not officially supported for external customers in Kubernetes Engine when
        # using Workload Identity.
        # Corresponds to the JSON property `workloadAltsConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadAltsConfig]
        attr_accessor :workload_alts_config
      
        # Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
        # Corresponds to the JSON property `workloadCertificates`
        # @return [Google::Apis::ContainerV1beta1::WorkloadCertificates]
        attr_accessor :workload_certificates
      
        # Configuration for the use of Kubernetes Service Accounts in IAM policies.
        # Corresponds to the JSON property `workloadIdentityConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadIdentityConfig]
        attr_accessor :workload_identity_config
      
        # Output only. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field is
        # deprecated, use location instead.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @addons_config = args[:addons_config] if args.key?(:addons_config)
          @alpha_cluster_feature_gates = args[:alpha_cluster_feature_gates] if args.key?(:alpha_cluster_feature_gates)
          @anonymous_authentication_config = args[:anonymous_authentication_config] if args.key?(:anonymous_authentication_config)
          @authenticator_groups_config = args[:authenticator_groups_config] if args.key?(:authenticator_groups_config)
          @autopilot = args[:autopilot] if args.key?(:autopilot)
          @autoscaling = args[:autoscaling] if args.key?(:autoscaling)
          @binary_authorization = args[:binary_authorization] if args.key?(:binary_authorization)
          @cluster_ipv4_cidr = args[:cluster_ipv4_cidr] if args.key?(:cluster_ipv4_cidr)
          @cluster_telemetry = args[:cluster_telemetry] if args.key?(:cluster_telemetry)
          @compliance_posture_config = args[:compliance_posture_config] if args.key?(:compliance_posture_config)
          @conditions = args[:conditions] if args.key?(:conditions)
          @confidential_nodes = args[:confidential_nodes] if args.key?(:confidential_nodes)
          @control_plane_egress = args[:control_plane_egress] if args.key?(:control_plane_egress)
          @control_plane_endpoints_config = args[:control_plane_endpoints_config] if args.key?(:control_plane_endpoints_config)
          @cost_management_config = args[:cost_management_config] if args.key?(:cost_management_config)
          @create_time = args[:create_time] if args.key?(:create_time)
          @current_emulated_version = args[:current_emulated_version] if args.key?(:current_emulated_version)
          @current_master_version = args[:current_master_version] if args.key?(:current_master_version)
          @current_node_count = args[:current_node_count] if args.key?(:current_node_count)
          @current_node_version = args[:current_node_version] if args.key?(:current_node_version)
          @database_encryption = args[:database_encryption] if args.key?(:database_encryption)
          @default_max_pods_constraint = args[:default_max_pods_constraint] if args.key?(:default_max_pods_constraint)
          @description = args[:description] if args.key?(:description)
          @enable_k8s_beta_apis = args[:enable_k8s_beta_apis] if args.key?(:enable_k8s_beta_apis)
          @enable_kubernetes_alpha = args[:enable_kubernetes_alpha] if args.key?(:enable_kubernetes_alpha)
          @enable_tpu = args[:enable_tpu] if args.key?(:enable_tpu)
          @endpoint = args[:endpoint] if args.key?(:endpoint)
          @enterprise_config = args[:enterprise_config] if args.key?(:enterprise_config)
          @etag = args[:etag] if args.key?(:etag)
          @expire_time = args[:expire_time] if args.key?(:expire_time)
          @fleet = args[:fleet] if args.key?(:fleet)
          @gke_auto_upgrade_config = args[:gke_auto_upgrade_config] if args.key?(:gke_auto_upgrade_config)
          @id = args[:id] if args.key?(:id)
          @identity_service_config = args[:identity_service_config] if args.key?(:identity_service_config)
          @initial_cluster_version = args[:initial_cluster_version] if args.key?(:initial_cluster_version)
          @initial_node_count = args[:initial_node_count] if args.key?(:initial_node_count)
          @instance_group_urls = args[:instance_group_urls] if args.key?(:instance_group_urls)
          @ip_allocation_policy = args[:ip_allocation_policy] if args.key?(:ip_allocation_policy)
          @label_fingerprint = args[:label_fingerprint] if args.key?(:label_fingerprint)
          @legacy_abac = args[:legacy_abac] if args.key?(:legacy_abac)
          @location = args[:location] if args.key?(:location)
          @locations = args[:locations] if args.key?(:locations)
          @logging_config = args[:logging_config] if args.key?(:logging_config)
          @logging_service = args[:logging_service] if args.key?(:logging_service)
          @maintenance_policy = args[:maintenance_policy] if args.key?(:maintenance_policy)
          @managed_machine_learning_diagnostics_config = args[:managed_machine_learning_diagnostics_config] if args.key?(:managed_machine_learning_diagnostics_config)
          @managed_opentelemetry_config = args[:managed_opentelemetry_config] if args.key?(:managed_opentelemetry_config)
          @master = args[:master] if args.key?(:master)
          @master_auth = args[:master_auth] if args.key?(:master_auth)
          @master_authorized_networks_config = args[:master_authorized_networks_config] if args.key?(:master_authorized_networks_config)
          @master_ipv4_cidr_block = args[:master_ipv4_cidr_block] if args.key?(:master_ipv4_cidr_block)
          @mesh_certificates = args[:mesh_certificates] if args.key?(:mesh_certificates)
          @monitoring_config = args[:monitoring_config] if args.key?(:monitoring_config)
          @monitoring_service = args[:monitoring_service] if args.key?(:monitoring_service)
          @name = args[:name] if args.key?(:name)
          @network = args[:network] if args.key?(:network)
          @network_config = args[:network_config] if args.key?(:network_config)
          @network_policy = args[:network_policy] if args.key?(:network_policy)
          @node_config = args[:node_config] if args.key?(:node_config)
          @node_creation_config = args[:node_creation_config] if args.key?(:node_creation_config)
          @node_ipv4_cidr_size = args[:node_ipv4_cidr_size] if args.key?(:node_ipv4_cidr_size)
          @node_pool_auto_config = args[:node_pool_auto_config] if args.key?(:node_pool_auto_config)
          @node_pool_defaults = args[:node_pool_defaults] if args.key?(:node_pool_defaults)
          @node_pool_upgrade_concurrency_config = args[:node_pool_upgrade_concurrency_config] if args.key?(:node_pool_upgrade_concurrency_config)
          @node_pools = args[:node_pools] if args.key?(:node_pools)
          @notification_config = args[:notification_config] if args.key?(:notification_config)
          @parent_product_config = args[:parent_product_config] if args.key?(:parent_product_config)
          @pod_autoscaling = args[:pod_autoscaling] if args.key?(:pod_autoscaling)
          @pod_security_policy_config = args[:pod_security_policy_config] if args.key?(:pod_security_policy_config)
          @private_cluster = args[:private_cluster] if args.key?(:private_cluster)
          @private_cluster_config = args[:private_cluster_config] if args.key?(:private_cluster_config)
          @protect_config = args[:protect_config] if args.key?(:protect_config)
          @rbac_binding_config = args[:rbac_binding_config] if args.key?(:rbac_binding_config)
          @release_channel = args[:release_channel] if args.key?(:release_channel)
          @resource_labels = args[:resource_labels] if args.key?(:resource_labels)
          @resource_usage_export_config = args[:resource_usage_export_config] if args.key?(:resource_usage_export_config)
          @rollback_safe_upgrade = args[:rollback_safe_upgrade] if args.key?(:rollback_safe_upgrade)
          @satisfies_pzi = args[:satisfies_pzi] if args.key?(:satisfies_pzi)
          @satisfies_pzs = args[:satisfies_pzs] if args.key?(:satisfies_pzs)
          @schedule_upgrade_config = args[:schedule_upgrade_config] if args.key?(:schedule_upgrade_config)
          @secret_manager_config = args[:secret_manager_config] if args.key?(:secret_manager_config)
          @secret_sync_config = args[:secret_sync_config] if args.key?(:secret_sync_config)
          @security_posture_config = args[:security_posture_config] if args.key?(:security_posture_config)
          @self_link = args[:self_link] if args.key?(:self_link)
          @services_ipv4_cidr = args[:services_ipv4_cidr] if args.key?(:services_ipv4_cidr)
          @shielded_nodes = args[:shielded_nodes] if args.key?(:shielded_nodes)
          @status = args[:status] if args.key?(:status)
          @status_message = args[:status_message] if args.key?(:status_message)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
          @target_node_version = args[:target_node_version] if args.key?(:target_node_version)
          @tpu_config = args[:tpu_config] if args.key?(:tpu_config)
          @tpu_ipv4_cidr_block = args[:tpu_ipv4_cidr_block] if args.key?(:tpu_ipv4_cidr_block)
          @user_managed_keys_config = args[:user_managed_keys_config] if args.key?(:user_managed_keys_config)
          @vertical_pod_autoscaling = args[:vertical_pod_autoscaling] if args.key?(:vertical_pod_autoscaling)
          @workload_alts_config = args[:workload_alts_config] if args.key?(:workload_alts_config)
          @workload_certificates = args[:workload_certificates] if args.key?(:workload_certificates)
          @workload_identity_config = args[:workload_identity_config] if args.key?(:workload_identity_config)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # ClusterAutoscaling contains global, per-cluster information required by
      # Cluster Autoscaler to automatically adjust the size of the cluster and create/
      # delete node pools based on the current needs.
      class ClusterAutoscaling
        include Google::Apis::Core::Hashable
      
        # Autopilot general profile for the cluster, which defines the configuration for
        # the cluster.
        # Corresponds to the JSON property `autopilotGeneralProfile`
        # @return [String]
        attr_accessor :autopilot_general_profile
      
        # The list of Google Compute Engine [zones](https://cloud.google.com/compute/
        # docs/zones#available) in which the NodePool's nodes can be created by NAP.
        # Corresponds to the JSON property `autoprovisioningLocations`
        # @return [Array<String>]
        attr_accessor :autoprovisioning_locations
      
        # AutoprovisioningNodePoolDefaults contains defaults for a node pool created by
        # NAP.
        # Corresponds to the JSON property `autoprovisioningNodePoolDefaults`
        # @return [Google::Apis::ContainerV1beta1::AutoprovisioningNodePoolDefaults]
        attr_accessor :autoprovisioning_node_pool_defaults
      
        # AutoprovisioningRestrictionConfig configures restrictions related to
        # autoprovisioning settings.
        # Corresponds to the JSON property `autoprovisioningRestrictionConfig`
        # @return [Google::Apis::ContainerV1beta1::AutoprovisioningRestrictionConfig]
        attr_accessor :autoprovisioning_restriction_config
      
        # Defines autoscaling behaviour.
        # Corresponds to the JSON property `autoscalingProfile`
        # @return [String]
        attr_accessor :autoscaling_profile
      
        # DefaultComputeClassConfig defines default compute class configuration.
        # Corresponds to the JSON property `defaultComputeClassConfig`
        # @return [Google::Apis::ContainerV1beta1::DefaultComputeClassConfig]
        attr_accessor :default_compute_class_config
      
        # Enables automatic node pool creation and deletion.
        # Corresponds to the JSON property `enableNodeAutoprovisioning`
        # @return [Boolean]
        attr_accessor :enable_node_autoprovisioning
        alias_method :enable_node_autoprovisioning?, :enable_node_autoprovisioning
      
        # Optional. Disable GKE managed autoscaling in the cluster. This setting
        # disables the CA component in the cluster. It is used to enable self-hosting of
        # GKE CA by customer.
        # Corresponds to the JSON property `managedAutoscalingDisabled`
        # @return [Boolean]
        attr_accessor :managed_autoscaling_disabled
        alias_method :managed_autoscaling_disabled?, :managed_autoscaling_disabled
      
        # Contains global constraints regarding minimum and maximum amount of resources
        # in the cluster.
        # Corresponds to the JSON property `resourceLimits`
        # @return [Array<Google::Apis::ContainerV1beta1::ResourceLimit>]
        attr_accessor :resource_limits
      
        # ScaleToZeroConfig contains configuration for cluster scale-to-zero.
        # Corresponds to the JSON property `scaleToZeroConfig`
        # @return [Google::Apis::ContainerV1beta1::ScaleToZeroConfig]
        attr_accessor :scale_to_zero_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @autopilot_general_profile = args[:autopilot_general_profile] if args.key?(:autopilot_general_profile)
          @autoprovisioning_locations = args[:autoprovisioning_locations] if args.key?(:autoprovisioning_locations)
          @autoprovisioning_node_pool_defaults = args[:autoprovisioning_node_pool_defaults] if args.key?(:autoprovisioning_node_pool_defaults)
          @autoprovisioning_restriction_config = args[:autoprovisioning_restriction_config] if args.key?(:autoprovisioning_restriction_config)
          @autoscaling_profile = args[:autoscaling_profile] if args.key?(:autoscaling_profile)
          @default_compute_class_config = args[:default_compute_class_config] if args.key?(:default_compute_class_config)
          @enable_node_autoprovisioning = args[:enable_node_autoprovisioning] if args.key?(:enable_node_autoprovisioning)
          @managed_autoscaling_disabled = args[:managed_autoscaling_disabled] if args.key?(:managed_autoscaling_disabled)
          @resource_limits = args[:resource_limits] if args.key?(:resource_limits)
          @scale_to_zero_config = args[:scale_to_zero_config] if args.key?(:scale_to_zero_config)
        end
      end
      
      # Configuration of all network bandwidth tiers
      class ClusterNetworkPerformanceConfig
        include Google::Apis::Core::Hashable
      
        # Specifies the total network bandwidth tier for the NodePool.
        # Corresponds to the JSON property `totalEgressBandwidthTier`
        # @return [String]
        attr_accessor :total_egress_bandwidth_tier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @total_egress_bandwidth_tier = args[:total_egress_bandwidth_tier] if args.key?(:total_egress_bandwidth_tier)
        end
      end
      
      # ClusterPolicyConfig stores the configuration for cluster wide policies.
      class ClusterPolicyConfig
        include Google::Apis::Core::Hashable
      
        # Denotes preventing standard node pools and requiring only autopilot node pools.
        # Corresponds to the JSON property `noStandardNodePools`
        # @return [Boolean]
        attr_accessor :no_standard_node_pools
        alias_method :no_standard_node_pools?, :no_standard_node_pools
      
        # Denotes preventing impersonation and CSRs for GKE System users.
        # Corresponds to the JSON property `noSystemImpersonation`
        # @return [Boolean]
        attr_accessor :no_system_impersonation
        alias_method :no_system_impersonation?, :no_system_impersonation
      
        # Denotes that preventing creation and mutation of resources in GKE managed
        # namespaces and cluster-scoped GKE managed resources .
        # Corresponds to the JSON property `noSystemMutation`
        # @return [Boolean]
        attr_accessor :no_system_mutation
        alias_method :no_system_mutation?, :no_system_mutation
      
        # Denotes preventing unsafe webhooks.
        # Corresponds to the JSON property `noUnsafeWebhooks`
        # @return [Boolean]
        attr_accessor :no_unsafe_webhooks
        alias_method :no_unsafe_webhooks?, :no_unsafe_webhooks
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @no_standard_node_pools = args[:no_standard_node_pools] if args.key?(:no_standard_node_pools)
          @no_system_impersonation = args[:no_system_impersonation] if args.key?(:no_system_impersonation)
          @no_system_mutation = args[:no_system_mutation] if args.key?(:no_system_mutation)
          @no_unsafe_webhooks = args[:no_unsafe_webhooks] if args.key?(:no_unsafe_webhooks)
        end
      end
      
      # Telemetry integration for the cluster.
      class ClusterTelemetry
        include Google::Apis::Core::Hashable
      
        # Type of the integration.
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
      
      # ClusterUpdate describes an update to the cluster. Exactly one update can be
      # applied to a cluster with each request, so at most one field can be provided.
      class ClusterUpdate
        include Google::Apis::Core::Hashable
      
        # AdditionalPodRangesConfig is the configuration for additional pod secondary
        # ranges supporting the ClusterUpdate message.
        # Corresponds to the JSON property `additionalPodRangesConfig`
        # @return [Google::Apis::ContainerV1beta1::AdditionalPodRangesConfig]
        attr_accessor :additional_pod_ranges_config
      
        # DesiredAdditionalIPRangesConfig is a wrapper used for cluster update operation
        # and contains multiple AdditionalIPRangesConfigs.
        # Corresponds to the JSON property `desiredAdditionalIpRangesConfig`
        # @return [Google::Apis::ContainerV1beta1::DesiredAdditionalIpRangesConfig]
        attr_accessor :desired_additional_ip_ranges_config
      
        # Configuration for the addons that can be automatically spun up in the cluster,
        # enabling additional functionality.
        # Corresponds to the JSON property `desiredAddonsConfig`
        # @return [Google::Apis::ContainerV1beta1::AddonsConfig]
        attr_accessor :desired_addons_config
      
        # AmbientNetworkingConfig contains the desired config of Ambient Networking on
        # this cluster.
        # Corresponds to the JSON property `desiredAmbientNetworkingConfig`
        # @return [Google::Apis::ContainerV1beta1::AmbientNetworkingConfig]
        attr_accessor :desired_ambient_networking_config
      
        # AnonymousAuthenticationConfig defines the settings needed to limit endpoints
        # that allow anonymous authentication.
        # Corresponds to the JSON property `desiredAnonymousAuthenticationConfig`
        # @return [Google::Apis::ContainerV1beta1::AnonymousAuthenticationConfig]
        attr_accessor :desired_anonymous_authentication_config
      
        # Configuration for returning group information from authenticators.
        # Corresponds to the JSON property `desiredAuthenticatorGroupsConfig`
        # @return [Google::Apis::ContainerV1beta1::AuthenticatorGroupsConfig]
        attr_accessor :desired_authenticator_groups_config
      
        # AutoIpamConfig contains all information related to Auto IPAM
        # Corresponds to the JSON property `desiredAutoIpamConfig`
        # @return [Google::Apis::ContainerV1beta1::AutoIpamConfig]
        attr_accessor :desired_auto_ipam_config
      
        # ClusterPolicyConfig stores the configuration for cluster wide policies.
        # Corresponds to the JSON property `desiredAutopilotClusterPolicyConfig`
        # @return [Google::Apis::ContainerV1beta1::ClusterPolicyConfig]
        attr_accessor :desired_autopilot_cluster_policy_config
      
        # WorkloadPolicyConfig is the configuration related to GCW workload policy
        # Corresponds to the JSON property `desiredAutopilotWorkloadPolicyConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadPolicyConfig]
        attr_accessor :desired_autopilot_workload_policy_config
      
        # Configuration for Binary Authorization.
        # Corresponds to the JSON property `desiredBinaryAuthorization`
        # @return [Google::Apis::ContainerV1beta1::BinaryAuthorization]
        attr_accessor :desired_binary_authorization
      
        # ClusterAutoscaling contains global, per-cluster information required by
        # Cluster Autoscaler to automatically adjust the size of the cluster and create/
        # delete node pools based on the current needs.
        # Corresponds to the JSON property `desiredClusterAutoscaling`
        # @return [Google::Apis::ContainerV1beta1::ClusterAutoscaling]
        attr_accessor :desired_cluster_autoscaling
      
        # Telemetry integration for the cluster.
        # Corresponds to the JSON property `desiredClusterTelemetry`
        # @return [Google::Apis::ContainerV1beta1::ClusterTelemetry]
        attr_accessor :desired_cluster_telemetry
      
        # Deprecated: Compliance Posture is no longer supported. For more details, see
        # https://cloud.google.com/kubernetes-engine/docs/deprecations/posture-
        # management-deprecation. CompliancePostureConfig defines the settings needed to
        # enable/disable features for the Compliance Posture.
        # Corresponds to the JSON property `desiredCompliancePostureConfig`
        # @return [Google::Apis::ContainerV1beta1::CompliancePostureConfig]
        attr_accessor :desired_compliance_posture_config
      
        # ContainerdConfig contains configuration to customize containerd.
        # Corresponds to the JSON property `desiredContainerdConfig`
        # @return [Google::Apis::ContainerV1beta1::ContainerdConfig]
        attr_accessor :desired_containerd_config
      
        # ControlPlaneEgress defines the settings needed to enable control plane egress
        # control.
        # Corresponds to the JSON property `desiredControlPlaneEgress`
        # @return [Google::Apis::ContainerV1beta1::ControlPlaneEgress]
        attr_accessor :desired_control_plane_egress
      
        # Configuration for all of the cluster's control plane endpoints.
        # Corresponds to the JSON property `desiredControlPlaneEndpointsConfig`
        # @return [Google::Apis::ContainerV1beta1::ControlPlaneEndpointsConfig]
        attr_accessor :desired_control_plane_endpoints_config
      
        # Configuration for fine-grained cost allocation feature.
        # Corresponds to the JSON property `desiredCostManagementConfig`
        # @return [Google::Apis::ContainerV1beta1::CostManagementConfig]
        attr_accessor :desired_cost_management_config
      
        # Configuration of etcd encryption.
        # Corresponds to the JSON property `desiredDatabaseEncryption`
        # @return [Google::Apis::ContainerV1beta1::DatabaseEncryption]
        attr_accessor :desired_database_encryption
      
        # The desired datapath provider for the cluster.
        # Corresponds to the JSON property `desiredDatapathProvider`
        # @return [String]
        attr_accessor :desired_datapath_provider
      
        # Override the default setting of whether future created nodes have private IP
        # addresses only, namely NetworkConfig.default_enable_private_nodes
        # Corresponds to the JSON property `desiredDefaultEnablePrivateNodes`
        # @return [Boolean]
        attr_accessor :desired_default_enable_private_nodes
        alias_method :desired_default_enable_private_nodes?, :desired_default_enable_private_nodes
      
        # DefaultSnatStatus contains the desired state of whether default sNAT should be
        # disabled on the cluster.
        # Corresponds to the JSON property `desiredDefaultSnatStatus`
        # @return [Google::Apis::ContainerV1beta1::DefaultSnatStatus]
        attr_accessor :desired_default_snat_status
      
        # Enable/Disable L4 LB VPC firewall reconciliation for the cluster.
        # Corresponds to the JSON property `desiredDisableL4LbFirewallReconciliation`
        # @return [Boolean]
        attr_accessor :desired_disable_l4_lb_firewall_reconciliation
        alias_method :desired_disable_l4_lb_firewall_reconciliation?, :desired_disable_l4_lb_firewall_reconciliation
      
        # DNSConfig contains the desired set of options for configuring clusterDNS.
        # Corresponds to the JSON property `desiredDnsConfig`
        # @return [Google::Apis::ContainerV1beta1::DnsConfig]
        attr_accessor :desired_dns_config
      
        # Optional. The desired emulated version for the cluster.
        # Corresponds to the JSON property `desiredEmulatedVersion`
        # @return [String]
        attr_accessor :desired_emulated_version
      
        # Enable/Disable Cilium Clusterwide Network Policy for the cluster.
        # Corresponds to the JSON property `desiredEnableCiliumClusterwideNetworkPolicy`
        # @return [Boolean]
        attr_accessor :desired_enable_cilium_clusterwide_network_policy
        alias_method :desired_enable_cilium_clusterwide_network_policy?, :desired_enable_cilium_clusterwide_network_policy
      
        # Enable/Disable FQDN Network Policy for the cluster.
        # Corresponds to the JSON property `desiredEnableFqdnNetworkPolicy`
        # @return [Boolean]
        attr_accessor :desired_enable_fqdn_network_policy
        alias_method :desired_enable_fqdn_network_policy?, :desired_enable_fqdn_network_policy
      
        # Enable/Disable Multi-Networking for the cluster
        # Corresponds to the JSON property `desiredEnableMultiNetworking`
        # @return [Boolean]
        attr_accessor :desired_enable_multi_networking
        alias_method :desired_enable_multi_networking?, :desired_enable_multi_networking
      
        # Enable/Disable private endpoint for the cluster's master. Deprecated: Use
        # desired_control_plane_endpoints_config.ip_endpoints_config.
        # enable_public_endpoint instead. Note that the value of enable_public_endpoint
        # is reversed: if enable_private_endpoint is false, then enable_public_endpoint
        # will be true.
        # Corresponds to the JSON property `desiredEnablePrivateEndpoint`
        # @return [Boolean]
        attr_accessor :desired_enable_private_endpoint
        alias_method :desired_enable_private_endpoint?, :desired_enable_private_endpoint
      
        # DesiredEnterpriseConfig is a wrapper used for updating enterprise_config.
        # Deprecated: GKE Enterprise features are now available without an Enterprise
        # tier.
        # Corresponds to the JSON property `desiredEnterpriseConfig`
        # @return [Google::Apis::ContainerV1beta1::DesiredEnterpriseConfig]
        attr_accessor :desired_enterprise_config
      
        # Fleet is the fleet configuration for the cluster.
        # Corresponds to the JSON property `desiredFleet`
        # @return [Google::Apis::ContainerV1beta1::Fleet]
        attr_accessor :desired_fleet
      
        # GatewayAPIConfig contains the desired config of Gateway API on this cluster.
        # Corresponds to the JSON property `desiredGatewayApiConfig`
        # @return [Google::Apis::ContainerV1beta1::GatewayApiConfig]
        attr_accessor :desired_gateway_api_config
      
        # GcfsConfig contains configurations of Google Container File System.
        # Corresponds to the JSON property `desiredGcfsConfig`
        # @return [Google::Apis::ContainerV1beta1::GcfsConfig]
        attr_accessor :desired_gcfs_config
      
        # GranularNATConfig contains the configuration of Granular NAT for the cluster.
        # Corresponds to the JSON property `desiredGranularNatConfig`
        # @return [Google::Apis::ContainerV1beta1::GranularNatConfig]
        attr_accessor :desired_granular_nat_config
      
        # HostMaintenancePolicy contains the maintenance policy for the hosts on which
        # the GKE VMs run on.
        # Corresponds to the JSON property `desiredHostMaintenancePolicy`
        # @return [Google::Apis::ContainerV1beta1::HostMaintenancePolicy]
        attr_accessor :desired_host_maintenance_policy
      
        # IdentityServiceConfig is configuration for Identity Service which allows
        # customers to use external identity providers with the K8S API
        # Corresponds to the JSON property `desiredIdentityServiceConfig`
        # @return [Google::Apis::ContainerV1beta1::IdentityServiceConfig]
        attr_accessor :desired_identity_service_config
      
        # The desired name of the image to use for this node. This is used to create
        # clusters using a custom image.
        # Corresponds to the JSON property `desiredImage`
        # @return [String]
        attr_accessor :desired_image
      
        # The project containing the desired image to use for this node. This is used to
        # create clusters using a custom image.
        # Corresponds to the JSON property `desiredImageProject`
        # @return [String]
        attr_accessor :desired_image_project
      
        # The desired image type for the node pool. NOTE: Set the "desired_node_pool"
        # field as well.
        # Corresponds to the JSON property `desiredImageType`
        # @return [String]
        attr_accessor :desired_image_type
      
        # Specify the details of in-transit encryption. Now named inter-node transparent
        # encryption.
        # Corresponds to the JSON property `desiredInTransitEncryptionConfig`
        # @return [String]
        attr_accessor :desired_in_transit_encryption_config
      
        # IntraNodeVisibilityConfig contains the desired config of the intra-node
        # visibility on this cluster.
        # Corresponds to the JSON property `desiredIntraNodeVisibilityConfig`
        # @return [Google::Apis::ContainerV1beta1::IntraNodeVisibilityConfig]
        attr_accessor :desired_intra_node_visibility_config
      
        # Kubernetes open source beta apis enabled on the cluster.
        # Corresponds to the JSON property `desiredK8sBetaApis`
        # @return [Google::Apis::ContainerV1beta1::K8sBetaApiConfig]
        attr_accessor :desired_k8s_beta_apis
      
        # ILBSubsettingConfig contains the desired config of L4 Internal LoadBalancer
        # subsetting on this cluster.
        # Corresponds to the JSON property `desiredL4ilbSubsettingConfig`
        # @return [Google::Apis::ContainerV1beta1::IlbSubsettingConfig]
        attr_accessor :desired_l4ilb_subsetting_config
      
        # The desired list of Google Compute Engine [zones](https://cloud.google.com/
        # compute/docs/zones#available) in which the cluster's nodes should be located.
        # This list must always include the cluster's primary zone. Warning: changing
        # cluster locations will update the locations of all node pools and will result
        # in nodes being added and/or removed.
        # Corresponds to the JSON property `desiredLocations`
        # @return [Array<String>]
        attr_accessor :desired_locations
      
        # LoggingConfig is cluster logging configuration.
        # Corresponds to the JSON property `desiredLoggingConfig`
        # @return [Google::Apis::ContainerV1beta1::LoggingConfig]
        attr_accessor :desired_logging_config
      
        # The logging service the cluster should use to write logs. Currently available
        # options: * `logging.googleapis.com/kubernetes` - The Cloud Logging service
        # with a Kubernetes-native resource model * `logging.googleapis.com` - The
        # legacy Cloud Logging service (no longer available as of GKE 1.15). * `none` -
        # no logs will be exported from the cluster. If left as an empty string,`logging.
        # googleapis.com/kubernetes` will be used for GKE 1.14+ or `logging.googleapis.
        # com` for earlier versions.
        # Corresponds to the JSON property `desiredLoggingService`
        # @return [String]
        attr_accessor :desired_logging_service
      
        # ManagedMachineLearningDiagnosticsConfig is the configuration for the GKE
        # Managed Machine Learning Diagnostics pipeline.
        # Corresponds to the JSON property `desiredManagedMachineLearningDiagnosticsConfig`
        # @return [Google::Apis::ContainerV1beta1::ManagedMachineLearningDiagnosticsConfig]
        attr_accessor :desired_managed_machine_learning_diagnostics_config
      
        # ManagedOpenTelemetryConfig is the configuration for the GKE Managed
        # OpenTelemetry pipeline.
        # Corresponds to the JSON property `desiredManagedOpentelemetryConfig`
        # @return [Google::Apis::ContainerV1beta1::ManagedOpenTelemetryConfig]
        attr_accessor :desired_managed_opentelemetry_config
      
        # Master is the configuration for components on master.
        # Corresponds to the JSON property `desiredMaster`
        # @return [Google::Apis::ContainerV1beta1::Master]
        attr_accessor :desired_master
      
        # Configuration options for the master authorized networks feature. Enabled
        # master authorized networks will disallow all external traffic to access
        # Kubernetes master through HTTPS except traffic from the given CIDR blocks,
        # Google Compute Engine Public IPs and Google Prod IPs.
        # Corresponds to the JSON property `desiredMasterAuthorizedNetworksConfig`
        # @return [Google::Apis::ContainerV1beta1::MasterAuthorizedNetworksConfig]
        attr_accessor :desired_master_authorized_networks_config
      
        # The Kubernetes version to change the master to. The only valid value is the
        # latest supported version. Users may specify either explicit versions offered
        # by Kubernetes Engine or version aliases, which have the following behavior: - "
        # latest": picks the highest valid Kubernetes version - "1.X": picks the highest
        # valid patch+gke.N patch in the 1.X version - "1.X.Y": picks the highest valid
        # gke.N patch in the 1.X.Y version - "1.X.Y-gke.N": picks an explicit Kubernetes
        # version - "-": picks the default Kubernetes version
        # Corresponds to the JSON property `desiredMasterVersion`
        # @return [String]
        attr_accessor :desired_master_version
      
        # Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
        # Corresponds to the JSON property `desiredMeshCertificates`
        # @return [Google::Apis::ContainerV1beta1::MeshCertificates]
        attr_accessor :desired_mesh_certificates
      
        # MonitoringConfig is cluster monitoring configuration.
        # Corresponds to the JSON property `desiredMonitoringConfig`
        # @return [Google::Apis::ContainerV1beta1::MonitoringConfig]
        attr_accessor :desired_monitoring_config
      
        # The monitoring service the cluster should use to write metrics. Currently
        # available options: * `monitoring.googleapis.com/kubernetes` - The Cloud
        # Monitoring service with a Kubernetes-native resource model * `monitoring.
        # googleapis.com` - The legacy Cloud Monitoring service (no longer available as
        # of GKE 1.15). * `none` - No metrics will be exported from the cluster. If left
        # as an empty string,`monitoring.googleapis.com/kubernetes` will be used for GKE
        # 1.14+ or `monitoring.googleapis.com` for earlier versions.
        # Corresponds to the JSON property `desiredMonitoringService`
        # @return [String]
        attr_accessor :desired_monitoring_service
      
        # Configuration of all network bandwidth tiers
        # Corresponds to the JSON property `desiredNetworkPerformanceConfig`
        # @return [Google::Apis::ContainerV1beta1::ClusterNetworkPerformanceConfig]
        attr_accessor :desired_network_performance_config
      
        # Optional. The desired network suite tier for the cluster.
        # Corresponds to the JSON property `desiredNetworkSuite`
        # @return [String]
        attr_accessor :desired_network_suite
      
        # NetworkTierConfig contains network tier information.
        # Corresponds to the JSON property `desiredNetworkTierConfig`
        # @return [Google::Apis::ContainerV1beta1::NetworkTierConfig]
        attr_accessor :desired_network_tier_config
      
        # NodeCreationConfig defines the settings of node creation mode.
        # Corresponds to the JSON property `desiredNodeCreationConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeCreationConfig]
        attr_accessor :desired_node_creation_config
      
        # Node kubelet configs.
        # Corresponds to the JSON property `desiredNodeKubeletConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeKubeletConfig]
        attr_accessor :desired_node_kubelet_config
      
        # Node kubelet configs.
        # Corresponds to the JSON property `desiredNodePoolAutoConfigKubeletConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeKubeletConfig]
        attr_accessor :desired_node_pool_auto_config_kubelet_config
      
        # Parameters that can be configured on Linux nodes.
        # Corresponds to the JSON property `desiredNodePoolAutoConfigLinuxNodeConfig`
        # @return [Google::Apis::ContainerV1beta1::LinuxNodeConfig]
        attr_accessor :desired_node_pool_auto_config_linux_node_config
      
        # Collection of Compute Engine network tags that can be applied to a node's
        # underlying VM instance. (See `tags` field in [`NodeConfig`](/kubernetes-engine/
        # docs/reference/rest/v1/NodeConfig)).
        # Corresponds to the JSON property `desiredNodePoolAutoConfigNetworkTags`
        # @return [Google::Apis::ContainerV1beta1::NetworkTags]
        attr_accessor :desired_node_pool_auto_config_network_tags
      
        # A map of resource manager tag keys and values to be attached to the nodes for
        # managing Compute Engine firewalls using Network Firewall Policies. Tags must
        # be according to specifications in https://cloud.google.com/vpc/docs/tags-
        # firewalls-overview#specifications. A maximum of 5 tag key-value pairs can be
        # specified. Existing tags will be replaced with new values.
        # Corresponds to the JSON property `desiredNodePoolAutoConfigResourceManagerTags`
        # @return [Google::Apis::ContainerV1beta1::ResourceManagerTags]
        attr_accessor :desired_node_pool_auto_config_resource_manager_tags
      
        # NodePoolAutoscaling contains information required by cluster autoscaler to
        # adjust the size of the node pool to the current cluster usage.
        # Corresponds to the JSON property `desiredNodePoolAutoscaling`
        # @return [Google::Apis::ContainerV1beta1::NodePoolAutoscaling]
        attr_accessor :desired_node_pool_autoscaling
      
        # The node pool to be upgraded. This field is mandatory if "desired_node_version"
        # , "desired_image_family", "desired_node_pool_autoscaling", or "
        # desired_workload_metadata_config" is specified and there is more than one node
        # pool on the cluster.
        # Corresponds to the JSON property `desiredNodePoolId`
        # @return [String]
        attr_accessor :desired_node_pool_id
      
        # NodePoolLoggingConfig specifies logging configuration for node pools.
        # Corresponds to the JSON property `desiredNodePoolLoggingConfig`
        # @return [Google::Apis::ContainerV1beta1::NodePoolLoggingConfig]
        attr_accessor :desired_node_pool_logging_config
      
        # NodePoolUpgradeConcurrencyConfig is the configuration for the node pool auto
        # upgrade concurrency.
        # Corresponds to the JSON property `desiredNodePoolUpgradeConcurrencyConfig`
        # @return [Google::Apis::ContainerV1beta1::NodePoolUpgradeConcurrencyConfig]
        attr_accessor :desired_node_pool_upgrade_concurrency_config
      
        # The Kubernetes version to change the nodes to (typically an upgrade). Users
        # may specify either explicit versions offered by Kubernetes Engine or version
        # aliases, which have the following behavior: - "latest": picks the highest
        # valid Kubernetes version - "1.X": picks the highest valid patch+gke.N patch in
        # the 1.X version - "1.X.Y": picks the highest valid gke.N patch in the 1.X.Y
        # version - "1.X.Y-gke.N": picks an explicit Kubernetes version - "-": picks the
        # Kubernetes master version
        # Corresponds to the JSON property `desiredNodeVersion`
        # @return [String]
        attr_accessor :desired_node_version
      
        # NotificationConfig is the configuration of notifications.
        # Corresponds to the JSON property `desiredNotificationConfig`
        # @return [Google::Apis::ContainerV1beta1::NotificationConfig]
        attr_accessor :desired_notification_config
      
        # ParentProductConfig is the configuration of the parent product of the cluster.
        # This field is used by Google internal products that are built on top of a GKE
        # cluster and take the ownership of the cluster.
        # Corresponds to the JSON property `desiredParentProductConfig`
        # @return [Google::Apis::ContainerV1beta1::ParentProductConfig]
        attr_accessor :desired_parent_product_config
      
        # PodAutoscaling is used for configuration of parameters for workload
        # autoscaling.
        # Corresponds to the JSON property `desiredPodAutoscaling`
        # @return [Google::Apis::ContainerV1beta1::PodAutoscaling]
        attr_accessor :desired_pod_autoscaling
      
        # Configuration for the PodSecurityPolicy feature.
        # Corresponds to the JSON property `desiredPodSecurityPolicyConfig`
        # @return [Google::Apis::ContainerV1beta1::PodSecurityPolicyConfig]
        attr_accessor :desired_pod_security_policy_config
      
        # Configuration options for private clusters.
        # Corresponds to the JSON property `desiredPrivateClusterConfig`
        # @return [Google::Apis::ContainerV1beta1::PrivateClusterConfig]
        attr_accessor :desired_private_cluster_config
      
        # The desired state of IPv6 connectivity to Google Services.
        # Corresponds to the JSON property `desiredPrivateIpv6GoogleAccess`
        # @return [String]
        attr_accessor :desired_private_ipv6_google_access
      
        # PrivilegedAdmissionConfig stores the list of authorized allowlist paths for
        # the cluster.
        # Corresponds to the JSON property `desiredPrivilegedAdmissionConfig`
        # @return [Google::Apis::ContainerV1beta1::PrivilegedAdmissionConfig]
        attr_accessor :desired_privileged_admission_config
      
        # ProtectConfig defines the flags needed to enable/disable features for the
        # Protect API.
        # Corresponds to the JSON property `desiredProtectConfig`
        # @return [Google::Apis::ContainerV1beta1::ProtectConfig]
        attr_accessor :desired_protect_config
      
        # RBACBindingConfig allows user to restrict ClusterRoleBindings an RoleBindings
        # that can be created.
        # Corresponds to the JSON property `desiredRbacBindingConfig`
        # @return [Google::Apis::ContainerV1beta1::RbacBindingConfig]
        attr_accessor :desired_rbac_binding_config
      
        # ReleaseChannel indicates which release channel a cluster is subscribed to.
        # Release channels are arranged in order of risk. When a cluster is subscribed
        # to a release channel, Google maintains both the master version and the node
        # version. Node auto-upgrade defaults to true and cannot be disabled.
        # Corresponds to the JSON property `desiredReleaseChannel`
        # @return [Google::Apis::ContainerV1beta1::ReleaseChannel]
        attr_accessor :desired_release_channel
      
        # Configuration for exporting cluster resource usages.
        # Corresponds to the JSON property `desiredResourceUsageExportConfig`
        # @return [Google::Apis::ContainerV1beta1::ResourceUsageExportConfig]
        attr_accessor :desired_resource_usage_export_config
      
        # RollbackSafeUpgrade is the configuration for the rollback safe upgrade.
        # Corresponds to the JSON property `desiredRollbackSafeUpgrade`
        # @return [Google::Apis::ContainerV1beta1::RollbackSafeUpgrade]
        attr_accessor :desired_rollback_safe_upgrade
      
        # Configuration for scheduled upgrades on the cluster.
        # Corresponds to the JSON property `desiredScheduleUpgradeConfig`
        # @return [Google::Apis::ContainerV1beta1::ScheduleUpgradeConfig]
        attr_accessor :desired_schedule_upgrade_config
      
        # SecretManagerConfig is config for secret manager enablement.
        # Corresponds to the JSON property `desiredSecretManagerConfig`
        # @return [Google::Apis::ContainerV1beta1::SecretManagerConfig]
        attr_accessor :desired_secret_manager_config
      
        # Configuration for sync Secret Manager secrets as k8s secrets.
        # Corresponds to the JSON property `desiredSecretSyncConfig`
        # @return [Google::Apis::ContainerV1beta1::SecretSyncConfig]
        attr_accessor :desired_secret_sync_config
      
        # SecurityPostureConfig defines the flags needed to enable/disable features for
        # the Security Posture API.
        # Corresponds to the JSON property `desiredSecurityPostureConfig`
        # @return [Google::Apis::ContainerV1beta1::SecurityPostureConfig]
        attr_accessor :desired_security_posture_config
      
        # Config to block services with externalIPs field.
        # Corresponds to the JSON property `desiredServiceExternalIpsConfig`
        # @return [Google::Apis::ContainerV1beta1::ServiceExternalIPsConfig]
        attr_accessor :desired_service_external_ips_config
      
        # Configuration of Shielded Nodes feature.
        # Corresponds to the JSON property `desiredShieldedNodes`
        # @return [Google::Apis::ContainerV1beta1::ShieldedNodes]
        attr_accessor :desired_shielded_nodes
      
        # The desired stack type of the cluster. If a stack type is provided and does
        # not match the current stack type of the cluster, update will attempt to change
        # the stack type to the new type.
        # Corresponds to the JSON property `desiredStackType`
        # @return [String]
        attr_accessor :desired_stack_type
      
        # Optional. The desired target node version for the cluster.
        # Corresponds to the JSON property `desiredTargetNodeVersion`
        # @return [String]
        attr_accessor :desired_target_node_version
      
        # Configuration for Cloud TPU. This message is deprecated due to the deprecation
        # of 2VM TPU. The end of life date for 2VM TPU is 2025-04-25.
        # Corresponds to the JSON property `desiredTpuConfig`
        # @return [Google::Apis::ContainerV1beta1::TpuConfig]
        attr_accessor :desired_tpu_config
      
        # UserManagedKeysConfig holds the resource address to Keys which are used for
        # signing certs and token that are used for communication within cluster.
        # Corresponds to the JSON property `desiredUserManagedKeysConfig`
        # @return [Google::Apis::ContainerV1beta1::UserManagedKeysConfig]
        attr_accessor :desired_user_managed_keys_config
      
        # VerticalPodAutoscaling contains global, per-cluster information required by
        # Vertical Pod Autoscaler to automatically adjust the resources of pods
        # controlled by it.
        # Corresponds to the JSON property `desiredVerticalPodAutoscaling`
        # @return [Google::Apis::ContainerV1beta1::VerticalPodAutoscaling]
        attr_accessor :desired_vertical_pod_autoscaling
      
        # Configuration for direct-path (via ALTS) with workload identity. This feature
        # is not officially supported for external customers in Kubernetes Engine when
        # using Workload Identity.
        # Corresponds to the JSON property `desiredWorkloadAltsConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadAltsConfig]
        attr_accessor :desired_workload_alts_config
      
        # Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
        # Corresponds to the JSON property `desiredWorkloadCertificates`
        # @return [Google::Apis::ContainerV1beta1::WorkloadCertificates]
        attr_accessor :desired_workload_certificates
      
        # Configuration for the use of Kubernetes Service Accounts in IAM policies.
        # Corresponds to the JSON property `desiredWorkloadIdentityConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadIdentityConfig]
        attr_accessor :desired_workload_identity_config
      
        # Kubernetes open source beta apis enabled on the cluster.
        # Corresponds to the JSON property `enableK8sBetaApis`
        # @return [Google::Apis::ContainerV1beta1::K8sBetaApiConfig]
        attr_accessor :enable_k8s_beta_apis
      
        # The current etag of the cluster. If an etag is provided and does not match the
        # current etag of the cluster, update will be blocked and an ABORTED error will
        # be returned.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # GkeAutoUpgradeConfig is the configuration for GKE auto upgrades.
        # Corresponds to the JSON property `gkeAutoUpgradeConfig`
        # @return [Google::Apis::ContainerV1beta1::GkeAutoUpgradeConfig]
        attr_accessor :gke_auto_upgrade_config
      
        # Configuration options for private clusters.
        # Corresponds to the JSON property `privateClusterConfig`
        # @return [Google::Apis::ContainerV1beta1::PrivateClusterConfig]
        attr_accessor :private_cluster_config
      
        # AdditionalPodRangesConfig is the configuration for additional pod secondary
        # ranges supporting the ClusterUpdate message.
        # Corresponds to the JSON property `removedAdditionalPodRangesConfig`
        # @return [Google::Apis::ContainerV1beta1::AdditionalPodRangesConfig]
        attr_accessor :removed_additional_pod_ranges_config
      
        # UserManagedKeysConfig holds the resource address to Keys which are used for
        # signing certs and token that are used for communication within cluster.
        # Corresponds to the JSON property `userManagedKeysConfig`
        # @return [Google::Apis::ContainerV1beta1::UserManagedKeysConfig]
        attr_accessor :user_managed_keys_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @additional_pod_ranges_config = args[:additional_pod_ranges_config] if args.key?(:additional_pod_ranges_config)
          @desired_additional_ip_ranges_config = args[:desired_additional_ip_ranges_config] if args.key?(:desired_additional_ip_ranges_config)
          @desired_addons_config = args[:desired_addons_config] if args.key?(:desired_addons_config)
          @desired_ambient_networking_config = args[:desired_ambient_networking_config] if args.key?(:desired_ambient_networking_config)
          @desired_anonymous_authentication_config = args[:desired_anonymous_authentication_config] if args.key?(:desired_anonymous_authentication_config)
          @desired_authenticator_groups_config = args[:desired_authenticator_groups_config] if args.key?(:desired_authenticator_groups_config)
          @desired_auto_ipam_config = args[:desired_auto_ipam_config] if args.key?(:desired_auto_ipam_config)
          @desired_autopilot_cluster_policy_config = args[:desired_autopilot_cluster_policy_config] if args.key?(:desired_autopilot_cluster_policy_config)
          @desired_autopilot_workload_policy_config = args[:desired_autopilot_workload_policy_config] if args.key?(:desired_autopilot_workload_policy_config)
          @desired_binary_authorization = args[:desired_binary_authorization] if args.key?(:desired_binary_authorization)
          @desired_cluster_autoscaling = args[:desired_cluster_autoscaling] if args.key?(:desired_cluster_autoscaling)
          @desired_cluster_telemetry = args[:desired_cluster_telemetry] if args.key?(:desired_cluster_telemetry)
          @desired_compliance_posture_config = args[:desired_compliance_posture_config] if args.key?(:desired_compliance_posture_config)
          @desired_containerd_config = args[:desired_containerd_config] if args.key?(:desired_containerd_config)
          @desired_control_plane_egress = args[:desired_control_plane_egress] if args.key?(:desired_control_plane_egress)
          @desired_control_plane_endpoints_config = args[:desired_control_plane_endpoints_config] if args.key?(:desired_control_plane_endpoints_config)
          @desired_cost_management_config = args[:desired_cost_management_config] if args.key?(:desired_cost_management_config)
          @desired_database_encryption = args[:desired_database_encryption] if args.key?(:desired_database_encryption)
          @desired_datapath_provider = args[:desired_datapath_provider] if args.key?(:desired_datapath_provider)
          @desired_default_enable_private_nodes = args[:desired_default_enable_private_nodes] if args.key?(:desired_default_enable_private_nodes)
          @desired_default_snat_status = args[:desired_default_snat_status] if args.key?(:desired_default_snat_status)
          @desired_disable_l4_lb_firewall_reconciliation = args[:desired_disable_l4_lb_firewall_reconciliation] if args.key?(:desired_disable_l4_lb_firewall_reconciliation)
          @desired_dns_config = args[:desired_dns_config] if args.key?(:desired_dns_config)
          @desired_emulated_version = args[:desired_emulated_version] if args.key?(:desired_emulated_version)
          @desired_enable_cilium_clusterwide_network_policy = args[:desired_enable_cilium_clusterwide_network_policy] if args.key?(:desired_enable_cilium_clusterwide_network_policy)
          @desired_enable_fqdn_network_policy = args[:desired_enable_fqdn_network_policy] if args.key?(:desired_enable_fqdn_network_policy)
          @desired_enable_multi_networking = args[:desired_enable_multi_networking] if args.key?(:desired_enable_multi_networking)
          @desired_enable_private_endpoint = args[:desired_enable_private_endpoint] if args.key?(:desired_enable_private_endpoint)
          @desired_enterprise_config = args[:desired_enterprise_config] if args.key?(:desired_enterprise_config)
          @desired_fleet = args[:desired_fleet] if args.key?(:desired_fleet)
          @desired_gateway_api_config = args[:desired_gateway_api_config] if args.key?(:desired_gateway_api_config)
          @desired_gcfs_config = args[:desired_gcfs_config] if args.key?(:desired_gcfs_config)
          @desired_granular_nat_config = args[:desired_granular_nat_config] if args.key?(:desired_granular_nat_config)
          @desired_host_maintenance_policy = args[:desired_host_maintenance_policy] if args.key?(:desired_host_maintenance_policy)
          @desired_identity_service_config = args[:desired_identity_service_config] if args.key?(:desired_identity_service_config)
          @desired_image = args[:desired_image] if args.key?(:desired_image)
          @desired_image_project = args[:desired_image_project] if args.key?(:desired_image_project)
          @desired_image_type = args[:desired_image_type] if args.key?(:desired_image_type)
          @desired_in_transit_encryption_config = args[:desired_in_transit_encryption_config] if args.key?(:desired_in_transit_encryption_config)
          @desired_intra_node_visibility_config = args[:desired_intra_node_visibility_config] if args.key?(:desired_intra_node_visibility_config)
          @desired_k8s_beta_apis = args[:desired_k8s_beta_apis] if args.key?(:desired_k8s_beta_apis)
          @desired_l4ilb_subsetting_config = args[:desired_l4ilb_subsetting_config] if args.key?(:desired_l4ilb_subsetting_config)
          @desired_locations = args[:desired_locations] if args.key?(:desired_locations)
          @desired_logging_config = args[:desired_logging_config] if args.key?(:desired_logging_config)
          @desired_logging_service = args[:desired_logging_service] if args.key?(:desired_logging_service)
          @desired_managed_machine_learning_diagnostics_config = args[:desired_managed_machine_learning_diagnostics_config] if args.key?(:desired_managed_machine_learning_diagnostics_config)
          @desired_managed_opentelemetry_config = args[:desired_managed_opentelemetry_config] if args.key?(:desired_managed_opentelemetry_config)
          @desired_master = args[:desired_master] if args.key?(:desired_master)
          @desired_master_authorized_networks_config = args[:desired_master_authorized_networks_config] if args.key?(:desired_master_authorized_networks_config)
          @desired_master_version = args[:desired_master_version] if args.key?(:desired_master_version)
          @desired_mesh_certificates = args[:desired_mesh_certificates] if args.key?(:desired_mesh_certificates)
          @desired_monitoring_config = args[:desired_monitoring_config] if args.key?(:desired_monitoring_config)
          @desired_monitoring_service = args[:desired_monitoring_service] if args.key?(:desired_monitoring_service)
          @desired_network_performance_config = args[:desired_network_performance_config] if args.key?(:desired_network_performance_config)
          @desired_network_suite = args[:desired_network_suite] if args.key?(:desired_network_suite)
          @desired_network_tier_config = args[:desired_network_tier_config] if args.key?(:desired_network_tier_config)
          @desired_node_creation_config = args[:desired_node_creation_config] if args.key?(:desired_node_creation_config)
          @desired_node_kubelet_config = args[:desired_node_kubelet_config] if args.key?(:desired_node_kubelet_config)
          @desired_node_pool_auto_config_kubelet_config = args[:desired_node_pool_auto_config_kubelet_config] if args.key?(:desired_node_pool_auto_config_kubelet_config)
          @desired_node_pool_auto_config_linux_node_config = args[:desired_node_pool_auto_config_linux_node_config] if args.key?(:desired_node_pool_auto_config_linux_node_config)
          @desired_node_pool_auto_config_network_tags = args[:desired_node_pool_auto_config_network_tags] if args.key?(:desired_node_pool_auto_config_network_tags)
          @desired_node_pool_auto_config_resource_manager_tags = args[:desired_node_pool_auto_config_resource_manager_tags] if args.key?(:desired_node_pool_auto_config_resource_manager_tags)
          @desired_node_pool_autoscaling = args[:desired_node_pool_autoscaling] if args.key?(:desired_node_pool_autoscaling)
          @desired_node_pool_id = args[:desired_node_pool_id] if args.key?(:desired_node_pool_id)
          @desired_node_pool_logging_config = args[:desired_node_pool_logging_config] if args.key?(:desired_node_pool_logging_config)
          @desired_node_pool_upgrade_concurrency_config = args[:desired_node_pool_upgrade_concurrency_config] if args.key?(:desired_node_pool_upgrade_concurrency_config)
          @desired_node_version = args[:desired_node_version] if args.key?(:desired_node_version)
          @desired_notification_config = args[:desired_notification_config] if args.key?(:desired_notification_config)
          @desired_parent_product_config = args[:desired_parent_product_config] if args.key?(:desired_parent_product_config)
          @desired_pod_autoscaling = args[:desired_pod_autoscaling] if args.key?(:desired_pod_autoscaling)
          @desired_pod_security_policy_config = args[:desired_pod_security_policy_config] if args.key?(:desired_pod_security_policy_config)
          @desired_private_cluster_config = args[:desired_private_cluster_config] if args.key?(:desired_private_cluster_config)
          @desired_private_ipv6_google_access = args[:desired_private_ipv6_google_access] if args.key?(:desired_private_ipv6_google_access)
          @desired_privileged_admission_config = args[:desired_privileged_admission_config] if args.key?(:desired_privileged_admission_config)
          @desired_protect_config = args[:desired_protect_config] if args.key?(:desired_protect_config)
          @desired_rbac_binding_config = args[:desired_rbac_binding_config] if args.key?(:desired_rbac_binding_config)
          @desired_release_channel = args[:desired_release_channel] if args.key?(:desired_release_channel)
          @desired_resource_usage_export_config = args[:desired_resource_usage_export_config] if args.key?(:desired_resource_usage_export_config)
          @desired_rollback_safe_upgrade = args[:desired_rollback_safe_upgrade] if args.key?(:desired_rollback_safe_upgrade)
          @desired_schedule_upgrade_config = args[:desired_schedule_upgrade_config] if args.key?(:desired_schedule_upgrade_config)
          @desired_secret_manager_config = args[:desired_secret_manager_config] if args.key?(:desired_secret_manager_config)
          @desired_secret_sync_config = args[:desired_secret_sync_config] if args.key?(:desired_secret_sync_config)
          @desired_security_posture_config = args[:desired_security_posture_config] if args.key?(:desired_security_posture_config)
          @desired_service_external_ips_config = args[:desired_service_external_ips_config] if args.key?(:desired_service_external_ips_config)
          @desired_shielded_nodes = args[:desired_shielded_nodes] if args.key?(:desired_shielded_nodes)
          @desired_stack_type = args[:desired_stack_type] if args.key?(:desired_stack_type)
          @desired_target_node_version = args[:desired_target_node_version] if args.key?(:desired_target_node_version)
          @desired_tpu_config = args[:desired_tpu_config] if args.key?(:desired_tpu_config)
          @desired_user_managed_keys_config = args[:desired_user_managed_keys_config] if args.key?(:desired_user_managed_keys_config)
          @desired_vertical_pod_autoscaling = args[:desired_vertical_pod_autoscaling] if args.key?(:desired_vertical_pod_autoscaling)
          @desired_workload_alts_config = args[:desired_workload_alts_config] if args.key?(:desired_workload_alts_config)
          @desired_workload_certificates = args[:desired_workload_certificates] if args.key?(:desired_workload_certificates)
          @desired_workload_identity_config = args[:desired_workload_identity_config] if args.key?(:desired_workload_identity_config)
          @enable_k8s_beta_apis = args[:enable_k8s_beta_apis] if args.key?(:enable_k8s_beta_apis)
          @etag = args[:etag] if args.key?(:etag)
          @gke_auto_upgrade_config = args[:gke_auto_upgrade_config] if args.key?(:gke_auto_upgrade_config)
          @private_cluster_config = args[:private_cluster_config] if args.key?(:private_cluster_config)
          @removed_additional_pod_ranges_config = args[:removed_additional_pod_ranges_config] if args.key?(:removed_additional_pod_ranges_config)
          @user_managed_keys_config = args[:user_managed_keys_config] if args.key?(:user_managed_keys_config)
        end
      end
      
      # ClusterUpgradeInfo contains the upgrade information of a cluster.
      class ClusterUpgradeInfo
        include Google::Apis::Core::Hashable
      
        # The auto upgrade status.
        # Corresponds to the JSON property `autoUpgradeStatus`
        # @return [Array<String>]
        attr_accessor :auto_upgrade_status
      
        # The cluster's current minor version's end of extended support timestamp.
        # Corresponds to the JSON property `endOfExtendedSupportTimestamp`
        # @return [String]
        attr_accessor :end_of_extended_support_timestamp
      
        # The cluster's current minor version's end of standard support timestamp.
        # Corresponds to the JSON property `endOfStandardSupportTimestamp`
        # @return [String]
        attr_accessor :end_of_standard_support_timestamp
      
        # minor_target_version indicates the target version for minor upgrade.
        # Corresponds to the JSON property `minorTargetVersion`
        # @return [String]
        attr_accessor :minor_target_version
      
        # patch_target_version indicates the target version for patch upgrade.
        # Corresponds to the JSON property `patchTargetVersion`
        # @return [String]
        attr_accessor :patch_target_version
      
        # The auto upgrade paused reason.
        # Corresponds to the JSON property `pausedReason`
        # @return [Array<String>]
        attr_accessor :paused_reason
      
        # RollbackSafeUpgradeStatus contains the rollback-safe upgrade status of a
        # cluster.
        # Corresponds to the JSON property `rollbackSafeUpgradeStatus`
        # @return [Google::Apis::ContainerV1beta1::RollbackSafeUpgradeStatus]
        attr_accessor :rollback_safe_upgrade_status
      
        # The list of past auto upgrades.
        # Corresponds to the JSON property `upgradeDetails`
        # @return [Array<Google::Apis::ContainerV1beta1::UpgradeDetails>]
        attr_accessor :upgrade_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_upgrade_status = args[:auto_upgrade_status] if args.key?(:auto_upgrade_status)
          @end_of_extended_support_timestamp = args[:end_of_extended_support_timestamp] if args.key?(:end_of_extended_support_timestamp)
          @end_of_standard_support_timestamp = args[:end_of_standard_support_timestamp] if args.key?(:end_of_standard_support_timestamp)
          @minor_target_version = args[:minor_target_version] if args.key?(:minor_target_version)
          @patch_target_version = args[:patch_target_version] if args.key?(:patch_target_version)
          @paused_reason = args[:paused_reason] if args.key?(:paused_reason)
          @rollback_safe_upgrade_status = args[:rollback_safe_upgrade_status] if args.key?(:rollback_safe_upgrade_status)
          @upgrade_details = args[:upgrade_details] if args.key?(:upgrade_details)
        end
      end
      
      # CompatibilityStatus is the status regarding the control plane's compatibility.
      class CompatibilityStatus
        include Google::Apis::Core::Hashable
      
        # Output only. The GKE version that the cluster can be safely downgraded to if
        # the cluster is emulating the previous minor version. It is usually the cluster'
        # s previous version before a minor version upgrade.
        # Corresponds to the JSON property `downgradableVersion`
        # @return [String]
        attr_accessor :downgradable_version
      
        # Output only. Last time the control plane became available after a minor
        # version binary upgrade with emulated version set. It indicates the last time
        # the cluster entered the rollback safe mode.
        # Corresponds to the JSON property `emulatedVersionTime`
        # @return [String]
        attr_accessor :emulated_version_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @downgradable_version = args[:downgradable_version] if args.key?(:downgradable_version)
          @emulated_version_time = args[:emulated_version_time] if args.key?(:emulated_version_time)
        end
      end
      
      # CompleteControlPlaneUpgradeRequest sets the name of target cluster to complete
      # upgrade.
      class CompleteControlPlaneUpgradeRequest
        include Google::Apis::Core::Hashable
      
        # API request version that initiates this operation.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # CompleteIPRotationRequest moves the cluster master back into single-IP mode.
      class CompleteIpRotationRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster. This field has been deprecated and
        # replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster name) of the cluster to complete IP
        # rotation. Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # CompleteNodePoolUpgradeRequest sets the name of target node pool to complete
      # upgrade.
      class CompleteNodePoolUpgradeRequest
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # Deprecated: Compliance Posture is no longer supported. For more details, see
      # https://cloud.google.com/kubernetes-engine/docs/deprecations/posture-
      # management-deprecation. CompliancePostureConfig defines the settings needed to
      # enable/disable features for the Compliance Posture.
      class CompliancePostureConfig
        include Google::Apis::Core::Hashable
      
        # List of enabled compliance standards.
        # Corresponds to the JSON property `complianceStandards`
        # @return [Array<Google::Apis::ContainerV1beta1::ComplianceStandard>]
        attr_accessor :compliance_standards
      
        # Defines the enablement mode for Compliance Posture.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @compliance_standards = args[:compliance_standards] if args.key?(:compliance_standards)
          @mode = args[:mode] if args.key?(:mode)
        end
      end
      
      # Defines the details of a compliance standard.
      class ComplianceStandard
        include Google::Apis::Core::Hashable
      
        # Name of the compliance standard.
        # Corresponds to the JSON property `standard`
        # @return [String]
        attr_accessor :standard
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @standard = args[:standard] if args.key?(:standard)
        end
      end
      
      # ConfidentialNodes is configuration for the confidential nodes feature, which
      # makes nodes run on confidential VMs.
      class ConfidentialNodes
        include Google::Apis::Core::Hashable
      
        # Defines the type of technology used by the confidential node.
        # Corresponds to the JSON property `confidentialInstanceType`
        # @return [String]
        attr_accessor :confidential_instance_type
      
        # Whether Confidential Nodes feature is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @confidential_instance_type = args[:confidential_instance_type] if args.key?(:confidential_instance_type)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration options for the Config Connector add-on.
      class ConfigConnectorConfig
        include Google::Apis::Core::Hashable
      
        # Whether Cloud Connector is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Parameters for controlling consumption metering.
      class ConsumptionMeteringConfig
        include Google::Apis::Core::Hashable
      
        # Whether to enable consumption metering for this cluster. If enabled, a second
        # BigQuery table will be created to hold resource consumption records.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # ContainerdConfig contains configuration to customize containerd.
      class ContainerdConfig
        include Google::Apis::Core::Hashable
      
        # PrivateRegistryAccessConfig contains access configuration for private
        # container registries.
        # Corresponds to the JSON property `privateRegistryAccessConfig`
        # @return [Google::Apis::ContainerV1beta1::PrivateRegistryAccessConfig]
        attr_accessor :private_registry_access_config
      
        # RegistryHostConfig configures containerd registry host configuration. Each
        # registry_hosts represents a hosts.toml file. At most 25 registry_hosts are
        # allowed.
        # Corresponds to the JSON property `registryHosts`
        # @return [Array<Google::Apis::ContainerV1beta1::RegistryHostConfig>]
        attr_accessor :registry_hosts
      
        # Defines writable cgroups configuration.
        # Corresponds to the JSON property `writableCgroups`
        # @return [Google::Apis::ContainerV1beta1::WritableCgroups]
        attr_accessor :writable_cgroups
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @private_registry_access_config = args[:private_registry_access_config] if args.key?(:private_registry_access_config)
          @registry_hosts = args[:registry_hosts] if args.key?(:registry_hosts)
          @writable_cgroups = args[:writable_cgroups] if args.key?(:writable_cgroups)
        end
      end
      
      # ControlPlaneEgress defines the settings needed to enable control plane egress
      # control.
      class ControlPlaneEgress
        include Google::Apis::Core::Hashable
      
        # Defines the mode of control plane egress.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mode = args[:mode] if args.key?(:mode)
        end
      end
      
      # Configuration for all of the cluster's control plane endpoints.
      class ControlPlaneEndpointsConfig
        include Google::Apis::Core::Hashable
      
        # Describes the configuration of a DNS endpoint.
        # Corresponds to the JSON property `dnsEndpointConfig`
        # @return [Google::Apis::ContainerV1beta1::DnsEndpointConfig]
        attr_accessor :dns_endpoint_config
      
        # IP endpoints configuration.
        # Corresponds to the JSON property `ipEndpointsConfig`
        # @return [Google::Apis::ContainerV1beta1::IpEndpointsConfig]
        attr_accessor :ip_endpoints_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dns_endpoint_config = args[:dns_endpoint_config] if args.key?(:dns_endpoint_config)
          @ip_endpoints_config = args[:ip_endpoints_config] if args.key?(:ip_endpoints_config)
        end
      end
      
      # Configuration for fine-grained cost allocation feature.
      class CostManagementConfig
        include Google::Apis::Core::Hashable
      
        # Whether the feature is enabled or not.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Contains config to modify node-level parameters for container restart behavior.
      class CrashLoopBackOffConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The maximum duration the backoff delay can accrue to for container
        # restarts, minimum 1 second, maximum 300 seconds. If not set, defaults to the
        # internal crashloopbackoff maximum. The string must be a sequence of decimal
        # numbers, each with optional fraction and a unit suffix, such as "300ms". Valid
        # time units are "ns", "us" (or "µs"), "ms", "s", "m", "h". See https://
        # kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#configurable-
        # container-restart-delay for more details.
        # Corresponds to the JSON property `maxContainerRestartPeriod`
        # @return [String]
        attr_accessor :max_container_restart_period
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_container_restart_period = args[:max_container_restart_period] if args.key?(:max_container_restart_period)
        end
      end
      
      # CreateClusterRequest creates a cluster.
      class CreateClusterRequest
        include Google::Apis::Core::Hashable
      
        # A Google Kubernetes Engine cluster.
        # Corresponds to the JSON property `cluster`
        # @return [Google::Apis::ContainerV1beta1::Cluster]
        attr_accessor :cluster
      
        # The parent (project and location) where the cluster will be created. Specified
        # in the format `projects/*/locations/*`.
        # Corresponds to the JSON property `parent`
        # @return [String]
        attr_accessor :parent
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the parent field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the parent field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster = args[:cluster] if args.key?(:cluster)
          @parent = args[:parent] if args.key?(:parent)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # CreateNodePoolRequest creates a node pool for a cluster.
      class CreateNodePoolRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster. This field has been deprecated and
        # replaced by the parent field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # NodePool contains the name and configuration for a cluster's node pool. Node
        # pools are a set of nodes (i.e. VM's), with a common configuration and
        # specification, under the control of the cluster master. They may have a set of
        # Kubernetes labels applied to them, which may be used to reference them during
        # pod scheduling. They may also be resized up or down, to accommodate the
        # workload.
        # Corresponds to the JSON property `nodePool`
        # @return [Google::Apis::ContainerV1beta1::NodePool]
        attr_accessor :node_pool
      
        # The parent (project, location, cluster name) where the node pool will be
        # created. Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `parent`
        # @return [String]
        attr_accessor :parent
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the parent field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the parent field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @node_pool = args[:node_pool] if args.key?(:node_pool)
          @parent = args[:parent] if args.key?(:parent)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # CustomImageConfig contains the information r
      class CustomImageConfig
        include Google::Apis::Core::Hashable
      
        # The name of the image to use for this node.
        # Corresponds to the JSON property `image`
        # @return [String]
        attr_accessor :image
      
        # The project containing the image to use for this node.
        # Corresponds to the JSON property `imageProject`
        # @return [String]
        attr_accessor :image_project
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @image = args[:image] if args.key?(:image)
          @image_project = args[:image_project] if args.key?(:image_project)
        end
      end
      
      # Contains the custom image info for a node pool.
      class CustomImageInfo
        include Google::Apis::Core::Hashable
      
        # Output only. The human-readable upgrade message for the custom image.
        # Corresponds to the JSON property `upgradeMessage`
        # @return [String]
        attr_accessor :upgrade_message
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @upgrade_message = args[:upgrade_message] if args.key?(:upgrade_message)
        end
      end
      
      # Support for running custom init code while bootstrapping nodes.
      class CustomNodeInit
        include Google::Apis::Core::Hashable
      
        # InitScript provide a simply bash script to be executed on the node.
        # Corresponds to the JSON property `initScript`
        # @return [Google::Apis::ContainerV1beta1::InitScript]
        attr_accessor :init_script
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @init_script = args[:init_script] if args.key?(:init_script)
        end
      end
      
      # DNSConfig contains the desired set of options for configuring clusterDNS.
      class DnsConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The domain used in Additive VPC scope.
        # Corresponds to the JSON property `additiveVpcScopeDnsDomain`
        # @return [String]
        attr_accessor :additive_vpc_scope_dns_domain
      
        # cluster_dns indicates which in-cluster DNS provider should be used.
        # Corresponds to the JSON property `clusterDns`
        # @return [String]
        attr_accessor :cluster_dns
      
        # cluster_dns_domain is the suffix used for all cluster service records.
        # Corresponds to the JSON property `clusterDnsDomain`
        # @return [String]
        attr_accessor :cluster_dns_domain
      
        # cluster_dns_scope indicates the scope of access to cluster DNS records.
        # Corresponds to the JSON property `clusterDnsScope`
        # @return [String]
        attr_accessor :cluster_dns_scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @additive_vpc_scope_dns_domain = args[:additive_vpc_scope_dns_domain] if args.key?(:additive_vpc_scope_dns_domain)
          @cluster_dns = args[:cluster_dns] if args.key?(:cluster_dns)
          @cluster_dns_domain = args[:cluster_dns_domain] if args.key?(:cluster_dns_domain)
          @cluster_dns_scope = args[:cluster_dns_scope] if args.key?(:cluster_dns_scope)
        end
      end
      
      # Describes the configuration of a DNS endpoint.
      class DnsEndpointConfig
        include Google::Apis::Core::Hashable
      
        # Controls whether user traffic is allowed over this endpoint. Note that Google-
        # managed services may still use the endpoint even if this is false.
        # Corresponds to the JSON property `allowExternalTraffic`
        # @return [Boolean]
        attr_accessor :allow_external_traffic
        alias_method :allow_external_traffic?, :allow_external_traffic
      
        # Controls whether the k8s certs auth is allowed via DNS.
        # Corresponds to the JSON property `enableK8sCertsViaDns`
        # @return [Boolean]
        attr_accessor :enable_k8s_certs_via_dns
        alias_method :enable_k8s_certs_via_dns?, :enable_k8s_certs_via_dns
      
        # Controls whether the k8s token auth is allowed via DNS.
        # Corresponds to the JSON property `enableK8sTokensViaDns`
        # @return [Boolean]
        attr_accessor :enable_k8s_tokens_via_dns
        alias_method :enable_k8s_tokens_via_dns?, :enable_k8s_tokens_via_dns
      
        # Output only. The cluster's DNS endpoint configuration. A DNS format address.
        # This is accessible from the public internet. Ex: uid.us-central1.gke.goog.
        # Always present, but the behavior may change according to the value of
        # DNSEndpointConfig.allow_external_traffic.
        # Corresponds to the JSON property `endpoint`
        # @return [String]
        attr_accessor :endpoint
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_external_traffic = args[:allow_external_traffic] if args.key?(:allow_external_traffic)
          @enable_k8s_certs_via_dns = args[:enable_k8s_certs_via_dns] if args.key?(:enable_k8s_certs_via_dns)
          @enable_k8s_tokens_via_dns = args[:enable_k8s_tokens_via_dns] if args.key?(:enable_k8s_tokens_via_dns)
          @endpoint = args[:endpoint] if args.key?(:endpoint)
        end
      end
      
      # Time window specified for daily maintenance operations.
      class DailyMaintenanceWindow
        include Google::Apis::Core::Hashable
      
        # Output only. Duration of the time window, automatically chosen to be smallest
        # possible in the given scenario.
        # Corresponds to the JSON property `duration`
        # @return [String]
        attr_accessor :duration
      
        # Time within the maintenance window to start the maintenance operations. It
        # must be in format "HH:MM", where HH : [00-23] and MM : [00-59] GMT.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @duration = args[:duration] if args.key?(:duration)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # Configuration of etcd encryption.
      class DatabaseEncryption
        include Google::Apis::Core::Hashable
      
        # Output only. The current state of etcd encryption.
        # Corresponds to the JSON property `currentState`
        # @return [String]
        attr_accessor :current_state
      
        # Output only. Keys in use by the cluster for decrypting existing objects, in
        # addition to the key in `key_name`. Each item is a CloudKMS key resource.
        # Corresponds to the JSON property `decryptionKeys`
        # @return [Array<String>]
        attr_accessor :decryption_keys
      
        # Name of CloudKMS key to use for the encryption of secrets in etcd. Ex.
        # projects/my-project/locations/global/keyRings/my-ring/cryptoKeys/my-key
        # Corresponds to the JSON property `keyName`
        # @return [String]
        attr_accessor :key_name
      
        # Output only. Records errors seen during DatabaseEncryption update operations.
        # Corresponds to the JSON property `lastOperationErrors`
        # @return [Array<Google::Apis::ContainerV1beta1::OperationError>]
        attr_accessor :last_operation_errors
      
        # The desired state of etcd encryption.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @current_state = args[:current_state] if args.key?(:current_state)
          @decryption_keys = args[:decryption_keys] if args.key?(:decryption_keys)
          @key_name = args[:key_name] if args.key?(:key_name)
          @last_operation_errors = args[:last_operation_errors] if args.key?(:last_operation_errors)
          @state = args[:state] if args.key?(:state)
        end
      end
      
      # DataplaneV2Config is the configuration for DPv2.
      class DataplaneV2Config
        include Google::Apis::Core::Hashable
      
        # Optional. Scalability mode for the cluster.
        # Corresponds to the JSON property `scalabilityMode`
        # @return [String]
        attr_accessor :scalability_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @scalability_mode = args[:scalability_mode] if args.key?(:scalability_mode)
        end
      end
      
      # Represents a whole or partial calendar date, such as a birthday. The time of
      # day and time zone are either specified elsewhere or are insignificant. The
      # date is relative to the Gregorian Calendar. This can represent one of the
      # following: * A full date, with non-zero year, month, and day values. * A month
      # and day, with a zero year (for example, an anniversary). * A year on its own,
      # with a zero month and a zero day. * A year and month, with a zero day (for
      # example, a credit card expiration date). Related types: * google.type.
      # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
      class Date
        include Google::Apis::Core::Hashable
      
        # Day of a month. Must be from 1 to 31 and valid for the year and month, or 0 to
        # specify a year by itself or a year and month where the day isn't significant.
        # Corresponds to the JSON property `day`
        # @return [Fixnum]
        attr_accessor :day
      
        # Month of a year. Must be from 1 to 12, or 0 to specify a year without a month
        # and day.
        # Corresponds to the JSON property `month`
        # @return [Fixnum]
        attr_accessor :month
      
        # Year of the date. Must be from 1 to 9999, or 0 to specify a date without a
        # year.
        # Corresponds to the JSON property `year`
        # @return [Fixnum]
        attr_accessor :year
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @day = args[:day] if args.key?(:day)
          @month = args[:month] if args.key?(:month)
          @year = args[:year] if args.key?(:year)
        end
      end
      
      # Provisions a new, separate local NVMe SSD exclusively for swap.
      class DedicatedLocalSsdProfile
        include Google::Apis::Core::Hashable
      
        # The number of physical local NVMe SSD disks to attach.
        # Corresponds to the JSON property `diskCount`
        # @return [Fixnum]
        attr_accessor :disk_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disk_count = args[:disk_count] if args.key?(:disk_count)
        end
      end
      
      # DefaultComputeClassConfig defines default compute class configuration.
      class DefaultComputeClassConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Name of the default compute class.
        # Corresponds to the JSON property `computeClass`
        # @return [String]
        attr_accessor :compute_class
      
        # Enables default compute class.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @compute_class = args[:compute_class] if args.key?(:compute_class)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # DefaultSnatStatus contains the desired state of whether default sNAT should be
      # disabled on the cluster.
      class DefaultSnatStatus
        include Google::Apis::Core::Hashable
      
        # Disables cluster default sNAT rules.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disabled = args[:disabled] if args.key?(:disabled)
        end
      end
      
      # DesiredAdditionalIPRangesConfig is a wrapper used for cluster update operation
      # and contains multiple AdditionalIPRangesConfigs.
      class DesiredAdditionalIpRangesConfig
        include Google::Apis::Core::Hashable
      
        # List of additional IP ranges configs where each AdditionalIPRangesConfig
        # corresponds to one subnetwork's IP ranges
        # Corresponds to the JSON property `additionalIpRangesConfigs`
        # @return [Array<Google::Apis::ContainerV1beta1::AdditionalIpRangesConfig>]
        attr_accessor :additional_ip_ranges_configs
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @additional_ip_ranges_configs = args[:additional_ip_ranges_configs] if args.key?(:additional_ip_ranges_configs)
        end
      end
      
      # DesiredEnterpriseConfig is a wrapper used for updating enterprise_config.
      # Deprecated: GKE Enterprise features are now available without an Enterprise
      # tier.
      class DesiredEnterpriseConfig
        include Google::Apis::Core::Hashable
      
        # desired_tier specifies the desired tier of the cluster.
        # Corresponds to the JSON property `desiredTier`
        # @return [String]
        attr_accessor :desired_tier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @desired_tier = args[:desired_tier] if args.key?(:desired_tier)
        end
      end
      
      # DiskIoScheduler contains the configuration for the disk IO scheduler.
      class DiskIoScheduler
        include Google::Apis::Core::Hashable
      
        # Optional. Configures the IO scheduler for the attached disks. Supported values
        # are `mq-deadline`, `bfq`, `kyber`, `none`.
        # Corresponds to the JSON property `nodeAttachedDiskIoScheduler`
        # @return [String]
        attr_accessor :node_attached_disk_io_scheduler
      
        # Optional. Configures the IO scheduler for the boot disk or ephemeral lssd that
        # runs node system workloads. Supported values are `mq-deadline`, `bfq`, `kyber`,
        # `none`.
        # Corresponds to the JSON property `nodeSystemIoScheduler`
        # @return [String]
        attr_accessor :node_system_io_scheduler
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @node_attached_disk_io_scheduler = args[:node_attached_disk_io_scheduler] if args.key?(:node_attached_disk_io_scheduler)
          @node_system_io_scheduler = args[:node_system_io_scheduler] if args.key?(:node_system_io_scheduler)
        end
      end
      
      # DisruptionBudget defines the upgrade disruption budget for the cluster control
      # plane.
      class DisruptionBudget
        include Google::Apis::Core::Hashable
      
        # Output only. The last time a disruption was performed on the control plane.
        # Corresponds to the JSON property `lastDisruptionTime`
        # @return [String]
        attr_accessor :last_disruption_time
      
        # Output only. The last time a minor version upgrade was performed on the
        # control plane.
        # Corresponds to the JSON property `lastMinorVersionDisruptionTime`
        # @return [String]
        attr_accessor :last_minor_version_disruption_time
      
        # Optional. The minimum duration between two minor version upgrades of the
        # control plane.
        # Corresponds to the JSON property `minorVersionDisruptionInterval`
        # @return [String]
        attr_accessor :minor_version_disruption_interval
      
        # Optional. The minimum duration between two patch version upgrades of the
        # control plane.
        # Corresponds to the JSON property `patchVersionDisruptionInterval`
        # @return [String]
        attr_accessor :patch_version_disruption_interval
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @last_disruption_time = args[:last_disruption_time] if args.key?(:last_disruption_time)
          @last_minor_version_disruption_time = args[:last_minor_version_disruption_time] if args.key?(:last_minor_version_disruption_time)
          @minor_version_disruption_interval = args[:minor_version_disruption_interval] if args.key?(:minor_version_disruption_interval)
          @patch_version_disruption_interval = args[:patch_version_disruption_interval] if args.key?(:patch_version_disruption_interval)
        end
      end
      
      # DisruptionEvent is a notification sent to customers about the disruption event
      # of a resource.
      class DisruptionEvent
        include Google::Apis::Core::Hashable
      
        # The type of the disruption event.
        # Corresponds to the JSON property `disruptionType`
        # @return [String]
        attr_accessor :disruption_type
      
        # The node whose drain is blocked by PDB. This field is set for both
        # POD_PDB_VIOLATION and POD_NOT_ENOUGH_PDB event.
        # Corresponds to the JSON property `pdbBlockedNode`
        # @return [String]
        attr_accessor :pdb_blocked_node
      
        # The pods whose evictions are blocked by PDB. This field is set for both
        # POD_PDB_VIOLATION and POD_NOT_ENOUGH_PDB event.
        # Corresponds to the JSON property `pdbBlockedPod`
        # @return [Array<Google::Apis::ContainerV1beta1::PdbBlockedPod>]
        attr_accessor :pdb_blocked_pod
      
        # The timeout in seconds for which the node drain is blocked by PDB. After this
        # timeout, pods are forcefully evicted. This field is only populated when
        # event_type is POD_PDB_VIOLATION.
        # Corresponds to the JSON property `pdbViolationTimeout`
        # @return [String]
        attr_accessor :pdb_violation_timeout
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disruption_type = args[:disruption_type] if args.key?(:disruption_type)
          @pdb_blocked_node = args[:pdb_blocked_node] if args.key?(:pdb_blocked_node)
          @pdb_blocked_pod = args[:pdb_blocked_pod] if args.key?(:pdb_blocked_pod)
          @pdb_violation_timeout = args[:pdb_violation_timeout] if args.key?(:pdb_violation_timeout)
        end
      end
      
      # Configuration for NodeLocal DNSCache
      class DnsCacheConfig
        include Google::Apis::Core::Hashable
      
        # Whether NodeLocal DNSCache is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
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
      
      # Defines encryption settings for the swap space.
      class EncryptionConfig
        include Google::Apis::Core::Hashable
      
        # Optional. If true, swap space will not be encrypted. Defaults to false (
        # encrypted).
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disabled = args[:disabled] if args.key?(:disabled)
        end
      end
      
      # EnterpriseConfig is the cluster enterprise configuration. Deprecated: GKE
      # Enterprise features are now available without an Enterprise tier.
      class EnterpriseConfig
        include Google::Apis::Core::Hashable
      
        # Output only. cluster_tier indicates the effective tier of the cluster.
        # Corresponds to the JSON property `clusterTier`
        # @return [String]
        attr_accessor :cluster_tier
      
        # desired_tier specifies the desired tier of the cluster.
        # Corresponds to the JSON property `desiredTier`
        # @return [String]
        attr_accessor :desired_tier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_tier = args[:cluster_tier] if args.key?(:cluster_tier)
          @desired_tier = args[:desired_tier] if args.key?(:desired_tier)
        end
      end
      
      # Swap on the local SSD shared with pod ephemeral storage.
      class EphemeralLocalSsdProfile
        include Google::Apis::Core::Hashable
      
        # Specifies the size of the swap space in gibibytes (GiB).
        # Corresponds to the JSON property `swapSizeGib`
        # @return [Fixnum]
        attr_accessor :swap_size_gib
      
        # Specifies the size of the swap space as a percentage of the ephemeral local
        # SSD capacity.
        # Corresponds to the JSON property `swapSizePercent`
        # @return [Fixnum]
        attr_accessor :swap_size_percent
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @swap_size_gib = args[:swap_size_gib] if args.key?(:swap_size_gib)
          @swap_size_percent = args[:swap_size_percent] if args.key?(:swap_size_percent)
        end
      end
      
      # EphemeralStorageConfig contains configuration for the ephemeral storage
      # filesystem.
      class EphemeralStorageConfig
        include Google::Apis::Core::Hashable
      
        # Number of local SSDs to use to back ephemeral storage. Uses NVMe interfaces.
        # The limit for this value is dependent upon the maximum number of disk
        # available on a machine per zone. See: https://cloud.google.com/compute/docs/
        # disks/local-ssd for more information. A zero (or unset) value has different
        # meanings depending on machine type being used: 1. For pre-Gen3 machines, which
        # support flexible numbers of local ssds, zero (or unset) means to disable using
        # local SSDs as ephemeral storage. 2. For Gen3 machines which dictate a specific
        # number of local ssds, zero (or unset) means to use the default number of local
        # ssds that goes with that machine type. For example, for a c3-standard-8-lssd
        # machine, 2 local ssds would be provisioned. For c3-standard-8 (which doesn't
        # support local ssds), 0 will be provisioned. See https://cloud.google.com/
        # compute/docs/disks/local-ssd#choose_number_local_ssds for more info.
        # Corresponds to the JSON property `localSsdCount`
        # @return [Fixnum]
        attr_accessor :local_ssd_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @local_ssd_count = args[:local_ssd_count] if args.key?(:local_ssd_count)
        end
      end
      
      # EphemeralStorageLocalSsdConfig contains configuration for the node ephemeral
      # storage using Local SSDs.
      class EphemeralStorageLocalSsdConfig
        include Google::Apis::Core::Hashable
      
        # Number of local SSDs to use for GKE Data Cache.
        # Corresponds to the JSON property `dataCacheCount`
        # @return [Fixnum]
        attr_accessor :data_cache_count
      
        # Capacity set aside for Ephemeral Storage if using mixed Local SSD modes. The
        # remaining capacity is Raw Block.
        # Corresponds to the JSON property `ephemeralCapacityGb`
        # @return [Fixnum]
        attr_accessor :ephemeral_capacity_gb
      
        # Number of local SSDs to use to back ephemeral storage. Uses NVMe interfaces. A
        # zero (or unset) value has different meanings depending on machine type being
        # used: 1. For pre-Gen3 machines, which support flexible numbers of local ssds,
        # zero (or unset) means to disable using local SSDs as ephemeral storage. The
        # limit for this value is dependent upon the maximum number of disk available on
        # a machine per zone. See: https://cloud.google.com/compute/docs/disks/local-ssd
        # for more information. 2. For Gen3 machines which dictate a specific number of
        # local ssds, zero (or unset) means to use the default number of local ssds that
        # goes with that machine type. For example, for a c3-standard-8-lssd machine, 2
        # local ssds would be provisioned. For c3-standard-8 (which doesn't support
        # local ssds), 0 will be provisioned. See https://cloud.google.com/compute/docs/
        # disks/local-ssd#choose_number_local_ssds for more info.
        # Corresponds to the JSON property `localSsdCount`
        # @return [Fixnum]
        attr_accessor :local_ssd_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @data_cache_count = args[:data_cache_count] if args.key?(:data_cache_count)
          @ephemeral_capacity_gb = args[:ephemeral_capacity_gb] if args.key?(:ephemeral_capacity_gb)
          @local_ssd_count = args[:local_ssd_count] if args.key?(:local_ssd_count)
        end
      end
      
      # Additional entries to be added to /etc/hosts.
      class EtcHostsEntry
        include Google::Apis::Core::Hashable
      
        # The hostname of the host.
        # Corresponds to the JSON property `host`
        # @return [String]
        attr_accessor :host
      
        # The IPv4 or IPv6 address of the host.
        # Corresponds to the JSON property `ip`
        # @return [String]
        attr_accessor :ip
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @host = args[:host] if args.key?(:host)
          @ip = args[:ip] if args.key?(:ip)
        end
      end
      
      # Eviction grace periods are grace periods for each eviction signal.
      class EvictionGracePeriod
        include Google::Apis::Core::Hashable
      
        # Optional. Grace period for eviction due to imagefs available signal. Sample
        # format: "10s". Must be >= 0. See https://kubernetes.io/docs/concepts/
        # scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `imagefsAvailable`
        # @return [String]
        attr_accessor :imagefs_available
      
        # Optional. Grace period for eviction due to imagefs inodes free signal. Sample
        # format: "10s". Must be >= 0. See https://kubernetes.io/docs/concepts/
        # scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `imagefsInodesFree`
        # @return [String]
        attr_accessor :imagefs_inodes_free
      
        # Optional. Grace period for eviction due to memory available signal. Sample
        # format: "10s". Must be >= 0. See https://kubernetes.io/docs/concepts/
        # scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `memoryAvailable`
        # @return [String]
        attr_accessor :memory_available
      
        # Optional. Grace period for eviction due to nodefs available signal. Sample
        # format: "10s". Must be >= 0. See https://kubernetes.io/docs/concepts/
        # scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `nodefsAvailable`
        # @return [String]
        attr_accessor :nodefs_available
      
        # Optional. Grace period for eviction due to nodefs inodes free signal. Sample
        # format: "10s". Must be >= 0. See https://kubernetes.io/docs/concepts/
        # scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `nodefsInodesFree`
        # @return [String]
        attr_accessor :nodefs_inodes_free
      
        # Optional. Grace period for eviction due to pid available signal. Sample format:
        # "10s". Must be >= 0. See https://kubernetes.io/docs/concepts/scheduling-
        # eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `pidAvailable`
        # @return [String]
        attr_accessor :pid_available
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @imagefs_available = args[:imagefs_available] if args.key?(:imagefs_available)
          @imagefs_inodes_free = args[:imagefs_inodes_free] if args.key?(:imagefs_inodes_free)
          @memory_available = args[:memory_available] if args.key?(:memory_available)
          @nodefs_available = args[:nodefs_available] if args.key?(:nodefs_available)
          @nodefs_inodes_free = args[:nodefs_inodes_free] if args.key?(:nodefs_inodes_free)
          @pid_available = args[:pid_available] if args.key?(:pid_available)
        end
      end
      
      # Eviction minimum reclaims are the resource amounts of minimum reclaims for
      # each eviction signal.
      class EvictionMinimumReclaim
        include Google::Apis::Core::Hashable
      
        # Optional. Minimum reclaim for eviction due to imagefs available signal. Only
        # take percentage value for now. Sample format: "10%". Must be <=10%. See https:/
        # /kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/#
        # eviction-signals
        # Corresponds to the JSON property `imagefsAvailable`
        # @return [String]
        attr_accessor :imagefs_available
      
        # Optional. Minimum reclaim for eviction due to imagefs inodes free signal. Only
        # take percentage value for now. Sample format: "10%". Must be <=10%. See https:/
        # /kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/#
        # eviction-signals
        # Corresponds to the JSON property `imagefsInodesFree`
        # @return [String]
        attr_accessor :imagefs_inodes_free
      
        # Optional. Minimum reclaim for eviction due to memory available signal. Only
        # take percentage value for now. Sample format: "10%". Must be <=10%. See https:/
        # /kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/#
        # eviction-signals
        # Corresponds to the JSON property `memoryAvailable`
        # @return [String]
        attr_accessor :memory_available
      
        # Optional. Minimum reclaim for eviction due to nodefs available signal. Only
        # take percentage value for now. Sample format: "10%". Must be <=10%. See https:/
        # /kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/#
        # eviction-signals
        # Corresponds to the JSON property `nodefsAvailable`
        # @return [String]
        attr_accessor :nodefs_available
      
        # Optional. Minimum reclaim for eviction due to nodefs inodes free signal. Only
        # take percentage value for now. Sample format: "10%". Must be <=10%. See https:/
        # /kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/#
        # eviction-signals
        # Corresponds to the JSON property `nodefsInodesFree`
        # @return [String]
        attr_accessor :nodefs_inodes_free
      
        # Optional. Minimum reclaim for eviction due to pid available signal. Only take
        # percentage value for now. Sample format: "10%". Must be <=10%. See https://
        # kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/#
        # eviction-signals
        # Corresponds to the JSON property `pidAvailable`
        # @return [String]
        attr_accessor :pid_available
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @imagefs_available = args[:imagefs_available] if args.key?(:imagefs_available)
          @imagefs_inodes_free = args[:imagefs_inodes_free] if args.key?(:imagefs_inodes_free)
          @memory_available = args[:memory_available] if args.key?(:memory_available)
          @nodefs_available = args[:nodefs_available] if args.key?(:nodefs_available)
          @nodefs_inodes_free = args[:nodefs_inodes_free] if args.key?(:nodefs_inodes_free)
          @pid_available = args[:pid_available] if args.key?(:pid_available)
        end
      end
      
      # Eviction signals are the current state of a particular resource at a specific
      # point in time. The kubelet uses eviction signals to make eviction decisions by
      # comparing the signals to eviction thresholds, which are the minimum amount of
      # the resource that should be available on the node.
      class EvictionSignals
        include Google::Apis::Core::Hashable
      
        # Optional. Amount of storage available on filesystem that container runtime
        # uses for storing images layers. If the container filesystem and image
        # filesystem are not separate, then imagefs can store both image layers and
        # writeable layers. Defines the amount of "imagefs.available" signal in kubelet.
        # Default is unset, if not specified in the kubelet config. Sample format: "30%".
        # Must be >= 15%. See https://kubernetes.io/docs/concepts/scheduling-eviction/
        # node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `imagefsAvailable`
        # @return [String]
        attr_accessor :imagefs_available
      
        # Optional. Amount of inodes available on filesystem that container runtime uses
        # for storing images layers. Defines the amount of "imagefs.inodesFree" signal
        # in kubelet. Default is unset, if not specified in the kubelet config. Linux
        # only. Sample format: "30%". Must be >= 5%. See https://kubernetes.io/docs/
        # concepts/scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `imagefsInodesFree`
        # @return [String]
        attr_accessor :imagefs_inodes_free
      
        # Optional. Memory available (i.e. capacity - workingSet), in bytes. Defines the
        # amount of "memory.available" signal in kubelet. Default is unset, if not
        # specified in the kubelet config. Format: positive number + unit, e.g. 100Ki,
        # 10Mi, 5Gi. Valid units are Ki, Mi, Gi. Must be >= 100Mi and <= 50% of the node'
        # s memory. See https://kubernetes.io/docs/concepts/scheduling-eviction/node-
        # pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `memoryAvailable`
        # @return [String]
        attr_accessor :memory_available
      
        # Optional. Amount of storage available on filesystem that kubelet uses for
        # volumes, daemon logs, etc. Defines the amount of "nodefs.available" signal in
        # kubelet. Default is unset, if not specified in the kubelet config. Sample
        # format: "30%". Must be >= 10%. See https://kubernetes.io/docs/concepts/
        # scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `nodefsAvailable`
        # @return [String]
        attr_accessor :nodefs_available
      
        # Optional. Amount of inodes available on filesystem that kubelet uses for
        # volumes, daemon logs, etc. Defines the amount of "nodefs.inodesFree" signal in
        # kubelet. Default is unset, if not specified in the kubelet config. Linux only.
        # It takses percentage value for now. Sample format: "30%". Must be >= 5% and <=
        # 50%. See https://kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-
        # eviction/#eviction-signals
        # Corresponds to the JSON property `nodefsInodesFree`
        # @return [String]
        attr_accessor :nodefs_inodes_free
      
        # Optional. Amount of PID available for pod allocation. Defines the amount of "
        # pid.available" signal in kubelet. Default is unset, if not specified in the
        # kubelet config. Sample format: "30%". Must be >= 10%. See https://kubernetes.
        # io/docs/concepts/scheduling-eviction/node-pressure-eviction/#eviction-signals
        # Corresponds to the JSON property `pidAvailable`
        # @return [String]
        attr_accessor :pid_available
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @imagefs_available = args[:imagefs_available] if args.key?(:imagefs_available)
          @imagefs_inodes_free = args[:imagefs_inodes_free] if args.key?(:imagefs_inodes_free)
          @memory_available = args[:memory_available] if args.key?(:memory_available)
          @nodefs_available = args[:nodefs_available] if args.key?(:nodefs_available)
          @nodefs_inodes_free = args[:nodefs_inodes_free] if args.key?(:nodefs_inodes_free)
          @pid_available = args[:pid_available] if args.key?(:pid_available)
        end
      end
      
      # Defines the maintenance exclusion for the node pool.
      class ExclusionUntilEndOfSupport
        include Google::Apis::Core::Hashable
      
        # Optional. Indicates whether the exclusion is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Output only. The end time of the maintenance exclusion. It is output only. It
        # is the cluster control plane version's end of support time, or end of extended
        # support time when the cluster is on extended support channel.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Output only. The start time of the maintenance exclusion. It is output only.
        # It is the exclusion creation time.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @end_time = args[:end_time] if args.key?(:end_time)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # Configuration of Fast Socket feature.
      class FastSocket
        include Google::Apis::Core::Hashable
      
        # Whether Fast Socket features are enabled in the node pool.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Allows filtering to one or more specific event types. If event types are
      # present, those and only those event types will be transmitted to the cluster.
      # Other types will be skipped. If no filter is specified, or no event types are
      # present, all event types will be sent
      class Filter
        include Google::Apis::Core::Hashable
      
        # Event types to allowlist.
        # Corresponds to the JSON property `eventType`
        # @return [Array<String>]
        attr_accessor :event_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @event_type = args[:event_type] if args.key?(:event_type)
        end
      end
      
      # Fleet is the fleet configuration for the cluster.
      class Fleet
        include Google::Apis::Core::Hashable
      
        # Output only. The full resource name of the registered fleet membership of the
        # cluster, in the format `//gkehub.googleapis.com/projects/*/locations/*/
        # memberships/*`.
        # Corresponds to the JSON property `membership`
        # @return [String]
        attr_accessor :membership
      
        # The type of the cluster's fleet membership.
        # Corresponds to the JSON property `membershipType`
        # @return [String]
        attr_accessor :membership_type
      
        # Output only. Whether the cluster has been registered through the fleet API.
        # Corresponds to the JSON property `preRegistered`
        # @return [Boolean]
        attr_accessor :pre_registered
        alias_method :pre_registered?, :pre_registered
      
        # The Fleet host project(project ID or project number) where this cluster will
        # be registered to. This field cannot be changed after the cluster has been
        # registered.
        # Corresponds to the JSON property `project`
        # @return [String]
        attr_accessor :project
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @membership = args[:membership] if args.key?(:membership)
          @membership_type = args[:membership_type] if args.key?(:membership_type)
          @pre_registered = args[:pre_registered] if args.key?(:pre_registered)
          @project = args[:project] if args.key?(:project)
        end
      end
      
      # GCPSecretManagerCertificateConfig configures a secret from [Secret Manager](
      # https://cloud.google.com/secret-manager).
      class GcpSecretManagerCertificateConfig
        include Google::Apis::Core::Hashable
      
        # Secret URI, in the form "projects/$PROJECT_ID/secrets/$SECRET_NAME/versions/$
        # VERSION". Version can be fixed (e.g. "2") or "latest"
        # Corresponds to the JSON property `secretUri`
        # @return [String]
        attr_accessor :secret_uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @secret_uri = args[:secret_uri] if args.key?(:secret_uri)
        end
      end
      
      # GPUDirectConfig specifies the GPU direct strategy on the node pool.
      class GpuDirectConfig
        include Google::Apis::Core::Hashable
      
        # The type of GPU direct strategy to enable on the node pool.
        # Corresponds to the JSON property `gpuDirectStrategy`
        # @return [String]
        attr_accessor :gpu_direct_strategy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gpu_direct_strategy = args[:gpu_direct_strategy] if args.key?(:gpu_direct_strategy)
        end
      end
      
      # GPUDriverInstallationConfig specifies the version of GPU driver to be auto
      # installed.
      class GpuDriverInstallationConfig
        include Google::Apis::Core::Hashable
      
        # Mode for how the GPU driver is installed.
        # Corresponds to the JSON property `gpuDriverVersion`
        # @return [String]
        attr_accessor :gpu_driver_version
      
        # Optional. The specific version of the GPU driver to install. Use this field
        # only with gpu_driver_version set to SPECIFIC. Otherwise, an error will be
        # returned.
        # Corresponds to the JSON property `specificVersion`
        # @return [String]
        attr_accessor :specific_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gpu_driver_version = args[:gpu_driver_version] if args.key?(:gpu_driver_version)
          @specific_version = args[:specific_version] if args.key?(:specific_version)
        end
      end
      
      # GPUSharingConfig represents the GPU sharing configuration for Hardware
      # Accelerators.
      class GpuSharingConfig
        include Google::Apis::Core::Hashable
      
        # The type of GPU sharing strategy to enable on the GPU node.
        # Corresponds to the JSON property `gpuSharingStrategy`
        # @return [String]
        attr_accessor :gpu_sharing_strategy
      
        # The max number of containers that can share a physical GPU.
        # Corresponds to the JSON property `maxSharedClientsPerGpu`
        # @return [Fixnum]
        attr_accessor :max_shared_clients_per_gpu
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @gpu_sharing_strategy = args[:gpu_sharing_strategy] if args.key?(:gpu_sharing_strategy)
          @max_shared_clients_per_gpu = args[:max_shared_clients_per_gpu] if args.key?(:max_shared_clients_per_gpu)
        end
      end
      
      # GatewayAPIConfig contains the desired config of Gateway API on this cluster.
      class GatewayApiConfig
        include Google::Apis::Core::Hashable
      
        # The Gateway API release channel to use for Gateway API.
        # Corresponds to the JSON property `channel`
        # @return [String]
        attr_accessor :channel
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @channel = args[:channel] if args.key?(:channel)
        end
      end
      
      # Configuration for the Compute Engine PD CSI driver.
      class GcePersistentDiskCsiDriverConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Compute Engine PD CSI driver is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # GcfsConfig contains configurations of Google Container File System.
      class GcfsConfig
        include Google::Apis::Core::Hashable
      
        # Whether to use GCFS.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration for the Filestore CSI driver.
      class GcpFilestoreCsiDriverConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Filestore CSI driver is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration for the Cloud Storage Fuse CSI driver.
      class GcsFuseCsiDriverConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Cloud Storage Fuse CSI driver is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # GetJSONWebKeysResponse is a valid JSON Web Key Set as specified in rfc 7517
      class GetJsonWebKeysResponse
        include Google::Apis::Core::Hashable
      
        # RFC-2616: cache control support
        # Corresponds to the JSON property `cacheHeader`
        # @return [Google::Apis::ContainerV1beta1::HttpCacheControlResponseHeader]
        attr_accessor :cache_header
      
        # The public component of the keys used by the cluster to sign token requests.
        # Corresponds to the JSON property `keys`
        # @return [Array<Google::Apis::ContainerV1beta1::Jwk>]
        attr_accessor :keys
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cache_header = args[:cache_header] if args.key?(:cache_header)
          @keys = args[:keys] if args.key?(:keys)
        end
      end
      
      # GetOpenIDConfigResponse is an OIDC discovery document for the cluster. See the
      # OpenID Connect Discovery 1.0 specification for details.
      class GetOpenIdConfigResponse
        include Google::Apis::Core::Hashable
      
        # RFC-2616: cache control support
        # Corresponds to the JSON property `cacheHeader`
        # @return [Google::Apis::ContainerV1beta1::HttpCacheControlResponseHeader]
        attr_accessor :cache_header
      
        # Supported claims.
        # Corresponds to the JSON property `claims_supported`
        # @return [Array<String>]
        attr_accessor :claims_supported
      
        # Supported grant types.
        # Corresponds to the JSON property `grant_types`
        # @return [Array<String>]
        attr_accessor :grant_types
      
        # supported ID Token signing Algorithms.
        # Corresponds to the JSON property `id_token_signing_alg_values_supported`
        # @return [Array<String>]
        attr_accessor :id_token_signing_alg_values_supported
      
        # OIDC Issuer.
        # Corresponds to the JSON property `issuer`
        # @return [String]
        attr_accessor :issuer
      
        # JSON Web Key uri.
        # Corresponds to the JSON property `jwks_uri`
        # @return [String]
        attr_accessor :jwks_uri
      
        # Supported response types.
        # Corresponds to the JSON property `response_types_supported`
        # @return [Array<String>]
        attr_accessor :response_types_supported
      
        # Supported subject types.
        # Corresponds to the JSON property `subject_types_supported`
        # @return [Array<String>]
        attr_accessor :subject_types_supported
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cache_header = args[:cache_header] if args.key?(:cache_header)
          @claims_supported = args[:claims_supported] if args.key?(:claims_supported)
          @grant_types = args[:grant_types] if args.key?(:grant_types)
          @id_token_signing_alg_values_supported = args[:id_token_signing_alg_values_supported] if args.key?(:id_token_signing_alg_values_supported)
          @issuer = args[:issuer] if args.key?(:issuer)
          @jwks_uri = args[:jwks_uri] if args.key?(:jwks_uri)
          @response_types_supported = args[:response_types_supported] if args.key?(:response_types_supported)
          @subject_types_supported = args[:subject_types_supported] if args.key?(:subject_types_supported)
        end
      end
      
      # GkeAutoUpgradeConfig is the configuration for GKE auto upgrades.
      class GkeAutoUpgradeConfig
        include Google::Apis::Core::Hashable
      
        # PatchMode specifies how auto upgrade patch builds should be selected.
        # Corresponds to the JSON property `patchMode`
        # @return [String]
        attr_accessor :patch_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @patch_mode = args[:patch_mode] if args.key?(:patch_mode)
        end
      end
      
      # Configuration for the Backup for GKE Agent.
      class GkeBackupAgentConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Backup for GKE agent is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # GranularNATConfig contains the configuration of Granular NAT for the cluster.
      class GranularNatConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Enables Granular NAT for this cluster if true.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration for the High Scale Checkpointing.
      class HighScaleCheckpointingConfig
        include Google::Apis::Core::Hashable
      
        # Whether the High Scale Checkpointing is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration options for the horizontal pod autoscaling feature, which
      # increases or decreases the number of replica pods a replication controller has
      # based on the resource usage of the existing pods.
      class HorizontalPodAutoscaling
        include Google::Apis::Core::Hashable
      
        # Whether the Horizontal Pod Autoscaling feature is enabled in the cluster. When
        # enabled, it ensures that metrics are collected into Stackdriver Monitoring.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disabled = args[:disabled] if args.key?(:disabled)
        end
      end
      
      # HostConfig configures the registry host under a given Server.
      class HostConfig
        include Google::Apis::Core::Hashable
      
        # CA configures the registry host certificate.
        # Corresponds to the JSON property `ca`
        # @return [Array<Google::Apis::ContainerV1beta1::CertificateConfig>]
        attr_accessor :ca
      
        # Capabilities represent the capabilities of the registry host, specifying what
        # operations a host is capable of performing. If not set, containerd enables all
        # capabilities by default.
        # Corresponds to the JSON property `capabilities`
        # @return [Array<String>]
        attr_accessor :capabilities
      
        # Client configures the registry host client certificate and key.
        # Corresponds to the JSON property `client`
        # @return [Array<Google::Apis::ContainerV1beta1::CertificateConfigPair>]
        attr_accessor :client
      
        # Specifies the maximum duration allowed for a connection attempt to complete. A
        # shorter timeout helps reduce delays when falling back to the original registry
        # if the mirror is unreachable. Maximum allowed value is 180s. If not set,
        # containerd sets default 30s. The value should be a decimal number of seconds
        # with an `s` suffix.
        # Corresponds to the JSON property `dialTimeout`
        # @return [String]
        attr_accessor :dial_timeout
      
        # Header configures the registry host headers.
        # Corresponds to the JSON property `header`
        # @return [Array<Google::Apis::ContainerV1beta1::RegistryHeader>]
        attr_accessor :header
      
        # Host configures the registry host/mirror. It supports fully qualified domain
        # names (FQDNs) and IP addresses. Specifying scheme, port or path is supported.
        # Scheme can only be http or https. Wildcards are NOT supported. Examples: - `my.
        # customdomain.com` - `https://my.customdomain.com/path` - `10.0.1.2:5000`
        # Corresponds to the JSON property `host`
        # @return [String]
        attr_accessor :host
      
        # OverridePath is used to indicate the host's API root endpoint is defined in
        # the URL path rather than by the API specification. This may be used with non-
        # compliant OCI registries which are missing the /v2 prefix. If not set,
        # containerd sets default false.
        # Corresponds to the JSON property `overridePath`
        # @return [Boolean]
        attr_accessor :override_path
        alias_method :override_path?, :override_path
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ca = args[:ca] if args.key?(:ca)
          @capabilities = args[:capabilities] if args.key?(:capabilities)
          @client = args[:client] if args.key?(:client)
          @dial_timeout = args[:dial_timeout] if args.key?(:dial_timeout)
          @header = args[:header] if args.key?(:header)
          @host = args[:host] if args.key?(:host)
          @override_path = args[:override_path] if args.key?(:override_path)
        end
      end
      
      # HostMaintenancePolicy contains the maintenance policy for the hosts on which
      # the GKE VMs run on.
      class HostMaintenancePolicy
        include Google::Apis::Core::Hashable
      
        # Specifies the frequency of planned maintenance events.
        # Corresponds to the JSON property `maintenanceInterval`
        # @return [String]
        attr_accessor :maintenance_interval
      
        # Strategy that will trigger maintenance on behalf of the customer.
        # Corresponds to the JSON property `opportunisticMaintenanceStrategy`
        # @return [Google::Apis::ContainerV1beta1::OpportunisticMaintenanceStrategy]
        attr_accessor :opportunistic_maintenance_strategy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @maintenance_interval = args[:maintenance_interval] if args.key?(:maintenance_interval)
          @opportunistic_maintenance_strategy = args[:opportunistic_maintenance_strategy] if args.key?(:opportunistic_maintenance_strategy)
        end
      end
      
      # RFC-2616: cache control support
      class HttpCacheControlResponseHeader
        include Google::Apis::Core::Hashable
      
        # 14.6 response cache age, in seconds since the response is generated
        # Corresponds to the JSON property `age`
        # @return [Fixnum]
        attr_accessor :age
      
        # 14.9 request and response directives
        # Corresponds to the JSON property `directive`
        # @return [String]
        attr_accessor :directive
      
        # 14.21 response cache expires, in RFC 1123 date format
        # Corresponds to the JSON property `expires`
        # @return [String]
        attr_accessor :expires
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @age = args[:age] if args.key?(:age)
          @directive = args[:directive] if args.key?(:directive)
          @expires = args[:expires] if args.key?(:expires)
        end
      end
      
      # Configuration options for the HTTP (L7) load balancing controller addon, which
      # makes it easy to set up HTTP load balancers for services in a cluster.
      class HttpLoadBalancing
        include Google::Apis::Core::Hashable
      
        # Whether the HTTP Load Balancing controller is enabled in the cluster. When
        # enabled, it runs a small pod in the cluster that manages the load balancers.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disabled = args[:disabled] if args.key?(:disabled)
        end
      end
      
      # Hugepages amount in both 2m and 1g size
      class HugepagesConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Amount of 1G hugepages
        # Corresponds to the JSON property `hugepageSize1g`
        # @return [Fixnum]
        attr_accessor :hugepage_size1g
      
        # Optional. Amount of 2M hugepages
        # Corresponds to the JSON property `hugepageSize2m`
        # @return [Fixnum]
        attr_accessor :hugepage_size2m
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hugepage_size1g = args[:hugepage_size1g] if args.key?(:hugepage_size1g)
          @hugepage_size2m = args[:hugepage_size2m] if args.key?(:hugepage_size2m)
        end
      end
      
      # ILBSubsettingConfig contains the desired config of L4 Internal LoadBalancer
      # subsetting on this cluster.
      class IlbSubsettingConfig
        include Google::Apis::Core::Hashable
      
        # Enables l4 ILB subsetting for this cluster
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration for controlling how IPs are allocated in the cluster.
      class IpAllocationPolicy
        include Google::Apis::Core::Hashable
      
        # Output only. The additional IP ranges that are added to the cluster. These IP
        # ranges can be used by new node pools to allocate node and pod IPs
        # automatically. Each AdditionalIPRangesConfig corresponds to a single
        # subnetwork. Once a range is removed it will not show up in IPAllocationPolicy.
        # Corresponds to the JSON property `additionalIpRangesConfigs`
        # @return [Array<Google::Apis::ContainerV1beta1::AdditionalIpRangesConfig>]
        attr_accessor :additional_ip_ranges_configs
      
        # AdditionalPodRangesConfig is the configuration for additional pod secondary
        # ranges supporting the ClusterUpdate message.
        # Corresponds to the JSON property `additionalPodRangesConfig`
        # @return [Google::Apis::ContainerV1beta1::AdditionalPodRangesConfig]
        attr_accessor :additional_pod_ranges_config
      
        # If true, allow allocation of cluster CIDR ranges that overlap with certain
        # kinds of network routes. By default we do not allow cluster CIDR ranges to
        # intersect with any user declared routes. With allow_route_overlap == true, we
        # allow overlapping with CIDR ranges that are larger than the cluster CIDR range.
        # If this field is set to true, then cluster and services CIDRs must be fully-
        # specified (e.g. `10.96.0.0/14`, but not `/14`), which means: 1) When `
        # use_ip_aliases` is true, `cluster_ipv4_cidr_block` and `
        # services_ipv4_cidr_block` must be fully-specified. 2) When `use_ip_aliases` is
        # false, `cluster.cluster_ipv4_cidr` muse be fully-specified.
        # Corresponds to the JSON property `allowRouteOverlap`
        # @return [Boolean]
        attr_accessor :allow_route_overlap
        alias_method :allow_route_overlap?, :allow_route_overlap
      
        # AutoIpamConfig contains all information related to Auto IPAM
        # Corresponds to the JSON property `autoIpamConfig`
        # @return [Google::Apis::ContainerV1beta1::AutoIpamConfig]
        attr_accessor :auto_ipam_config
      
        # This field is deprecated, use cluster_ipv4_cidr_block.
        # Corresponds to the JSON property `clusterIpv4Cidr`
        # @return [String]
        attr_accessor :cluster_ipv4_cidr
      
        # The IP address range for the cluster pod IPs. If this field is set, then `
        # cluster.cluster_ipv4_cidr` must be left blank. This field is only applicable
        # when `use_ip_aliases` is true. Set to blank to have a range chosen with the
        # default size. Set to /netmask (e.g. `/14`) to have a range chosen with a
        # specific netmask. Set to a [CIDR](https://en.wikipedia.org/wiki/
        # Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-
        # 1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`)
        # to pick a specific range to use.
        # Corresponds to the JSON property `clusterIpv4CidrBlock`
        # @return [String]
        attr_accessor :cluster_ipv4_cidr_block
      
        # The name of the secondary range to be used for the cluster CIDR block. The
        # secondary range will be used for pod IP addresses. This must be an existing
        # secondary range associated with the cluster subnetwork. This field is only
        # applicable with use_ip_aliases and create_subnetwork is false.
        # Corresponds to the JSON property `clusterSecondaryRangeName`
        # @return [String]
        attr_accessor :cluster_secondary_range_name
      
        # Whether a new subnetwork will be created automatically for the cluster. This
        # field is only applicable when `use_ip_aliases` is true.
        # Corresponds to the JSON property `createSubnetwork`
        # @return [Boolean]
        attr_accessor :create_subnetwork
        alias_method :create_subnetwork?, :create_subnetwork
      
        # Output only. The utilization of the cluster default IPv4 range for the pod.
        # The ratio is Usage/[Total number of IPs in the secondary range], Usage=
        # numNodes*numZones*podIPsPerNode.
        # Corresponds to the JSON property `defaultPodIpv4RangeUtilization`
        # @return [Float]
        attr_accessor :default_pod_ipv4_range_utilization
      
        # The ipv6 access type (internal or external) when create_subnetwork is true
        # Corresponds to the JSON property `ipv6AccessType`
        # @return [String]
        attr_accessor :ipv6_access_type
      
        # NetworkTierConfig contains network tier information.
        # Corresponds to the JSON property `networkTierConfig`
        # @return [Google::Apis::ContainerV1beta1::NetworkTierConfig]
        attr_accessor :network_tier_config
      
        # This field is deprecated, use node_ipv4_cidr_block.
        # Corresponds to the JSON property `nodeIpv4Cidr`
        # @return [String]
        attr_accessor :node_ipv4_cidr
      
        # The IP address range of the instance IPs in this cluster. This is applicable
        # only if `create_subnetwork` is true. Set to blank to have a range chosen with
        # the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a
        # specific netmask. Set to a [CIDR](https://en.wikipedia.org/wiki/
        # Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-
        # 1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`)
        # to pick a specific range to use.
        # Corresponds to the JSON property `nodeIpv4CidrBlock`
        # @return [String]
        attr_accessor :node_ipv4_cidr_block
      
        # [PRIVATE FIELD] Config for pod CIDR size overprovisioning.
        # Corresponds to the JSON property `podCidrOverprovisionConfig`
        # @return [Google::Apis::ContainerV1beta1::PodCidrOverprovisionConfig]
        attr_accessor :pod_cidr_overprovision_config
      
        # This field is deprecated, use services_ipv4_cidr_block.
        # Corresponds to the JSON property `servicesIpv4Cidr`
        # @return [String]
        attr_accessor :services_ipv4_cidr
      
        # The IP address range of the services IPs in this cluster. If blank, a range
        # will be automatically chosen with the default size. This field is only
        # applicable when `use_ip_aliases` is true. Set to blank to have a range chosen
        # with the default size. Set to /netmask (e.g. `/14`) to have a range chosen
        # with a specific netmask. Set to a [CIDR](https://en.wikipedia.org/wiki/
        # Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-
        # 1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`)
        # to pick a specific range to use.
        # Corresponds to the JSON property `servicesIpv4CidrBlock`
        # @return [String]
        attr_accessor :services_ipv4_cidr_block
      
        # Output only. The services IPv6 CIDR block for the cluster.
        # Corresponds to the JSON property `servicesIpv6CidrBlock`
        # @return [String]
        attr_accessor :services_ipv6_cidr_block
      
        # The name of the secondary range to be used as for the services CIDR block. The
        # secondary range will be used for service ClusterIPs. This must be an existing
        # secondary range associated with the cluster subnetwork. This field is only
        # applicable with use_ip_aliases and create_subnetwork is false.
        # Corresponds to the JSON property `servicesSecondaryRangeName`
        # @return [String]
        attr_accessor :services_secondary_range_name
      
        # IP stack type
        # Corresponds to the JSON property `stackType`
        # @return [String]
        attr_accessor :stack_type
      
        # Output only. The subnet's IPv6 CIDR block used by nodes and pods.
        # Corresponds to the JSON property `subnetIpv6CidrBlock`
        # @return [String]
        attr_accessor :subnet_ipv6_cidr_block
      
        # A custom subnetwork name to be used if `create_subnetwork` is true. If this
        # field is empty, then an automatic name will be chosen for the new subnetwork.
        # Corresponds to the JSON property `subnetworkName`
        # @return [String]
        attr_accessor :subnetwork_name
      
        # The IP address range of the Cloud TPUs in this cluster. If unspecified, a
        # range will be automatically chosen with the default size. This field is only
        # applicable when `use_ip_aliases` is true. If unspecified, the range will use
        # the default size. Set to /netmask (e.g. `/14`) to have a range chosen with a
        # specific netmask. Set to a [CIDR](https://en.wikipedia.org/wiki/
        # Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) from the RFC-
        # 1918 private networks (e.g. `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`)
        # to pick a specific range to use. This field is deprecated, use cluster.
        # tpu_config.ipv4_cidr_block instead.
        # Corresponds to the JSON property `tpuIpv4CidrBlock`
        # @return [String]
        attr_accessor :tpu_ipv4_cidr_block
      
        # Whether alias IPs will be used for pod IPs in the cluster. This is used in
        # conjunction with use_routes. It cannot be true if use_routes is true. If both
        # use_ip_aliases and use_routes are false, then the server picks the default IP
        # allocation mode
        # Corresponds to the JSON property `useIpAliases`
        # @return [Boolean]
        attr_accessor :use_ip_aliases
        alias_method :use_ip_aliases?, :use_ip_aliases
      
        # Whether routes will be used for pod IPs in the cluster. This is used in
        # conjunction with use_ip_aliases. It cannot be true if use_ip_aliases is true.
        # If both use_ip_aliases and use_routes are false, then the server picks the
        # default IP allocation mode
        # Corresponds to the JSON property `useRoutes`
        # @return [Boolean]
        attr_accessor :use_routes
        alias_method :use_routes?, :use_routes
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @additional_ip_ranges_configs = args[:additional_ip_ranges_configs] if args.key?(:additional_ip_ranges_configs)
          @additional_pod_ranges_config = args[:additional_pod_ranges_config] if args.key?(:additional_pod_ranges_config)
          @allow_route_overlap = args[:allow_route_overlap] if args.key?(:allow_route_overlap)
          @auto_ipam_config = args[:auto_ipam_config] if args.key?(:auto_ipam_config)
          @cluster_ipv4_cidr = args[:cluster_ipv4_cidr] if args.key?(:cluster_ipv4_cidr)
          @cluster_ipv4_cidr_block = args[:cluster_ipv4_cidr_block] if args.key?(:cluster_ipv4_cidr_block)
          @cluster_secondary_range_name = args[:cluster_secondary_range_name] if args.key?(:cluster_secondary_range_name)
          @create_subnetwork = args[:create_subnetwork] if args.key?(:create_subnetwork)
          @default_pod_ipv4_range_utilization = args[:default_pod_ipv4_range_utilization] if args.key?(:default_pod_ipv4_range_utilization)
          @ipv6_access_type = args[:ipv6_access_type] if args.key?(:ipv6_access_type)
          @network_tier_config = args[:network_tier_config] if args.key?(:network_tier_config)
          @node_ipv4_cidr = args[:node_ipv4_cidr] if args.key?(:node_ipv4_cidr)
          @node_ipv4_cidr_block = args[:node_ipv4_cidr_block] if args.key?(:node_ipv4_cidr_block)
          @pod_cidr_overprovision_config = args[:pod_cidr_overprovision_config] if args.key?(:pod_cidr_overprovision_config)
          @services_ipv4_cidr = args[:services_ipv4_cidr] if args.key?(:services_ipv4_cidr)
          @services_ipv4_cidr_block = args[:services_ipv4_cidr_block] if args.key?(:services_ipv4_cidr_block)
          @services_ipv6_cidr_block = args[:services_ipv6_cidr_block] if args.key?(:services_ipv6_cidr_block)
          @services_secondary_range_name = args[:services_secondary_range_name] if args.key?(:services_secondary_range_name)
          @stack_type = args[:stack_type] if args.key?(:stack_type)
          @subnet_ipv6_cidr_block = args[:subnet_ipv6_cidr_block] if args.key?(:subnet_ipv6_cidr_block)
          @subnetwork_name = args[:subnetwork_name] if args.key?(:subnetwork_name)
          @tpu_ipv4_cidr_block = args[:tpu_ipv4_cidr_block] if args.key?(:tpu_ipv4_cidr_block)
          @use_ip_aliases = args[:use_ip_aliases] if args.key?(:use_ip_aliases)
          @use_routes = args[:use_routes] if args.key?(:use_routes)
        end
      end
      
      # IP endpoints configuration.
      class IpEndpointsConfig
        include Google::Apis::Core::Hashable
      
        # Configuration options for the master authorized networks feature. Enabled
        # master authorized networks will disallow all external traffic to access
        # Kubernetes master through HTTPS except traffic from the given CIDR blocks,
        # Google Compute Engine Public IPs and Google Prod IPs.
        # Corresponds to the JSON property `authorizedNetworksConfig`
        # @return [Google::Apis::ContainerV1beta1::MasterAuthorizedNetworksConfig]
        attr_accessor :authorized_networks_config
      
        # Controls whether the control plane allows access through a public IP. It is
        # invalid to specify both PrivateClusterConfig.enablePrivateEndpoint and this
        # field at the same time.
        # Corresponds to the JSON property `enablePublicEndpoint`
        # @return [Boolean]
        attr_accessor :enable_public_endpoint
        alias_method :enable_public_endpoint?, :enable_public_endpoint
      
        # Controls whether to allow direct IP access.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Controls whether the control plane's private endpoint is accessible from
        # sources in other regions. It is invalid to specify both
        # PrivateClusterMasterGlobalAccessConfig.enabled and this field at the same time.
        # Corresponds to the JSON property `globalAccess`
        # @return [Boolean]
        attr_accessor :global_access
        alias_method :global_access?, :global_access
      
        # Output only. The internal IP address of this cluster's control plane. Only
        # populated if enabled.
        # Corresponds to the JSON property `privateEndpoint`
        # @return [String]
        attr_accessor :private_endpoint
      
        # Subnet to provision the master's private endpoint during cluster creation.
        # Specified in projects/*/regions/*/subnetworks/* format. It is invalid to
        # specify both PrivateClusterConfig.privateEndpointSubnetwork and this field at
        # the same time.
        # Corresponds to the JSON property `privateEndpointSubnetwork`
        # @return [String]
        attr_accessor :private_endpoint_subnetwork
      
        # Output only. The external IP address of this cluster's control plane. Only
        # populated if enabled.
        # Corresponds to the JSON property `publicEndpoint`
        # @return [String]
        attr_accessor :public_endpoint
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @authorized_networks_config = args[:authorized_networks_config] if args.key?(:authorized_networks_config)
          @enable_public_endpoint = args[:enable_public_endpoint] if args.key?(:enable_public_endpoint)
          @enabled = args[:enabled] if args.key?(:enabled)
          @global_access = args[:global_access] if args.key?(:global_access)
          @private_endpoint = args[:private_endpoint] if args.key?(:private_endpoint)
          @private_endpoint_subnetwork = args[:private_endpoint_subnetwork] if args.key?(:private_endpoint_subnetwork)
          @public_endpoint = args[:public_endpoint] if args.key?(:public_endpoint)
        end
      end
      
      # IdentityServiceConfig is configuration for Identity Service which allows
      # customers to use external identity providers with the K8S API
      class IdentityServiceConfig
        include Google::Apis::Core::Hashable
      
        # Whether to enable the Identity Service component
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # InitScript provide a simply bash script to be executed on the node.
      class InitScript
        include Google::Apis::Core::Hashable
      
        # Optional. The optional arguments line to be passed to the init script.
        # Corresponds to the JSON property `args`
        # @return [Array<String>]
        attr_accessor :args
      
        # The resource name of the secret manager secret hosting the init script. Both
        # global and regional secrets are supported with format below: Global secret:
        # projects/`project`/secrets/`secret`/versions/`version` Regional secret:
        # projects/`project`/locations/`location`/secrets/`secret`/versions/`version`
        # Example: projects/1234567890/secrets/script_1/versions/1. Accept version
        # number only, not support version alias. User can't configure both
        # gcp_secret_manager_secret_uri and gcs_uri.
        # Corresponds to the JSON property `gcpSecretManagerSecretUri`
        # @return [String]
        attr_accessor :gcp_secret_manager_secret_uri
      
        # The generation of the init script stored in Gloud Storage. This is the
        # required field to identify the version of the init script. User can get the
        # genetaion from `gcloud storage objects describe gs://BUCKET_NAME/OBJECT_NAME --
        # format="value(generation)"` or from the "Version history" tab of the object in
        # the Cloud Console UI.
        # Corresponds to the JSON property `gcsGeneration`
        # @return [Fixnum]
        attr_accessor :gcs_generation
      
        # The Cloud Storage URI for storing the init script. Format: gs://BUCKET_NAME/
        # OBJECT_NAME The service account on the node pool must have read access to the
        # object. User can't configure both gcs_uri and gcp_secret_manager_secret_uri.
        # Corresponds to the JSON property `gcsUri`
        # @return [String]
        attr_accessor :gcs_uri
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @args = args[:args] if args.key?(:args)
          @gcp_secret_manager_secret_uri = args[:gcp_secret_manager_secret_uri] if args.key?(:gcp_secret_manager_secret_uri)
          @gcs_generation = args[:gcs_generation] if args.key?(:gcs_generation)
          @gcs_uri = args[:gcs_uri] if args.key?(:gcs_uri)
        end
      end
      
      # IntraNodeVisibilityConfig contains the desired config of the intra-node
      # visibility on this cluster.
      class IntraNodeVisibilityConfig
        include Google::Apis::Core::Hashable
      
        # Enables intra node visibility for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration options for Istio addon.
      class IstioConfig
        include Google::Apis::Core::Hashable
      
        # The specified Istio auth mode, either none, or mutual TLS.
        # Corresponds to the JSON property `auth`
        # @return [String]
        attr_accessor :auth
      
        # Whether Istio is enabled for this cluster.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auth = args[:auth] if args.key?(:auth)
          @disabled = args[:disabled] if args.key?(:disabled)
        end
      end
      
      # Jwk is a JSON Web Key as specified in RFC 7517
      class Jwk
        include Google::Apis::Core::Hashable
      
        # Algorithm.
        # Corresponds to the JSON property `alg`
        # @return [String]
        attr_accessor :alg
      
        # Used for ECDSA keys.
        # Corresponds to the JSON property `crv`
        # @return [String]
        attr_accessor :crv
      
        # Used for RSA keys.
        # Corresponds to the JSON property `e`
        # @return [String]
        attr_accessor :e
      
        # Key ID.
        # Corresponds to the JSON property `kid`
        # @return [String]
        attr_accessor :kid
      
        # Key Type.
        # Corresponds to the JSON property `kty`
        # @return [String]
        attr_accessor :kty
      
        # Used for RSA keys.
        # Corresponds to the JSON property `n`
        # @return [String]
        attr_accessor :n
      
        # Permitted uses for the public keys.
        # Corresponds to the JSON property `use`
        # @return [String]
        attr_accessor :use
      
        # Used for ECDSA keys.
        # Corresponds to the JSON property `x`
        # @return [String]
        attr_accessor :x
      
        # Used for ECDSA keys.
        # Corresponds to the JSON property `y`
        # @return [String]
        attr_accessor :y
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @alg = args[:alg] if args.key?(:alg)
          @crv = args[:crv] if args.key?(:crv)
          @e = args[:e] if args.key?(:e)
          @kid = args[:kid] if args.key?(:kid)
          @kty = args[:kty] if args.key?(:kty)
          @n = args[:n] if args.key?(:n)
          @use = args[:use] if args.key?(:use)
          @x = args[:x] if args.key?(:x)
          @y = args[:y] if args.key?(:y)
        end
      end
      
      # Kubernetes open source beta apis enabled on the cluster.
      class K8sBetaApiConfig
        include Google::Apis::Core::Hashable
      
        # api name, e.g. storage.k8s.io/v1beta1/csistoragecapacities.
        # Corresponds to the JSON property `enabledApis`
        # @return [Array<String>]
        attr_accessor :enabled_apis
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled_apis = args[:enabled_apis] if args.key?(:enabled_apis)
        end
      end
      
      # Configuration options for the KALM addon.
      class KalmConfig
        include Google::Apis::Core::Hashable
      
        # Whether KALM is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Definition of possible additional kernel command line arguments to be
      # configured to the kernel.
      class KernelCommandlineOverrides
        include Google::Apis::Core::Hashable
      
        # Optional. Defines the change of init_on_alloc.
        # Corresponds to the JSON property `initOnAlloc`
        # @return [String]
        attr_accessor :init_on_alloc
      
        # Optional. Defines the change of spec_rstack_overflow.
        # Corresponds to the JSON property `specRstackOverflow`
        # @return [String]
        attr_accessor :spec_rstack_overflow
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @init_on_alloc = args[:init_on_alloc] if args.key?(:init_on_alloc)
          @spec_rstack_overflow = args[:spec_rstack_overflow] if args.key?(:spec_rstack_overflow)
        end
      end
      
      # Parameters that can be configured on the kernel.
      class KernelOverrides
        include Google::Apis::Core::Hashable
      
        # Definition of possible additional kernel command line arguments to be
        # configured to the kernel.
        # Corresponds to the JSON property `kernelCommandlineOverrides`
        # @return [Google::Apis::ContainerV1beta1::KernelCommandlineOverrides]
        attr_accessor :kernel_commandline_overrides
      
        # lrugen (Multi-Gen LRU) options See https://docs.kernel.org/admin-guide/mm/
        # multigen_lru.html
        # Corresponds to the JSON property `lruGen`
        # @return [Google::Apis::ContainerV1beta1::LruGen]
        attr_accessor :lru_gen
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @kernel_commandline_overrides = args[:kernel_commandline_overrides] if args.key?(:kernel_commandline_overrides)
          @lru_gen = args[:lru_gen] if args.key?(:lru_gen)
        end
      end
      
      # Contains expiry information about the kubelet certificate.
      class KubeletCertInfo
        include Google::Apis::Core::Hashable
      
        # Output only.
        # Corresponds to the JSON property `nonTpmBootstrapCertExpireTime`
        # @return [String]
        attr_accessor :non_tpm_bootstrap_cert_expire_time
      
        # Output only.
        # Corresponds to the JSON property `tpmBootstrapCertExpireTime`
        # @return [String]
        attr_accessor :tpm_bootstrap_cert_expire_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @non_tpm_bootstrap_cert_expire_time = args[:non_tpm_bootstrap_cert_expire_time] if args.key?(:non_tpm_bootstrap_cert_expire_time)
          @tpm_bootstrap_cert_expire_time = args[:tpm_bootstrap_cert_expire_time] if args.key?(:tpm_bootstrap_cert_expire_time)
        end
      end
      
      # Configuration for the Kubernetes Dashboard.
      class KubernetesDashboard
        include Google::Apis::Core::Hashable
      
        # Whether the Kubernetes Dashboard is enabled for this cluster.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disabled = args[:disabled] if args.key?(:disabled)
        end
      end
      
      # lrugen (Multi-Gen LRU) options See https://docs.kernel.org/admin-guide/mm/
      # multigen_lru.html
      class LruGen
        include Google::Apis::Core::Hashable
      
        # Optional. Enable lrugen.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Optional. Users can write N to min_ttl_ms to prevent the working set of N
        # milliseconds from getting evicted.
        # Corresponds to the JSON property `minTtlMs`
        # @return [Fixnum]
        attr_accessor :min_ttl_ms
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @min_ttl_ms = args[:min_ttl_ms] if args.key?(:min_ttl_ms)
        end
      end
      
      # Configuration for the legacy Attribute Based Access Control authorization mode.
      class LegacyAbac
        include Google::Apis::Core::Hashable
      
        # Whether the ABAC authorizer is enabled for this cluster. When enabled,
        # identities in the system, including service accounts, nodes, and controllers,
        # will have statically granted permissions beyond those provided by the RBAC
        # configuration or IAM.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Parameters that can be configured on Linux nodes.
      class LinuxNodeConfig
        include Google::Apis::Core::Hashable
      
        # AccurateTimeConfig contains configuration for the accurate time
        # synchronization feature.
        # Corresponds to the JSON property `accurateTimeConfig`
        # @return [Google::Apis::ContainerV1beta1::AccurateTimeConfig]
        attr_accessor :accurate_time_config
      
        # Optional. Additional entries to be added to /etc/hosts.
        # Corresponds to the JSON property `additionalEtcHosts`
        # @return [Array<Google::Apis::ContainerV1beta1::EtcHostsEntry>]
        attr_accessor :additional_etc_hosts
      
        # Optional. Additional entries to be added to /etc/resolv.conf.
        # Corresponds to the JSON property `additionalEtcResolvConf`
        # @return [Array<Google::Apis::ContainerV1beta1::ResolvedConfEntry>]
        attr_accessor :additional_etc_resolv_conf
      
        # Optional. Additional entries to be added to /etc/systemd/resolved.conf.
        # Corresponds to the JSON property `additionalEtcSystemdResolvedConf`
        # @return [Array<Google::Apis::ContainerV1beta1::ResolvedConfEntry>]
        attr_accessor :additional_etc_systemd_resolved_conf
      
        # cgroup_mode specifies the cgroup mode to be used on the node.
        # Corresponds to the JSON property `cgroupMode`
        # @return [String]
        attr_accessor :cgroup_mode
      
        # Support for running custom init code while bootstrapping nodes.
        # Corresponds to the JSON property `customNodeInit`
        # @return [Google::Apis::ContainerV1beta1::CustomNodeInit]
        attr_accessor :custom_node_init
      
        # DiskIoScheduler contains the configuration for the disk IO scheduler.
        # Corresponds to the JSON property `diskIoScheduler`
        # @return [Google::Apis::ContainerV1beta1::DiskIoScheduler]
        attr_accessor :disk_io_scheduler
      
        # Hugepages amount in both 2m and 1g size
        # Corresponds to the JSON property `hugepages`
        # @return [Google::Apis::ContainerV1beta1::HugepagesConfig]
        attr_accessor :hugepages
      
        # Parameters that can be configured on the kernel.
        # Corresponds to the JSON property `kernelOverrides`
        # @return [Google::Apis::ContainerV1beta1::KernelOverrides]
        attr_accessor :kernel_overrides
      
        # Configuration for kernel module loading on nodes.
        # Corresponds to the JSON property `nodeKernelModuleLoading`
        # @return [Google::Apis::ContainerV1beta1::NodeKernelModuleLoading]
        attr_accessor :node_kernel_module_loading
      
        # Configuration settings for VFIO (Virtual Function I/O) on a node. VFIO allows
        # safe, unprivileged, userspace drivers to access I/O devices.
        # Corresponds to the JSON property `nodeVfioConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeVfioConfig]
        attr_accessor :node_vfio_config
      
        # Configuration for swap memory on a node pool.
        # Corresponds to the JSON property `swapConfig`
        # @return [Google::Apis::ContainerV1beta1::SwapConfig]
        attr_accessor :swap_config
      
        # The Linux kernel parameters to be applied to the nodes and all pods running on
        # the nodes. The following parameters are supported. net.core.busy_poll net.core.
        # busy_read net.core.netdev_max_backlog net.core.rmem_max net.core.rmem_default
        # net.core.wmem_default net.core.wmem_max net.core.optmem_max net.core.somaxconn
        # net.ipv4.neigh.default.gc_thresh1 net.ipv4.neigh.default.gc_thresh2 net.ipv4.
        # neigh.default.gc_thresh3 net.ipv4.tcp_rmem net.ipv4.tcp_wmem net.ipv4.
        # tcp_tw_reuse net.ipv4.tcp_mtu_probing net.ipv4.tcp_max_orphans net.ipv4.
        # tcp_max_tw_buckets net.ipv4.tcp_syn_retries net.ipv4.tcp_ecn net.ipv4.
        # tcp_congestion_control net.netfilter.nf_conntrack_max net.netfilter.
        # nf_conntrack_buckets net.netfilter.nf_conntrack_tcp_timeout_close_wait net.
        # netfilter.nf_conntrack_tcp_timeout_time_wait net.netfilter.
        # nf_conntrack_tcp_timeout_established net.netfilter.nf_conntrack_acct kernel.
        # keys.maxkeys kernel.keys.maxbytes kernel.shmmni kernel.shmmax kernel.shmall
        # kernel.core_pattern kernel.perf_event_paranoid kernel.sched_rt_runtime_us
        # kernel.softlockup_panic kernel.yama.ptrace_scope kernel.kptr_restrict kernel.
        # dmesg_restrict kernel.sysrq fs.aio-max-nr fs.file-max fs.inotify.
        # max_user_instances fs.inotify.max_user_watches fs.nr_open vm.
        # dirty_background_ratio vm.dirty_background_bytes vm.dirty_expire_centisecs vm.
        # dirty_ratio vm.dirty_bytes vm.dirty_writeback_centisecs vm.max_map_count vm.
        # overcommit_memory vm.overcommit_ratio vm.vfs_cache_pressure vm.swappiness vm.
        # watermark_scale_factor vm.min_free_kbytes
        # Corresponds to the JSON property `sysctls`
        # @return [Hash<String,String>]
        attr_accessor :sysctls
      
        # Optional. Configures the timezone of the node.
        # Corresponds to the JSON property `timeZone`
        # @return [String]
        attr_accessor :time_zone
      
        # Optional. Defines the transparent hugepage defrag configuration on the node.
        # VM hugepage allocation can be managed by either limiting defragmentation for
        # delayed allocation or skipping it entirely for immediate allocation only. See
        # https://docs.kernel.org/admin-guide/mm/transhuge.html for more details.
        # Corresponds to the JSON property `transparentHugepageDefrag`
        # @return [String]
        attr_accessor :transparent_hugepage_defrag
      
        # Optional. Transparent hugepage support for anonymous memory can be entirely
        # disabled (mostly for debugging purposes) or only enabled inside MADV_HUGEPAGE
        # regions (to avoid the risk of consuming more memory resources) or enabled
        # system wide. See https://docs.kernel.org/admin-guide/mm/transhuge.html for
        # more details.
        # Corresponds to the JSON property `transparentHugepageEnabled`
        # @return [String]
        attr_accessor :transparent_hugepage_enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accurate_time_config = args[:accurate_time_config] if args.key?(:accurate_time_config)
          @additional_etc_hosts = args[:additional_etc_hosts] if args.key?(:additional_etc_hosts)
          @additional_etc_resolv_conf = args[:additional_etc_resolv_conf] if args.key?(:additional_etc_resolv_conf)
          @additional_etc_systemd_resolved_conf = args[:additional_etc_systemd_resolved_conf] if args.key?(:additional_etc_systemd_resolved_conf)
          @cgroup_mode = args[:cgroup_mode] if args.key?(:cgroup_mode)
          @custom_node_init = args[:custom_node_init] if args.key?(:custom_node_init)
          @disk_io_scheduler = args[:disk_io_scheduler] if args.key?(:disk_io_scheduler)
          @hugepages = args[:hugepages] if args.key?(:hugepages)
          @kernel_overrides = args[:kernel_overrides] if args.key?(:kernel_overrides)
          @node_kernel_module_loading = args[:node_kernel_module_loading] if args.key?(:node_kernel_module_loading)
          @node_vfio_config = args[:node_vfio_config] if args.key?(:node_vfio_config)
          @swap_config = args[:swap_config] if args.key?(:swap_config)
          @sysctls = args[:sysctls] if args.key?(:sysctls)
          @time_zone = args[:time_zone] if args.key?(:time_zone)
          @transparent_hugepage_defrag = args[:transparent_hugepage_defrag] if args.key?(:transparent_hugepage_defrag)
          @transparent_hugepage_enabled = args[:transparent_hugepage_enabled] if args.key?(:transparent_hugepage_enabled)
        end
      end
      
      # Response message for listing AcceleratorNetworkProfiles.
      class ListAcceleratorNetworkProfilesResponse
        include Google::Apis::Core::Hashable
      
        # A list of AcceleratorNetworkProfile resources in the specified parent.
        # Corresponds to the JSON property `acceleratorNetworkProfiles`
        # @return [Array<Google::Apis::ContainerV1beta1::AcceleratorNetworkProfile>]
        attr_accessor :accelerator_network_profiles
      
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
          @accelerator_network_profiles = args[:accelerator_network_profiles] if args.key?(:accelerator_network_profiles)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
        end
      end
      
      # ListClustersResponse is the result of ListClustersRequest.
      class ListClustersResponse
        include Google::Apis::Core::Hashable
      
        # A list of clusters in the project in the specified zone, or across all ones.
        # Corresponds to the JSON property `clusters`
        # @return [Array<Google::Apis::ContainerV1beta1::Cluster>]
        attr_accessor :clusters
      
        # If any zones are listed here, the list of clusters returned may be missing
        # those zones.
        # Corresponds to the JSON property `missingZones`
        # @return [Array<String>]
        attr_accessor :missing_zones
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @clusters = args[:clusters] if args.key?(:clusters)
          @missing_zones = args[:missing_zones] if args.key?(:missing_zones)
        end
      end
      
      # ListLocationsResponse returns the list of all GKE locations and their
      # recommendation state.
      class ListLocationsResponse
        include Google::Apis::Core::Hashable
      
        # A full list of GKE locations.
        # Corresponds to the JSON property `locations`
        # @return [Array<Google::Apis::ContainerV1beta1::Location>]
        attr_accessor :locations
      
        # Only return ListLocationsResponse that occur after the page_token. This value
        # should be populated from the ListLocationsResponse.next_page_token if that
        # response token was set (which happens when listing more Locations than fit in
        # a single ListLocationsResponse).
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
      
      # ListNodePoolsResponse is the result of ListNodePoolsRequest.
      class ListNodePoolsResponse
        include Google::Apis::Core::Hashable
      
        # A list of node pools for a cluster.
        # Corresponds to the JSON property `nodePools`
        # @return [Array<Google::Apis::ContainerV1beta1::NodePool>]
        attr_accessor :node_pools
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @node_pools = args[:node_pools] if args.key?(:node_pools)
        end
      end
      
      # ListOperationsResponse is the result of ListOperationsRequest.
      class ListOperationsResponse
        include Google::Apis::Core::Hashable
      
        # If any zones are listed here, the list of operations returned may be missing
        # the operations from those zones.
        # Corresponds to the JSON property `missingZones`
        # @return [Array<String>]
        attr_accessor :missing_zones
      
        # A list of operations in the project in the specified zone.
        # Corresponds to the JSON property `operations`
        # @return [Array<Google::Apis::ContainerV1beta1::Operation>]
        attr_accessor :operations
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @missing_zones = args[:missing_zones] if args.key?(:missing_zones)
          @operations = args[:operations] if args.key?(:operations)
        end
      end
      
      # ListUsableSubnetworksResponse is the response of ListUsableSubnetworksRequest.
      class ListUsableSubnetworksResponse
        include Google::Apis::Core::Hashable
      
        # This token allows you to get the next page of results for list requests. If
        # the number of results is larger than `page_size`, use the `next_page_token` as
        # a value for the query parameter `page_token` in the next request. The value
        # will become empty when there are no more pages.
        # Corresponds to the JSON property `nextPageToken`
        # @return [String]
        attr_accessor :next_page_token
      
        # A list of usable subnetworks in the specified network project.
        # Corresponds to the JSON property `subnetworks`
        # @return [Array<Google::Apis::ContainerV1beta1::UsableSubnetwork>]
        attr_accessor :subnetworks
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @next_page_token = args[:next_page_token] if args.key?(:next_page_token)
          @subnetworks = args[:subnetworks] if args.key?(:subnetworks)
        end
      end
      
      # LocalNvmeSsdBlockConfig contains configuration for using raw-block local NVMe
      # SSDs
      class LocalNvmeSsdBlockConfig
        include Google::Apis::Core::Hashable
      
        # Number of local NVMe SSDs to use. The limit for this value is dependent upon
        # the maximum number of disk available on a machine per zone. See: https://cloud.
        # google.com/compute/docs/disks/local-ssd for more information. A zero (or unset)
        # value has different meanings depending on machine type being used: 1. For pre-
        # Gen3 machines, which support flexible numbers of local ssds, zero (or unset)
        # means to disable using local SSDs as ephemeral storage. 2. For Gen3 machines
        # which dictate a specific number of local ssds, zero (or unset) means to use
        # the default number of local ssds that goes with that machine type. For example,
        # for a c3-standard-8-lssd machine, 2 local ssds would be provisioned. For c3-
        # standard-8 (which doesn't support local ssds), 0 will be provisioned. See
        # https://cloud.google.com/compute/docs/disks/local-ssd#choose_number_local_ssds
        # for more info.
        # Corresponds to the JSON property `localSsdCount`
        # @return [Fixnum]
        attr_accessor :local_ssd_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @local_ssd_count = args[:local_ssd_count] if args.key?(:local_ssd_count)
        end
      end
      
      # Location returns the location name, and if the location is recommended for GKE
      # cluster scheduling.
      class Location
        include Google::Apis::Core::Hashable
      
        # Contains the name of the resource requested. Specified in the format `projects/
        # */locations/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Whether the location is recommended for GKE cluster scheduling.
        # Corresponds to the JSON property `recommended`
        # @return [Boolean]
        attr_accessor :recommended
        alias_method :recommended?, :recommended
      
        # Contains the type of location this Location is for. Regional or Zonal.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @recommended = args[:recommended] if args.key?(:recommended)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # LoggingComponentConfig is cluster logging component configuration.
      class LoggingComponentConfig
        include Google::Apis::Core::Hashable
      
        # Select components to collect logs. An empty set would disable all logging.
        # Corresponds to the JSON property `enableComponents`
        # @return [Array<String>]
        attr_accessor :enable_components
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_components = args[:enable_components] if args.key?(:enable_components)
        end
      end
      
      # LoggingConfig is cluster logging configuration.
      class LoggingConfig
        include Google::Apis::Core::Hashable
      
        # LoggingComponentConfig is cluster logging component configuration.
        # Corresponds to the JSON property `componentConfig`
        # @return [Google::Apis::ContainerV1beta1::LoggingComponentConfig]
        attr_accessor :component_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @component_config = args[:component_config] if args.key?(:component_config)
        end
      end
      
      # LoggingVariantConfig specifies the behaviour of the logging component.
      class LoggingVariantConfig
        include Google::Apis::Core::Hashable
      
        # Logging variant deployed on nodes.
        # Corresponds to the JSON property `variant`
        # @return [String]
        attr_accessor :variant
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @variant = args[:variant] if args.key?(:variant)
        end
      end
      
      # Configuration for the Lustre CSI driver.
      class LustreCsiDriverConfig
        include Google::Apis::Core::Hashable
      
        # When set to true, this disables multi-NIC support for the Lustre CSI driver.
        # By default, GKE enables multi-NIC support, which allows the Lustre CSI driver
        # to automatically detect and configure all suitable network interfaces on a
        # node to maximize I/O performance for demanding workloads.
        # Corresponds to the JSON property `disableMultiNic`
        # @return [Boolean]
        attr_accessor :disable_multi_nic
        alias_method :disable_multi_nic?, :disable_multi_nic
      
        # If set to true, the Lustre CSI driver will install Lustre kernel modules using
        # port 6988. This serves as a workaround for a port conflict with the gke-
        # metadata-server. This field is required ONLY under the following conditions: 1.
        # The GKE node version is older than 1.33.2-gke.4655000. 2. You're connecting
        # to a Lustre instance that has the 'gke-support-enabled' flag. Deprecated: This
        # flag is no longer required as of GKE node version 1.33.2-gke.4655000, unless
        # you are connecting to a Lustre instance that has the `gke-support-enabled`
        # flag.
        # Corresponds to the JSON property `enableLegacyLustrePort`
        # @return [Boolean]
        attr_accessor :enable_legacy_lustre_port
        alias_method :enable_legacy_lustre_port?, :enable_legacy_lustre_port
      
        # Whether the Lustre CSI driver is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disable_multi_nic = args[:disable_multi_nic] if args.key?(:disable_multi_nic)
          @enable_legacy_lustre_port = args[:enable_legacy_lustre_port] if args.key?(:enable_legacy_lustre_port)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Represents the Maintenance exclusion option.
      class MaintenanceExclusionOptions
        include Google::Apis::Core::Hashable
      
        # EndTimeBehavior specifies the behavior of the exclusion end time.
        # Corresponds to the JSON property `endTimeBehavior`
        # @return [String]
        attr_accessor :end_time_behavior
      
        # Scope specifies the upgrade scope which upgrades are blocked by the exclusion.
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_time_behavior = args[:end_time_behavior] if args.key?(:end_time_behavior)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # MaintenancePolicy defines the maintenance policy to be used for the cluster.
      class MaintenancePolicy
        include Google::Apis::Core::Hashable
      
        # DisruptionBudget defines the upgrade disruption budget for the cluster control
        # plane.
        # Corresponds to the JSON property `disruptionBudget`
        # @return [Google::Apis::ContainerV1beta1::DisruptionBudget]
        attr_accessor :disruption_budget
      
        # A hash identifying the version of this policy, so that updates to fields of
        # the policy won't accidentally undo intermediate changes (and so that users of
        # the API unaware of some fields won't accidentally remove other fields). Make a
        # `get()` request to the cluster to get the current resource version and include
        # it with requests to set the policy.
        # Corresponds to the JSON property `resourceVersion`
        # @return [String]
        attr_accessor :resource_version
      
        # MaintenanceWindow defines the maintenance window to be used for the cluster.
        # Corresponds to the JSON property `window`
        # @return [Google::Apis::ContainerV1beta1::MaintenanceWindow]
        attr_accessor :window
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disruption_budget = args[:disruption_budget] if args.key?(:disruption_budget)
          @resource_version = args[:resource_version] if args.key?(:resource_version)
          @window = args[:window] if args.key?(:window)
        end
      end
      
      # MaintenanceWindow defines the maintenance window to be used for the cluster.
      class MaintenanceWindow
        include Google::Apis::Core::Hashable
      
        # Time window specified for daily maintenance operations.
        # Corresponds to the JSON property `dailyMaintenanceWindow`
        # @return [Google::Apis::ContainerV1beta1::DailyMaintenanceWindow]
        attr_accessor :daily_maintenance_window
      
        # Exceptions to maintenance window. Non-emergency maintenance should not occur
        # in these windows.
        # Corresponds to the JSON property `maintenanceExclusions`
        # @return [Hash<String,Google::Apis::ContainerV1beta1::TimeWindow>]
        attr_accessor :maintenance_exclusions
      
        # Represents an arbitrary window of time that recurs. Alternative to
        # RecurringTimeWindow, with renamed fields.
        # Corresponds to the JSON property `recurringMaintenanceWindow`
        # @return [Google::Apis::ContainerV1beta1::RecurringMaintenanceWindow]
        attr_accessor :recurring_maintenance_window
      
        # Represents an arbitrary window of time that recurs.
        # Corresponds to the JSON property `recurringWindow`
        # @return [Google::Apis::ContainerV1beta1::RecurringTimeWindow]
        attr_accessor :recurring_window
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @daily_maintenance_window = args[:daily_maintenance_window] if args.key?(:daily_maintenance_window)
          @maintenance_exclusions = args[:maintenance_exclusions] if args.key?(:maintenance_exclusions)
          @recurring_maintenance_window = args[:recurring_maintenance_window] if args.key?(:recurring_maintenance_window)
          @recurring_window = args[:recurring_window] if args.key?(:recurring_window)
        end
      end
      
      # ManagedMachineLearningDiagnosticsConfig is the configuration for the GKE
      # Managed Machine Learning Diagnostics pipeline.
      class ManagedMachineLearningDiagnosticsConfig
        include Google::Apis::Core::Hashable
      
        # Enable/Disable Managed Machine Learning Diagnostics.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # ManagedOpenTelemetryConfig is the configuration for the GKE Managed
      # OpenTelemetry pipeline.
      class ManagedOpenTelemetryConfig
        include Google::Apis::Core::Hashable
      
        # Scope of the Managed OpenTelemetry pipeline.
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # ManagedPrometheusConfig defines the configuration for Google Cloud Managed
      # Service for Prometheus.
      class ManagedPrometheusConfig
        include Google::Apis::Core::Hashable
      
        # AutoMonitoringConfig defines the configuration for GKE Workload Auto-
        # Monitoring.
        # Corresponds to the JSON property `autoMonitoringConfig`
        # @return [Google::Apis::ContainerV1beta1::AutoMonitoringConfig]
        attr_accessor :auto_monitoring_config
      
        # Enable Managed Collection.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_monitoring_config = args[:auto_monitoring_config] if args.key?(:auto_monitoring_config)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Master is the configuration for components on master.
      class Master
        include Google::Apis::Core::Hashable
      
        # CompatibilityStatus is the status regarding the control plane's compatibility.
        # Corresponds to the JSON property `compatibilityStatus`
        # @return [Google::Apis::ContainerV1beta1::CompatibilityStatus]
        attr_accessor :compatibility_status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @compatibility_status = args[:compatibility_status] if args.key?(:compatibility_status)
        end
      end
      
      # The authentication information for accessing the master endpoint.
      # Authentication can be done using HTTP basic auth or using client certificates.
      class MasterAuth
        include Google::Apis::Core::Hashable
      
        # Output only. Base64-encoded public certificate used by clients to authenticate
        # to the cluster endpoint. Issued only if client_certificate_config is set.
        # Corresponds to the JSON property `clientCertificate`
        # @return [String]
        attr_accessor :client_certificate
      
        # Configuration for client certificates on the cluster.
        # Corresponds to the JSON property `clientCertificateConfig`
        # @return [Google::Apis::ContainerV1beta1::ClientCertificateConfig]
        attr_accessor :client_certificate_config
      
        # Output only. Base64-encoded private key used by clients to authenticate to the
        # cluster endpoint.
        # Corresponds to the JSON property `clientKey`
        # @return [String]
        attr_accessor :client_key
      
        # Output only. Base64-encoded public certificate that is the root of trust for
        # the cluster.
        # Corresponds to the JSON property `clusterCaCertificate`
        # @return [String]
        attr_accessor :cluster_ca_certificate
      
        # The password to use for HTTP basic authentication to the master endpoint.
        # Because the master endpoint is open to the Internet, you should create a
        # strong password. If a password is provided for cluster creation, username must
        # be non-empty. Warning: basic authentication is deprecated, and will be removed
        # in GKE control plane versions 1.19 and newer. For a list of recommended
        # authentication methods, see: https://cloud.google.com/kubernetes-engine/docs/
        # how-to/api-server-authentication
        # Corresponds to the JSON property `password`
        # @return [String]
        attr_accessor :password
      
        # The username to use for HTTP basic authentication to the master endpoint. For
        # clusters v1.6.0 and later, basic authentication can be disabled by leaving
        # username unspecified (or setting it to the empty string). Warning: basic
        # authentication is deprecated, and will be removed in GKE control plane
        # versions 1.19 and newer. For a list of recommended authentication methods, see:
        # https://cloud.google.com/kubernetes-engine/docs/how-to/api-server-
        # authentication
        # Corresponds to the JSON property `username`
        # @return [String]
        attr_accessor :username
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @client_certificate = args[:client_certificate] if args.key?(:client_certificate)
          @client_certificate_config = args[:client_certificate_config] if args.key?(:client_certificate_config)
          @client_key = args[:client_key] if args.key?(:client_key)
          @cluster_ca_certificate = args[:cluster_ca_certificate] if args.key?(:cluster_ca_certificate)
          @password = args[:password] if args.key?(:password)
          @username = args[:username] if args.key?(:username)
        end
      end
      
      # Configuration options for the master authorized networks feature. Enabled
      # master authorized networks will disallow all external traffic to access
      # Kubernetes master through HTTPS except traffic from the given CIDR blocks,
      # Google Compute Engine Public IPs and Google Prod IPs.
      class MasterAuthorizedNetworksConfig
        include Google::Apis::Core::Hashable
      
        # cidr_blocks define up to 10 external networks that could access Kubernetes
        # master through HTTPS.
        # Corresponds to the JSON property `cidrBlocks`
        # @return [Array<Google::Apis::ContainerV1beta1::CidrBlock>]
        attr_accessor :cidr_blocks
      
        # Whether or not master authorized networks is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Whether master is accessible via Google Compute Engine Public IP addresses.
        # Corresponds to the JSON property `gcpPublicCidrsAccessEnabled`
        # @return [Boolean]
        attr_accessor :gcp_public_cidrs_access_enabled
        alias_method :gcp_public_cidrs_access_enabled?, :gcp_public_cidrs_access_enabled
      
        # Whether master authorized networks is enforced on private endpoint or not.
        # Corresponds to the JSON property `privateEndpointEnforcementEnabled`
        # @return [Boolean]
        attr_accessor :private_endpoint_enforcement_enabled
        alias_method :private_endpoint_enforcement_enabled?, :private_endpoint_enforcement_enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cidr_blocks = args[:cidr_blocks] if args.key?(:cidr_blocks)
          @enabled = args[:enabled] if args.key?(:enabled)
          @gcp_public_cidrs_access_enabled = args[:gcp_public_cidrs_access_enabled] if args.key?(:gcp_public_cidrs_access_enabled)
          @private_endpoint_enforcement_enabled = args[:private_endpoint_enforcement_enabled] if args.key?(:private_endpoint_enforcement_enabled)
        end
      end
      
      # Constraints applied to pods.
      class MaxPodsConstraint
        include Google::Apis::Core::Hashable
      
        # Constraint enforced on the max num of pods per node.
        # Corresponds to the JSON property `maxPodsPerNode`
        # @return [Fixnum]
        attr_accessor :max_pods_per_node
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_pods_per_node = args[:max_pods_per_node] if args.key?(:max_pods_per_node)
        end
      end
      
      # The option enables the Kubernetes NUMA-aware Memory Manager feature. Detailed
      # description about the feature can be found [here](https://kubernetes.io/docs/
      # tasks/administer-cluster/memory-manager/).
      class MemoryManager
        include Google::Apis::Core::Hashable
      
        # Controls the memory management policy on the Node. See https://kubernetes.io/
        # docs/tasks/administer-cluster/memory-manager/#policies The following values
        # are allowed. * "none" * "static" The default value is 'none' if unspecified.
        # Corresponds to the JSON property `policy`
        # @return [String]
        attr_accessor :policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy = args[:policy] if args.key?(:policy)
        end
      end
      
      # Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
      class MeshCertificates
        include Google::Apis::Core::Hashable
      
        # enable_certificates controls issuance of workload mTLS certificates. If set,
        # the GKE Workload Identity Certificates controller and node agent will be
        # deployed in the cluster, which can then be configured by creating a
        # WorkloadCertificateConfig Custom Resource. Requires Workload Identity (
        # workload_pool must be non-empty).
        # Corresponds to the JSON property `enableCertificates`
        # @return [Boolean]
        attr_accessor :enable_certificates
        alias_method :enable_certificates?, :enable_certificates
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_certificates = args[:enable_certificates] if args.key?(:enable_certificates)
        end
      end
      
      # Progress metric is (string, int|float|string) pair.
      class Metric
        include Google::Apis::Core::Hashable
      
        # For metrics with floating point value.
        # Corresponds to the JSON property `doubleValue`
        # @return [Float]
        attr_accessor :double_value
      
        # For metrics with integer value.
        # Corresponds to the JSON property `intValue`
        # @return [Fixnum]
        attr_accessor :int_value
      
        # Required. Metric name, e.g., "nodes total", "percent done".
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # For metrics with custom values (ratios, visual progress, etc.).
        # Corresponds to the JSON property `stringValue`
        # @return [String]
        attr_accessor :string_value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @double_value = args[:double_value] if args.key?(:double_value)
          @int_value = args[:int_value] if args.key?(:int_value)
          @name = args[:name] if args.key?(:name)
          @string_value = args[:string_value] if args.key?(:string_value)
        end
      end
      
      # MonitoringComponentConfig is cluster monitoring component configuration.
      class MonitoringComponentConfig
        include Google::Apis::Core::Hashable
      
        # Select components to collect metrics. An empty set would disable all
        # monitoring.
        # Corresponds to the JSON property `enableComponents`
        # @return [Array<String>]
        attr_accessor :enable_components
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_components = args[:enable_components] if args.key?(:enable_components)
        end
      end
      
      # MonitoringConfig is cluster monitoring configuration.
      class MonitoringConfig
        include Google::Apis::Core::Hashable
      
        # AdvancedDatapathObservabilityConfig specifies configuration of observability
        # features of advanced datapath.
        # Corresponds to the JSON property `advancedDatapathObservabilityConfig`
        # @return [Google::Apis::ContainerV1beta1::AdvancedDatapathObservabilityConfig]
        attr_accessor :advanced_datapath_observability_config
      
        # MonitoringComponentConfig is cluster monitoring component configuration.
        # Corresponds to the JSON property `componentConfig`
        # @return [Google::Apis::ContainerV1beta1::MonitoringComponentConfig]
        attr_accessor :component_config
      
        # ManagedPrometheusConfig defines the configuration for Google Cloud Managed
        # Service for Prometheus.
        # Corresponds to the JSON property `managedPrometheusConfig`
        # @return [Google::Apis::ContainerV1beta1::ManagedPrometheusConfig]
        attr_accessor :managed_prometheus_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @advanced_datapath_observability_config = args[:advanced_datapath_observability_config] if args.key?(:advanced_datapath_observability_config)
          @component_config = args[:component_config] if args.key?(:component_config)
          @managed_prometheus_config = args[:managed_prometheus_config] if args.key?(:managed_prometheus_config)
        end
      end
      
      # NetworkConfig reports the relative names of network & subnetwork.
      class NetworkConfig
        include Google::Apis::Core::Hashable
      
        # AmbientNetworkingConfig contains the desired config of Ambient Networking on
        # this cluster.
        # Corresponds to the JSON property `ambientNetworkingConfig`
        # @return [Google::Apis::ContainerV1beta1::AmbientNetworkingConfig]
        attr_accessor :ambient_networking_config
      
        # The desired datapath provider for this cluster. By default, uses the IPTables-
        # based kube-proxy implementation.
        # Corresponds to the JSON property `datapathProvider`
        # @return [String]
        attr_accessor :datapath_provider
      
        # DataplaneV2Config is the configuration for DPv2.
        # Corresponds to the JSON property `dataplaneV2Config`
        # @return [Google::Apis::ContainerV1beta1::DataplaneV2Config]
        attr_accessor :dataplane_v2_config
      
        # Controls whether by default nodes have private IP addresses only. It is
        # invalid to specify both PrivateClusterConfig.enablePrivateNodes and this field
        # at the same time. To update the default setting, use ClusterUpdate.
        # desired_default_enable_private_nodes
        # Corresponds to the JSON property `defaultEnablePrivateNodes`
        # @return [Boolean]
        attr_accessor :default_enable_private_nodes
        alias_method :default_enable_private_nodes?, :default_enable_private_nodes
      
        # DefaultSnatStatus contains the desired state of whether default sNAT should be
        # disabled on the cluster.
        # Corresponds to the JSON property `defaultSnatStatus`
        # @return [Google::Apis::ContainerV1beta1::DefaultSnatStatus]
        attr_accessor :default_snat_status
      
        # Disable L4 load balancer VPC firewalls to enable firewall policies.
        # Corresponds to the JSON property `disableL4LbFirewallReconciliation`
        # @return [Boolean]
        attr_accessor :disable_l4_lb_firewall_reconciliation
        alias_method :disable_l4_lb_firewall_reconciliation?, :disable_l4_lb_firewall_reconciliation
      
        # DNSConfig contains the desired set of options for configuring clusterDNS.
        # Corresponds to the JSON property `dnsConfig`
        # @return [Google::Apis::ContainerV1beta1::DnsConfig]
        attr_accessor :dns_config
      
        # Whether CiliumClusterWideNetworkPolicy is enabled on this cluster.
        # Corresponds to the JSON property `enableCiliumClusterwideNetworkPolicy`
        # @return [Boolean]
        attr_accessor :enable_cilium_clusterwide_network_policy
        alias_method :enable_cilium_clusterwide_network_policy?, :enable_cilium_clusterwide_network_policy
      
        # Whether FQDN Network Policy is enabled on this cluster.
        # Corresponds to the JSON property `enableFqdnNetworkPolicy`
        # @return [Boolean]
        attr_accessor :enable_fqdn_network_policy
        alias_method :enable_fqdn_network_policy?, :enable_fqdn_network_policy
      
        # Whether Intra-node visibility is enabled for this cluster. This makes same
        # node pod to pod traffic visible for VPC network.
        # Corresponds to the JSON property `enableIntraNodeVisibility`
        # @return [Boolean]
        attr_accessor :enable_intra_node_visibility
        alias_method :enable_intra_node_visibility?, :enable_intra_node_visibility
      
        # Whether L4ILB Subsetting is enabled for this cluster.
        # Corresponds to the JSON property `enableL4ilbSubsetting`
        # @return [Boolean]
        attr_accessor :enable_l4ilb_subsetting
        alias_method :enable_l4ilb_subsetting?, :enable_l4ilb_subsetting
      
        # Whether multi-networking is enabled for this cluster.
        # Corresponds to the JSON property `enableMultiNetworking`
        # @return [Boolean]
        attr_accessor :enable_multi_networking
        alias_method :enable_multi_networking?, :enable_multi_networking
      
        # GatewayAPIConfig contains the desired config of Gateway API on this cluster.
        # Corresponds to the JSON property `gatewayApiConfig`
        # @return [Google::Apis::ContainerV1beta1::GatewayApiConfig]
        attr_accessor :gateway_api_config
      
        # GranularNATConfig contains the configuration of Granular NAT for the cluster.
        # Corresponds to the JSON property `granularNatConfig`
        # @return [Google::Apis::ContainerV1beta1::GranularNatConfig]
        attr_accessor :granular_nat_config
      
        # Specify the details of in-transit encryption.
        # Corresponds to the JSON property `inTransitEncryptionConfig`
        # @return [String]
        attr_accessor :in_transit_encryption_config
      
        # Output only. The relative name of the Google Compute Engine [network](https://
        # cloud.google.com/compute/docs/networks-and-firewalls#networks) to which the
        # cluster is connected. Example: projects/my-project/global/networks/my-network
        # Corresponds to the JSON property `network`
        # @return [String]
        attr_accessor :network
      
        # Configuration of all network bandwidth tiers
        # Corresponds to the JSON property `networkPerformanceConfig`
        # @return [Google::Apis::ContainerV1beta1::ClusterNetworkPerformanceConfig]
        attr_accessor :network_performance_config
      
        # Optional. The network suite tier for this cluster.
        # Corresponds to the JSON property `networkSuite`
        # @return [String]
        attr_accessor :network_suite
      
        # The desired state of IPv6 connectivity to Google Services. By default, no
        # private IPv6 access to or from Google Services (all access will be via IPv4)
        # Corresponds to the JSON property `privateIpv6GoogleAccess`
        # @return [String]
        attr_accessor :private_ipv6_google_access
      
        # Config to block services with externalIPs field.
        # Corresponds to the JSON property `serviceExternalIpsConfig`
        # @return [Google::Apis::ContainerV1beta1::ServiceExternalIPsConfig]
        attr_accessor :service_external_ips_config
      
        # Output only. The relative name of the Google Compute Engine [subnetwork](https:
        # //cloud.google.com/compute/docs/vpc) to which the cluster is connected.
        # Example: projects/my-project/regions/us-central1/subnetworks/my-subnet
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ambient_networking_config = args[:ambient_networking_config] if args.key?(:ambient_networking_config)
          @datapath_provider = args[:datapath_provider] if args.key?(:datapath_provider)
          @dataplane_v2_config = args[:dataplane_v2_config] if args.key?(:dataplane_v2_config)
          @default_enable_private_nodes = args[:default_enable_private_nodes] if args.key?(:default_enable_private_nodes)
          @default_snat_status = args[:default_snat_status] if args.key?(:default_snat_status)
          @disable_l4_lb_firewall_reconciliation = args[:disable_l4_lb_firewall_reconciliation] if args.key?(:disable_l4_lb_firewall_reconciliation)
          @dns_config = args[:dns_config] if args.key?(:dns_config)
          @enable_cilium_clusterwide_network_policy = args[:enable_cilium_clusterwide_network_policy] if args.key?(:enable_cilium_clusterwide_network_policy)
          @enable_fqdn_network_policy = args[:enable_fqdn_network_policy] if args.key?(:enable_fqdn_network_policy)
          @enable_intra_node_visibility = args[:enable_intra_node_visibility] if args.key?(:enable_intra_node_visibility)
          @enable_l4ilb_subsetting = args[:enable_l4ilb_subsetting] if args.key?(:enable_l4ilb_subsetting)
          @enable_multi_networking = args[:enable_multi_networking] if args.key?(:enable_multi_networking)
          @gateway_api_config = args[:gateway_api_config] if args.key?(:gateway_api_config)
          @granular_nat_config = args[:granular_nat_config] if args.key?(:granular_nat_config)
          @in_transit_encryption_config = args[:in_transit_encryption_config] if args.key?(:in_transit_encryption_config)
          @network = args[:network] if args.key?(:network)
          @network_performance_config = args[:network_performance_config] if args.key?(:network_performance_config)
          @network_suite = args[:network_suite] if args.key?(:network_suite)
          @private_ipv6_google_access = args[:private_ipv6_google_access] if args.key?(:private_ipv6_google_access)
          @service_external_ips_config = args[:service_external_ips_config] if args.key?(:service_external_ips_config)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
        end
      end
      
      # Configuration of all network bandwidth tiers
      class NetworkPerformanceConfig
        include Google::Apis::Core::Hashable
      
        # Specifies the network bandwidth tier for the NodePool for traffic to external/
        # public IP addresses.
        # Corresponds to the JSON property `externalIpEgressBandwidthTier`
        # @return [String]
        attr_accessor :external_ip_egress_bandwidth_tier
      
        # Specifies the total network bandwidth tier for the NodePool.
        # Corresponds to the JSON property `totalEgressBandwidthTier`
        # @return [String]
        attr_accessor :total_egress_bandwidth_tier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @external_ip_egress_bandwidth_tier = args[:external_ip_egress_bandwidth_tier] if args.key?(:external_ip_egress_bandwidth_tier)
          @total_egress_bandwidth_tier = args[:total_egress_bandwidth_tier] if args.key?(:total_egress_bandwidth_tier)
        end
      end
      
      # Configuration options for the NetworkPolicy feature. https://kubernetes.io/
      # docs/concepts/services-networking/networkpolicies/
      class NetworkPolicy
        include Google::Apis::Core::Hashable
      
        # Whether network policy is enabled on the cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # The selected network policy provider.
        # Corresponds to the JSON property `provider`
        # @return [String]
        attr_accessor :provider
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @provider = args[:provider] if args.key?(:provider)
        end
      end
      
      # Configuration for NetworkPolicy. This only tracks whether the addon is enabled
      # or not on the Master, it does not track whether network policy is enabled for
      # the nodes.
      class NetworkPolicyConfig
        include Google::Apis::Core::Hashable
      
        # Whether NetworkPolicy is enabled for this cluster.
        # Corresponds to the JSON property `disabled`
        # @return [Boolean]
        attr_accessor :disabled
        alias_method :disabled?, :disabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disabled = args[:disabled] if args.key?(:disabled)
        end
      end
      
      # Collection of Compute Engine network tags that can be applied to a node's
      # underlying VM instance. (See `tags` field in [`NodeConfig`](/kubernetes-engine/
      # docs/reference/rest/v1/NodeConfig)).
      class NetworkTags
        include Google::Apis::Core::Hashable
      
        # List of network tags.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # NetworkTierConfig contains network tier information.
      class NetworkTierConfig
        include Google::Apis::Core::Hashable
      
        # Network tier configuration.
        # Corresponds to the JSON property `networkTier`
        # @return [String]
        attr_accessor :network_tier
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @network_tier = args[:network_tier] if args.key?(:network_tier)
        end
      end
      
      # Configuration for each network interface.
      class NicConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The full resource name of the Compute Engine Internal Range for
        # allocating the subnet's primary range. This field is OUTPUT_ONLY in the
        # current phase as the network configuration is automatically managed based on
        # the AcceleratorAutoConfig settings.
        # Corresponds to the JSON property `internalRange`
        # @return [String]
        attr_accessor :internal_range
      
        # Optional. MTU of the NIC. This field is OUTPUT_ONLY in the current phase as
        # the network configuration is automatically managed based on the
        # AcceleratorAutoConfig settings.
        # Corresponds to the JSON property `mtu`
        # @return [Fixnum]
        attr_accessor :mtu
      
        # Optional. The full resource name of the Compute Engine VPC to attach this NIC
        # to. This field is OUTPUT_ONLY in the current phase as the network
        # configuration is automatically managed based on the AcceleratorAutoConfig
        # settings.
        # Corresponds to the JSON property `network`
        # @return [String]
        attr_accessor :network
      
        # Optional. Compute Engine Network Profile URL/ID attached to the network. This
        # field is OUTPUT_ONLY in the current phase as the network configuration is
        # automatically managed based on the AcceleratorAutoConfig settings.
        # Corresponds to the JSON property `networkProfile`
        # @return [String]
        attr_accessor :network_profile
      
        # Optional. IP stack type for the NIC. This field is OUTPUT_ONLY in the current
        # phase as the network configuration is automatically managed based on the
        # AcceleratorAutoConfig settings.
        # Corresponds to the JSON property `stackType`
        # @return [String]
        attr_accessor :stack_type
      
        # Optional. The full resource name of the Compute Engine subnetwork to attach
        # this NIC to. This field is OUTPUT_ONLY in the current phase as the network
        # configuration is automatically managed based on the AcceleratorAutoConfig
        # settings.
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        # Optional. The type of the NIC. Currently supports GVNIC, IRDMA, MRDMA and IDPF.
        # This field is OUTPUT_ONLY in the current phase as the network configuration
        # is automatically managed based on the AcceleratorAutoConfig settings.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @internal_range = args[:internal_range] if args.key?(:internal_range)
          @mtu = args[:mtu] if args.key?(:mtu)
          @network = args[:network] if args.key?(:network)
          @network_profile = args[:network_profile] if args.key?(:network_profile)
          @stack_type = args[:stack_type] if args.key?(:stack_type)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # Specifies the NodeAffinity key, values, and affinity operator according to [
      # shared sole tenant node group affinities](https://cloud.google.com/compute/
      # docs/nodes/sole-tenant-nodes#node_affinity_and_anti-affinity).
      class NodeAffinity
        include Google::Apis::Core::Hashable
      
        # Key for NodeAffinity.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # Operator for NodeAffinity.
        # Corresponds to the JSON property `operator`
        # @return [String]
        attr_accessor :operator
      
        # Values for NodeAffinity.
        # Corresponds to the JSON property `values`
        # @return [Array<String>]
        attr_accessor :values
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @key = args[:key] if args.key?(:key)
          @operator = args[:operator] if args.key?(:operator)
          @values = args[:values] if args.key?(:values)
        end
      end
      
      # Parameters that describe the nodes in a cluster. GKE Autopilot clusters do not
      # recognize parameters in `NodeConfig`. Use AutoprovisioningNodePoolDefaults
      # instead.
      class NodeConfig
        include Google::Apis::Core::Hashable
      
        # A list of hardware accelerators to be attached to each node. See https://cloud.
        # google.com/compute/docs/gpus for more information about support for GPUs.
        # Corresponds to the JSON property `accelerators`
        # @return [Array<Google::Apis::ContainerV1beta1::AcceleratorConfig>]
        attr_accessor :accelerators
      
        # Specifies options for controlling advanced machine features.
        # Corresponds to the JSON property `advancedMachineFeatures`
        # @return [Google::Apis::ContainerV1beta1::AdvancedMachineFeatures]
        attr_accessor :advanced_machine_features
      
        # BootDisk specifies the boot disk configuration for node pools.
        # Corresponds to the JSON property `bootDisk`
        # @return [Google::Apis::ContainerV1beta1::BootDisk]
        attr_accessor :boot_disk
      
        # The Customer Managed Encryption Key used to encrypt the boot disk attached to
        # each node in the node pool. This should be of the form projects/[
        # KEY_PROJECT_ID]/locations/[LOCATION]/keyRings/[RING_NAME]/cryptoKeys/[KEY_NAME]
        # . For more information about protecting resources with Cloud KMS Keys please
        # see: https://cloud.google.com/compute/docs/disks/customer-managed-encryption
        # Corresponds to the JSON property `bootDiskKmsKey`
        # @return [String]
        attr_accessor :boot_disk_kms_key
      
        # ConfidentialNodes is configuration for the confidential nodes feature, which
        # makes nodes run on confidential VMs.
        # Corresponds to the JSON property `confidentialNodes`
        # @return [Google::Apis::ContainerV1beta1::ConfidentialNodes]
        attr_accessor :confidential_nodes
      
        # Consolidation delay defines duration after which the Cluster Autoscaler can
        # scale down underutilized nodes. If not set, nodes are scaled down by default
        # behavior, i.e. according to the chosen autoscaling profile.
        # Corresponds to the JSON property `consolidationDelay`
        # @return [String]
        attr_accessor :consolidation_delay
      
        # ContainerdConfig contains configuration to customize containerd.
        # Corresponds to the JSON property `containerdConfig`
        # @return [Google::Apis::ContainerV1beta1::ContainerdConfig]
        attr_accessor :containerd_config
      
        # Size of the disk attached to each node, specified in GB. The smallest allowed
        # disk size is 15 GB for node pools running GKE versions 1.36.2-gke.2933000 or
        # later. Or, for earlier versions, the smallest allowed disk size is 12 GB. If
        # unspecified, the default disk size is 100GB.
        # Corresponds to the JSON property `diskSizeGb`
        # @return [Fixnum]
        attr_accessor :disk_size_gb
      
        # Type of the disk attached to each node (e.g. 'pd-standard', 'pd-ssd' or 'pd-
        # balanced') If unspecified, the default disk type is 'pd-standard'
        # Corresponds to the JSON property `diskType`
        # @return [String]
        attr_accessor :disk_type
      
        # Output only. effective_cgroup_mode is the cgroup mode actually used by the
        # node pool. It is determined by the cgroup mode specified in the
        # LinuxNodeConfig or the default cgroup mode based on the cluster creation
        # version.
        # Corresponds to the JSON property `effectiveCgroupMode`
        # @return [String]
        attr_accessor :effective_cgroup_mode
      
        # Optional. Reserved for future use.
        # Corresponds to the JSON property `enableConfidentialStorage`
        # @return [Boolean]
        attr_accessor :enable_confidential_storage
        alias_method :enable_confidential_storage?, :enable_confidential_storage
      
        # EphemeralStorageConfig contains configuration for the ephemeral storage
        # filesystem.
        # Corresponds to the JSON property `ephemeralStorageConfig`
        # @return [Google::Apis::ContainerV1beta1::EphemeralStorageConfig]
        attr_accessor :ephemeral_storage_config
      
        # EphemeralStorageLocalSsdConfig contains configuration for the node ephemeral
        # storage using Local SSDs.
        # Corresponds to the JSON property `ephemeralStorageLocalSsdConfig`
        # @return [Google::Apis::ContainerV1beta1::EphemeralStorageLocalSsdConfig]
        attr_accessor :ephemeral_storage_local_ssd_config
      
        # Configuration of Fast Socket feature.
        # Corresponds to the JSON property `fastSocket`
        # @return [Google::Apis::ContainerV1beta1::FastSocket]
        attr_accessor :fast_socket
      
        # Flex Start flag for enabling Flex Start VM.
        # Corresponds to the JSON property `flexStart`
        # @return [Boolean]
        attr_accessor :flex_start
        alias_method :flex_start?, :flex_start
      
        # GcfsConfig contains configurations of Google Container File System.
        # Corresponds to the JSON property `gcfsConfig`
        # @return [Google::Apis::ContainerV1beta1::GcfsConfig]
        attr_accessor :gcfs_config
      
        # GPUDirectConfig specifies the GPU direct strategy on the node pool.
        # Corresponds to the JSON property `gpuDirectConfig`
        # @return [Google::Apis::ContainerV1beta1::GpuDirectConfig]
        attr_accessor :gpu_direct_config
      
        # Configuration of gVNIC feature.
        # Corresponds to the JSON property `gvnic`
        # @return [Google::Apis::ContainerV1beta1::VirtualNic]
        attr_accessor :gvnic
      
        # HostMaintenancePolicy contains the maintenance policy for the hosts on which
        # the GKE VMs run on.
        # Corresponds to the JSON property `hostMaintenancePolicy`
        # @return [Google::Apis::ContainerV1beta1::HostMaintenancePolicy]
        attr_accessor :host_maintenance_policy
      
        # The image type to use for this node. Note that for a given image type, the
        # latest version of it will be used. Please see https://cloud.google.com/
        # kubernetes-engine/docs/concepts/node-images for available image types.
        # Corresponds to the JSON property `imageType`
        # @return [String]
        attr_accessor :image_type
      
        # Node kubelet configs.
        # Corresponds to the JSON property `kubeletConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeKubeletConfig]
        attr_accessor :kubelet_config
      
        # The Kubernetes labels (key/value pairs) to apply to each node. The values in
        # this field are added to the set of default labels Kubernetes applies to nodes.
        # This field has the following restrictions: * Labels must use a valid
        # Kubernetes syntax and character set, as defined in https://kubernetes.io/docs/
        # concepts/overview/working-with-objects/labels/#syntax-and-character-set. *
        # This field supports up to 1,024 total characters in a single request.
        # Depending on the Kubernetes version, keys in this field might conflict with
        # the keys of the default labels, which might change which of your labels are
        # applied to the nodes. Assume that the behavior is unpredictable and avoid
        # label key conflicts. For more information about the default labels, see: https:
        # //kubernetes.io/docs/reference/labels-annotations-taints/
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Parameters that can be configured on Linux nodes.
        # Corresponds to the JSON property `linuxNodeConfig`
        # @return [Google::Apis::ContainerV1beta1::LinuxNodeConfig]
        attr_accessor :linux_node_config
      
        # LocalNvmeSsdBlockConfig contains configuration for using raw-block local NVMe
        # SSDs
        # Corresponds to the JSON property `localNvmeSsdBlockConfig`
        # @return [Google::Apis::ContainerV1beta1::LocalNvmeSsdBlockConfig]
        attr_accessor :local_nvme_ssd_block_config
      
        # The number of local SSD disks to be attached to the node. The limit for this
        # value is dependent upon the maximum number of disks available on a machine per
        # zone. See: https://cloud.google.com/compute/docs/disks/local-ssd for more
        # information.
        # Corresponds to the JSON property `localSsdCount`
        # @return [Fixnum]
        attr_accessor :local_ssd_count
      
        # Specifies which method should be used for encrypting the Local SSDs attached
        # to the node.
        # Corresponds to the JSON property `localSsdEncryptionMode`
        # @return [String]
        attr_accessor :local_ssd_encryption_mode
      
        # NodePoolLoggingConfig specifies logging configuration for node pools.
        # Corresponds to the JSON property `loggingConfig`
        # @return [Google::Apis::ContainerV1beta1::NodePoolLoggingConfig]
        attr_accessor :logging_config
      
        # The name of a Google Compute Engine [machine type](https://cloud.google.com/
        # compute/docs/machine-types). If unspecified, the default machine type is `e2-
        # medium`.
        # Corresponds to the JSON property `machineType`
        # @return [String]
        attr_accessor :machine_type
      
        # The maximum duration for the nodes to exist. If unspecified, the nodes can
        # exist indefinitely.
        # Corresponds to the JSON property `maxRunDuration`
        # @return [String]
        attr_accessor :max_run_duration
      
        # The metadata key/value pairs assigned to instances in the cluster. Keys must
        # conform to the regexp `[a-zA-Z0-9-_]+` and be less than 128 bytes in length.
        # These are reflected as part of a URL in the metadata server. Additionally, to
        # avoid ambiguity, keys must not conflict with any other metadata keys for the
        # project or be one of the reserved keys: - "cluster-location" - "cluster-name" -
        # "cluster-uid" - "configure-sh" - "containerd-configure-sh" - "enable-oslogin"
        # - "gci-ensure-gke-docker" - "gci-metrics-enabled" - "gci-update-strategy" - "
        # instance-template" - "kube-env" - "startup-script" - "user-data" - "disable-
        # address-manager" - "windows-startup-script-ps1" - "common-psm1" - "k8s-node-
        # setup-psm1" - "install-ssh-psm1" - "user-profile-psm1" Values are free-form
        # strings, and only have meaning as interpreted by the image running in the
        # instance. The only restriction placed on them is that each value's size must
        # be less than or equal to 32 KB. The total size of all keys and values must be
        # less than 512 KB.
        # Corresponds to the JSON property `metadata`
        # @return [Hash<String,String>]
        attr_accessor :metadata
      
        # Minimum CPU platform to be used by this instance. The instance may be
        # scheduled on the specified or newer CPU platform. Applicable values are the
        # friendly names of CPU platforms, such as `minCpuPlatform: "Intel Haswell"` or `
        # minCpuPlatform: "Intel Sandy Bridge"`. For more information, read [how to
        # specify min CPU platform](https://cloud.google.com/compute/docs/instances/
        # specify-min-cpu-platform).
        # Corresponds to the JSON property `minCpuPlatform`
        # @return [String]
        attr_accessor :min_cpu_platform
      
        # Setting this field will assign instances of this pool to run on the specified
        # node group. This is useful for running workloads on [sole tenant nodes](https:/
        # /cloud.google.com/compute/docs/nodes/sole-tenant-nodes).
        # Corresponds to the JSON property `nodeGroup`
        # @return [String]
        attr_accessor :node_group
      
        # CustomImageConfig contains the information r
        # Corresponds to the JSON property `nodeImageConfig`
        # @return [Google::Apis::ContainerV1beta1::CustomImageConfig]
        attr_accessor :node_image_config
      
        # The set of Google API scopes to be made available on all of the node VMs under
        # the "default" service account. The following scopes are recommended, but not
        # required, and by default are not included: * `https://www.googleapis.com/auth/
        # compute` is required for mounting persistent storage on your nodes. * `https://
        # www.googleapis.com/auth/devstorage.read_only` is required for communicating
        # with **gcr.io** (the [Artifact Registry](https://cloud.google.com/artifact-
        # registry/)). If unspecified, no scopes are added, unless Cloud Logging or
        # Cloud Monitoring are enabled, in which case their required scopes will be
        # added.
        # Corresponds to the JSON property `oauthScopes`
        # @return [Array<String>]
        attr_accessor :oauth_scopes
      
        # Whether the nodes are created as preemptible VM instances. See: https://cloud.
        # google.com/compute/docs/instances/preemptible for more information about
        # preemptible VM instances.
        # Corresponds to the JSON property `preemptible`
        # @return [Boolean]
        attr_accessor :preemptible
        alias_method :preemptible?, :preemptible
      
        # [ReservationAffinity](https://cloud.google.com/compute/docs/instances/
        # reserving-zonal-resources) is the configuration of desired reservation which
        # instances could take capacity from.
        # Corresponds to the JSON property `reservationAffinity`
        # @return [Google::Apis::ContainerV1beta1::ReservationAffinity]
        attr_accessor :reservation_affinity
      
        # The resource labels for the node pool to use to annotate any related Google
        # Compute Engine resources.
        # Corresponds to the JSON property `resourceLabels`
        # @return [Hash<String,String>]
        attr_accessor :resource_labels
      
        # A map of resource manager tag keys and values to be attached to the nodes for
        # managing Compute Engine firewalls using Network Firewall Policies. Tags must
        # be according to specifications in https://cloud.google.com/vpc/docs/tags-
        # firewalls-overview#specifications. A maximum of 5 tag key-value pairs can be
        # specified. Existing tags will be replaced with new values.
        # Corresponds to the JSON property `resourceManagerTags`
        # @return [Google::Apis::ContainerV1beta1::ResourceManagerTags]
        attr_accessor :resource_manager_tags
      
        # SandboxConfig contains configurations of the sandbox to use for the node.
        # Corresponds to the JSON property `sandboxConfig`
        # @return [Google::Apis::ContainerV1beta1::SandboxConfig]
        attr_accessor :sandbox_config
      
        # SecondaryBootDiskUpdateStrategy is a placeholder which will be extended in the
        # future to define different options for updating secondary boot disks.
        # Corresponds to the JSON property `secondaryBootDiskUpdateStrategy`
        # @return [Google::Apis::ContainerV1beta1::SecondaryBootDiskUpdateStrategy]
        attr_accessor :secondary_boot_disk_update_strategy
      
        # List of secondary boot disks attached to the nodes.
        # Corresponds to the JSON property `secondaryBootDisks`
        # @return [Array<Google::Apis::ContainerV1beta1::SecondaryBootDisk>]
        attr_accessor :secondary_boot_disks
      
        # The Google Cloud Platform Service Account to be used by the node VMs. Specify
        # the email address of the Service Account; otherwise, if no Service Account is
        # specified, the "default" service account is used.
        # Corresponds to the JSON property `serviceAccount`
        # @return [String]
        attr_accessor :service_account
      
        # A set of Shielded Instance options.
        # Corresponds to the JSON property `shieldedInstanceConfig`
        # @return [Google::Apis::ContainerV1beta1::ShieldedInstanceConfig]
        attr_accessor :shielded_instance_config
      
        # SoleTenantConfig contains the NodeAffinities to specify what shared sole
        # tenant node groups should back the node pool.
        # Corresponds to the JSON property `soleTenantConfig`
        # @return [Google::Apis::ContainerV1beta1::SoleTenantConfig]
        attr_accessor :sole_tenant_config
      
        # Spot flag for enabling Spot VM, which is a rebrand of the existing preemptible
        # flag.
        # Corresponds to the JSON property `spot`
        # @return [Boolean]
        attr_accessor :spot
        alias_method :spot?, :spot
      
        # List of Storage Pools where boot disks are provisioned.
        # Corresponds to the JSON property `storagePools`
        # @return [Array<String>]
        attr_accessor :storage_pools
      
        # The list of instance tags applied to all nodes. Tags are used to identify
        # valid sources or targets for network firewalls and are specified by the client
        # during cluster or node pool creation. Each tag within the list must comply
        # with RFC1035.
        # Corresponds to the JSON property `tags`
        # @return [Array<String>]
        attr_accessor :tags
      
        # TaintConfig contains the configuration for the taints of the node pool.
        # Corresponds to the JSON property `taintConfig`
        # @return [Google::Apis::ContainerV1beta1::TaintConfig]
        attr_accessor :taint_config
      
        # List of kubernetes taints to be applied to each node. For more information,
        # including usage and the valid values, see: https://kubernetes.io/docs/concepts/
        # configuration/taint-and-toleration/
        # Corresponds to the JSON property `taints`
        # @return [Array<Google::Apis::ContainerV1beta1::NodeTaint>]
        attr_accessor :taints
      
        # Parameters that can be configured on Windows nodes. Windows Node Config that
        # define the parameters that will be used to configure the Windows node pool
        # settings.
        # Corresponds to the JSON property `windowsNodeConfig`
        # @return [Google::Apis::ContainerV1beta1::WindowsNodeConfig]
        attr_accessor :windows_node_config
      
        # WorkloadMetadataConfig defines the metadata configuration to expose to
        # workloads on the node pool.
        # Corresponds to the JSON property `workloadMetadataConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadMetadataConfig]
        attr_accessor :workload_metadata_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accelerators = args[:accelerators] if args.key?(:accelerators)
          @advanced_machine_features = args[:advanced_machine_features] if args.key?(:advanced_machine_features)
          @boot_disk = args[:boot_disk] if args.key?(:boot_disk)
          @boot_disk_kms_key = args[:boot_disk_kms_key] if args.key?(:boot_disk_kms_key)
          @confidential_nodes = args[:confidential_nodes] if args.key?(:confidential_nodes)
          @consolidation_delay = args[:consolidation_delay] if args.key?(:consolidation_delay)
          @containerd_config = args[:containerd_config] if args.key?(:containerd_config)
          @disk_size_gb = args[:disk_size_gb] if args.key?(:disk_size_gb)
          @disk_type = args[:disk_type] if args.key?(:disk_type)
          @effective_cgroup_mode = args[:effective_cgroup_mode] if args.key?(:effective_cgroup_mode)
          @enable_confidential_storage = args[:enable_confidential_storage] if args.key?(:enable_confidential_storage)
          @ephemeral_storage_config = args[:ephemeral_storage_config] if args.key?(:ephemeral_storage_config)
          @ephemeral_storage_local_ssd_config = args[:ephemeral_storage_local_ssd_config] if args.key?(:ephemeral_storage_local_ssd_config)
          @fast_socket = args[:fast_socket] if args.key?(:fast_socket)
          @flex_start = args[:flex_start] if args.key?(:flex_start)
          @gcfs_config = args[:gcfs_config] if args.key?(:gcfs_config)
          @gpu_direct_config = args[:gpu_direct_config] if args.key?(:gpu_direct_config)
          @gvnic = args[:gvnic] if args.key?(:gvnic)
          @host_maintenance_policy = args[:host_maintenance_policy] if args.key?(:host_maintenance_policy)
          @image_type = args[:image_type] if args.key?(:image_type)
          @kubelet_config = args[:kubelet_config] if args.key?(:kubelet_config)
          @labels = args[:labels] if args.key?(:labels)
          @linux_node_config = args[:linux_node_config] if args.key?(:linux_node_config)
          @local_nvme_ssd_block_config = args[:local_nvme_ssd_block_config] if args.key?(:local_nvme_ssd_block_config)
          @local_ssd_count = args[:local_ssd_count] if args.key?(:local_ssd_count)
          @local_ssd_encryption_mode = args[:local_ssd_encryption_mode] if args.key?(:local_ssd_encryption_mode)
          @logging_config = args[:logging_config] if args.key?(:logging_config)
          @machine_type = args[:machine_type] if args.key?(:machine_type)
          @max_run_duration = args[:max_run_duration] if args.key?(:max_run_duration)
          @metadata = args[:metadata] if args.key?(:metadata)
          @min_cpu_platform = args[:min_cpu_platform] if args.key?(:min_cpu_platform)
          @node_group = args[:node_group] if args.key?(:node_group)
          @node_image_config = args[:node_image_config] if args.key?(:node_image_config)
          @oauth_scopes = args[:oauth_scopes] if args.key?(:oauth_scopes)
          @preemptible = args[:preemptible] if args.key?(:preemptible)
          @reservation_affinity = args[:reservation_affinity] if args.key?(:reservation_affinity)
          @resource_labels = args[:resource_labels] if args.key?(:resource_labels)
          @resource_manager_tags = args[:resource_manager_tags] if args.key?(:resource_manager_tags)
          @sandbox_config = args[:sandbox_config] if args.key?(:sandbox_config)
          @secondary_boot_disk_update_strategy = args[:secondary_boot_disk_update_strategy] if args.key?(:secondary_boot_disk_update_strategy)
          @secondary_boot_disks = args[:secondary_boot_disks] if args.key?(:secondary_boot_disks)
          @service_account = args[:service_account] if args.key?(:service_account)
          @shielded_instance_config = args[:shielded_instance_config] if args.key?(:shielded_instance_config)
          @sole_tenant_config = args[:sole_tenant_config] if args.key?(:sole_tenant_config)
          @spot = args[:spot] if args.key?(:spot)
          @storage_pools = args[:storage_pools] if args.key?(:storage_pools)
          @tags = args[:tags] if args.key?(:tags)
          @taint_config = args[:taint_config] if args.key?(:taint_config)
          @taints = args[:taints] if args.key?(:taints)
          @windows_node_config = args[:windows_node_config] if args.key?(:windows_node_config)
          @workload_metadata_config = args[:workload_metadata_config] if args.key?(:workload_metadata_config)
        end
      end
      
      # Subset of NodeConfig message that has defaults.
      class NodeConfigDefaults
        include Google::Apis::Core::Hashable
      
        # ContainerdConfig contains configuration to customize containerd.
        # Corresponds to the JSON property `containerdConfig`
        # @return [Google::Apis::ContainerV1beta1::ContainerdConfig]
        attr_accessor :containerd_config
      
        # GcfsConfig contains configurations of Google Container File System.
        # Corresponds to the JSON property `gcfsConfig`
        # @return [Google::Apis::ContainerV1beta1::GcfsConfig]
        attr_accessor :gcfs_config
      
        # HostMaintenancePolicy contains the maintenance policy for the hosts on which
        # the GKE VMs run on.
        # Corresponds to the JSON property `hostMaintenancePolicy`
        # @return [Google::Apis::ContainerV1beta1::HostMaintenancePolicy]
        attr_accessor :host_maintenance_policy
      
        # NodePoolLoggingConfig specifies logging configuration for node pools.
        # Corresponds to the JSON property `loggingConfig`
        # @return [Google::Apis::ContainerV1beta1::NodePoolLoggingConfig]
        attr_accessor :logging_config
      
        # Node kubelet configs.
        # Corresponds to the JSON property `nodeKubeletConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeKubeletConfig]
        attr_accessor :node_kubelet_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @containerd_config = args[:containerd_config] if args.key?(:containerd_config)
          @gcfs_config = args[:gcfs_config] if args.key?(:gcfs_config)
          @host_maintenance_policy = args[:host_maintenance_policy] if args.key?(:host_maintenance_policy)
          @logging_config = args[:logging_config] if args.key?(:logging_config)
          @node_kubelet_config = args[:node_kubelet_config] if args.key?(:node_kubelet_config)
        end
      end
      
      # NodeCreationConfig defines the settings of node creation mode.
      class NodeCreationConfig
        include Google::Apis::Core::Hashable
      
        # The mode of node creation.
        # Corresponds to the JSON property `nodeCreationMode`
        # @return [String]
        attr_accessor :node_creation_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @node_creation_mode = args[:node_creation_mode] if args.key?(:node_creation_mode)
        end
      end
      
      # NodeDrainConfig contains the node drain related configurations for this node
      # pool.
      class NodeDrainConfig
        include Google::Apis::Core::Hashable
      
        # The duration of the grace termination period for node drain.
        # Corresponds to the JSON property `graceTerminationDuration`
        # @return [String]
        attr_accessor :grace_termination_duration
      
        # The duration of the PDB timeout period for node drain.
        # Corresponds to the JSON property `pdbTimeoutDuration`
        # @return [String]
        attr_accessor :pdb_timeout_duration
      
        # Whether to respect PDB during node pool deletion.
        # Corresponds to the JSON property `respectPdbDuringNodePoolDeletion`
        # @return [Boolean]
        attr_accessor :respect_pdb_during_node_pool_deletion
        alias_method :respect_pdb_during_node_pool_deletion?, :respect_pdb_during_node_pool_deletion
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @grace_termination_duration = args[:grace_termination_duration] if args.key?(:grace_termination_duration)
          @pdb_timeout_duration = args[:pdb_timeout_duration] if args.key?(:pdb_timeout_duration)
          @respect_pdb_during_node_pool_deletion = args[:respect_pdb_during_node_pool_deletion] if args.key?(:respect_pdb_during_node_pool_deletion)
        end
      end
      
      # Configuration for kernel module loading on nodes.
      class NodeKernelModuleLoading
        include Google::Apis::Core::Hashable
      
        # Set the node module loading policy for nodes in the node pool.
        # Corresponds to the JSON property `policy`
        # @return [String]
        attr_accessor :policy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy = args[:policy] if args.key?(:policy)
        end
      end
      
      # Node kubelet configs.
      class NodeKubeletConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Defines a comma-separated allowlist of unsafe sysctls or sysctl
        # patterns (ending in `*`). The unsafe namespaced sysctl groups are `kernel.shm*`
        # , `kernel.msg*`, `kernel.sem`, `fs.mqueue.*`, and `net.*`. Leaving this
        # allowlist empty means they cannot be set on Pods. To allow certain sysctls or
        # sysctl patterns to be set on Pods, list them separated by commas. For example:
        # `kernel.msg*,net.ipv4.route.min_pmtu`. See https://kubernetes.io/docs/tasks/
        # administer-cluster/sysctl-cluster/ for more details.
        # Corresponds to the JSON property `allowedUnsafeSysctls`
        # @return [Array<String>]
        attr_accessor :allowed_unsafe_sysctls
      
        # Optional. Defines the maximum number of container log files that can be
        # present for a container. See https://kubernetes.io/docs/concepts/cluster-
        # administration/logging/#log-rotation The value must be an integer between 2
        # and 10, inclusive. The default value is 5 if unspecified.
        # Corresponds to the JSON property `containerLogMaxFiles`
        # @return [Fixnum]
        attr_accessor :container_log_max_files
      
        # Optional. Defines the maximum size of the container log file before it is
        # rotated. See https://kubernetes.io/docs/concepts/cluster-administration/
        # logging/#log-rotation Valid format is positive number + unit, e.g. 100Ki, 10Mi.
        # Valid units are Ki, Mi, Gi. The value must be between 10Mi and 500Mi,
        # inclusive. Note that the total container log size (container_log_max_size *
        # container_log_max_files) cannot exceed 1% of the total storage of the node, to
        # avoid disk pressure caused by log files. The default value is 10Mi if
        # unspecified.
        # Corresponds to the JSON property `containerLogMaxSize`
        # @return [String]
        attr_accessor :container_log_max_size
      
        # Optional. Defines the maximum number of concurrent workers to rotate container
        # log files. See https://kubernetes.io/docs/concepts/cluster-administration/
        # logging/#log-rotation The value must be an integer between 1 and 10, inclusive.
        # The default value is 1 if unspecified.
        # Corresponds to the JSON property `containerLogMaxWorkers`
        # @return [Fixnum]
        attr_accessor :container_log_max_workers
      
        # Optional. Specifies the interval at which the container logs are monitored for
        # performing the log rotate operation. The value must be a positive interval
        # between 3s and 300s, inclusive. The default value is "10s" if unspecified.
        # Corresponds to the JSON property `containerLogMonitorInterval`
        # @return [String]
        attr_accessor :container_log_monitor_interval
      
        # Enable CPU CFS quota enforcement for containers that specify CPU limits. This
        # option is enabled by default which makes kubelet use CFS quota (https://www.
        # kernel.org/doc/Documentation/scheduler/sched-bwc.txt) to enforce container CPU
        # limits. Otherwise, CPU limits will not be enforced at all. Disable this option
        # to mitigate CPU throttling problems while still having your pods to be in
        # Guaranteed QoS class by specifying the CPU limits. The default value is 'true'
        # if unspecified.
        # Corresponds to the JSON property `cpuCfsQuota`
        # @return [Boolean]
        attr_accessor :cpu_cfs_quota
        alias_method :cpu_cfs_quota?, :cpu_cfs_quota
      
        # Set the CPU CFS quota period value 'cpu.cfs_period_us'. The string must be a
        # sequence of decimal numbers, each with optional fraction and a unit suffix,
        # such as "300ms". Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h"
        # . The value must be a positive duration between 1ms and 1 second, inclusive.
        # Corresponds to the JSON property `cpuCfsQuotaPeriod`
        # @return [String]
        attr_accessor :cpu_cfs_quota_period
      
        # Control the CPU management policy on the node. See https://kubernetes.io/docs/
        # tasks/administer-cluster/cpu-management-policies/ The following values are
        # allowed. * "none": the default, which represents the existing scheduling
        # behavior. * "static": allows pods with certain resource characteristics to be
        # granted increased CPU affinity and exclusivity on the node. The default value
        # is 'none' if unspecified.
        # Corresponds to the JSON property `cpuManagerPolicy`
        # @return [String]
        attr_accessor :cpu_manager_policy
      
        # Contains config to modify node-level parameters for container restart behavior.
        # Corresponds to the JSON property `crashLoopBackOff`
        # @return [Google::Apis::ContainerV1beta1::CrashLoopBackOffConfig]
        attr_accessor :crash_loop_back_off
      
        # Optional. eviction_max_pod_grace_period_seconds is the maximum allowed grace
        # period (in seconds) to use when terminating pods in response to a soft
        # eviction threshold being met. This value effectively caps the Pod's
        # terminationGracePeriodSeconds value during soft evictions. Default: 0. Range: [
        # 0, 300].
        # Corresponds to the JSON property `evictionMaxPodGracePeriodSeconds`
        # @return [Fixnum]
        attr_accessor :eviction_max_pod_grace_period_seconds
      
        # Eviction minimum reclaims are the resource amounts of minimum reclaims for
        # each eviction signal.
        # Corresponds to the JSON property `evictionMinimumReclaim`
        # @return [Google::Apis::ContainerV1beta1::EvictionMinimumReclaim]
        attr_accessor :eviction_minimum_reclaim
      
        # Eviction signals are the current state of a particular resource at a specific
        # point in time. The kubelet uses eviction signals to make eviction decisions by
        # comparing the signals to eviction thresholds, which are the minimum amount of
        # the resource that should be available on the node.
        # Corresponds to the JSON property `evictionSoft`
        # @return [Google::Apis::ContainerV1beta1::EvictionSignals]
        attr_accessor :eviction_soft
      
        # Eviction grace periods are grace periods for each eviction signal.
        # Corresponds to the JSON property `evictionSoftGracePeriod`
        # @return [Google::Apis::ContainerV1beta1::EvictionGracePeriod]
        attr_accessor :eviction_soft_grace_period
      
        # Optional. Defines the percent of disk usage after which image garbage
        # collection is always run. The percent is calculated as this field value out of
        # 100. The value must be between 10 and 85, inclusive and greater than
        # image_gc_low_threshold_percent. The default value is 85 if unspecified.
        # Corresponds to the JSON property `imageGcHighThresholdPercent`
        # @return [Fixnum]
        attr_accessor :image_gc_high_threshold_percent
      
        # Optional. Defines the percent of disk usage before which image garbage
        # collection is never run. Lowest disk usage to garbage collect to. The percent
        # is calculated as this field value out of 100. The value must be between 10 and
        # 85, inclusive and smaller than image_gc_high_threshold_percent. The default
        # value is 80 if unspecified.
        # Corresponds to the JSON property `imageGcLowThresholdPercent`
        # @return [Fixnum]
        attr_accessor :image_gc_low_threshold_percent
      
        # Optional. Defines the maximum age an image can be unused before it is garbage
        # collected. The string must be a sequence of decimal numbers, each with
        # optional fraction and a unit suffix, such as "300s", "1.5h", and "2h45m".
        # Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h". The value must
        # be a positive duration greater than image_minimum_gc_age or "0s". The default
        # value is "0s" if unspecified, which disables this field, meaning images won't
        # be garbage collected based on being unused for too long.
        # Corresponds to the JSON property `imageMaximumGcAge`
        # @return [String]
        attr_accessor :image_maximum_gc_age
      
        # Optional. Defines the minimum age for an unused image before it is garbage
        # collected. The string must be a sequence of decimal numbers, each with
        # optional fraction and a unit suffix, such as "300s", "1.5h", and "2h45m".
        # Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h". The value must
        # be a positive duration less than or equal to 2 minutes. The default value is "
        # 2m0s" if unspecified.
        # Corresponds to the JSON property `imageMinimumGcAge`
        # @return [String]
        attr_accessor :image_minimum_gc_age
      
        # Enable or disable Kubelet read only port.
        # Corresponds to the JSON property `insecureKubeletReadonlyPortEnabled`
        # @return [Boolean]
        attr_accessor :insecure_kubelet_readonly_port_enabled
        alias_method :insecure_kubelet_readonly_port_enabled?, :insecure_kubelet_readonly_port_enabled
      
        # Optional. Defines the maximum number of image pulls in parallel. The range is
        # 2 to 5, inclusive. The default value is 2 or 3 depending on the disk type. See
        # https://kubernetes.io/docs/concepts/containers/images/#maximum-parallel-image-
        # pulls for more details.
        # Corresponds to the JSON property `maxParallelImagePulls`
        # @return [Fixnum]
        attr_accessor :max_parallel_image_pulls
      
        # The option enables the Kubernetes NUMA-aware Memory Manager feature. Detailed
        # description about the feature can be found [here](https://kubernetes.io/docs/
        # tasks/administer-cluster/memory-manager/).
        # Corresponds to the JSON property `memoryManager`
        # @return [Google::Apis::ContainerV1beta1::MemoryManager]
        attr_accessor :memory_manager
      
        # Set the Pod PID limits. See https://kubernetes.io/docs/concepts/policy/pid-
        # limiting/#pod-pid-limits Controls the maximum number of processes allowed to
        # run in a pod. The value must be greater than or equal to 1024 and less than
        # 4194304.
        # Corresponds to the JSON property `podPidsLimit`
        # @return [Fixnum]
        attr_accessor :pod_pids_limit
      
        # ReservedResourcesConfig contains the configuration for the reserved resources
        # on the node.
        # Corresponds to the JSON property `reservedResourcesConfig`
        # @return [Google::Apis::ContainerV1beta1::ReservedResourcesConfig]
        attr_accessor :reserved_resources_config
      
        # Optional. The reserved_system_cpus option specifies the CPU list reserved for
        # the host system services. Format: a list of CPU IDs (e.g. "0-3", "0,1") that
        # can be parsed as a cpuset.
        # Corresponds to the JSON property `reservedSystemCpus`
        # @return [String]
        attr_accessor :reserved_system_cpus
      
        # Optional. shutdown_grace_period_critical_pods_seconds is the maximum allowed
        # grace period (in seconds) used to terminate critical pods during a node
        # shutdown. This value should be <= shutdown_grace_period_seconds, and is only
        # valid if shutdown_grace_period_seconds is set. https://kubernetes.io/docs/
        # concepts/cluster-administration/node-shutdown/ Range: [0, 120].
        # Corresponds to the JSON property `shutdownGracePeriodCriticalPodsSeconds`
        # @return [Fixnum]
        attr_accessor :shutdown_grace_period_critical_pods_seconds
      
        # Optional. shutdown_grace_period_seconds is the maximum allowed grace period (
        # in seconds) the total duration that the node should delay the shutdown during
        # a graceful shutdown. This is the total grace period for pod termination for
        # both regular and critical pods. https://kubernetes.io/docs/concepts/cluster-
        # administration/node-shutdown/ If set to 0, node will not enable the graceful
        # node shutdown functionality. This field is only valid for Spot VMs. Allowed
        # values: 0, 30, 120.
        # Corresponds to the JSON property `shutdownGracePeriodSeconds`
        # @return [Fixnum]
        attr_accessor :shutdown_grace_period_seconds
      
        # Optional. Defines whether to enable single process OOM killer. If true, will
        # prevent the memory.oom.group flag from being set for container cgroups in
        # cgroups v2. This causes processes in the container to be OOM killed
        # individually instead of as a group.
        # Corresponds to the JSON property `singleProcessOomKill`
        # @return [Boolean]
        attr_accessor :single_process_oom_kill
        alias_method :single_process_oom_kill?, :single_process_oom_kill
      
        # TopologyManager defines the configuration options for the [`kubelet` Topology
        # Manager component](https://kubernetes.io/docs/tasks/administer-cluster/
        # topology-manager/). For more information about the supported machine types and
        # versions for the Topology Manager in GKE, see [Customizing node system
        # configuration](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/
        # node-system-config#kubelet-resource-managers).
        # Corresponds to the JSON property `topologyManager`
        # @return [Google::Apis::ContainerV1beta1::TopologyManager]
        attr_accessor :topology_manager
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allowed_unsafe_sysctls = args[:allowed_unsafe_sysctls] if args.key?(:allowed_unsafe_sysctls)
          @container_log_max_files = args[:container_log_max_files] if args.key?(:container_log_max_files)
          @container_log_max_size = args[:container_log_max_size] if args.key?(:container_log_max_size)
          @container_log_max_workers = args[:container_log_max_workers] if args.key?(:container_log_max_workers)
          @container_log_monitor_interval = args[:container_log_monitor_interval] if args.key?(:container_log_monitor_interval)
          @cpu_cfs_quota = args[:cpu_cfs_quota] if args.key?(:cpu_cfs_quota)
          @cpu_cfs_quota_period = args[:cpu_cfs_quota_period] if args.key?(:cpu_cfs_quota_period)
          @cpu_manager_policy = args[:cpu_manager_policy] if args.key?(:cpu_manager_policy)
          @crash_loop_back_off = args[:crash_loop_back_off] if args.key?(:crash_loop_back_off)
          @eviction_max_pod_grace_period_seconds = args[:eviction_max_pod_grace_period_seconds] if args.key?(:eviction_max_pod_grace_period_seconds)
          @eviction_minimum_reclaim = args[:eviction_minimum_reclaim] if args.key?(:eviction_minimum_reclaim)
          @eviction_soft = args[:eviction_soft] if args.key?(:eviction_soft)
          @eviction_soft_grace_period = args[:eviction_soft_grace_period] if args.key?(:eviction_soft_grace_period)
          @image_gc_high_threshold_percent = args[:image_gc_high_threshold_percent] if args.key?(:image_gc_high_threshold_percent)
          @image_gc_low_threshold_percent = args[:image_gc_low_threshold_percent] if args.key?(:image_gc_low_threshold_percent)
          @image_maximum_gc_age = args[:image_maximum_gc_age] if args.key?(:image_maximum_gc_age)
          @image_minimum_gc_age = args[:image_minimum_gc_age] if args.key?(:image_minimum_gc_age)
          @insecure_kubelet_readonly_port_enabled = args[:insecure_kubelet_readonly_port_enabled] if args.key?(:insecure_kubelet_readonly_port_enabled)
          @max_parallel_image_pulls = args[:max_parallel_image_pulls] if args.key?(:max_parallel_image_pulls)
          @memory_manager = args[:memory_manager] if args.key?(:memory_manager)
          @pod_pids_limit = args[:pod_pids_limit] if args.key?(:pod_pids_limit)
          @reserved_resources_config = args[:reserved_resources_config] if args.key?(:reserved_resources_config)
          @reserved_system_cpus = args[:reserved_system_cpus] if args.key?(:reserved_system_cpus)
          @shutdown_grace_period_critical_pods_seconds = args[:shutdown_grace_period_critical_pods_seconds] if args.key?(:shutdown_grace_period_critical_pods_seconds)
          @shutdown_grace_period_seconds = args[:shutdown_grace_period_seconds] if args.key?(:shutdown_grace_period_seconds)
          @single_process_oom_kill = args[:single_process_oom_kill] if args.key?(:single_process_oom_kill)
          @topology_manager = args[:topology_manager] if args.key?(:topology_manager)
        end
      end
      
      # Collection of node-level [Kubernetes labels](https://kubernetes.io/docs/
      # concepts/overview/working-with-objects/labels).
      class NodeLabels
        include Google::Apis::Core::Hashable
      
        # Map of node label keys and node label values.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @labels = args[:labels] if args.key?(:labels)
        end
      end
      
      # NodeManagement defines the set of node management services turned on for the
      # node pool.
      class NodeManagement
        include Google::Apis::Core::Hashable
      
        # Whether the nodes will be automatically repaired.
        # Corresponds to the JSON property `autoRepair`
        # @return [Boolean]
        attr_accessor :auto_repair
        alias_method :auto_repair?, :auto_repair
      
        # Whether the nodes will be automatically upgraded.
        # Corresponds to the JSON property `autoUpgrade`
        # @return [Boolean]
        attr_accessor :auto_upgrade
        alias_method :auto_upgrade?, :auto_upgrade
      
        # AutoUpgradeOptions defines the set of options for the user to control how the
        # Auto Upgrades will proceed.
        # Corresponds to the JSON property `upgradeOptions`
        # @return [Google::Apis::ContainerV1beta1::AutoUpgradeOptions]
        attr_accessor :upgrade_options
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_repair = args[:auto_repair] if args.key?(:auto_repair)
          @auto_upgrade = args[:auto_upgrade] if args.key?(:auto_upgrade)
          @upgrade_options = args[:upgrade_options] if args.key?(:upgrade_options)
        end
      end
      
      # Parameters for node pool-level network config.
      class NodeNetworkConfig
        include Google::Apis::Core::Hashable
      
        # Immutable. The accelerator network profile for the node pool. Set to "auto" to
        # have GKE create and manage a profile for the node pool's machine type, or set
        # to the name of an existing AcceleratorNetworkProfile that belongs to the same
        # cluster. If specified, the network configuration of the nodes in this node
        # pool is managed by the profile.
        # Corresponds to the JSON property `acceleratorNetworkProfile`
        # @return [String]
        attr_accessor :accelerator_network_profile
      
        # We specify the additional node networks for this node pool using this list.
        # Each node network corresponds to an additional interface
        # Corresponds to the JSON property `additionalNodeNetworkConfigs`
        # @return [Array<Google::Apis::ContainerV1beta1::AdditionalNodeNetworkConfig>]
        attr_accessor :additional_node_network_configs
      
        # We specify the additional pod networks for this node pool using this list.
        # Each pod network corresponds to an additional alias IP range for the node
        # Corresponds to the JSON property `additionalPodNetworkConfigs`
        # @return [Array<Google::Apis::ContainerV1beta1::AdditionalPodNetworkConfig>]
        attr_accessor :additional_pod_network_configs
      
        # Input only. Whether to create a new range for pod IPs in this node pool.
        # Defaults are provided for `pod_range` and `pod_ipv4_cidr_block` if they are
        # not specified. If neither `create_pod_range` or `pod_range` are specified, the
        # cluster-level default (`ip_allocation_policy.cluster_ipv4_cidr_block`) is used.
        # Only applicable if `ip_allocation_policy.use_ip_aliases` is true. This field
        # cannot be changed after the node pool has been created.
        # Corresponds to the JSON property `createPodRange`
        # @return [Boolean]
        attr_accessor :create_pod_range
        alias_method :create_pod_range?, :create_pod_range
      
        # The datapath provider for this node pool.
        # Corresponds to the JSON property `datapathProvider`
        # @return [String]
        attr_accessor :datapath_provider
      
        # Whether nodes have internal IP addresses only. If enable_private_nodes is not
        # specified, then the value is derived from Cluster.NetworkConfig.
        # default_enable_private_nodes
        # Corresponds to the JSON property `enablePrivateNodes`
        # @return [Boolean]
        attr_accessor :enable_private_nodes
        alias_method :enable_private_nodes?, :enable_private_nodes
      
        # Optional. Immutable. The VPC network for the node pool.
        # Corresponds to the JSON property `network`
        # @return [String]
        attr_accessor :network
      
        # Configuration of all network bandwidth tiers
        # Corresponds to the JSON property `networkPerformanceConfig`
        # @return [Google::Apis::ContainerV1beta1::NetworkPerformanceConfig]
        attr_accessor :network_performance_config
      
        # NetworkTierConfig contains network tier information.
        # Corresponds to the JSON property `networkTierConfig`
        # @return [Google::Apis::ContainerV1beta1::NetworkTierConfig]
        attr_accessor :network_tier_config
      
        # [PRIVATE FIELD] Config for pod CIDR size overprovisioning.
        # Corresponds to the JSON property `podCidrOverprovisionConfig`
        # @return [Google::Apis::ContainerV1beta1::PodCidrOverprovisionConfig]
        attr_accessor :pod_cidr_overprovision_config
      
        # The IP address range for pod IPs in this node pool. Only applicable if `
        # create_pod_range` is true. Set to blank to have a range chosen with the
        # default size. Set to /netmask (e.g. `/14`) to have a range chosen with a
        # specific netmask. Set to a [CIDR](https://en.wikipedia.org/wiki/
        # Classless_Inter-Domain_Routing) notation (e.g. `10.96.0.0/14`) to pick a
        # specific range to use. Only applicable if `ip_allocation_policy.use_ip_aliases`
        # is true. This field cannot be changed after the node pool has been created.
        # Corresponds to the JSON property `podIpv4CidrBlock`
        # @return [String]
        attr_accessor :pod_ipv4_cidr_block
      
        # Output only. The utilization of the IPv4 range for the pod. The ratio is Usage/
        # [Total number of IPs in the secondary range], Usage=numNodes*numZones*
        # podIPsPerNode.
        # Corresponds to the JSON property `podIpv4RangeUtilization`
        # @return [Float]
        attr_accessor :pod_ipv4_range_utilization
      
        # The ID of the secondary range for pod IPs. If `create_pod_range` is true, this
        # ID is used for the new range. If `create_pod_range` is false, uses an existing
        # secondary range with this ID. Only applicable if `ip_allocation_policy.
        # use_ip_aliases` is true. This field cannot be changed after the node pool has
        # been created.
        # Corresponds to the JSON property `podRange`
        # @return [String]
        attr_accessor :pod_range
      
        # Optional. The subnetwork name/path for the node pool. Format: projects/`
        # project`/regions/`region`/subnetworks/`subnetwork` If the cluster is
        # associated with multiple subnetworks, the subnetwork can be either: - A user
        # supplied subnetwork name during node pool creation (e.g., `my-subnet`). The
        # name must be between 1 and 63 characters long, start with a letter, contain
        # only letters, numbers, and hyphens, and end with a letter or a number. - A
        # full subnetwork path during node pool creation, such as `projects/gke-project/
        # regions/us-central1/subnetworks/my-subnet` - A subnetwork path picked based on
        # the IP utilization during node pool creation and is immutable.
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accelerator_network_profile = args[:accelerator_network_profile] if args.key?(:accelerator_network_profile)
          @additional_node_network_configs = args[:additional_node_network_configs] if args.key?(:additional_node_network_configs)
          @additional_pod_network_configs = args[:additional_pod_network_configs] if args.key?(:additional_pod_network_configs)
          @create_pod_range = args[:create_pod_range] if args.key?(:create_pod_range)
          @datapath_provider = args[:datapath_provider] if args.key?(:datapath_provider)
          @enable_private_nodes = args[:enable_private_nodes] if args.key?(:enable_private_nodes)
          @network = args[:network] if args.key?(:network)
          @network_performance_config = args[:network_performance_config] if args.key?(:network_performance_config)
          @network_tier_config = args[:network_tier_config] if args.key?(:network_tier_config)
          @pod_cidr_overprovision_config = args[:pod_cidr_overprovision_config] if args.key?(:pod_cidr_overprovision_config)
          @pod_ipv4_cidr_block = args[:pod_ipv4_cidr_block] if args.key?(:pod_ipv4_cidr_block)
          @pod_ipv4_range_utilization = args[:pod_ipv4_range_utilization] if args.key?(:pod_ipv4_range_utilization)
          @pod_range = args[:pod_range] if args.key?(:pod_range)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
        end
      end
      
      # NodePool contains the name and configuration for a cluster's node pool. Node
      # pools are a set of nodes (i.e. VM's), with a common configuration and
      # specification, under the control of the cluster master. They may have a set of
      # Kubernetes labels applied to them, which may be used to reference them during
      # pod scheduling. They may also be resized up or down, to accommodate the
      # workload.
      class NodePool
        include Google::Apis::Core::Hashable
      
        # AutopilotConfig contains configuration of autopilot feature for this node pool.
        # Corresponds to the JSON property `autopilotConfig`
        # @return [Google::Apis::ContainerV1beta1::AutopilotConfig]
        attr_accessor :autopilot_config
      
        # NodePoolAutoscaling contains information required by cluster autoscaler to
        # adjust the size of the node pool to the current cluster usage.
        # Corresponds to the JSON property `autoscaling`
        # @return [Google::Apis::ContainerV1beta1::NodePoolAutoscaling]
        attr_accessor :autoscaling
      
        # Best effort provisioning.
        # Corresponds to the JSON property `bestEffortProvisioning`
        # @return [Google::Apis::ContainerV1beta1::BestEffortProvisioning]
        attr_accessor :best_effort_provisioning
      
        # Which conditions caused the current node pool state.
        # Corresponds to the JSON property `conditions`
        # @return [Array<Google::Apis::ContainerV1beta1::StatusCondition>]
        attr_accessor :conditions
      
        # Parameters that describe the nodes in a cluster. GKE Autopilot clusters do not
        # recognize parameters in `NodeConfig`. Use AutoprovisioningNodePoolDefaults
        # instead.
        # Corresponds to the JSON property `config`
        # @return [Google::Apis::ContainerV1beta1::NodeConfig]
        attr_accessor :config
      
        # This checksum is computed by the server based on the value of node pool fields,
        # and may be sent on update requests to ensure the client has an up-to-date
        # value before proceeding.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # The initial node count for the pool. You must ensure that your Compute Engine [
        # resource quota](https://cloud.google.com/compute/quotas) is sufficient for
        # this number of instances. You must also have available firewall and routes
        # quota.
        # Corresponds to the JSON property `initialNodeCount`
        # @return [Fixnum]
        attr_accessor :initial_node_count
      
        # Output only. The resource URLs of the [managed instance groups](https://cloud.
        # google.com/compute/docs/instance-groups/creating-groups-of-managed-instances)
        # associated with this node pool. During the node pool blue-green upgrade
        # operation, the URLs contain both blue and green resources.
        # Corresponds to the JSON property `instanceGroupUrls`
        # @return [Array<String>]
        attr_accessor :instance_group_urls
      
        # Contains expiry information about the kubelet certificate.
        # Corresponds to the JSON property `kubeletCertInfo`
        # @return [Google::Apis::ContainerV1beta1::KubeletCertInfo]
        attr_accessor :kubelet_cert_info
      
        # The list of Google Compute Engine [zones](https://cloud.google.com/compute/
        # docs/zones#available) in which the NodePool's nodes should be located. If this
        # value is unspecified during node pool creation, the [Cluster.Locations](https:/
        # /cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.
        # clusters#Cluster.FIELDS.locations) value will be used, instead. Warning:
        # changing node pool locations will result in nodes being added and/or removed.
        # Corresponds to the JSON property `locations`
        # @return [Array<String>]
        attr_accessor :locations
      
        # Defines the maintenance policy for the node pool.
        # Corresponds to the JSON property `maintenancePolicy`
        # @return [Google::Apis::ContainerV1beta1::NodePoolMaintenancePolicy]
        attr_accessor :maintenance_policy
      
        # NodeManagement defines the set of node management services turned on for the
        # node pool.
        # Corresponds to the JSON property `management`
        # @return [Google::Apis::ContainerV1beta1::NodeManagement]
        attr_accessor :management
      
        # Constraints applied to pods.
        # Corresponds to the JSON property `maxPodsConstraint`
        # @return [Google::Apis::ContainerV1beta1::MaxPodsConstraint]
        attr_accessor :max_pods_constraint
      
        # The name of the node pool.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Parameters for node pool-level network config.
        # Corresponds to the JSON property `networkConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeNetworkConfig]
        attr_accessor :network_config
      
        # NodeDrainConfig contains the node drain related configurations for this node
        # pool.
        # Corresponds to the JSON property `nodeDrainConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeDrainConfig]
        attr_accessor :node_drain_config
      
        # PlacementPolicy defines the placement policy used by the node pool.
        # Corresponds to the JSON property `placementPolicy`
        # @return [Google::Apis::ContainerV1beta1::PlacementPolicy]
        attr_accessor :placement_policy
      
        # Output only. The pod CIDR block size per node in this node pool.
        # Corresponds to the JSON property `podIpv4CidrSize`
        # @return [Fixnum]
        attr_accessor :pod_ipv4_cidr_size
      
        # QueuedProvisioning defines the queued provisioning used by the node pool.
        # Corresponds to the JSON property `queuedProvisioning`
        # @return [Google::Apis::ContainerV1beta1::QueuedProvisioning]
        attr_accessor :queued_provisioning
      
        # Output only. Server-defined URL for the resource.
        # Corresponds to the JSON property `selfLink`
        # @return [String]
        attr_accessor :self_link
      
        # Output only. The status of the nodes in this pool instance.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # Output only. Deprecated. Use conditions instead. Additional information about
        # the current status of this node pool instance, if available.
        # Corresponds to the JSON property `statusMessage`
        # @return [String]
        attr_accessor :status_message
      
        # UpdateInfo contains resource (instance groups, etc), status and other
        # intermediate information relevant to a node pool upgrade.
        # Corresponds to the JSON property `updateInfo`
        # @return [Google::Apis::ContainerV1beta1::UpdateInfo]
        attr_accessor :update_info
      
        # These upgrade settings control the level of parallelism and the level of
        # disruption caused by an upgrade. maxUnavailable controls the number of nodes
        # that can be simultaneously unavailable. maxSurge controls the number of
        # additional nodes that can be added to the node pool temporarily for the time
        # of the upgrade to increase the number of available nodes. (maxUnavailable +
        # maxSurge) determines the level of parallelism (how many nodes are being
        # upgraded at the same time). Note: upgrades inevitably introduce some
        # disruption since workloads need to be moved from old nodes to new, upgraded
        # ones. Even if maxUnavailable=0, this holds true. (Disruption stays within the
        # limits of PodDisruptionBudget, if it is configured.) Consider a hypothetical
        # node pool with 5 nodes having maxSurge=2, maxUnavailable=1. This means the
        # upgrade process upgrades 3 nodes simultaneously. It creates 2 additional (
        # upgraded) nodes, then it brings down 3 old (not yet upgraded) nodes at the
        # same time. This ensures that there are always at least 4 nodes available.
        # These upgrade settings configure the upgrade strategy for the node pool. Use
        # strategy to switch between the strategies applied to the node pool. If the
        # strategy is SURGE, use max_surge and max_unavailable to control the level of
        # parallelism and the level of disruption caused by upgrade. 1. maxSurge
        # controls the number of additional nodes that can be added to the node pool
        # temporarily for the time of the upgrade to increase the number of available
        # nodes. 2. maxUnavailable controls the number of nodes that can be
        # simultaneously unavailable. 3. (maxUnavailable + maxSurge) determines the
        # level of parallelism (how many nodes are being upgraded at the same time). If
        # the strategy is BLUE_GREEN, use blue_green_settings to configure the blue-
        # green upgrade related settings. 1. standard_rollout_policy is the default
        # policy. The policy is used to control the way blue pool gets drained. The
        # draining is executed in the batch mode. The batch size could be specified as
        # either percentage of the node pool size or the number of nodes.
        # batch_soak_duration is the soak time after each batch gets drained. 2.
        # node_pool_soak_duration is the soak time after all blue nodes are drained.
        # After this period, the blue pool nodes will be deleted.
        # Corresponds to the JSON property `upgradeSettings`
        # @return [Google::Apis::ContainerV1beta1::UpgradeSettings]
        attr_accessor :upgrade_settings
      
        # The version of Kubernetes running on this NodePool's nodes. If unspecified, it
        # defaults as described [here](https://cloud.google.com/kubernetes-engine/
        # versioning#specifying_node_version).
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @autopilot_config = args[:autopilot_config] if args.key?(:autopilot_config)
          @autoscaling = args[:autoscaling] if args.key?(:autoscaling)
          @best_effort_provisioning = args[:best_effort_provisioning] if args.key?(:best_effort_provisioning)
          @conditions = args[:conditions] if args.key?(:conditions)
          @config = args[:config] if args.key?(:config)
          @etag = args[:etag] if args.key?(:etag)
          @initial_node_count = args[:initial_node_count] if args.key?(:initial_node_count)
          @instance_group_urls = args[:instance_group_urls] if args.key?(:instance_group_urls)
          @kubelet_cert_info = args[:kubelet_cert_info] if args.key?(:kubelet_cert_info)
          @locations = args[:locations] if args.key?(:locations)
          @maintenance_policy = args[:maintenance_policy] if args.key?(:maintenance_policy)
          @management = args[:management] if args.key?(:management)
          @max_pods_constraint = args[:max_pods_constraint] if args.key?(:max_pods_constraint)
          @name = args[:name] if args.key?(:name)
          @network_config = args[:network_config] if args.key?(:network_config)
          @node_drain_config = args[:node_drain_config] if args.key?(:node_drain_config)
          @placement_policy = args[:placement_policy] if args.key?(:placement_policy)
          @pod_ipv4_cidr_size = args[:pod_ipv4_cidr_size] if args.key?(:pod_ipv4_cidr_size)
          @queued_provisioning = args[:queued_provisioning] if args.key?(:queued_provisioning)
          @self_link = args[:self_link] if args.key?(:self_link)
          @status = args[:status] if args.key?(:status)
          @status_message = args[:status_message] if args.key?(:status_message)
          @update_info = args[:update_info] if args.key?(:update_info)
          @upgrade_settings = args[:upgrade_settings] if args.key?(:upgrade_settings)
          @version = args[:version] if args.key?(:version)
        end
      end
      
      # node pool configs that apply to all auto-provisioned node pools in autopilot
      # clusters and node auto-provisioning enabled clusters
      class NodePoolAutoConfig
        include Google::Apis::Core::Hashable
      
        # Parameters that can be configured on Linux nodes.
        # Corresponds to the JSON property `linuxNodeConfig`
        # @return [Google::Apis::ContainerV1beta1::LinuxNodeConfig]
        attr_accessor :linux_node_config
      
        # Collection of Compute Engine network tags that can be applied to a node's
        # underlying VM instance. (See `tags` field in [`NodeConfig`](/kubernetes-engine/
        # docs/reference/rest/v1/NodeConfig)).
        # Corresponds to the JSON property `networkTags`
        # @return [Google::Apis::ContainerV1beta1::NetworkTags]
        attr_accessor :network_tags
      
        # Node kubelet configs.
        # Corresponds to the JSON property `nodeKubeletConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeKubeletConfig]
        attr_accessor :node_kubelet_config
      
        # A map of resource manager tag keys and values to be attached to the nodes for
        # managing Compute Engine firewalls using Network Firewall Policies. Tags must
        # be according to specifications in https://cloud.google.com/vpc/docs/tags-
        # firewalls-overview#specifications. A maximum of 5 tag key-value pairs can be
        # specified. Existing tags will be replaced with new values.
        # Corresponds to the JSON property `resourceManagerTags`
        # @return [Google::Apis::ContainerV1beta1::ResourceManagerTags]
        attr_accessor :resource_manager_tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @linux_node_config = args[:linux_node_config] if args.key?(:linux_node_config)
          @network_tags = args[:network_tags] if args.key?(:network_tags)
          @node_kubelet_config = args[:node_kubelet_config] if args.key?(:node_kubelet_config)
          @resource_manager_tags = args[:resource_manager_tags] if args.key?(:resource_manager_tags)
        end
      end
      
      # NodePoolAutoscaling contains information required by cluster autoscaler to
      # adjust the size of the node pool to the current cluster usage.
      class NodePoolAutoscaling
        include Google::Apis::Core::Hashable
      
        # Can this node pool be deleted automatically.
        # Corresponds to the JSON property `autoprovisioned`
        # @return [Boolean]
        attr_accessor :autoprovisioned
        alias_method :autoprovisioned?, :autoprovisioned
      
        # Is autoscaling enabled for this node pool.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Location policy used when scaling up a node pool.
        # Corresponds to the JSON property `locationPolicy`
        # @return [String]
        attr_accessor :location_policy
      
        # Maximum number of nodes for one location in the node pool. Must be >=
        # min_node_count. There has to be enough quota to scale up the cluster.
        # Corresponds to the JSON property `maxNodeCount`
        # @return [Fixnum]
        attr_accessor :max_node_count
      
        # Minimum number of nodes for one location in the node pool. Must be greater
        # than or equal to 0 and less than or equal to max_node_count.
        # Corresponds to the JSON property `minNodeCount`
        # @return [Fixnum]
        attr_accessor :min_node_count
      
        # Maximum number of nodes in the node pool. Must be greater than or equal to
        # total_min_node_count. There has to be enough quota to scale up the cluster.
        # The total_*_node_count fields are mutually exclusive with the *_node_count
        # fields.
        # Corresponds to the JSON property `totalMaxNodeCount`
        # @return [Fixnum]
        attr_accessor :total_max_node_count
      
        # Minimum number of nodes in the node pool. Must be greater than or equal to 0
        # and less than or equal to total_max_node_count. The total_*_node_count fields
        # are mutually exclusive with the *_node_count fields.
        # Corresponds to the JSON property `totalMinNodeCount`
        # @return [Fixnum]
        attr_accessor :total_min_node_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @autoprovisioned = args[:autoprovisioned] if args.key?(:autoprovisioned)
          @enabled = args[:enabled] if args.key?(:enabled)
          @location_policy = args[:location_policy] if args.key?(:location_policy)
          @max_node_count = args[:max_node_count] if args.key?(:max_node_count)
          @min_node_count = args[:min_node_count] if args.key?(:min_node_count)
          @total_max_node_count = args[:total_max_node_count] if args.key?(:total_max_node_count)
          @total_min_node_count = args[:total_min_node_count] if args.key?(:total_min_node_count)
        end
      end
      
      # Subset of Nodepool message that has defaults.
      class NodePoolDefaults
        include Google::Apis::Core::Hashable
      
        # Subset of NodeConfig message that has defaults.
        # Corresponds to the JSON property `nodeConfigDefaults`
        # @return [Google::Apis::ContainerV1beta1::NodeConfigDefaults]
        attr_accessor :node_config_defaults
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @node_config_defaults = args[:node_config_defaults] if args.key?(:node_config_defaults)
        end
      end
      
      # NodePoolLoggingConfig specifies logging configuration for node pools.
      class NodePoolLoggingConfig
        include Google::Apis::Core::Hashable
      
        # LoggingVariantConfig specifies the behaviour of the logging component.
        # Corresponds to the JSON property `variantConfig`
        # @return [Google::Apis::ContainerV1beta1::LoggingVariantConfig]
        attr_accessor :variant_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @variant_config = args[:variant_config] if args.key?(:variant_config)
        end
      end
      
      # Defines the maintenance policy for the node pool.
      class NodePoolMaintenancePolicy
        include Google::Apis::Core::Hashable
      
        # Defines the maintenance exclusion for the node pool.
        # Corresponds to the JSON property `exclusionUntilEndOfSupport`
        # @return [Google::Apis::ContainerV1beta1::ExclusionUntilEndOfSupport]
        attr_accessor :exclusion_until_end_of_support
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @exclusion_until_end_of_support = args[:exclusion_until_end_of_support] if args.key?(:exclusion_until_end_of_support)
        end
      end
      
      # NodePoolUpgradeConcurrencyConfig is the configuration for the node pool auto
      # upgrade concurrency.
      class NodePoolUpgradeConcurrencyConfig
        include Google::Apis::Core::Hashable
      
        # If set, no more than max_count node pools can be upgraded concurrently.
        # Corresponds to the JSON property `maxCount`
        # @return [Fixnum]
        attr_accessor :max_count
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @max_count = args[:max_count] if args.key?(:max_count)
        end
      end
      
      # NodePoolUpgradeInfo contains the upgrade information of a node pool.
      class NodePoolUpgradeInfo
        include Google::Apis::Core::Hashable
      
        # The auto upgrade status.
        # Corresponds to the JSON property `autoUpgradeStatus`
        # @return [Array<String>]
        attr_accessor :auto_upgrade_status
      
        # Contains the custom image info for a node pool.
        # Corresponds to the JSON property `customImageInfo`
        # @return [Google::Apis::ContainerV1beta1::CustomImageInfo]
        attr_accessor :custom_image_info
      
        # The node pool's current minor version's end of extended support timestamp.
        # Corresponds to the JSON property `endOfExtendedSupportTimestamp`
        # @return [String]
        attr_accessor :end_of_extended_support_timestamp
      
        # The node pool's current minor version's end of standard support timestamp.
        # Corresponds to the JSON property `endOfStandardSupportTimestamp`
        # @return [String]
        attr_accessor :end_of_standard_support_timestamp
      
        # minor_target_version indicates the target version for minor upgrade.
        # Corresponds to the JSON property `minorTargetVersion`
        # @return [String]
        attr_accessor :minor_target_version
      
        # patch_target_version indicates the target version for patch upgrade.
        # Corresponds to the JSON property `patchTargetVersion`
        # @return [String]
        attr_accessor :patch_target_version
      
        # The auto upgrade paused reason.
        # Corresponds to the JSON property `pausedReason`
        # @return [Array<String>]
        attr_accessor :paused_reason
      
        # The list of past auto upgrades.
        # Corresponds to the JSON property `upgradeDetails`
        # @return [Array<Google::Apis::ContainerV1beta1::UpgradeDetails>]
        attr_accessor :upgrade_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @auto_upgrade_status = args[:auto_upgrade_status] if args.key?(:auto_upgrade_status)
          @custom_image_info = args[:custom_image_info] if args.key?(:custom_image_info)
          @end_of_extended_support_timestamp = args[:end_of_extended_support_timestamp] if args.key?(:end_of_extended_support_timestamp)
          @end_of_standard_support_timestamp = args[:end_of_standard_support_timestamp] if args.key?(:end_of_standard_support_timestamp)
          @minor_target_version = args[:minor_target_version] if args.key?(:minor_target_version)
          @patch_target_version = args[:patch_target_version] if args.key?(:patch_target_version)
          @paused_reason = args[:paused_reason] if args.key?(:paused_reason)
          @upgrade_details = args[:upgrade_details] if args.key?(:upgrade_details)
        end
      end
      
      # Configuration for the GKE Node Readiness Controller.
      class NodeReadinessConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Whether the GKE Node Readiness Controller is enabled for this
        # cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Kubernetes taint is composed of three fields: key, value, and effect. Effect
      # can only be one of three types: NoSchedule, PreferNoSchedule or NoExecute. See
      # [here](https://kubernetes.io/docs/concepts/configuration/taint-and-toleration)
      # for more information, including usage and the valid values.
      class NodeTaint
        include Google::Apis::Core::Hashable
      
        # Effect for taint.
        # Corresponds to the JSON property `effect`
        # @return [String]
        attr_accessor :effect
      
        # Key for taint.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # Value for taint.
        # Corresponds to the JSON property `value`
        # @return [String]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @effect = args[:effect] if args.key?(:effect)
          @key = args[:key] if args.key?(:key)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Collection of Kubernetes [node taints](https://kubernetes.io/docs/concepts/
      # configuration/taint-and-toleration).
      class NodeTaints
        include Google::Apis::Core::Hashable
      
        # List of node taints.
        # Corresponds to the JSON property `taints`
        # @return [Array<Google::Apis::ContainerV1beta1::NodeTaint>]
        attr_accessor :taints
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @taints = args[:taints] if args.key?(:taints)
        end
      end
      
      # Configuration settings for VFIO (Virtual Function I/O) on a node. VFIO allows
      # safe, unprivileged, userspace drivers to access I/O devices.
      class NodeVfioConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Specifies the maximum number of DMA entries (pages) that can be
        # mapped by the VFIO IOMMU type 1 driver for a container. This limit affects the
        # total amount of host memory that can be pinned for direct device access, which
        # is often critical for high-performance devices like TPUs and GPUs. This
        # setting corresponds to the kernel parameter at: `/sys/module/vfio_iommu_type1/
        # parameters/dma_entry_limit`. The default value in the kernel is `65535`.
        # Higher values may be needed for workloads mapping large memory regions.
        # Supported values are integers between `65535` and `4194304`.
        # Corresponds to the JSON property `dmaEntryLimit`
        # @return [Fixnum]
        attr_accessor :dma_entry_limit
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dma_entry_limit = args[:dma_entry_limit] if args.key?(:dma_entry_limit)
        end
      end
      
      # NotificationConfig is the configuration of notifications.
      class NotificationConfig
        include Google::Apis::Core::Hashable
      
        # Pub/Sub specific notification config.
        # Corresponds to the JSON property `pubsub`
        # @return [Google::Apis::ContainerV1beta1::PubSub]
        attr_accessor :pubsub
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @pubsub = args[:pubsub] if args.key?(:pubsub)
        end
      end
      
      # This operation resource represents operations that may have happened or are
      # happening on the cluster. All fields are output only.
      class Operation
        include Google::Apis::Core::Hashable
      
        # Which conditions caused the current cluster state. Deprecated. Use field error
        # instead.
        # Corresponds to the JSON property `clusterConditions`
        # @return [Array<Google::Apis::ContainerV1beta1::StatusCondition>]
        attr_accessor :cluster_conditions
      
        # Output only. Detailed operation progress, if available.
        # Corresponds to the JSON property `detail`
        # @return [String]
        attr_accessor :detail
      
        # Output only. The time the operation completed, in [RFC3339](https://www.ietf.
        # org/rfc/rfc3339.txt) text format.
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
        # @return [Google::Apis::ContainerV1beta1::Status]
        attr_accessor :error
      
        # Output only. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/regions-zones/regions-zones#available) or [region](https://
        # cloud.google.com/compute/docs/regions-zones/regions-zones#available) in which
        # the cluster resides.
        # Corresponds to the JSON property `location`
        # @return [String]
        attr_accessor :location
      
        # Output only. The server-assigned ID for the operation.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Which conditions caused the current node pool state. Deprecated. Use field
        # error instead.
        # Corresponds to the JSON property `nodepoolConditions`
        # @return [Array<Google::Apis::ContainerV1beta1::StatusCondition>]
        attr_accessor :nodepool_conditions
      
        # Output only. The operation type.
        # Corresponds to the JSON property `operationType`
        # @return [String]
        attr_accessor :operation_type
      
        # Information about operation (or operation stage) progress.
        # Corresponds to the JSON property `progress`
        # @return [Google::Apis::ContainerV1beta1::OperationProgress]
        attr_accessor :progress
      
        # Output only. Server-defined URI for the operation. Example: `https://container.
        # googleapis.com/v1alpha1/projects/123/locations/us-central1/operations/
        # operation-123`.
        # Corresponds to the JSON property `selfLink`
        # @return [String]
        attr_accessor :self_link
      
        # Output only. The time the operation started, in [RFC3339](https://www.ietf.org/
        # rfc/rfc3339.txt) text format.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        # Output only. The current status of the operation.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        # Output only. If an error has occurred, a textual description of the error.
        # Deprecated. Use field error instead.
        # Corresponds to the JSON property `statusMessage`
        # @return [String]
        attr_accessor :status_message
      
        # Output only. Server-defined URI for the target of the operation. The format of
        # this is a URI to the resource being modified (such as a cluster, node pool, or
        # node). For node pool repairs, there may be multiple nodes being repaired, but
        # only one will be the target. Examples: - ## `https://container.googleapis.com/
        # v1/projects/123/locations/us-central1/clusters/my-cluster` ## `https://
        # container.googleapis.com/v1/projects/123/zones/us-central1-c/clusters/my-
        # cluster/nodePools/my-np` `https://container.googleapis.com/v1/projects/123/
        # zones/us-central1-c/clusters/my-cluster/nodePools/my-np/node/my-node`
        # Corresponds to the JSON property `targetLink`
        # @return [String]
        attr_accessor :target_link
      
        # Output only. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the operation is taking place. This
        # field is deprecated, use location instead.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_conditions = args[:cluster_conditions] if args.key?(:cluster_conditions)
          @detail = args[:detail] if args.key?(:detail)
          @end_time = args[:end_time] if args.key?(:end_time)
          @error = args[:error] if args.key?(:error)
          @location = args[:location] if args.key?(:location)
          @name = args[:name] if args.key?(:name)
          @nodepool_conditions = args[:nodepool_conditions] if args.key?(:nodepool_conditions)
          @operation_type = args[:operation_type] if args.key?(:operation_type)
          @progress = args[:progress] if args.key?(:progress)
          @self_link = args[:self_link] if args.key?(:self_link)
          @start_time = args[:start_time] if args.key?(:start_time)
          @status = args[:status] if args.key?(:status)
          @status_message = args[:status_message] if args.key?(:status_message)
          @target_link = args[:target_link] if args.key?(:target_link)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # OperationError records errors seen from CloudKMS keys encountered during
      # updates to DatabaseEncryption configuration.
      class OperationError
        include Google::Apis::Core::Hashable
      
        # Description of the error seen during the operation.
        # Corresponds to the JSON property `errorMessage`
        # @return [String]
        attr_accessor :error_message
      
        # CloudKMS key resource that had the error.
        # Corresponds to the JSON property `keyName`
        # @return [String]
        attr_accessor :key_name
      
        # Time when the CloudKMS error was seen.
        # Corresponds to the JSON property `timestamp`
        # @return [String]
        attr_accessor :timestamp
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @error_message = args[:error_message] if args.key?(:error_message)
          @key_name = args[:key_name] if args.key?(:key_name)
          @timestamp = args[:timestamp] if args.key?(:timestamp)
        end
      end
      
      # Information about operation (or operation stage) progress.
      class OperationProgress
        include Google::Apis::Core::Hashable
      
        # Progress metric bundle, for example: metrics: [`name: "nodes done", int_value:
        # 15`, `name: "nodes total", int_value: 32`] or metrics: [`name: "progress",
        # double_value: 0.56`, `name: "progress scale", double_value: 1.0`]
        # Corresponds to the JSON property `metrics`
        # @return [Array<Google::Apis::ContainerV1beta1::Metric>]
        attr_accessor :metrics
      
        # A non-parameterized string describing an operation stage. Unset for single-
        # stage operations.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Substages of an operation or a stage.
        # Corresponds to the JSON property `stages`
        # @return [Array<Google::Apis::ContainerV1beta1::OperationProgress>]
        attr_accessor :stages
      
        # Status of an operation stage. Unset for single-stage operations.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @metrics = args[:metrics] if args.key?(:metrics)
          @name = args[:name] if args.key?(:name)
          @stages = args[:stages] if args.key?(:stages)
          @status = args[:status] if args.key?(:status)
        end
      end
      
      # Strategy that will trigger maintenance on behalf of the customer.
      class OpportunisticMaintenanceStrategy
        include Google::Apis::Core::Hashable
      
        # The window of time that opportunistic maintenance can run. Example: A setting
        # of 14 days implies that opportunistic maintenance can only be ran in the 2
        # weeks leading up to the scheduled maintenance date. Setting 28 days allows
        # opportunistic maintenance to run at any time in the scheduled maintenance
        # window (all `PERIODIC` maintenance is set 28 days in advance).
        # Corresponds to the JSON property `maintenanceAvailabilityWindow`
        # @return [String]
        attr_accessor :maintenance_availability_window
      
        # The minimum nodes required to be available in a pool. Blocks maintenance if it
        # would cause the number of running nodes to dip below this value.
        # Corresponds to the JSON property `minNodesPerPool`
        # @return [Fixnum]
        attr_accessor :min_nodes_per_pool
      
        # The amount of time that a node can remain idle (no customer owned workloads
        # running), before triggering maintenance.
        # Corresponds to the JSON property `nodeIdleTimeWindow`
        # @return [String]
        attr_accessor :node_idle_time_window
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @maintenance_availability_window = args[:maintenance_availability_window] if args.key?(:maintenance_availability_window)
          @min_nodes_per_pool = args[:min_nodes_per_pool] if args.key?(:min_nodes_per_pool)
          @node_idle_time_window = args[:node_idle_time_window] if args.key?(:node_idle_time_window)
        end
      end
      
      # Deprecated: The Parallelstore CSI driver is no longer supported. Configuration
      # for the Cloud Storage Parallelstore CSI driver.
      class ParallelstoreCsiDriverConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Cloud Storage Parallelstore CSI driver is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # ParentProductConfig is the configuration of the parent product of the cluster.
      # This field is used by Google internal products that are built on top of a GKE
      # cluster and take the ownership of the cluster.
      class ParentProductConfig
        include Google::Apis::Core::Hashable
      
        # Labels contain the configuration of the parent product.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        # Name of the parent product associated with the cluster.
        # Corresponds to the JSON property `productName`
        # @return [String]
        attr_accessor :product_name
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @labels = args[:labels] if args.key?(:labels)
          @product_name = args[:product_name] if args.key?(:product_name)
        end
      end
      
      # The namespace/name of the pod whose eviction is blocked by PDB.
      class PdbBlockedPod
        include Google::Apis::Core::Hashable
      
        # The name of the pod.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # The namespace of the pod.
        # Corresponds to the JSON property `namespace`
        # @return [String]
        attr_accessor :namespace
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @name = args[:name] if args.key?(:name)
          @namespace = args[:namespace] if args.key?(:namespace)
        end
      end
      
      # PlacementPolicy defines the placement policy used by the node pool.
      class PlacementPolicy
        include Google::Apis::Core::Hashable
      
        # If set, refers to the name of a custom resource policy supplied by the user.
        # The resource policy must be in the same project and region as the node pool.
        # If not found, InvalidArgument error is returned.
        # Corresponds to the JSON property `policyName`
        # @return [String]
        attr_accessor :policy_name
      
        # TPU placement topology for pod slice node pool. https://cloud.google.com/tpu/
        # docs/types-topologies#tpu_topologies
        # Corresponds to the JSON property `tpuTopology`
        # @return [String]
        attr_accessor :tpu_topology
      
        # The type of placement.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy_name = args[:policy_name] if args.key?(:policy_name)
          @tpu_topology = args[:tpu_topology] if args.key?(:tpu_topology)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # PodAutoscaling is used for configuration of parameters for workload
      # autoscaling.
      class PodAutoscaling
        include Google::Apis::Core::Hashable
      
        # Selected Horizontal Pod Autoscaling profile.
        # Corresponds to the JSON property `hpaProfile`
        # @return [String]
        attr_accessor :hpa_profile
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hpa_profile = args[:hpa_profile] if args.key?(:hpa_profile)
        end
      end
      
      # [PRIVATE FIELD] Config for pod CIDR size overprovisioning.
      class PodCidrOverprovisionConfig
        include Google::Apis::Core::Hashable
      
        # Whether Pod CIDR overprovisioning is disabled. Note: Pod CIDR overprovisioning
        # is enabled by default.
        # Corresponds to the JSON property `disable`
        # @return [Boolean]
        attr_accessor :disable
        alias_method :disable?, :disable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disable = args[:disable] if args.key?(:disable)
        end
      end
      
      # Configuration for the PodSecurityPolicy feature.
      class PodSecurityPolicyConfig
        include Google::Apis::Core::Hashable
      
        # Enable the PodSecurityPolicy controller for this cluster. If enabled, pods
        # must be valid under a PodSecurityPolicy to be created.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # PodSnapshotConfig is the configuration for GKE Pod Snapshots feature.
      class PodSnapshotConfig
        include Google::Apis::Core::Hashable
      
        # Whether or not the Pod Snapshots feature is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Binauthz policy that applies to this cluster.
      class PolicyBinding
        include Google::Apis::Core::Hashable
      
        # The relative resource name of the binauthz platform policy to evaluate. GKE
        # platform policies have the following format: `projects/`project_number`/
        # platforms/gke/policies/`policy_id``.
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
      
      # Configuration options for private clusters.
      class PrivateClusterConfig
        include Google::Apis::Core::Hashable
      
        # Whether the master's internal IP address is used as the cluster endpoint. Use
        # ControlPlaneEndpointsConfig.IPEndpointsConfig.enable_public_endpoint instead.
        # Note that the value of enable_public_endpoint is reversed: if
        # enable_private_endpoint is false, then enable_public_endpoint will be true.
        # Corresponds to the JSON property `enablePrivateEndpoint`
        # @return [Boolean]
        attr_accessor :enable_private_endpoint
        alias_method :enable_private_endpoint?, :enable_private_endpoint
      
        # Whether nodes have internal IP addresses only. If enabled, all nodes are given
        # only RFC 1918 private addresses and communicate with the master via private
        # networking. Deprecated: Use NetworkConfig.default_enable_private_nodes instead.
        # Corresponds to the JSON property `enablePrivateNodes`
        # @return [Boolean]
        attr_accessor :enable_private_nodes
        alias_method :enable_private_nodes?, :enable_private_nodes
      
        # Configuration for controlling master global access settings.
        # Corresponds to the JSON property `masterGlobalAccessConfig`
        # @return [Google::Apis::ContainerV1beta1::PrivateClusterMasterGlobalAccessConfig]
        attr_accessor :master_global_access_config
      
        # The IP range in CIDR notation to use for the hosted master network. This range
        # will be used for assigning internal IP addresses to the master or set of
        # masters, as well as the ILB VIP. This range must not overlap with any other
        # ranges in use within the cluster's network.
        # Corresponds to the JSON property `masterIpv4CidrBlock`
        # @return [String]
        attr_accessor :master_ipv4_cidr_block
      
        # Output only. The peering name in the customer VPC used by this cluster.
        # Corresponds to the JSON property `peeringName`
        # @return [String]
        attr_accessor :peering_name
      
        # Output only. The internal IP address of this cluster's master endpoint.
        # Deprecated: Use ControlPlaneEndpointsConfig.IPEndpointsConfig.private_endpoint
        # instead.
        # Corresponds to the JSON property `privateEndpoint`
        # @return [String]
        attr_accessor :private_endpoint
      
        # Subnet to provision the master's private endpoint during cluster creation.
        # Specified in projects/*/regions/*/subnetworks/* format. Deprecated: Use
        # ControlPlaneEndpointsConfig.IPEndpointsConfig.private_endpoint_subnetwork
        # instead.
        # Corresponds to the JSON property `privateEndpointSubnetwork`
        # @return [String]
        attr_accessor :private_endpoint_subnetwork
      
        # Output only. The external IP address of this cluster's master endpoint.
        # Deprecated: Use ControlPlaneEndpointsConfig.IPEndpointsConfig.public_endpoint
        # instead.
        # Corresponds to the JSON property `publicEndpoint`
        # @return [String]
        attr_accessor :public_endpoint
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_private_endpoint = args[:enable_private_endpoint] if args.key?(:enable_private_endpoint)
          @enable_private_nodes = args[:enable_private_nodes] if args.key?(:enable_private_nodes)
          @master_global_access_config = args[:master_global_access_config] if args.key?(:master_global_access_config)
          @master_ipv4_cidr_block = args[:master_ipv4_cidr_block] if args.key?(:master_ipv4_cidr_block)
          @peering_name = args[:peering_name] if args.key?(:peering_name)
          @private_endpoint = args[:private_endpoint] if args.key?(:private_endpoint)
          @private_endpoint_subnetwork = args[:private_endpoint_subnetwork] if args.key?(:private_endpoint_subnetwork)
          @public_endpoint = args[:public_endpoint] if args.key?(:public_endpoint)
        end
      end
      
      # Configuration for controlling master global access settings.
      class PrivateClusterMasterGlobalAccessConfig
        include Google::Apis::Core::Hashable
      
        # Whenever master is accessible globally or not.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # PrivateRegistryAccessConfig contains access configuration for private
      # container registries.
      class PrivateRegistryAccessConfig
        include Google::Apis::Core::Hashable
      
        # Private registry access configuration.
        # Corresponds to the JSON property `certificateAuthorityDomainConfig`
        # @return [Array<Google::Apis::ContainerV1beta1::CertificateAuthorityDomainConfig>]
        attr_accessor :certificate_authority_domain_config
      
        # Private registry access is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @certificate_authority_domain_config = args[:certificate_authority_domain_config] if args.key?(:certificate_authority_domain_config)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # PrivilegedAdmissionConfig stores the list of authorized allowlist paths for
      # the cluster.
      class PrivilegedAdmissionConfig
        include Google::Apis::Core::Hashable
      
        # The customer allowlist Cloud Storage paths for the cluster. These paths are
        # used with the `--autopilot-privileged-admission` flag to authorize privileged
        # workloads in Autopilot clusters. Paths can be GKE-owned, in the format `gke:///
        # /`, or customer-owned, in the format `gs:///`. Wildcards (`*`) are supported
        # to authorize all allowlists under specific paths or directories. Example: `gs:/
        # /my-bucket/*` will authorize all allowlists under the `my-bucket` bucket.
        # Corresponds to the JSON property `allowlistPaths`
        # @return [Array<String>]
        attr_accessor :allowlist_paths
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allowlist_paths = args[:allowlist_paths] if args.key?(:allowlist_paths)
        end
      end
      
      # ProtectConfig defines the flags needed to enable/disable features for the
      # Protect API.
      class ProtectConfig
        include Google::Apis::Core::Hashable
      
        # WorkloadConfig defines the flags to enable or disable the workload
        # configurations for the cluster.
        # Corresponds to the JSON property `workloadConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadConfig]
        attr_accessor :workload_config
      
        # Deprecated: Vulnerability scanning is no longer supported. For more details,
        # see https://cloud.google.com/kubernetes-engine/docs/deprecations/posture-
        # management-deprecation. Sets which mode to use for Protect workload
        # vulnerability scanning feature.
        # Corresponds to the JSON property `workloadVulnerabilityMode`
        # @return [String]
        attr_accessor :workload_vulnerability_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @workload_config = args[:workload_config] if args.key?(:workload_config)
          @workload_vulnerability_mode = args[:workload_vulnerability_mode] if args.key?(:workload_vulnerability_mode)
        end
      end
      
      # Pub/Sub specific notification config.
      class PubSub
        include Google::Apis::Core::Hashable
      
        # Enable notifications for Pub/Sub.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Allows filtering to one or more specific event types. If event types are
        # present, those and only those event types will be transmitted to the cluster.
        # Other types will be skipped. If no filter is specified, or no event types are
        # present, all event types will be sent
        # Corresponds to the JSON property `filter`
        # @return [Google::Apis::ContainerV1beta1::Filter]
        attr_accessor :filter
      
        # The desired Pub/Sub topic to which notifications will be sent by GKE. Format
        # is `projects/`project`/topics/`topic``.
        # Corresponds to the JSON property `topic`
        # @return [String]
        attr_accessor :topic
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @filter = args[:filter] if args.key?(:filter)
          @topic = args[:topic] if args.key?(:topic)
        end
      end
      
      # QueuedProvisioning defines the queued provisioning used by the node pool.
      class QueuedProvisioning
        include Google::Apis::Core::Hashable
      
        # Denotes that this node pool is QRM specific, meaning nodes can be only
        # obtained through queuing via the Cluster Autoscaler ProvisioningRequest API.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # RBACBindingConfig allows user to restrict ClusterRoleBindings an RoleBindings
      # that can be created.
      class RbacBindingConfig
        include Google::Apis::Core::Hashable
      
        # Setting this to true will allow any ClusterRoleBinding and RoleBinding with
        # subjects system:authenticated.
        # Corresponds to the JSON property `enableInsecureBindingSystemAuthenticated`
        # @return [Boolean]
        attr_accessor :enable_insecure_binding_system_authenticated
        alias_method :enable_insecure_binding_system_authenticated?, :enable_insecure_binding_system_authenticated
      
        # Setting this to true will allow any ClusterRoleBinding and RoleBinding with
        # subjets system:anonymous or system:unauthenticated.
        # Corresponds to the JSON property `enableInsecureBindingSystemUnauthenticated`
        # @return [Boolean]
        attr_accessor :enable_insecure_binding_system_unauthenticated
        alias_method :enable_insecure_binding_system_unauthenticated?, :enable_insecure_binding_system_unauthenticated
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_insecure_binding_system_authenticated = args[:enable_insecure_binding_system_authenticated] if args.key?(:enable_insecure_binding_system_authenticated)
          @enable_insecure_binding_system_unauthenticated = args[:enable_insecure_binding_system_unauthenticated] if args.key?(:enable_insecure_binding_system_unauthenticated)
        end
      end
      
      # RangeInfo contains the range name and the range utilization by this cluster.
      class RangeInfo
        include Google::Apis::Core::Hashable
      
        # Output only. Name of a range.
        # Corresponds to the JSON property `rangeName`
        # @return [String]
        attr_accessor :range_name
      
        # Output only. The utilization of the range.
        # Corresponds to the JSON property `utilization`
        # @return [Float]
        attr_accessor :utilization
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @range_name = args[:range_name] if args.key?(:range_name)
          @utilization = args[:utilization] if args.key?(:utilization)
        end
      end
      
      # RayClusterLoggingConfig specifies logging configuration for Ray clusters.
      class RayClusterLoggingConfig
        include Google::Apis::Core::Hashable
      
        # Enable log collection for Ray clusters.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # RayClusterMonitoringConfig specifies monitoring configuration for Ray clusters.
      class RayClusterMonitoringConfig
        include Google::Apis::Core::Hashable
      
        # Enable metrics collection for Ray clusters.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration options for the Ray Operator add-on.
      class RayOperatorConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Ray addon is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # RayClusterLoggingConfig specifies logging configuration for Ray clusters.
        # Corresponds to the JSON property `rayClusterLoggingConfig`
        # @return [Google::Apis::ContainerV1beta1::RayClusterLoggingConfig]
        attr_accessor :ray_cluster_logging_config
      
        # RayClusterMonitoringConfig specifies monitoring configuration for Ray clusters.
        # Corresponds to the JSON property `rayClusterMonitoringConfig`
        # @return [Google::Apis::ContainerV1beta1::RayClusterMonitoringConfig]
        attr_accessor :ray_cluster_monitoring_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @ray_cluster_logging_config = args[:ray_cluster_logging_config] if args.key?(:ray_cluster_logging_config)
          @ray_cluster_monitoring_config = args[:ray_cluster_monitoring_config] if args.key?(:ray_cluster_monitoring_config)
        end
      end
      
      # Represents an arbitrary window of time that recurs. Alternative to
      # RecurringTimeWindow, with renamed fields.
      class RecurringMaintenanceWindow
        include Google::Apis::Core::Hashable
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `delayUntil`
        # @return [Google::Apis::ContainerV1beta1::Date]
        attr_accessor :delay_until
      
        # Required. An RRULE (https://tools.ietf.org/html/rfc5545#section-3.8.5.3) for
        # how this window reccurs. For example, to have something repeat every weekday,
        # you'd use: `FREQ=WEEKLY;BYDAY=MO,TU,WE,TH,FR` To repeat some window daily (
        # equivalent to the DailyMaintenanceWindow): `FREQ=DAILY` For the first weekend
        # of every month: `FREQ=MONTHLY;BYSETPOS=1;BYDAY=SA,SU` The FREQ values of
        # HOURLY, MINUTELY, and SECONDLY are not supported.
        # Corresponds to the JSON property `recurrence`
        # @return [String]
        attr_accessor :recurrence
      
        # Required. Duration of the window.
        # Corresponds to the JSON property `windowDuration`
        # @return [String]
        attr_accessor :window_duration
      
        # Represents a time of day. The date and time zone are either not significant or
        # are specified elsewhere. An API may choose to allow leap seconds. Related
        # types are google.type.Date and `google.protobuf.Timestamp`.
        # Corresponds to the JSON property `windowStartTime`
        # @return [Google::Apis::ContainerV1beta1::TimeOfDay]
        attr_accessor :window_start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @delay_until = args[:delay_until] if args.key?(:delay_until)
          @recurrence = args[:recurrence] if args.key?(:recurrence)
          @window_duration = args[:window_duration] if args.key?(:window_duration)
          @window_start_time = args[:window_start_time] if args.key?(:window_start_time)
        end
      end
      
      # Represents an arbitrary window of time that recurs.
      class RecurringTimeWindow
        include Google::Apis::Core::Hashable
      
        # An RRULE (https://tools.ietf.org/html/rfc5545#section-3.8.5.3) for how this
        # window reccurs. They go on for the span of time between the start and end time.
        # For example, to have something repeat every weekday, you'd use: `FREQ=WEEKLY;
        # BYDAY=MO,TU,WE,TH,FR` To repeat some window daily (equivalent to the
        # DailyMaintenanceWindow): `FREQ=DAILY` For the first weekend of every month: `
        # FREQ=MONTHLY;BYSETPOS=1;BYDAY=SA,SU` This specifies how frequently the window
        # starts. Eg, if you wanted to have a 9-5 UTC-4 window every weekday, you'd use
        # something like: ``` start time = 2019-01-01T09:00:00-0400 end time = 2019-01-
        # 01T17:00:00-0400 recurrence = FREQ=WEEKLY;BYDAY=MO,TU,WE,TH,FR ``` Windows can
        # span multiple days. Eg, to make the window encompass every weekend from
        # midnight Saturday till the last minute of Sunday UTC: ``` start time = 2019-01-
        # 05T00:00:00Z end time = 2019-01-07T23:59:00Z recurrence = FREQ=WEEKLY;BYDAY=SA
        # ``` Note the start and end time's specific dates are largely arbitrary except
        # to specify duration of the window and when it first starts. The FREQ values of
        # HOURLY, MINUTELY, and SECONDLY are not supported.
        # Corresponds to the JSON property `recurrence`
        # @return [String]
        attr_accessor :recurrence
      
        # Represents an arbitrary window of time.
        # Corresponds to the JSON property `window`
        # @return [Google::Apis::ContainerV1beta1::TimeWindow]
        attr_accessor :window
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @recurrence = args[:recurrence] if args.key?(:recurrence)
          @window = args[:window] if args.key?(:window)
        end
      end
      
      # RegistryHeader configures headers for the registry.
      class RegistryHeader
        include Google::Apis::Core::Hashable
      
        # Key configures the header key.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # Value configures the header value.
        # Corresponds to the JSON property `value`
        # @return [Array<String>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @key = args[:key] if args.key?(:key)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # RegistryHostConfig configures the top-level structure for a single containerd
      # registry server's configuration, which represents one hosts.toml file on the
      # node. It will override the same fqdns in PrivateRegistryAccessConfig.
      class RegistryHostConfig
        include Google::Apis::Core::Hashable
      
        # HostConfig configures a list of host-specific configurations for the server.
        # Each server can have at most 10 host configurations.
        # Corresponds to the JSON property `hosts`
        # @return [Array<Google::Apis::ContainerV1beta1::HostConfig>]
        attr_accessor :hosts
      
        # Defines the host name of the registry server, which will be used to create
        # configuration file as /etc/containerd/hosts.d//hosts.toml. It supports fully
        # qualified domain names (FQDN) and IP addresses: Specifying port is supported,
        # while scheme and path are NOT supported. Wildcards are NOT supported. Examples:
        # - `my.customdomain.com` - `10.0.1.2:5000`
        # Corresponds to the JSON property `server`
        # @return [String]
        attr_accessor :server
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hosts = args[:hosts] if args.key?(:hosts)
          @server = args[:server] if args.key?(:server)
        end
      end
      
      # ReleaseChannel indicates which release channel a cluster is subscribed to.
      # Release channels are arranged in order of risk. When a cluster is subscribed
      # to a release channel, Google maintains both the master version and the node
      # version. Node auto-upgrade defaults to true and cannot be disabled.
      class ReleaseChannel
        include Google::Apis::Core::Hashable
      
        # channel specifies which release channel the cluster is subscribed to.
        # Corresponds to the JSON property `channel`
        # @return [String]
        attr_accessor :channel
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @channel = args[:channel] if args.key?(:channel)
        end
      end
      
      # ReleaseChannelConfig exposes configuration for a release channel.
      class ReleaseChannelConfig
        include Google::Apis::Core::Hashable
      
        # Deprecated. This field has been deprecated and replaced with the
        # valid_versions field.
        # Corresponds to the JSON property `availableVersions`
        # @return [Array<Google::Apis::ContainerV1beta1::AvailableVersion>]
        attr_accessor :available_versions
      
        # The release channel this configuration applies to.
        # Corresponds to the JSON property `channel`
        # @return [String]
        attr_accessor :channel
      
        # Output only. List of custom versions for the channel.
        # Corresponds to the JSON property `customVersions`
        # @return [Array<String>]
        attr_accessor :custom_versions
      
        # The default version for newly created clusters on the channel.
        # Corresponds to the JSON property `defaultVersion`
        # @return [String]
        attr_accessor :default_version
      
        # Output only. List of preview versions for the channel.
        # Corresponds to the JSON property `previewVersions`
        # @return [Array<String>]
        attr_accessor :preview_versions
      
        # The auto upgrade target version for clusters on the channel.
        # Corresponds to the JSON property `upgradeTargetVersion`
        # @return [String]
        attr_accessor :upgrade_target_version
      
        # List of valid versions for the channel.
        # Corresponds to the JSON property `validVersions`
        # @return [Array<String>]
        attr_accessor :valid_versions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @available_versions = args[:available_versions] if args.key?(:available_versions)
          @channel = args[:channel] if args.key?(:channel)
          @custom_versions = args[:custom_versions] if args.key?(:custom_versions)
          @default_version = args[:default_version] if args.key?(:default_version)
          @preview_versions = args[:preview_versions] if args.key?(:preview_versions)
          @upgrade_target_version = args[:upgrade_target_version] if args.key?(:upgrade_target_version)
          @valid_versions = args[:valid_versions] if args.key?(:valid_versions)
        end
      end
      
      # [ReservationAffinity](https://cloud.google.com/compute/docs/instances/
      # reserving-zonal-resources) is the configuration of desired reservation which
      # instances could take capacity from.
      class ReservationAffinity
        include Google::Apis::Core::Hashable
      
        # Corresponds to the type of reservation consumption.
        # Corresponds to the JSON property `consumeReservationType`
        # @return [String]
        attr_accessor :consume_reservation_type
      
        # Corresponds to the label key of a reservation resource. To target a
        # SPECIFIC_RESERVATION by name, specify "compute.googleapis.com/reservation-name"
        # as the key and specify the name of your reservation as its value.
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # Corresponds to the label value(s) of reservation resource(s).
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
      
      # ReservedResourcesConfig contains the configuration for the reserved resources
      # on the node.
      class ReservedResourcesConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The amount of CPU to reserve for system daemons. This is a user-
        # specified value. If unspecified, GKE decides the default based on node version
        # using different formula.
        # Corresponds to the JSON property `cpuReservedMillicore`
        # @return [Fixnum]
        attr_accessor :cpu_reserved_millicore
      
        # Output only. The effective amount of CPU reserved for system daemons. If `
        # cpu_reserved_millicore` is specified, user-specified value is used. Otherwise
        # the GKE default is applied.
        # Corresponds to the JSON property `effectiveCpuReservedMillicore`
        # @return [Fixnum]
        attr_accessor :effective_cpu_reserved_millicore
      
        # Output only. The effective amount of memory reserved for system daemons. If `
        # memory_reserved_mib` is specified, the user-specified value is used. Otherwise
        # the GKE default is applied.
        # Corresponds to the JSON property `effectiveMemoryReservedMib`
        # @return [Fixnum]
        attr_accessor :effective_memory_reserved_mib
      
        # Optional. The amount of memory to reserve for system daemons (in MiB). This is
        # a user-specified value. If unspecified, GKE decides the default based on node
        # version using different formula.
        # Corresponds to the JSON property `memoryReservedMib`
        # @return [Fixnum]
        attr_accessor :memory_reserved_mib
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cpu_reserved_millicore = args[:cpu_reserved_millicore] if args.key?(:cpu_reserved_millicore)
          @effective_cpu_reserved_millicore = args[:effective_cpu_reserved_millicore] if args.key?(:effective_cpu_reserved_millicore)
          @effective_memory_reserved_mib = args[:effective_memory_reserved_mib] if args.key?(:effective_memory_reserved_mib)
          @memory_reserved_mib = args[:memory_reserved_mib] if args.key?(:memory_reserved_mib)
        end
      end
      
      # Additional entries to be added to resolved.conf.
      class ResolvedConfEntry
        include Google::Apis::Core::Hashable
      
        # The key of resolved.conf
        # Corresponds to the JSON property `key`
        # @return [String]
        attr_accessor :key
      
        # Optional. The value of resolved.conf
        # Corresponds to the JSON property `value`
        # @return [Array<String>]
        attr_accessor :value
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @key = args[:key] if args.key?(:key)
          @value = args[:value] if args.key?(:value)
        end
      end
      
      # Collection of [Resource Manager labels](https://cloud.google.com/resource-
      # manager/docs/creating-managing-labels).
      class ResourceLabels
        include Google::Apis::Core::Hashable
      
        # Map of node label keys and node label values.
        # Corresponds to the JSON property `labels`
        # @return [Hash<String,String>]
        attr_accessor :labels
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @labels = args[:labels] if args.key?(:labels)
        end
      end
      
      # Contains information about amount of some resource in the cluster. For memory,
      # value should be in GB.
      class ResourceLimit
        include Google::Apis::Core::Hashable
      
        # Maximum amount of the resource in the cluster.
        # Corresponds to the JSON property `maximum`
        # @return [Fixnum]
        attr_accessor :maximum
      
        # Minimum amount of the resource in the cluster.
        # Corresponds to the JSON property `minimum`
        # @return [Fixnum]
        attr_accessor :minimum
      
        # Resource name "cpu", "memory" or gpu-specific string.
        # Corresponds to the JSON property `resourceType`
        # @return [String]
        attr_accessor :resource_type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @maximum = args[:maximum] if args.key?(:maximum)
          @minimum = args[:minimum] if args.key?(:minimum)
          @resource_type = args[:resource_type] if args.key?(:resource_type)
        end
      end
      
      # A map of resource manager tag keys and values to be attached to the nodes for
      # managing Compute Engine firewalls using Network Firewall Policies. Tags must
      # be according to specifications in https://cloud.google.com/vpc/docs/tags-
      # firewalls-overview#specifications. A maximum of 5 tag key-value pairs can be
      # specified. Existing tags will be replaced with new values.
      class ResourceManagerTags
        include Google::Apis::Core::Hashable
      
        # Tags must be in one of the following formats ([KEY]=[VALUE]) 1. `tagKeys/`
        # tag_key_id`=tagValues/`tag_value_id`` 2. ``org_id`/`tag_key_name`=`
        # tag_value_name`` 3. ``project_id`/`tag_key_name`=`tag_value_name``
        # Corresponds to the JSON property `tags`
        # @return [Hash<String,String>]
        attr_accessor :tags
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @tags = args[:tags] if args.key?(:tags)
        end
      end
      
      # Configuration for exporting cluster resource usages.
      class ResourceUsageExportConfig
        include Google::Apis::Core::Hashable
      
        # Parameters for using BigQuery as the destination of resource usage export.
        # Corresponds to the JSON property `bigqueryDestination`
        # @return [Google::Apis::ContainerV1beta1::BigQueryDestination]
        attr_accessor :bigquery_destination
      
        # Parameters for controlling consumption metering.
        # Corresponds to the JSON property `consumptionMeteringConfig`
        # @return [Google::Apis::ContainerV1beta1::ConsumptionMeteringConfig]
        attr_accessor :consumption_metering_config
      
        # Whether to enable network egress metering for this cluster. If enabled, a
        # daemonset will be created in the cluster to meter network egress traffic.
        # Corresponds to the JSON property `enableNetworkEgressMetering`
        # @return [Boolean]
        attr_accessor :enable_network_egress_metering
        alias_method :enable_network_egress_metering?, :enable_network_egress_metering
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @bigquery_destination = args[:bigquery_destination] if args.key?(:bigquery_destination)
          @consumption_metering_config = args[:consumption_metering_config] if args.key?(:consumption_metering_config)
          @enable_network_egress_metering = args[:enable_network_egress_metering] if args.key?(:enable_network_egress_metering)
        end
      end
      
      # RollbackNodePoolUpgradeRequest rollbacks the previously Aborted or Failed
      # NodePool upgrade. This will be an no-op if the last upgrade successfully
      # completed.
      class RollbackNodePoolUpgradeRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to rollback. This field has been
        # deprecated and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster, node pool id) of the node poll to
        # rollback upgrade. Specified in the format `projects/*/locations/*/clusters/*/
        # nodePools/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The name of the node pool to rollback. This field has been
        # deprecated and replaced by the name field.
        # Corresponds to the JSON property `nodePoolId`
        # @return [String]
        attr_accessor :node_pool_id
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Option for rollback to ignore the PodDisruptionBudget. Default value is false.
        # Corresponds to the JSON property `respectPdb`
        # @return [Boolean]
        attr_accessor :respect_pdb
        alias_method :respect_pdb?, :respect_pdb
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @node_pool_id = args[:node_pool_id] if args.key?(:node_pool_id)
          @project_id = args[:project_id] if args.key?(:project_id)
          @respect_pdb = args[:respect_pdb] if args.key?(:respect_pdb)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # RollbackSafeUpgrade is the configuration for the rollback safe upgrade.
      class RollbackSafeUpgrade
        include Google::Apis::Core::Hashable
      
        # A user-defined period for the cluster remains in the rollbackable state. ex: `
        # seconds: 21600`.
        # Corresponds to the JSON property `controlPlaneSoakDuration`
        # @return [String]
        attr_accessor :control_plane_soak_duration
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @control_plane_soak_duration = args[:control_plane_soak_duration] if args.key?(:control_plane_soak_duration)
        end
      end
      
      # RollbackSafeUpgradeStatus contains the rollback-safe upgrade status of a
      # cluster.
      class RollbackSafeUpgradeStatus
        include Google::Apis::Core::Hashable
      
        # The rollback-safe mode expiration time.
        # Corresponds to the JSON property `controlPlaneUpgradeRollbackEndTime`
        # @return [String]
        attr_accessor :control_plane_upgrade_rollback_end_time
      
        # The mode of the rollback-safe upgrade.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        # The GKE version that the cluster previously used before step-one upgrade.
        # Corresponds to the JSON property `previousVersion`
        # @return [String]
        attr_accessor :previous_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @control_plane_upgrade_rollback_end_time = args[:control_plane_upgrade_rollback_end_time] if args.key?(:control_plane_upgrade_rollback_end_time)
          @mode = args[:mode] if args.key?(:mode)
          @previous_version = args[:previous_version] if args.key?(:previous_version)
        end
      end
      
      # RotationConfig is config for secret manager auto rotation.
      class RotationConfig
        include Google::Apis::Core::Hashable
      
        # Whether the rotation is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # The interval between two consecutive rotations. Default rotation interval is 2
        # minutes.
        # Corresponds to the JSON property `rotationInterval`
        # @return [String]
        attr_accessor :rotation_interval
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @rotation_interval = args[:rotation_interval] if args.key?(:rotation_interval)
        end
      end
      
      # SandboxConfig contains configurations of the sandbox to use for the node.
      class SandboxConfig
        include Google::Apis::Core::Hashable
      
        # Type of the sandbox to use for the node (e.g. 'gvisor')
        # Corresponds to the JSON property `sandboxType`
        # @return [String]
        attr_accessor :sandbox_type
      
        # Type of the sandbox to use for the node.
        # Corresponds to the JSON property `type`
        # @return [String]
        attr_accessor :type
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @sandbox_type = args[:sandbox_type] if args.key?(:sandbox_type)
          @type = args[:type] if args.key?(:type)
        end
      end
      
      # ScaleToZeroConfig contains configuration for cluster scale-to-zero.
      class ScaleToZeroConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Delay before cluster is scaled down to 0 nodes by Cluster Autoscaler.
        # Must be between `0` seconds and `3` hours, inclusive. Default value is `3`
        # hours. On Standard clusters, `delay` can only be set when `enabled` is `true`.
        # Corresponds to the JSON property `delay`
        # @return [String]
        attr_accessor :delay
      
        # Optional. Specifies whether Cluster Autoscaler should scale down the cluster
        # to 0 nodes when there are no non-system workloads running. Defaults to `false`
        # on Standard clusters. On Autopilot clusters, scale-to-zero is always enabled
        # and `enabled` can't be set to `false`.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @delay = args[:delay] if args.key?(:delay)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration for scheduled upgrades on the cluster.
      class ScheduleUpgradeConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Whether or not scheduled upgrades are enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # SecondaryBootDisk represents a persistent disk attached to a node with special
      # configurations based on its mode.
      class SecondaryBootDisk
        include Google::Apis::Core::Hashable
      
        # Fully-qualified resource ID for an existing disk image.
        # Corresponds to the JSON property `diskImage`
        # @return [String]
        attr_accessor :disk_image
      
        # Disk mode (container image cache, etc.)
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @disk_image = args[:disk_image] if args.key?(:disk_image)
          @mode = args[:mode] if args.key?(:mode)
        end
      end
      
      # SecondaryBootDiskUpdateStrategy is a placeholder which will be extended in the
      # future to define different options for updating secondary boot disks.
      class SecondaryBootDiskUpdateStrategy
        include Google::Apis::Core::Hashable
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
        end
      end
      
      # SecretManagerConfig is config for secret manager enablement.
      class SecretManagerConfig
        include Google::Apis::Core::Hashable
      
        # Enable/Disable Secret Manager Config.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # RotationConfig is config for secret manager auto rotation.
        # Corresponds to the JSON property `rotationConfig`
        # @return [Google::Apis::ContainerV1beta1::RotationConfig]
        attr_accessor :rotation_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @rotation_config = args[:rotation_config] if args.key?(:rotation_config)
        end
      end
      
      # Configuration for sync Secret Manager secrets as k8s secrets.
      class SecretSyncConfig
        include Google::Apis::Core::Hashable
      
        # Enable/Disable Secret Sync Config.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # SyncRotationConfig is config for secret manager auto rotation.
        # Corresponds to the JSON property `rotationConfig`
        # @return [Google::Apis::ContainerV1beta1::SyncRotationConfig]
        attr_accessor :rotation_config
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @rotation_config = args[:rotation_config] if args.key?(:rotation_config)
        end
      end
      
      # SecurityBulletinEvent is a notification sent to customers when a security
      # bulletin has been posted that they are vulnerable to.
      class SecurityBulletinEvent
        include Google::Apis::Core::Hashable
      
        # The GKE minor versions affected by this vulnerability.
        # Corresponds to the JSON property `affectedSupportedMinors`
        # @return [Array<String>]
        attr_accessor :affected_supported_minors
      
        # A brief description of the bulletin. See the bulletin pointed to by the
        # bulletin_uri field for an expanded description.
        # Corresponds to the JSON property `briefDescription`
        # @return [String]
        attr_accessor :brief_description
      
        # The ID of the bulletin corresponding to the vulnerability.
        # Corresponds to the JSON property `bulletinId`
        # @return [String]
        attr_accessor :bulletin_id
      
        # The URI link to the bulletin on the website for more information.
        # Corresponds to the JSON property `bulletinUri`
        # @return [String]
        attr_accessor :bulletin_uri
      
        # The CVEs associated with this bulletin.
        # Corresponds to the JSON property `cveIds`
        # @return [Array<String>]
        attr_accessor :cve_ids
      
        # If this field is specified, it means there are manual steps that the user must
        # take to make their clusters safe.
        # Corresponds to the JSON property `manualStepsRequired`
        # @return [Boolean]
        attr_accessor :manual_steps_required
        alias_method :manual_steps_required?, :manual_steps_required
      
        # The GKE versions where this vulnerability is mitigated.
        # Corresponds to the JSON property `mitigatedVersions`
        # @return [Array<String>]
        attr_accessor :mitigated_versions
      
        # The GKE versions where this vulnerability is patched.
        # Corresponds to the JSON property `patchedVersions`
        # @return [Array<String>]
        attr_accessor :patched_versions
      
        # The resource type (node/control plane) that has the vulnerability. Multiple
        # notifications (1 notification per resource type) will be sent for a
        # vulnerability that affects > 1 resource type.
        # Corresponds to the JSON property `resourceTypeAffected`
        # @return [String]
        attr_accessor :resource_type_affected
      
        # The severity of this bulletin as it relates to GKE.
        # Corresponds to the JSON property `severity`
        # @return [String]
        attr_accessor :severity
      
        # This represents a version selected from the patched_versions field that the
        # cluster receiving this notification should most likely want to upgrade to
        # based on its current version. Note that if this notification is being received
        # by a given cluster, it means that this version is currently available as an
        # upgrade target in that cluster's location.
        # Corresponds to the JSON property `suggestedUpgradeTarget`
        # @return [String]
        attr_accessor :suggested_upgrade_target
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @affected_supported_minors = args[:affected_supported_minors] if args.key?(:affected_supported_minors)
          @brief_description = args[:brief_description] if args.key?(:brief_description)
          @bulletin_id = args[:bulletin_id] if args.key?(:bulletin_id)
          @bulletin_uri = args[:bulletin_uri] if args.key?(:bulletin_uri)
          @cve_ids = args[:cve_ids] if args.key?(:cve_ids)
          @manual_steps_required = args[:manual_steps_required] if args.key?(:manual_steps_required)
          @mitigated_versions = args[:mitigated_versions] if args.key?(:mitigated_versions)
          @patched_versions = args[:patched_versions] if args.key?(:patched_versions)
          @resource_type_affected = args[:resource_type_affected] if args.key?(:resource_type_affected)
          @severity = args[:severity] if args.key?(:severity)
          @suggested_upgrade_target = args[:suggested_upgrade_target] if args.key?(:suggested_upgrade_target)
        end
      end
      
      # SecurityPostureConfig defines the flags needed to enable/disable features for
      # the Security Posture API.
      class SecurityPostureConfig
        include Google::Apis::Core::Hashable
      
        # Sets which mode to use for Security Posture features.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        # Deprecated: Vulnerability scanning is no longer supported. For more details,
        # see https://cloud.google.com/kubernetes-engine/docs/deprecations/posture-
        # management-deprecation. Sets which mode to use for vulnerability scanning.
        # Corresponds to the JSON property `vulnerabilityMode`
        # @return [String]
        attr_accessor :vulnerability_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mode = args[:mode] if args.key?(:mode)
          @vulnerability_mode = args[:vulnerability_mode] if args.key?(:vulnerability_mode)
        end
      end
      
      # Kubernetes Engine service configuration.
      class ServerConfig
        include Google::Apis::Core::Hashable
      
        # List of release channel configurations.
        # Corresponds to the JSON property `channels`
        # @return [Array<Google::Apis::ContainerV1beta1::ReleaseChannelConfig>]
        attr_accessor :channels
      
        # Version of Kubernetes the service deploys by default.
        # Corresponds to the JSON property `defaultClusterVersion`
        # @return [String]
        attr_accessor :default_cluster_version
      
        # Default image type.
        # Corresponds to the JSON property `defaultImageType`
        # @return [String]
        attr_accessor :default_image_type
      
        # List of valid image types.
        # Corresponds to the JSON property `validImageTypes`
        # @return [Array<String>]
        attr_accessor :valid_image_types
      
        # List of valid master versions, in descending order.
        # Corresponds to the JSON property `validMasterVersions`
        # @return [Array<String>]
        attr_accessor :valid_master_versions
      
        # List of valid node upgrade target versions, in descending order.
        # Corresponds to the JSON property `validNodeVersions`
        # @return [Array<String>]
        attr_accessor :valid_node_versions
      
        # Maps of Kubernetes version and supported Windows server versions.
        # Corresponds to the JSON property `windowsVersionMaps`
        # @return [Hash<String,Google::Apis::ContainerV1beta1::WindowsVersions>]
        attr_accessor :windows_version_maps
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @channels = args[:channels] if args.key?(:channels)
          @default_cluster_version = args[:default_cluster_version] if args.key?(:default_cluster_version)
          @default_image_type = args[:default_image_type] if args.key?(:default_image_type)
          @valid_image_types = args[:valid_image_types] if args.key?(:valid_image_types)
          @valid_master_versions = args[:valid_master_versions] if args.key?(:valid_master_versions)
          @valid_node_versions = args[:valid_node_versions] if args.key?(:valid_node_versions)
          @windows_version_maps = args[:windows_version_maps] if args.key?(:windows_version_maps)
        end
      end
      
      # Config to block services with externalIPs field.
      class ServiceExternalIPsConfig
        include Google::Apis::Core::Hashable
      
        # Whether Services with ExternalIPs field are allowed or not.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # SetAddonsRequest sets the addons associated with the cluster.
      class SetAddonsConfigRequest
        include Google::Apis::Core::Hashable
      
        # Configuration for the addons that can be automatically spun up in the cluster,
        # enabling additional functionality.
        # Corresponds to the JSON property `addonsConfig`
        # @return [Google::Apis::ContainerV1beta1::AddonsConfig]
        attr_accessor :addons_config
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster) of the cluster to set addons. Specified
        # in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @addons_config = args[:addons_config] if args.key?(:addons_config)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetLabelsRequest sets the Google Cloud Platform labels on a Google Container
      # Engine cluster, which will in turn set them for Google Compute Engine
      # resources used by that cluster
      class SetLabelsRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster. This field has been deprecated and
        # replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # Required. The fingerprint of the previous set of labels for this resource,
        # used to detect conflicts. The fingerprint is initially generated by Kubernetes
        # Engine and changes after every request to modify or update labels. You must
        # always provide an up-to-date fingerprint hash when updating or changing labels.
        # Make a `get()` request to the resource to get the latest fingerprint.
        # Corresponds to the JSON property `labelFingerprint`
        # @return [String]
        attr_accessor :label_fingerprint
      
        # The name (project, location, cluster name) of the cluster to set labels.
        # Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Required. The labels to set for that cluster.
        # Corresponds to the JSON property `resourceLabels`
        # @return [Hash<String,String>]
        attr_accessor :resource_labels
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @label_fingerprint = args[:label_fingerprint] if args.key?(:label_fingerprint)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @resource_labels = args[:resource_labels] if args.key?(:resource_labels)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetLegacyAbacRequest enables or disables the ABAC authorization mechanism for
      # a cluster.
      class SetLegacyAbacRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to update. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # Required. Whether ABAC authorization will be enabled in the cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # The name (project, location, cluster name) of the cluster to set legacy abac.
        # Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @enabled = args[:enabled] if args.key?(:enabled)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetLocationsRequest sets the locations of the cluster.
      class SetLocationsRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # Required. The desired list of Google Compute Engine [zones](https://cloud.
        # google.com/compute/docs/zones#available) in which the cluster's nodes should
        # be located. Changing the locations a cluster is in will result in nodes being
        # either created or removed from the cluster, depending on whether locations are
        # being added or removed. This list must always include the cluster's primary
        # zone.
        # Corresponds to the JSON property `locations`
        # @return [Array<String>]
        attr_accessor :locations
      
        # The name (project, location, cluster) of the cluster to set locations.
        # Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @locations = args[:locations] if args.key?(:locations)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetLoggingServiceRequest sets the logging service of a cluster.
      class SetLoggingServiceRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # Required. The logging service the cluster should use to write logs. Currently
        # available options: * `logging.googleapis.com/kubernetes` - The Cloud Logging
        # service with a Kubernetes-native resource model * `logging.googleapis.com` -
        # The legacy Cloud Logging service (no longer available as of GKE 1.15). * `none`
        # - no logs will be exported from the cluster. If left as an empty string,`
        # logging.googleapis.com/kubernetes` will be used for GKE 1.14+ or `logging.
        # googleapis.com` for earlier versions.
        # Corresponds to the JSON property `loggingService`
        # @return [String]
        attr_accessor :logging_service
      
        # The name (project, location, cluster) of the cluster to set logging. Specified
        # in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @logging_service = args[:logging_service] if args.key?(:logging_service)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetMaintenancePolicyRequest sets the maintenance policy for a cluster.
      class SetMaintenancePolicyRequest
        include Google::Apis::Core::Hashable
      
        # Required. The name of the cluster to update.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # MaintenancePolicy defines the maintenance policy to be used for the cluster.
        # Corresponds to the JSON property `maintenancePolicy`
        # @return [Google::Apis::ContainerV1beta1::MaintenancePolicy]
        attr_accessor :maintenance_policy
      
        # The name (project, location, cluster name) of the cluster to set maintenance
        # policy. Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. The Google Developers Console [project ID or project number](https://
        # cloud.google.com/resource-manager/docs/creating-managing-projects).
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Required. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @maintenance_policy = args[:maintenance_policy] if args.key?(:maintenance_policy)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetMasterAuthRequest updates the admin password of a cluster.
      class SetMasterAuthRequest
        include Google::Apis::Core::Hashable
      
        # Required. The exact form of action to be taken on the master auth.
        # Corresponds to the JSON property `action`
        # @return [String]
        attr_accessor :action
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster) of the cluster to set auth. Specified in
        # the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # The authentication information for accessing the master endpoint.
        # Authentication can be done using HTTP basic auth or using client certificates.
        # Corresponds to the JSON property `update`
        # @return [Google::Apis::ContainerV1beta1::MasterAuth]
        attr_accessor :update
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @action = args[:action] if args.key?(:action)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @update = args[:update] if args.key?(:update)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetMonitoringServiceRequest sets the monitoring service of a cluster.
      class SetMonitoringServiceRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # Required. The monitoring service the cluster should use to write metrics.
        # Currently available options: * `monitoring.googleapis.com/kubernetes` - The
        # Cloud Monitoring service with a Kubernetes-native resource model * `monitoring.
        # googleapis.com` - The legacy Cloud Monitoring service (no longer available as
        # of GKE 1.15). * `none` - No metrics will be exported from the cluster. If left
        # as an empty string,`monitoring.googleapis.com/kubernetes` will be used for GKE
        # 1.14+ or `monitoring.googleapis.com` for earlier versions.
        # Corresponds to the JSON property `monitoringService`
        # @return [String]
        attr_accessor :monitoring_service
      
        # The name (project, location, cluster) of the cluster to set monitoring.
        # Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @monitoring_service = args[:monitoring_service] if args.key?(:monitoring_service)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetNetworkPolicyRequest enables/disables network policy for a cluster.
      class SetNetworkPolicyRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster. This field has been deprecated and
        # replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster name) of the cluster to set networking
        # policy. Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Configuration options for the NetworkPolicy feature. https://kubernetes.io/
        # docs/concepts/services-networking/networkpolicies/
        # Corresponds to the JSON property `networkPolicy`
        # @return [Google::Apis::ContainerV1beta1::NetworkPolicy]
        attr_accessor :network_policy
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @network_policy = args[:network_policy] if args.key?(:network_policy)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetNodePoolAutoscalingRequest sets the autoscaler settings of a node pool.
      class SetNodePoolAutoscalingRequest
        include Google::Apis::Core::Hashable
      
        # NodePoolAutoscaling contains information required by cluster autoscaler to
        # adjust the size of the node pool to the current cluster usage.
        # Corresponds to the JSON property `autoscaling`
        # @return [Google::Apis::ContainerV1beta1::NodePoolAutoscaling]
        attr_accessor :autoscaling
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster, node pool) of the node pool to set
        # autoscaler settings. Specified in the format `projects/*/locations/*/clusters/*
        # /nodePools/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The name of the node pool to upgrade. This field has been
        # deprecated and replaced by the name field.
        # Corresponds to the JSON property `nodePoolId`
        # @return [String]
        attr_accessor :node_pool_id
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @autoscaling = args[:autoscaling] if args.key?(:autoscaling)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @node_pool_id = args[:node_pool_id] if args.key?(:node_pool_id)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetNodePoolManagementRequest sets the node management properties of a node
      # pool.
      class SetNodePoolManagementRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to update. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # NodeManagement defines the set of node management services turned on for the
        # node pool.
        # Corresponds to the JSON property `management`
        # @return [Google::Apis::ContainerV1beta1::NodeManagement]
        attr_accessor :management
      
        # The name (project, location, cluster, node pool id) of the node pool to set
        # management properties. Specified in the format `projects/*/locations/*/
        # clusters/*/nodePools/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The name of the node pool to update. This field has been
        # deprecated and replaced by the name field.
        # Corresponds to the JSON property `nodePoolId`
        # @return [String]
        attr_accessor :node_pool_id
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @management = args[:management] if args.key?(:management)
          @name = args[:name] if args.key?(:name)
          @node_pool_id = args[:node_pool_id] if args.key?(:node_pool_id)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetNodePoolSizeRequest sets the size of a node pool.
      class SetNodePoolSizeRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to update. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster, node pool id) of the node pool to set
        # size. Specified in the format `projects/*/locations/*/clusters/*/nodePools/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Required. The desired node count for the pool.
        # Corresponds to the JSON property `nodeCount`
        # @return [Fixnum]
        attr_accessor :node_count
      
        # Deprecated. The name of the node pool to update. This field has been
        # deprecated and replaced by the name field.
        # Corresponds to the JSON property `nodePoolId`
        # @return [String]
        attr_accessor :node_pool_id
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @node_count = args[:node_count] if args.key?(:node_count)
          @node_pool_id = args[:node_pool_id] if args.key?(:node_pool_id)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # A set of Shielded Instance options.
      class ShieldedInstanceConfig
        include Google::Apis::Core::Hashable
      
        # Defines whether the instance has integrity monitoring enabled. Enables
        # monitoring and attestation of the boot integrity of the instance. The
        # attestation is performed against the integrity policy baseline. This baseline
        # is initially derived from the implicitly trusted boot image when the instance
        # is created.
        # Corresponds to the JSON property `enableIntegrityMonitoring`
        # @return [Boolean]
        attr_accessor :enable_integrity_monitoring
        alias_method :enable_integrity_monitoring?, :enable_integrity_monitoring
      
        # Defines whether the instance has Secure Boot enabled. Secure Boot helps ensure
        # that the system only runs authentic software by verifying the digital
        # signature of all boot components, and halting the boot process if signature
        # verification fails.
        # Corresponds to the JSON property `enableSecureBoot`
        # @return [Boolean]
        attr_accessor :enable_secure_boot
        alias_method :enable_secure_boot?, :enable_secure_boot
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_integrity_monitoring = args[:enable_integrity_monitoring] if args.key?(:enable_integrity_monitoring)
          @enable_secure_boot = args[:enable_secure_boot] if args.key?(:enable_secure_boot)
        end
      end
      
      # Configuration of Shielded Nodes feature.
      class ShieldedNodes
        include Google::Apis::Core::Hashable
      
        # Whether Shielded Nodes features are enabled on all nodes in this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration for the Slice Controller.
      class SliceControllerConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Indicates whether Slice Controller is enabled in the cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration for the Slurm Operator.
      class SlurmOperatorConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Slurm Operator is enabled in the cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # SoleTenantConfig contains the NodeAffinities to specify what shared sole
      # tenant node groups should back the node pool.
      class SoleTenantConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The minimum number of virtual CPUs this instance will consume when
        # running on a sole-tenant node. This field can only be set if the node pool is
        # created in a shared sole-tenant node group.
        # Corresponds to the JSON property `minNodeCpus`
        # @return [Fixnum]
        attr_accessor :min_node_cpus
      
        # NodeAffinities used to match to a shared sole tenant node group.
        # Corresponds to the JSON property `nodeAffinities`
        # @return [Array<Google::Apis::ContainerV1beta1::NodeAffinity>]
        attr_accessor :node_affinities
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @min_node_cpus = args[:min_node_cpus] if args.key?(:min_node_cpus)
          @node_affinities = args[:node_affinities] if args.key?(:node_affinities)
        end
      end
      
      # Standard rollout policy is the default policy for blue-green.
      class StandardRolloutPolicy
        include Google::Apis::Core::Hashable
      
        # Number of blue nodes to drain in a batch.
        # Corresponds to the JSON property `batchNodeCount`
        # @return [Fixnum]
        attr_accessor :batch_node_count
      
        # Percentage of the blue pool nodes to drain in a batch. The range of this field
        # should be (0.0, 1.0].
        # Corresponds to the JSON property `batchPercentage`
        # @return [Float]
        attr_accessor :batch_percentage
      
        # Soak time after each batch gets drained. Default to zero.
        # Corresponds to the JSON property `batchSoakDuration`
        # @return [String]
        attr_accessor :batch_soak_duration
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @batch_node_count = args[:batch_node_count] if args.key?(:batch_node_count)
          @batch_percentage = args[:batch_percentage] if args.key?(:batch_percentage)
          @batch_soak_duration = args[:batch_soak_duration] if args.key?(:batch_soak_duration)
        end
      end
      
      # StartIPRotationRequest creates a new IP for the cluster and then performs a
      # node upgrade on each node pool to point to the new IP.
      class StartIpRotationRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster. This field has been deprecated and
        # replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster name) of the cluster to start IP rotation.
        # Specified in the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Whether to rotate credentials during IP rotation.
        # Corresponds to the JSON property `rotateCredentials`
        # @return [Boolean]
        attr_accessor :rotate_credentials
        alias_method :rotate_credentials?, :rotate_credentials
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @rotate_credentials = args[:rotate_credentials] if args.key?(:rotate_credentials)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # Configuration for the Stateful HA add-on.
      class StatefulHaConfig
        include Google::Apis::Core::Hashable
      
        # Whether the Stateful HA add-on is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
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
      
      # StatusCondition describes why a cluster or a node pool has a certain status (e.
      # g., ERROR or DEGRADED).
      class StatusCondition
        include Google::Apis::Core::Hashable
      
        # Canonical code of the condition.
        # Corresponds to the JSON property `canonicalCode`
        # @return [String]
        attr_accessor :canonical_code
      
        # Machine-friendly representation of the condition Deprecated. Use
        # canonical_code instead.
        # Corresponds to the JSON property `code`
        # @return [String]
        attr_accessor :code
      
        # Human-friendly representation of the condition
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @canonical_code = args[:canonical_code] if args.key?(:canonical_code)
          @code = args[:code] if args.key?(:code)
          @message = args[:message] if args.key?(:message)
        end
      end
      
      # Configuration for swap memory on a node pool.
      class SwapConfig
        include Google::Apis::Core::Hashable
      
        # Swap on the node's boot disk.
        # Corresponds to the JSON property `bootDiskProfile`
        # @return [Google::Apis::ContainerV1beta1::BootDiskProfile]
        attr_accessor :boot_disk_profile
      
        # Provisions a new, separate local NVMe SSD exclusively for swap.
        # Corresponds to the JSON property `dedicatedLocalSsdProfile`
        # @return [Google::Apis::ContainerV1beta1::DedicatedLocalSsdProfile]
        attr_accessor :dedicated_local_ssd_profile
      
        # Optional. Enables or disables swap for the node pool.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Defines encryption settings for the swap space.
        # Corresponds to the JSON property `encryptionConfig`
        # @return [Google::Apis::ContainerV1beta1::EncryptionConfig]
        attr_accessor :encryption_config
      
        # Swap on the local SSD shared with pod ephemeral storage.
        # Corresponds to the JSON property `ephemeralLocalSsdProfile`
        # @return [Google::Apis::ContainerV1beta1::EphemeralLocalSsdProfile]
        attr_accessor :ephemeral_local_ssd_profile
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @boot_disk_profile = args[:boot_disk_profile] if args.key?(:boot_disk_profile)
          @dedicated_local_ssd_profile = args[:dedicated_local_ssd_profile] if args.key?(:dedicated_local_ssd_profile)
          @enabled = args[:enabled] if args.key?(:enabled)
          @encryption_config = args[:encryption_config] if args.key?(:encryption_config)
          @ephemeral_local_ssd_profile = args[:ephemeral_local_ssd_profile] if args.key?(:ephemeral_local_ssd_profile)
        end
      end
      
      # SyncRotationConfig is config for secret manager auto rotation.
      class SyncRotationConfig
        include Google::Apis::Core::Hashable
      
        # Whether the rotation is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # The interval between two consecutive rotations. Default rotation interval is 2
        # minutes.
        # Corresponds to the JSON property `rotationInterval`
        # @return [String]
        attr_accessor :rotation_interval
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @rotation_interval = args[:rotation_interval] if args.key?(:rotation_interval)
        end
      end
      
      # TaintConfig contains the configuration for the taints of the node pool.
      class TaintConfig
        include Google::Apis::Core::Hashable
      
        # Optional. Controls architecture tainting behavior.
        # Corresponds to the JSON property `architectureTaintBehavior`
        # @return [String]
        attr_accessor :architecture_taint_behavior
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @architecture_taint_behavior = args[:architecture_taint_behavior] if args.key?(:architecture_taint_behavior)
        end
      end
      
      # Represents a time of day. The date and time zone are either not significant or
      # are specified elsewhere. An API may choose to allow leap seconds. Related
      # types are google.type.Date and `google.protobuf.Timestamp`.
      class TimeOfDay
        include Google::Apis::Core::Hashable
      
        # Hours of a day in 24 hour format. Must be greater than or equal to 0 and
        # typically must be less than or equal to 23. An API may choose to allow the
        # value "24:00:00" for scenarios like business closing time.
        # Corresponds to the JSON property `hours`
        # @return [Fixnum]
        attr_accessor :hours
      
        # Minutes of an hour. Must be greater than or equal to 0 and less than or equal
        # to 59.
        # Corresponds to the JSON property `minutes`
        # @return [Fixnum]
        attr_accessor :minutes
      
        # Fractions of seconds, in nanoseconds. Must be greater than or equal to 0 and
        # less than or equal to 999,999,999.
        # Corresponds to the JSON property `nanos`
        # @return [Fixnum]
        attr_accessor :nanos
      
        # Seconds of a minute. Must be greater than or equal to 0 and typically must be
        # less than or equal to 59. An API may allow the value 60 if it allows leap-
        # seconds.
        # Corresponds to the JSON property `seconds`
        # @return [Fixnum]
        attr_accessor :seconds
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @hours = args[:hours] if args.key?(:hours)
          @minutes = args[:minutes] if args.key?(:minutes)
          @nanos = args[:nanos] if args.key?(:nanos)
          @seconds = args[:seconds] if args.key?(:seconds)
        end
      end
      
      # Represents an arbitrary window of time.
      class TimeWindow
        include Google::Apis::Core::Hashable
      
        # The time that the window ends. The end time should take place after the start
        # time.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # Represents the Maintenance exclusion option.
        # Corresponds to the JSON property `maintenanceExclusionOptions`
        # @return [Google::Apis::ContainerV1beta1::MaintenanceExclusionOptions]
        attr_accessor :maintenance_exclusion_options
      
        # The time that the window first starts.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_time = args[:end_time] if args.key?(:end_time)
          @maintenance_exclusion_options = args[:maintenance_exclusion_options] if args.key?(:maintenance_exclusion_options)
          @start_time = args[:start_time] if args.key?(:start_time)
        end
      end
      
      # TopologyManager defines the configuration options for the [`kubelet` Topology
      # Manager component](https://kubernetes.io/docs/tasks/administer-cluster/
      # topology-manager/). For more information about the supported machine types and
      # versions for the Topology Manager in GKE, see [Customizing node system
      # configuration](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/
      # node-system-config#kubelet-resource-managers).
      class TopologyManager
        include Google::Apis::Core::Hashable
      
        # Configures the strategy for resource alignment. Allowed values are: * none:
        # the default policy, and does not perform any topology alignment. * restricted:
        # the topology manager stores the preferred NUMA node affinity for the container,
        # and will reject the pod if the affinity if not preferred. * best-effort: the
        # topology manager stores the preferred NUMA node affinity for the container. If
        # the affinity is not preferred, the topology manager will admit the pod to the
        # node anyway. * single-numa-node: the topology manager determines if the single
        # NUMA node affinity is possible. If it is, Topology Manager will store this and
        # the Hint Providers can then use this information when making the resource
        # allocation decision. If, however, this is not possible then the Topology
        # Manager will reject the pod from the node. This will result in a pod in a
        # Terminated state with a pod admission failure. The default policy value is '
        # none' if unspecified. Details about each strategy can be found [here](https://
        # kubernetes.io/docs/tasks/administer-cluster/topology-manager/#topology-manager-
        # policies).
        # Corresponds to the JSON property `policy`
        # @return [String]
        attr_accessor :policy
      
        # The Topology Manager aligns resources in following scopes: * container * pod
        # The default scope is 'container' if unspecified. See https://kubernetes.io/
        # docs/tasks/administer-cluster/topology-manager/#topology-manager-scopes
        # Corresponds to the JSON property `scope`
        # @return [String]
        attr_accessor :scope
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @policy = args[:policy] if args.key?(:policy)
          @scope = args[:scope] if args.key?(:scope)
        end
      end
      
      # Configuration for Cloud TPU. This message is deprecated due to the deprecation
      # of 2VM TPU. The end of life date for 2VM TPU is 2025-04-25.
      class TpuConfig
        include Google::Apis::Core::Hashable
      
        # Whether Cloud TPU integration is enabled or not.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # IPv4 CIDR block reserved for Cloud TPU in the VPC.
        # Corresponds to the JSON property `ipv4CidrBlock`
        # @return [String]
        attr_accessor :ipv4_cidr_block
      
        # Whether to use service networking for Cloud TPU or not.
        # Corresponds to the JSON property `useServiceNetworking`
        # @return [Boolean]
        attr_accessor :use_service_networking
        alias_method :use_service_networking?, :use_service_networking
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
          @ipv4_cidr_block = args[:ipv4_cidr_block] if args.key?(:ipv4_cidr_block)
          @use_service_networking = args[:use_service_networking] if args.key?(:use_service_networking)
        end
      end
      
      # UpdateClusterRequest updates the settings of a cluster.
      class UpdateClusterRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # The name (project, location, cluster) of the cluster to update. Specified in
        # the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # ClusterUpdate describes an update to the cluster. Exactly one update can be
        # applied to a cluster with each request, so at most one field can be provided.
        # Corresponds to the JSON property `update`
        # @return [Google::Apis::ContainerV1beta1::ClusterUpdate]
        attr_accessor :update
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @update = args[:update] if args.key?(:update)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # UpdateInfo contains resource (instance groups, etc), status and other
      # intermediate information relevant to a node pool upgrade.
      class UpdateInfo
        include Google::Apis::Core::Hashable
      
        # Information relevant to blue-green upgrade.
        # Corresponds to the JSON property `blueGreenInfo`
        # @return [Google::Apis::ContainerV1beta1::BlueGreenInfo]
        attr_accessor :blue_green_info
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @blue_green_info = args[:blue_green_info] if args.key?(:blue_green_info)
        end
      end
      
      # UpdateMasterRequest updates the master of the cluster.
      class UpdateMasterRequest
        include Google::Apis::Core::Hashable
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # Required. The Kubernetes version to change the master to. Users may specify
        # either explicit versions offered by Kubernetes Engine or version aliases,
        # which have the following behavior: - "latest": picks the highest valid
        # Kubernetes version - "1.X": picks the highest valid patch+gke.N patch in the 1.
        # X version - "1.X.Y": picks the highest valid gke.N patch in the 1.X.Y version -
        # "1.X.Y-gke.N": picks an explicit Kubernetes version - "-": picks the default
        # Kubernetes version
        # Corresponds to the JSON property `masterVersion`
        # @return [String]
        attr_accessor :master_version
      
        # The name (project, location, cluster) of the cluster to update. Specified in
        # the format `projects/*/locations/*/clusters/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @master_version = args[:master_version] if args.key?(:master_version)
          @name = args[:name] if args.key?(:name)
          @project_id = args[:project_id] if args.key?(:project_id)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # SetNodePoolVersionRequest updates the version of a node pool.
      class UpdateNodePoolRequest
        include Google::Apis::Core::Hashable
      
        # A list of hardware accelerators to be attached to each node. See https://cloud.
        # google.com/compute/docs/gpus for more information about support for GPUs.
        # Corresponds to the JSON property `accelerators`
        # @return [Array<Google::Apis::ContainerV1beta1::AcceleratorConfig>]
        attr_accessor :accelerators
      
        # BootDisk specifies the boot disk configuration for node pools.
        # Corresponds to the JSON property `bootDisk`
        # @return [Google::Apis::ContainerV1beta1::BootDisk]
        attr_accessor :boot_disk
      
        # Deprecated. The name of the cluster to upgrade. This field has been deprecated
        # and replaced by the name field.
        # Corresponds to the JSON property `clusterId`
        # @return [String]
        attr_accessor :cluster_id
      
        # ConfidentialNodes is configuration for the confidential nodes feature, which
        # makes nodes run on confidential VMs.
        # Corresponds to the JSON property `confidentialNodes`
        # @return [Google::Apis::ContainerV1beta1::ConfidentialNodes]
        attr_accessor :confidential_nodes
      
        # Consolidation delay defines duration after which the Cluster Autoscaler can
        # scale down underutilized nodes. If not set, nodes are scaled down by default
        # behavior, i.e. according to the chosen autoscaling profile.
        # Corresponds to the JSON property `consolidationDelay`
        # @return [String]
        attr_accessor :consolidation_delay
      
        # ContainerdConfig contains configuration to customize containerd.
        # Corresponds to the JSON property `containerdConfig`
        # @return [Google::Apis::ContainerV1beta1::ContainerdConfig]
        attr_accessor :containerd_config
      
        # Optional. The desired disk size for nodes in the node pool. Initiates an
        # upgrade operation that migrates the nodes in the node pool to the specified
        # disk size.
        # Corresponds to the JSON property `diskSizeGb`
        # @return [Fixnum]
        attr_accessor :disk_size_gb
      
        # Optional. The desired disk type for nodes in the node pool. Initiates an
        # upgrade operation that migrates the nodes in the node pool to the specified
        # disk type.
        # Corresponds to the JSON property `diskType`
        # @return [String]
        attr_accessor :disk_type
      
        # The current etag of the node pool. If an etag is provided and does not match
        # the current etag of the node pool, update will be blocked and an ABORTED error
        # will be returned.
        # Corresponds to the JSON property `etag`
        # @return [String]
        attr_accessor :etag
      
        # Configuration of Fast Socket feature.
        # Corresponds to the JSON property `fastSocket`
        # @return [Google::Apis::ContainerV1beta1::FastSocket]
        attr_accessor :fast_socket
      
        # Flex Start flag for enabling Flex Start VM.
        # Corresponds to the JSON property `flexStart`
        # @return [Boolean]
        attr_accessor :flex_start
        alias_method :flex_start?, :flex_start
      
        # GcfsConfig contains configurations of Google Container File System.
        # Corresponds to the JSON property `gcfsConfig`
        # @return [Google::Apis::ContainerV1beta1::GcfsConfig]
        attr_accessor :gcfs_config
      
        # Configuration of gVNIC feature.
        # Corresponds to the JSON property `gvnic`
        # @return [Google::Apis::ContainerV1beta1::VirtualNic]
        attr_accessor :gvnic
      
        # The desired name of the image name to use for this node. This is used to
        # create clusters using a custom image.
        # Corresponds to the JSON property `image`
        # @return [String]
        attr_accessor :image
      
        # The project containing the desired image to use for this node pool. This is
        # used to create clusters using a custom image.
        # Corresponds to the JSON property `imageProject`
        # @return [String]
        attr_accessor :image_project
      
        # Required. The desired image type for the node pool. Please see https://cloud.
        # google.com/kubernetes-engine/docs/concepts/node-images for available image
        # types.
        # Corresponds to the JSON property `imageType`
        # @return [String]
        attr_accessor :image_type
      
        # Node kubelet configs.
        # Corresponds to the JSON property `kubeletConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeKubeletConfig]
        attr_accessor :kubelet_config
      
        # Collection of node-level [Kubernetes labels](https://kubernetes.io/docs/
        # concepts/overview/working-with-objects/labels).
        # Corresponds to the JSON property `labels`
        # @return [Google::Apis::ContainerV1beta1::NodeLabels]
        attr_accessor :labels
      
        # Parameters that can be configured on Linux nodes.
        # Corresponds to the JSON property `linuxNodeConfig`
        # @return [Google::Apis::ContainerV1beta1::LinuxNodeConfig]
        attr_accessor :linux_node_config
      
        # The desired list of Google Compute Engine [zones](https://cloud.google.com/
        # compute/docs/zones#available) in which the node pool's nodes should be located.
        # Changing the locations for a node pool will result in nodes being either
        # created or removed from the node pool, depending on whether locations are
        # being added or removed. Warning: It is recommended to update node pool
        # locations in a standalone API call. Do not combine a location update with
        # changes to other fields (such as `tags`, `labels`, `taints`, etc.) in the same
        # request. Otherwise, the API performs a structural modification where changes
        # to other fields will only apply to newly created nodes and will not be applied
        # to existing nodes in the node pool. To ensure all nodes are updated
        # consistently, use a separate API call for location changes.
        # Corresponds to the JSON property `locations`
        # @return [Array<String>]
        attr_accessor :locations
      
        # NodePoolLoggingConfig specifies logging configuration for node pools.
        # Corresponds to the JSON property `loggingConfig`
        # @return [Google::Apis::ContainerV1beta1::NodePoolLoggingConfig]
        attr_accessor :logging_config
      
        # Optional. The desired machine type for nodes in the node pool. Initiates an
        # upgrade operation that migrates the nodes in the node pool to the specified
        # machine type.
        # Corresponds to the JSON property `machineType`
        # @return [String]
        attr_accessor :machine_type
      
        # Defines the maintenance policy for the node pool.
        # Corresponds to the JSON property `maintenancePolicy`
        # @return [Google::Apis::ContainerV1beta1::NodePoolMaintenancePolicy]
        attr_accessor :maintenance_policy
      
        # The maximum duration for the nodes to exist. If unspecified, the nodes can
        # exist indefinitely.
        # Corresponds to the JSON property `maxRunDuration`
        # @return [String]
        attr_accessor :max_run_duration
      
        # The name (project, location, cluster, node pool) of the node pool to update.
        # Specified in the format `projects/*/locations/*/clusters/*/nodePools/*`.
        # Corresponds to the JSON property `name`
        # @return [String]
        attr_accessor :name
      
        # Optional. Option to specify the rollout strategy to apply node pool
        # configuration updates. If unspecified, standard rolling update strategy with
        # VM recreation is used as the default behavior.
        # Corresponds to the JSON property `nodeConfigUpdateMode`
        # @return [String]
        attr_accessor :node_config_update_mode
      
        # NodeDrainConfig contains the node drain related configurations for this node
        # pool.
        # Corresponds to the JSON property `nodeDrainConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeDrainConfig]
        attr_accessor :node_drain_config
      
        # Parameters for node pool-level network config.
        # Corresponds to the JSON property `nodeNetworkConfig`
        # @return [Google::Apis::ContainerV1beta1::NodeNetworkConfig]
        attr_accessor :node_network_config
      
        # Deprecated. The name of the node pool to upgrade. This field has been
        # deprecated and replaced by the name field.
        # Corresponds to the JSON property `nodePoolId`
        # @return [String]
        attr_accessor :node_pool_id
      
        # Required. The Kubernetes version to change the nodes to (typically an upgrade).
        # Users may specify either explicit versions offered by Kubernetes Engine or
        # version aliases, which have the following behavior: - "latest": picks the
        # highest valid Kubernetes version - "1.X": picks the highest valid patch+gke.N
        # patch in the 1.X version - "1.X.Y": picks the highest valid gke.N patch in the
        # 1.X.Y version - "1.X.Y-gke.N": picks an explicit Kubernetes version - "-":
        # picks the Kubernetes master version
        # Corresponds to the JSON property `nodeVersion`
        # @return [String]
        attr_accessor :node_version
      
        # Optional. The nodes to upgrade. The field can only be used together with the
        # node_version field.
        # Corresponds to the JSON property `nodes`
        # @return [Array<String>]
        attr_accessor :nodes
      
        # Deprecated. The Google Developers Console [project ID or project number](https:
        # //cloud.google.com/resource-manager/docs/creating-managing-projects). This
        # field has been deprecated and replaced by the name field.
        # Corresponds to the JSON property `projectId`
        # @return [String]
        attr_accessor :project_id
      
        # QueuedProvisioning defines the queued provisioning used by the node pool.
        # Corresponds to the JSON property `queuedProvisioning`
        # @return [Google::Apis::ContainerV1beta1::QueuedProvisioning]
        attr_accessor :queued_provisioning
      
        # Collection of [Resource Manager labels](https://cloud.google.com/resource-
        # manager/docs/creating-managing-labels).
        # Corresponds to the JSON property `resourceLabels`
        # @return [Google::Apis::ContainerV1beta1::ResourceLabels]
        attr_accessor :resource_labels
      
        # A map of resource manager tag keys and values to be attached to the nodes for
        # managing Compute Engine firewalls using Network Firewall Policies. Tags must
        # be according to specifications in https://cloud.google.com/vpc/docs/tags-
        # firewalls-overview#specifications. A maximum of 5 tag key-value pairs can be
        # specified. Existing tags will be replaced with new values.
        # Corresponds to the JSON property `resourceManagerTags`
        # @return [Google::Apis::ContainerV1beta1::ResourceManagerTags]
        attr_accessor :resource_manager_tags
      
        # List of Storage Pools where boot disks are provisioned. Existing Storage Pools
        # will be replaced with storage-pools.
        # Corresponds to the JSON property `storagePools`
        # @return [Array<String>]
        attr_accessor :storage_pools
      
        # Collection of Compute Engine network tags that can be applied to a node's
        # underlying VM instance. (See `tags` field in [`NodeConfig`](/kubernetes-engine/
        # docs/reference/rest/v1/NodeConfig)).
        # Corresponds to the JSON property `tags`
        # @return [Google::Apis::ContainerV1beta1::NetworkTags]
        attr_accessor :tags
      
        # TaintConfig contains the configuration for the taints of the node pool.
        # Corresponds to the JSON property `taintConfig`
        # @return [Google::Apis::ContainerV1beta1::TaintConfig]
        attr_accessor :taint_config
      
        # Collection of Kubernetes [node taints](https://kubernetes.io/docs/concepts/
        # configuration/taint-and-toleration).
        # Corresponds to the JSON property `taints`
        # @return [Google::Apis::ContainerV1beta1::NodeTaints]
        attr_accessor :taints
      
        # These upgrade settings control the level of parallelism and the level of
        # disruption caused by an upgrade. maxUnavailable controls the number of nodes
        # that can be simultaneously unavailable. maxSurge controls the number of
        # additional nodes that can be added to the node pool temporarily for the time
        # of the upgrade to increase the number of available nodes. (maxUnavailable +
        # maxSurge) determines the level of parallelism (how many nodes are being
        # upgraded at the same time). Note: upgrades inevitably introduce some
        # disruption since workloads need to be moved from old nodes to new, upgraded
        # ones. Even if maxUnavailable=0, this holds true. (Disruption stays within the
        # limits of PodDisruptionBudget, if it is configured.) Consider a hypothetical
        # node pool with 5 nodes having maxSurge=2, maxUnavailable=1. This means the
        # upgrade process upgrades 3 nodes simultaneously. It creates 2 additional (
        # upgraded) nodes, then it brings down 3 old (not yet upgraded) nodes at the
        # same time. This ensures that there are always at least 4 nodes available.
        # These upgrade settings configure the upgrade strategy for the node pool. Use
        # strategy to switch between the strategies applied to the node pool. If the
        # strategy is SURGE, use max_surge and max_unavailable to control the level of
        # parallelism and the level of disruption caused by upgrade. 1. maxSurge
        # controls the number of additional nodes that can be added to the node pool
        # temporarily for the time of the upgrade to increase the number of available
        # nodes. 2. maxUnavailable controls the number of nodes that can be
        # simultaneously unavailable. 3. (maxUnavailable + maxSurge) determines the
        # level of parallelism (how many nodes are being upgraded at the same time). If
        # the strategy is BLUE_GREEN, use blue_green_settings to configure the blue-
        # green upgrade related settings. 1. standard_rollout_policy is the default
        # policy. The policy is used to control the way blue pool gets drained. The
        # draining is executed in the batch mode. The batch size could be specified as
        # either percentage of the node pool size or the number of nodes.
        # batch_soak_duration is the soak time after each batch gets drained. 2.
        # node_pool_soak_duration is the soak time after all blue nodes are drained.
        # After this period, the blue pool nodes will be deleted.
        # Corresponds to the JSON property `upgradeSettings`
        # @return [Google::Apis::ContainerV1beta1::UpgradeSettings]
        attr_accessor :upgrade_settings
      
        # Parameters that can be configured on Windows nodes. Windows Node Config that
        # define the parameters that will be used to configure the Windows node pool
        # settings.
        # Corresponds to the JSON property `windowsNodeConfig`
        # @return [Google::Apis::ContainerV1beta1::WindowsNodeConfig]
        attr_accessor :windows_node_config
      
        # WorkloadMetadataConfig defines the metadata configuration to expose to
        # workloads on the node pool.
        # Corresponds to the JSON property `workloadMetadataConfig`
        # @return [Google::Apis::ContainerV1beta1::WorkloadMetadataConfig]
        attr_accessor :workload_metadata_config
      
        # Deprecated. The name of the Google Compute Engine [zone](https://cloud.google.
        # com/compute/docs/zones#available) in which the cluster resides. This field has
        # been deprecated and replaced by the name field.
        # Corresponds to the JSON property `zone`
        # @return [String]
        attr_accessor :zone
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @accelerators = args[:accelerators] if args.key?(:accelerators)
          @boot_disk = args[:boot_disk] if args.key?(:boot_disk)
          @cluster_id = args[:cluster_id] if args.key?(:cluster_id)
          @confidential_nodes = args[:confidential_nodes] if args.key?(:confidential_nodes)
          @consolidation_delay = args[:consolidation_delay] if args.key?(:consolidation_delay)
          @containerd_config = args[:containerd_config] if args.key?(:containerd_config)
          @disk_size_gb = args[:disk_size_gb] if args.key?(:disk_size_gb)
          @disk_type = args[:disk_type] if args.key?(:disk_type)
          @etag = args[:etag] if args.key?(:etag)
          @fast_socket = args[:fast_socket] if args.key?(:fast_socket)
          @flex_start = args[:flex_start] if args.key?(:flex_start)
          @gcfs_config = args[:gcfs_config] if args.key?(:gcfs_config)
          @gvnic = args[:gvnic] if args.key?(:gvnic)
          @image = args[:image] if args.key?(:image)
          @image_project = args[:image_project] if args.key?(:image_project)
          @image_type = args[:image_type] if args.key?(:image_type)
          @kubelet_config = args[:kubelet_config] if args.key?(:kubelet_config)
          @labels = args[:labels] if args.key?(:labels)
          @linux_node_config = args[:linux_node_config] if args.key?(:linux_node_config)
          @locations = args[:locations] if args.key?(:locations)
          @logging_config = args[:logging_config] if args.key?(:logging_config)
          @machine_type = args[:machine_type] if args.key?(:machine_type)
          @maintenance_policy = args[:maintenance_policy] if args.key?(:maintenance_policy)
          @max_run_duration = args[:max_run_duration] if args.key?(:max_run_duration)
          @name = args[:name] if args.key?(:name)
          @node_config_update_mode = args[:node_config_update_mode] if args.key?(:node_config_update_mode)
          @node_drain_config = args[:node_drain_config] if args.key?(:node_drain_config)
          @node_network_config = args[:node_network_config] if args.key?(:node_network_config)
          @node_pool_id = args[:node_pool_id] if args.key?(:node_pool_id)
          @node_version = args[:node_version] if args.key?(:node_version)
          @nodes = args[:nodes] if args.key?(:nodes)
          @project_id = args[:project_id] if args.key?(:project_id)
          @queued_provisioning = args[:queued_provisioning] if args.key?(:queued_provisioning)
          @resource_labels = args[:resource_labels] if args.key?(:resource_labels)
          @resource_manager_tags = args[:resource_manager_tags] if args.key?(:resource_manager_tags)
          @storage_pools = args[:storage_pools] if args.key?(:storage_pools)
          @tags = args[:tags] if args.key?(:tags)
          @taint_config = args[:taint_config] if args.key?(:taint_config)
          @taints = args[:taints] if args.key?(:taints)
          @upgrade_settings = args[:upgrade_settings] if args.key?(:upgrade_settings)
          @windows_node_config = args[:windows_node_config] if args.key?(:windows_node_config)
          @workload_metadata_config = args[:workload_metadata_config] if args.key?(:workload_metadata_config)
          @zone = args[:zone] if args.key?(:zone)
        end
      end
      
      # UpgradeAvailableEvent is a notification sent to customers when a new available
      # version is released.
      class UpgradeAvailableEvent
        include Google::Apis::Core::Hashable
      
        # ReleaseChannel indicates which release channel a cluster is subscribed to.
        # Release channels are arranged in order of risk. When a cluster is subscribed
        # to a release channel, Google maintains both the master version and the node
        # version. Node auto-upgrade defaults to true and cannot be disabled.
        # Corresponds to the JSON property `releaseChannel`
        # @return [Google::Apis::ContainerV1beta1::ReleaseChannel]
        attr_accessor :release_channel
      
        # Optional relative path to the resource. For example, the relative path of the
        # node pool.
        # Corresponds to the JSON property `resource`
        # @return [String]
        attr_accessor :resource
      
        # The resource type of the release version.
        # Corresponds to the JSON property `resourceType`
        # @return [String]
        attr_accessor :resource_type
      
        # The release version available for upgrade.
        # Corresponds to the JSON property `version`
        # @return [String]
        attr_accessor :version
      
        # Windows server versions.
        # Corresponds to the JSON property `windowsVersions`
        # @return [Google::Apis::ContainerV1beta1::WindowsVersions]
        attr_accessor :windows_versions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @release_channel = args[:release_channel] if args.key?(:release_channel)
          @resource = args[:resource] if args.key?(:resource)
          @resource_type = args[:resource_type] if args.key?(:resource_type)
          @version = args[:version] if args.key?(:version)
          @windows_versions = args[:windows_versions] if args.key?(:windows_versions)
        end
      end
      
      # UpgradeDetails contains detailed information of each individual upgrade
      # operation.
      class UpgradeDetails
        include Google::Apis::Core::Hashable
      
        # The end timestamp of the upgrade.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # The emulated version before the upgrade.
        # Corresponds to the JSON property `initialEmulatedVersion`
        # @return [String]
        attr_accessor :initial_emulated_version
      
        # The version before the upgrade.
        # Corresponds to the JSON property `initialVersion`
        # @return [String]
        attr_accessor :initial_version
      
        # The start timestamp of the upgrade.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        # The start type of the upgrade.
        # Corresponds to the JSON property `startType`
        # @return [String]
        attr_accessor :start_type
      
        # Output only. The state of the upgrade.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # The emulated version after the upgrade.
        # Corresponds to the JSON property `targetEmulatedVersion`
        # @return [String]
        attr_accessor :target_emulated_version
      
        # The version after the upgrade.
        # Corresponds to the JSON property `targetVersion`
        # @return [String]
        attr_accessor :target_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @end_time = args[:end_time] if args.key?(:end_time)
          @initial_emulated_version = args[:initial_emulated_version] if args.key?(:initial_emulated_version)
          @initial_version = args[:initial_version] if args.key?(:initial_version)
          @start_time = args[:start_time] if args.key?(:start_time)
          @start_type = args[:start_type] if args.key?(:start_type)
          @state = args[:state] if args.key?(:state)
          @target_emulated_version = args[:target_emulated_version] if args.key?(:target_emulated_version)
          @target_version = args[:target_version] if args.key?(:target_version)
        end
      end
      
      # UpgradeEvent is a notification sent to customers by the cluster server when a
      # resource is upgrading.
      class UpgradeEvent
        include Google::Apis::Core::Hashable
      
        # The current emulated version before the upgrade.
        # Corresponds to the JSON property `currentEmulatedVersion`
        # @return [String]
        attr_accessor :current_emulated_version
      
        # The current version before the upgrade.
        # Corresponds to the JSON property `currentVersion`
        # @return [String]
        attr_accessor :current_version
      
        # The operation associated with this upgrade.
        # Corresponds to the JSON property `operation`
        # @return [String]
        attr_accessor :operation
      
        # The time when the operation was started.
        # Corresponds to the JSON property `operationStartTime`
        # @return [String]
        attr_accessor :operation_start_time
      
        # Optional relative path to the resource. For example in node pool upgrades, the
        # relative path of the node pool.
        # Corresponds to the JSON property `resource`
        # @return [String]
        attr_accessor :resource
      
        # The resource type that is upgrading.
        # Corresponds to the JSON property `resourceType`
        # @return [String]
        attr_accessor :resource_type
      
        # The target emulated version for the upgrade.
        # Corresponds to the JSON property `targetEmulatedVersion`
        # @return [String]
        attr_accessor :target_emulated_version
      
        # The target version for the upgrade.
        # Corresponds to the JSON property `targetVersion`
        # @return [String]
        attr_accessor :target_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @current_emulated_version = args[:current_emulated_version] if args.key?(:current_emulated_version)
          @current_version = args[:current_version] if args.key?(:current_version)
          @operation = args[:operation] if args.key?(:operation)
          @operation_start_time = args[:operation_start_time] if args.key?(:operation_start_time)
          @resource = args[:resource] if args.key?(:resource)
          @resource_type = args[:resource_type] if args.key?(:resource_type)
          @target_emulated_version = args[:target_emulated_version] if args.key?(:target_emulated_version)
          @target_version = args[:target_version] if args.key?(:target_version)
        end
      end
      
      # UpgradeInfoEvent is a notification sent to customers about the upgrade
      # information of a resource.
      class UpgradeInfoEvent
        include Google::Apis::Core::Hashable
      
        # The current emulated version before the upgrade.
        # Corresponds to the JSON property `currentEmulatedVersion`
        # @return [String]
        attr_accessor :current_emulated_version
      
        # The current version before the upgrade.
        # Corresponds to the JSON property `currentVersion`
        # @return [String]
        attr_accessor :current_version
      
        # A brief description of the event.
        # Corresponds to the JSON property `description`
        # @return [String]
        attr_accessor :description
      
        # DisruptionEvent is a notification sent to customers about the disruption event
        # of a resource.
        # Corresponds to the JSON property `disruptionEvent`
        # @return [Google::Apis::ContainerV1beta1::DisruptionEvent]
        attr_accessor :disruption_event
      
        # The time when the operation ended.
        # Corresponds to the JSON property `endTime`
        # @return [String]
        attr_accessor :end_time
      
        # The type of the event.
        # Corresponds to the JSON property `eventType`
        # @return [String]
        attr_accessor :event_type
      
        # The end of extended support timestamp.
        # Corresponds to the JSON property `extendedSupportEndTime`
        # @return [String]
        attr_accessor :extended_support_end_time
      
        # The operation associated with this upgrade.
        # Corresponds to the JSON property `operation`
        # @return [String]
        attr_accessor :operation
      
        # Optional relative path to the resource. For example in node pool upgrades, the
        # relative path of the node pool.
        # Corresponds to the JSON property `resource`
        # @return [String]
        attr_accessor :resource
      
        # The resource type associated with the upgrade.
        # Corresponds to the JSON property `resourceType`
        # @return [String]
        attr_accessor :resource_type
      
        # The end of standard support timestamp.
        # Corresponds to the JSON property `standardSupportEndTime`
        # @return [String]
        attr_accessor :standard_support_end_time
      
        # The time when the operation was started.
        # Corresponds to the JSON property `startTime`
        # @return [String]
        attr_accessor :start_time
      
        # Output only. The state of the upgrade.
        # Corresponds to the JSON property `state`
        # @return [String]
        attr_accessor :state
      
        # The target emulated version for the upgrade.
        # Corresponds to the JSON property `targetEmulatedVersion`
        # @return [String]
        attr_accessor :target_emulated_version
      
        # The target version for the upgrade.
        # Corresponds to the JSON property `targetVersion`
        # @return [String]
        attr_accessor :target_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @current_emulated_version = args[:current_emulated_version] if args.key?(:current_emulated_version)
          @current_version = args[:current_version] if args.key?(:current_version)
          @description = args[:description] if args.key?(:description)
          @disruption_event = args[:disruption_event] if args.key?(:disruption_event)
          @end_time = args[:end_time] if args.key?(:end_time)
          @event_type = args[:event_type] if args.key?(:event_type)
          @extended_support_end_time = args[:extended_support_end_time] if args.key?(:extended_support_end_time)
          @operation = args[:operation] if args.key?(:operation)
          @resource = args[:resource] if args.key?(:resource)
          @resource_type = args[:resource_type] if args.key?(:resource_type)
          @standard_support_end_time = args[:standard_support_end_time] if args.key?(:standard_support_end_time)
          @start_time = args[:start_time] if args.key?(:start_time)
          @state = args[:state] if args.key?(:state)
          @target_emulated_version = args[:target_emulated_version] if args.key?(:target_emulated_version)
          @target_version = args[:target_version] if args.key?(:target_version)
        end
      end
      
      # These upgrade settings control the level of parallelism and the level of
      # disruption caused by an upgrade. maxUnavailable controls the number of nodes
      # that can be simultaneously unavailable. maxSurge controls the number of
      # additional nodes that can be added to the node pool temporarily for the time
      # of the upgrade to increase the number of available nodes. (maxUnavailable +
      # maxSurge) determines the level of parallelism (how many nodes are being
      # upgraded at the same time). Note: upgrades inevitably introduce some
      # disruption since workloads need to be moved from old nodes to new, upgraded
      # ones. Even if maxUnavailable=0, this holds true. (Disruption stays within the
      # limits of PodDisruptionBudget, if it is configured.) Consider a hypothetical
      # node pool with 5 nodes having maxSurge=2, maxUnavailable=1. This means the
      # upgrade process upgrades 3 nodes simultaneously. It creates 2 additional (
      # upgraded) nodes, then it brings down 3 old (not yet upgraded) nodes at the
      # same time. This ensures that there are always at least 4 nodes available.
      # These upgrade settings configure the upgrade strategy for the node pool. Use
      # strategy to switch between the strategies applied to the node pool. If the
      # strategy is SURGE, use max_surge and max_unavailable to control the level of
      # parallelism and the level of disruption caused by upgrade. 1. maxSurge
      # controls the number of additional nodes that can be added to the node pool
      # temporarily for the time of the upgrade to increase the number of available
      # nodes. 2. maxUnavailable controls the number of nodes that can be
      # simultaneously unavailable. 3. (maxUnavailable + maxSurge) determines the
      # level of parallelism (how many nodes are being upgraded at the same time). If
      # the strategy is BLUE_GREEN, use blue_green_settings to configure the blue-
      # green upgrade related settings. 1. standard_rollout_policy is the default
      # policy. The policy is used to control the way blue pool gets drained. The
      # draining is executed in the batch mode. The batch size could be specified as
      # either percentage of the node pool size or the number of nodes.
      # batch_soak_duration is the soak time after each batch gets drained. 2.
      # node_pool_soak_duration is the soak time after all blue nodes are drained.
      # After this period, the blue pool nodes will be deleted.
      class UpgradeSettings
        include Google::Apis::Core::Hashable
      
        # Settings for blue-green upgrade.
        # Corresponds to the JSON property `blueGreenSettings`
        # @return [Google::Apis::ContainerV1beta1::BlueGreenSettings]
        attr_accessor :blue_green_settings
      
        # The maximum number of nodes that can be created beyond the current size of the
        # node pool during the upgrade process.
        # Corresponds to the JSON property `maxSurge`
        # @return [Fixnum]
        attr_accessor :max_surge
      
        # The maximum number of nodes that can be simultaneously unavailable during the
        # upgrade process. A node is considered available if its status is Ready.
        # Corresponds to the JSON property `maxUnavailable`
        # @return [Fixnum]
        attr_accessor :max_unavailable
      
        # Update strategy of the node pool.
        # Corresponds to the JSON property `strategy`
        # @return [String]
        attr_accessor :strategy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @blue_green_settings = args[:blue_green_settings] if args.key?(:blue_green_settings)
          @max_surge = args[:max_surge] if args.key?(:max_surge)
          @max_unavailable = args[:max_unavailable] if args.key?(:max_unavailable)
          @strategy = args[:strategy] if args.key?(:strategy)
        end
      end
      
      # UsableSubnetwork resource returns the subnetwork name, its associated network
      # and the primary CIDR range.
      class UsableSubnetwork
        include Google::Apis::Core::Hashable
      
        # The range of internal addresses that are owned by this subnetwork.
        # Corresponds to the JSON property `ipCidrRange`
        # @return [String]
        attr_accessor :ip_cidr_range
      
        # Network Name. Example: projects/my-project/global/networks/my-network
        # Corresponds to the JSON property `network`
        # @return [String]
        attr_accessor :network
      
        # Secondary IP ranges.
        # Corresponds to the JSON property `secondaryIpRanges`
        # @return [Array<Google::Apis::ContainerV1beta1::UsableSubnetworkSecondaryRange>]
        attr_accessor :secondary_ip_ranges
      
        # A human readable status message representing the reasons for cases where the
        # caller cannot use the secondary ranges under the subnet. For example if the
        # secondary_ip_ranges is empty due to a permission issue, an insufficient
        # permission message will be given by status_message.
        # Corresponds to the JSON property `statusMessage`
        # @return [String]
        attr_accessor :status_message
      
        # Subnetwork Name. Example: projects/my-project/regions/us-central1/subnetworks/
        # my-subnet
        # Corresponds to the JSON property `subnetwork`
        # @return [String]
        attr_accessor :subnetwork
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ip_cidr_range = args[:ip_cidr_range] if args.key?(:ip_cidr_range)
          @network = args[:network] if args.key?(:network)
          @secondary_ip_ranges = args[:secondary_ip_ranges] if args.key?(:secondary_ip_ranges)
          @status_message = args[:status_message] if args.key?(:status_message)
          @subnetwork = args[:subnetwork] if args.key?(:subnetwork)
        end
      end
      
      # Secondary IP range of a usable subnetwork.
      class UsableSubnetworkSecondaryRange
        include Google::Apis::Core::Hashable
      
        # The range of IP addresses belonging to this subnetwork secondary range.
        # Corresponds to the JSON property `ipCidrRange`
        # @return [String]
        attr_accessor :ip_cidr_range
      
        # The name associated with this subnetwork secondary range, used when adding an
        # alias IP range to a VM instance.
        # Corresponds to the JSON property `rangeName`
        # @return [String]
        attr_accessor :range_name
      
        # This field is to determine the status of the secondary range programmably.
        # Corresponds to the JSON property `status`
        # @return [String]
        attr_accessor :status
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ip_cidr_range = args[:ip_cidr_range] if args.key?(:ip_cidr_range)
          @range_name = args[:range_name] if args.key?(:range_name)
          @status = args[:status] if args.key?(:status)
        end
      end
      
      # UserManagedKeysConfig holds the resource address to Keys which are used for
      # signing certs and token that are used for communication within cluster.
      class UserManagedKeysConfig
        include Google::Apis::Core::Hashable
      
        # The Certificate Authority Service caPool to use for the aggregation CA in this
        # cluster.
        # Corresponds to the JSON property `aggregationCa`
        # @return [String]
        attr_accessor :aggregation_ca
      
        # The Certificate Authority Service caPool to use for the cluster CA in this
        # cluster.
        # Corresponds to the JSON property `clusterCa`
        # @return [String]
        attr_accessor :cluster_ca
      
        # The Cloud KMS cryptoKey to use for Confidential Hyperdisk on the control plane
        # nodes.
        # Corresponds to the JSON property `controlPlaneDiskEncryptionKey`
        # @return [String]
        attr_accessor :control_plane_disk_encryption_key
      
        # Output only. All of the versions of the Cloud KMS cryptoKey that are used by
        # Confidential Hyperdisks on the control plane nodes.
        # Corresponds to the JSON property `controlPlaneDiskEncryptionKeyVersions`
        # @return [Array<String>]
        attr_accessor :control_plane_disk_encryption_key_versions
      
        # Resource path of the Certificate Authority Service caPool to use for the etcd
        # API CA in this cluster.
        # Corresponds to the JSON property `etcdApiCa`
        # @return [String]
        attr_accessor :etcd_api_ca
      
        # Resource path of the Certificate Authority Service caPool to use for the etcd
        # peer CA in this cluster.
        # Corresponds to the JSON property `etcdPeerCa`
        # @return [String]
        attr_accessor :etcd_peer_ca
      
        # Resource path of the Cloud KMS cryptoKey to use for encryption of internal
        # etcd backups.
        # Corresponds to the JSON property `gkeopsEtcdBackupEncryptionKey`
        # @return [String]
        attr_accessor :gkeops_etcd_backup_encryption_key
      
        # The Cloud KMS cryptoKeyVersions to use for signing service account JWTs issued
        # by this cluster. Format: `projects/`project`/locations/`location`/keyRings/`
        # keyring`/cryptoKeys/`cryptoKey`/cryptoKeyVersions/`cryptoKeyVersion``
        # Corresponds to the JSON property `serviceAccountSigningKeys`
        # @return [Array<String>]
        attr_accessor :service_account_signing_keys
      
        # The Cloud KMS cryptoKeyVersions to use for verifying service account JWTs
        # issued by this cluster. Format: `projects/`project`/locations/`location`/
        # keyRings/`keyring`/cryptoKeys/`cryptoKey`/cryptoKeyVersions/`cryptoKeyVersion``
        # Corresponds to the JSON property `serviceAccountVerificationKeys`
        # @return [Array<String>]
        attr_accessor :service_account_verification_keys
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @aggregation_ca = args[:aggregation_ca] if args.key?(:aggregation_ca)
          @cluster_ca = args[:cluster_ca] if args.key?(:cluster_ca)
          @control_plane_disk_encryption_key = args[:control_plane_disk_encryption_key] if args.key?(:control_plane_disk_encryption_key)
          @control_plane_disk_encryption_key_versions = args[:control_plane_disk_encryption_key_versions] if args.key?(:control_plane_disk_encryption_key_versions)
          @etcd_api_ca = args[:etcd_api_ca] if args.key?(:etcd_api_ca)
          @etcd_peer_ca = args[:etcd_peer_ca] if args.key?(:etcd_peer_ca)
          @gkeops_etcd_backup_encryption_key = args[:gkeops_etcd_backup_encryption_key] if args.key?(:gkeops_etcd_backup_encryption_key)
          @service_account_signing_keys = args[:service_account_signing_keys] if args.key?(:service_account_signing_keys)
          @service_account_verification_keys = args[:service_account_verification_keys] if args.key?(:service_account_verification_keys)
        end
      end
      
      # VerticalPodAutoscaling contains global, per-cluster information required by
      # Vertical Pod Autoscaler to automatically adjust the resources of pods
      # controlled by it.
      class VerticalPodAutoscaling
        include Google::Apis::Core::Hashable
      
        # Enables vertical pod autoscaling.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Configuration of gVNIC feature.
      class VirtualNic
        include Google::Apis::Core::Hashable
      
        # Whether gVNIC features are enabled in the node pool.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
      
      # Parameters that can be configured on Windows nodes. Windows Node Config that
      # define the parameters that will be used to configure the Windows node pool
      # settings.
      class WindowsNodeConfig
        include Google::Apis::Core::Hashable
      
        # OSVersion specifies the Windows node config to be used on the node.
        # Corresponds to the JSON property `osVersion`
        # @return [String]
        attr_accessor :os_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @os_version = args[:os_version] if args.key?(:os_version)
        end
      end
      
      # Windows server version.
      class WindowsVersion
        include Google::Apis::Core::Hashable
      
        # Windows server image type
        # Corresponds to the JSON property `imageType`
        # @return [String]
        attr_accessor :image_type
      
        # Windows server build number
        # Corresponds to the JSON property `osVersion`
        # @return [String]
        attr_accessor :os_version
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `supportEndDate`
        # @return [Google::Apis::ContainerV1beta1::Date]
        attr_accessor :support_end_date
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @image_type = args[:image_type] if args.key?(:image_type)
          @os_version = args[:os_version] if args.key?(:os_version)
          @support_end_date = args[:support_end_date] if args.key?(:support_end_date)
        end
      end
      
      # Windows server versions.
      class WindowsVersions
        include Google::Apis::Core::Hashable
      
        # List of Windows server versions.
        # Corresponds to the JSON property `windowsVersions`
        # @return [Array<Google::Apis::ContainerV1beta1::WindowsVersion>]
        attr_accessor :windows_versions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @windows_versions = args[:windows_versions] if args.key?(:windows_versions)
        end
      end
      
      # Configuration for the Wiz Sensor add-on.
      class WizSensorConfig
        include Google::Apis::Core::Hashable
      
        # Optional. The GCP Secret Manager URI for the Wiz API key secret. Format: "
        # projects/`project_id`/secrets/`secret_name`/versions/`version`" or Format: "
        # projects/`project_id`/locations/`location_id`/secrets/`secret_name`/versions/`
        # version`"
        # Corresponds to the JSON property `apiKeySecretUri`
        # @return [String]
        attr_accessor :api_key_secret_uri
      
        # Output only. The image tag GKE runs for the Wiz Sensor: "v1" when `image_tag`
        # is unset, otherwise `image_tag`, unless a pinned version is below GKE's
        # minimum supported sensor version, in which case it is that minimum.
        # Corresponds to the JSON property `effectiveImageTag`
        # @return [String]
        attr_accessor :effective_image_tag
      
        # Optional. Whether the Wiz Sensor add-on is enabled for this cluster.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        # Optional. The Wiz Sensor image tag to run. Use "v1" or "v1-prev" to follow Wiz'
        # s auto-update tags, or a sensor version such as "1.0.12603" to pin the sensor
        # to that release. If unset, the sensor runs the "v1" tag; GKE doesn't fill in
        # this field. If a pinned version is below GKE's minimum supported sensor
        # version, GKE runs the minimum instead and reports it in `effective_image_tag`.
        # Corresponds to the JSON property `imageTag`
        # @return [String]
        attr_accessor :image_tag
      
        # Optional. The GCP Secret Manager URI for the Wiz proxy configuration. Format: "
        # projects/`project_id`/secrets/`secret_name`/versions/`version`" or Format: "
        # projects/`project_id`/locations/`location_id`/secrets/`secret_name`/versions/`
        # version`"
        # Corresponds to the JSON property `proxySecretUri`
        # @return [String]
        attr_accessor :proxy_secret_uri
      
        # Optional. The GCP Secret Manager URI for the Wiz registry secret. Format: "
        # projects/`project_id`/secrets/`secret_name`/versions/`version`" or Format: "
        # projects/`project_id`/locations/`location_id`/secrets/`secret_name`/versions/`
        # version`"
        # Corresponds to the JSON property `registrySecretUri`
        # @return [String]
        attr_accessor :registry_secret_uri
      
        # Optional. When true, the Wiz Sensor DaemonSet runs with the system-node-
        # critical priority class, so it can preempt lower-priority pods to get
        # scheduled and is among the last pods evicted under node pressure. Defaults to
        # false.
        # Corresponds to the JSON property `systemCriticalPriorityEnabled`
        # @return [Boolean]
        attr_accessor :system_critical_priority_enabled
        alias_method :system_critical_priority_enabled?, :system_critical_priority_enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @api_key_secret_uri = args[:api_key_secret_uri] if args.key?(:api_key_secret_uri)
          @effective_image_tag = args[:effective_image_tag] if args.key?(:effective_image_tag)
          @enabled = args[:enabled] if args.key?(:enabled)
          @image_tag = args[:image_tag] if args.key?(:image_tag)
          @proxy_secret_uri = args[:proxy_secret_uri] if args.key?(:proxy_secret_uri)
          @registry_secret_uri = args[:registry_secret_uri] if args.key?(:registry_secret_uri)
          @system_critical_priority_enabled = args[:system_critical_priority_enabled] if args.key?(:system_critical_priority_enabled)
        end
      end
      
      # Configuration for direct-path (via ALTS) with workload identity. This feature
      # is not officially supported for external customers in Kubernetes Engine when
      # using Workload Identity.
      class WorkloadAltsConfig
        include Google::Apis::Core::Hashable
      
        # enable_alts controls whether the alts handshaker should be enabled or not for
        # direct-path. Requires Workload Identity (workload_pool must be non-empty).
        # Corresponds to the JSON property `enableAlts`
        # @return [Boolean]
        attr_accessor :enable_alts
        alias_method :enable_alts?, :enable_alts
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_alts = args[:enable_alts] if args.key?(:enable_alts)
        end
      end
      
      # Configuration for issuance of mTLS keys and certificates to Kubernetes pods.
      class WorkloadCertificates
        include Google::Apis::Core::Hashable
      
        # enable_certificates controls issuance of workload mTLS certificates. If set,
        # the GKE Workload Identity Certificates controller and node agent will be
        # deployed in the cluster, which can then be configured by creating a
        # WorkloadCertificateConfig Custom Resource. Requires Workload Identity (
        # workload_pool must be non-empty).
        # Corresponds to the JSON property `enableCertificates`
        # @return [Boolean]
        attr_accessor :enable_certificates
        alias_method :enable_certificates?, :enable_certificates
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enable_certificates = args[:enable_certificates] if args.key?(:enable_certificates)
        end
      end
      
      # WorkloadConfig defines the flags to enable or disable the workload
      # configurations for the cluster.
      class WorkloadConfig
        include Google::Apis::Core::Hashable
      
        # Sets which mode of auditing should be used for the cluster's workloads.
        # Corresponds to the JSON property `auditMode`
        # @return [String]
        attr_accessor :audit_mode
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @audit_mode = args[:audit_mode] if args.key?(:audit_mode)
        end
      end
      
      # Configuration for the use of Kubernetes Service Accounts in IAM policies.
      class WorkloadIdentityConfig
        include Google::Apis::Core::Hashable
      
        # IAM Identity Namespace to attach all Kubernetes Service Accounts to.
        # Corresponds to the JSON property `identityNamespace`
        # @return [String]
        attr_accessor :identity_namespace
      
        # identity provider is the third party identity provider.
        # Corresponds to the JSON property `identityProvider`
        # @return [String]
        attr_accessor :identity_provider
      
        # The workload pool to attach all Kubernetes service accounts to.
        # Corresponds to the JSON property `workloadPool`
        # @return [String]
        attr_accessor :workload_pool
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @identity_namespace = args[:identity_namespace] if args.key?(:identity_namespace)
          @identity_provider = args[:identity_provider] if args.key?(:identity_provider)
          @workload_pool = args[:workload_pool] if args.key?(:workload_pool)
        end
      end
      
      # WorkloadMetadataConfig defines the metadata configuration to expose to
      # workloads on the node pool.
      class WorkloadMetadataConfig
        include Google::Apis::Core::Hashable
      
        # Mode is the configuration for how to expose metadata to workloads running on
        # the node pool.
        # Corresponds to the JSON property `mode`
        # @return [String]
        attr_accessor :mode
      
        # NodeMetadata is the configuration for how to expose metadata to the workloads
        # running on the node.
        # Corresponds to the JSON property `nodeMetadata`
        # @return [String]
        attr_accessor :node_metadata
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @mode = args[:mode] if args.key?(:mode)
          @node_metadata = args[:node_metadata] if args.key?(:node_metadata)
        end
      end
      
      # WorkloadPolicyConfig is the configuration related to GCW workload policy
      class WorkloadPolicyConfig
        include Google::Apis::Core::Hashable
      
        # If true, workloads can use NET_ADMIN capability.
        # Corresponds to the JSON property `allowNetAdmin`
        # @return [Boolean]
        attr_accessor :allow_net_admin
        alias_method :allow_net_admin?, :allow_net_admin
      
        # If true, enables the GCW Auditor that audits workloads on standard clusters.
        # Corresponds to the JSON property `autopilotCompatibilityAuditingEnabled`
        # @return [Boolean]
        attr_accessor :autopilot_compatibility_auditing_enabled
        alias_method :autopilot_compatibility_auditing_enabled?, :autopilot_compatibility_auditing_enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @allow_net_admin = args[:allow_net_admin] if args.key?(:allow_net_admin)
          @autopilot_compatibility_auditing_enabled = args[:autopilot_compatibility_auditing_enabled] if args.key?(:autopilot_compatibility_auditing_enabled)
        end
      end
      
      # Defines writable cgroups configuration.
      class WritableCgroups
        include Google::Apis::Core::Hashable
      
        # Optional. Whether writable cgroups is enabled.
        # Corresponds to the JSON property `enabled`
        # @return [Boolean]
        attr_accessor :enabled
        alias_method :enabled?, :enabled
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @enabled = args[:enabled] if args.key?(:enabled)
        end
      end
    end
  end
end
