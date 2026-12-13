package res

import "list"

azurerm_kubernetes_cluster_node_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_cluster_node_pool")
	close({
		kubelet_config?:       matchN(1, [#kubelet_config, list.MaxItems(1) & [...#kubelet_config]])
		linux_os_config?:      matchN(1, [#linux_os_config, list.MaxItems(1) & [...#linux_os_config]])
		node_network_profile?: matchN(1, [#node_network_profile, list.MaxItems(1) & [...#node_network_profile]])
		security?:             matchN(1, [#security, list.MaxItems(1) & [...#security]])
		timeouts?:             #timeouts
		upgrade_settings?:     matchN(1, [#upgrade_settings, list.MaxItems(1) & [...#upgrade_settings]])
		windows_profile?:      matchN(1, [#windows_profile, list.MaxItems(1) & [...#windows_profile]])

		// Whether to enable [auto-scaler](https://learn.microsoft.com/azure/aks/cluster-autoscaler).
		auto_scaling_enabled?: bool

		// The ID of the Capacity Reservation Group where this Node Pool should exist.
		capacity_reservation_group_id?: string

		// The Eviction Policy which should be used for Virtual Machines within the
		// Virtual Machine Scale Set powering this Node Pool.
		eviction_policy?: string

		// Whether the nodes in this Node Pool should have Federal Information Processing Standard enabled.
		fips_enabled?: bool

		// Whether to install the GPU Driver for the nodes.
		gpu_driver?: string

		// The GPU MIG instance profile for supported GPU VM SKU.
		gpu_instance?: string

		// Whether the nodes in this Node Pool should have host encryption enabled.
		host_encryption_enabled?: bool

		// The fully qualified resource ID of the Dedicated Host Group to provision Virtual Machines from.
		host_group_id?: string
		id?:            string

		// The type of disk used by kubelet.
		kubelet_disk_type?: string

		// The ID of the Kubernetes Cluster where this Node Pool should exist.
		kubernetes_cluster_id!: string

		// The maximum number of nodes which should exist within this Node Pool.
		max_count?: number

		// The maximum number of pods that can run on each agent.
		max_pods?: number

		// The minimum number of nodes which should exist within this Node Pool.
		min_count?: number

		// Whether this Node Pool should be used for System or User resources.
		mode?: string

		// The name of the Node Pool which should be created within the Kubernetes Cluster.
		name!: string

		// The initial number of nodes which should exist within this Node Pool.
		node_count?: number

		// The current node image version running on this Node Pool.
		node_image_version?: string

		// A map of Kubernetes labels which should be applied to nodes in this Node Pool.
		node_labels?: [string]: string

		// Whether each node should have a Public IP Address.
		node_public_ip_enabled?: bool

		// Resource ID for the Public IP Addresses Prefix for the nodes in this Node
		// Pool. `node_public_ip_enabled` should be `true`.
		node_public_ip_prefix_id?: string

		// A list of Kubernetes taints which should be applied to nodes in the agent
		// pool (e.g. `key=value:NoSchedule`).
		node_taints?: [...string]

		// Version of Kubernetes used for the Agents. If not specified, the latest
		// recommended version will be used at provisioning time (but won't
		// auto-upgrade). AKS does not require an exact patch version to be specified,
		// minor version aliases such as `1.22` are also supported. - The minor
		// version's latest GA patch is automatically chosen in that case. More details
		// can be found in [the
		// documentation](https://learn.microsoft.com/azure/aks/supported-kubernetes-versions?tabs=azure-cli#alias-minor-version).
		orchestrator_version?: string

		// The Agent Operating System disk size in GB.
		os_disk_size_gb?: number

		// The type of disk which should be used for the Operating System.
		os_disk_type?: string

		// The OS SKU used by the agent pool. If not specified. Changing between
		// `AzureLinux` and `Ubuntu` does not replace the resource; any other change
		// forces a new resource to be created.
		os_sku?: string

		// The Operating System which should be used for this Node Pool.
		os_type?: string

		// The ID of the Subnet where the pods in the Node Pool should exist.
		pod_subnet_id?: string

		// The Priority for Virtual Machines within the Virtual Machine Scale Set that
		// powers this Node Pool.
		priority?: string

		// The ID of the Proximity Placement Group where the Virtual Machine Scale Set
		// that powers this Node Pool will be placed.
		proximity_placement_group_id?: string

		// How the node pool should deal with scaled-down nodes.
		scale_down_mode?: string

		// The ID of the Snapshot which should be used to create this Node Pool.
		snapshot_id?: string

		// The maximum price you're willing to pay in USD per Virtual Machine.
		spot_max_price?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The name of the temporary node pool used to cycle the node pool when one of
		// the relevant properties are updated.
		temporary_name_for_rotation?: string

		// Used to specify whether the UltraSSD is enabled in the Node Pool. See [the
		// documentation](https://learn.microsoft.com/azure/aks/use-ultra-disks) for
		// more information.
		ultra_ssd_enabled?: bool

		// The SKU which should be used for the Virtual Machines used in this Node Pool.
		vm_size?: string

		// The ID of the Subnet where this Node Pool should exist.
		vnet_subnet_id?: string

		// Used to specify the workload runtime.
		workload_runtime?: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#kubelet_config: close({
		// The allow list of unsafe sysctls command or patterns (ending in `*`).
		allowed_unsafe_sysctls?: [...string]

		// The maximum number of container log files that can be present for a container.
		container_log_max_files?: number

		// The maximum size (e.g. 10MB) of container log file before it is rotated.
		container_log_max_size_mb?: number

		// Whether CPU CFS quota enforcement for containers is enabled.
		cpu_cfs_quota_enabled?: bool

		// The CPU CFS quota period value.
		cpu_cfs_quota_period?: string

		// The CPU Manager policy to use.
		cpu_manager_policy?: string

		// The percent of disk usage above which image garbage collection is always run.
		image_gc_high_threshold?: number

		// The percent of disk usage lower than which image garbage collection is never run.
		image_gc_low_threshold?: number

		// The maximum number of processes per pod.
		pod_max_pid?: number

		// The Topology Manager policy to use.
		topology_manager_policy?: string
	})

	#linux_os_config: close({
		sysctl_config?: matchN(1, [
			_#defs."/$defs/linux_os_config/$defs/sysctl_config",
			list.MaxItems(1) & [..._#defs."/$defs/linux_os_config/$defs/sysctl_config"],
		])

		// The size of the swap file on each node in MB.
		swap_file_size_mb?: number

		// The Transparent Huge Page configuration.
		transparent_huge_page?: string

		// The defrag configuration for Transparent Huge Page.
		transparent_huge_page_defrag?: string
	})

	#node_network_profile: close({
		allowed_host_ports?: matchN(1, [
			_#defs."/$defs/node_network_profile/$defs/allowed_host_ports",
			[..._#defs."/$defs/node_network_profile/$defs/allowed_host_ports"],
		])

		// A list of Application Security Group IDs which should be associated with this Node Pool.
		application_security_group_ids?: [...string]

		// A mapping of tags to the instance-level public IPs.
		node_public_ip_tags?: [string]: string
	})

	#security: close({
		// Whether to enable Secure Boot for this Node Pool.
		secure_boot_enabled?: bool

		// Whether to enable vTPM for this Node Pool.
		vtpm_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#upgrade_settings: close({
		// The amount of time in minutes to wait on eviction of pods and graceful
		// termination per node. This eviction wait time honours waiting on pod
		// disruption budgets. If this time is exceeded, the upgrade fails. Unsetting
		// this after configuring it will force a new resource to be created.
		drain_timeout_in_minutes?: number

		// The maximum number or percentage of nodes which will be added to the Node
		// Pool size during an upgrade.
		max_surge?: string

		// The maximum number or percentage of nodes which can be unavailable during the upgrade.
		max_unavailable?: string

		// The amount of time in minutes to wait after draining a node and before
		// reimaging and moving on to next node.
		node_soak_duration_in_minutes?: number

		// The action when a node is undrainable during upgrade. Unsetting this after
		// configuring it will force a new resource to be created.
		undrainable_node_behavior?: string
	})

	#windows_profile: close({
		// Whether the Windows nodes in this Node Pool should have outbound NAT enabled.
		outbound_nat_enabled?: bool
	})

	_#defs: "/$defs/linux_os_config/$defs/sysctl_config": close({
		// The sysctl setting fs.aio-max-nr.
		fs_aio_max_nr?: number

		// The sysctl setting fs.file-max.
		fs_file_max?: number

		// The sysctl setting fs.inotify.max_user_watches.
		fs_inotify_max_user_watches?: number

		// The sysctl setting fs.nr_open.
		fs_nr_open?: number

		// The sysctl setting kernel.threads-max.
		kernel_threads_max?: number

		// The sysctl setting net.core.netdev_max_backlog.
		net_core_netdev_max_backlog?: number

		// The sysctl setting net.core.optmem_max.
		net_core_optmem_max?: number

		// The sysctl setting net.core.rmem_default.
		net_core_rmem_default?: number

		// The sysctl setting net.core.rmem_max.
		net_core_rmem_max?: number

		// The sysctl setting net.core.somaxconn.
		net_core_somaxconn?: number

		// The sysctl setting net.core.wmem_default.
		net_core_wmem_default?: number

		// The sysctl setting net.core.wmem_max.
		net_core_wmem_max?: number

		// The sysctl setting net.ipv4.ip_local_port_range max value.
		net_ipv4_ip_local_port_range_max?: number

		// The sysctl setting net.ipv4.ip_local_port_range min value.
		net_ipv4_ip_local_port_range_min?: number

		// The sysctl setting net.ipv4.neigh.default.gc_thresh1.
		net_ipv4_neigh_default_gc_thresh1?: number

		// The sysctl setting net.ipv4.neigh.default.gc_thresh2.
		net_ipv4_neigh_default_gc_thresh2?: number

		// The sysctl setting net.ipv4.neigh.default.gc_thresh3.
		net_ipv4_neigh_default_gc_thresh3?: number

		// The sysctl setting net.ipv4.tcp_fin_timeout.
		net_ipv4_tcp_fin_timeout?: number

		// The sysctl setting net.ipv4.tcp_keepalive_intvl.
		net_ipv4_tcp_keepalive_intvl?: number

		// The sysctl setting net.ipv4.tcp_keepalive_probes.
		net_ipv4_tcp_keepalive_probes?: number

		// The sysctl setting net.ipv4.tcp_keepalive_time.
		net_ipv4_tcp_keepalive_time?: number

		// The sysctl setting net.ipv4.tcp_max_syn_backlog.
		net_ipv4_tcp_max_syn_backlog?: number

		// The sysctl setting net.ipv4.tcp_max_tw_buckets.
		net_ipv4_tcp_max_tw_buckets?: number

		// Whether sysctl setting net.ipv4.tcp_tw_reuse is enabled.
		net_ipv4_tcp_tw_reuse?: bool

		// The sysctl setting net.netfilter.nf_conntrack_buckets.
		net_netfilter_nf_conntrack_buckets?: number

		// The sysctl setting net.netfilter.nf_conntrack_max.
		net_netfilter_nf_conntrack_max?: number

		// The sysctl setting vm.max_map_count.
		vm_max_map_count?: number

		// The sysctl setting vm.swappiness.
		vm_swappiness?: number

		// The sysctl setting vm.vfs_cache_pressure.
		vm_vfs_cache_pressure?: number
	})

	_#defs: "/$defs/node_network_profile/$defs/allowed_host_ports": close({
		// The end of the port range.
		port_end?: number

		// The start of the port range.
		port_start?: number

		// The protocol of the port range.
		protocol?: string
	})
}
