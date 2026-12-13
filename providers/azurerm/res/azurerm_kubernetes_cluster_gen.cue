package res

import "list"

azurerm_kubernetes_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_cluster")
	close({
		aci_connector_linux?: matchN(1, [#aci_connector_linux, list.MaxItems(1) & [...#aci_connector_linux]])
		api_server_access_profile?: matchN(1, [
			#api_server_access_profile,
			list.MaxItems(1) & [...#api_server_access_profile],
		])
		auto_scaler_profile?: matchN(1, [#auto_scaler_profile, list.MaxItems(1) & [...#auto_scaler_profile]])
		azure_active_directory_role_based_access_control?: matchN(1, [
			#azure_active_directory_role_based_access_control,
			list.MaxItems(1) & [...#azure_active_directory_role_based_access_control],
		])
		bootstrap_profile?:      matchN(1, [#bootstrap_profile, list.MaxItems(1) & [...#bootstrap_profile]])
		confidential_computing?: matchN(1, [#confidential_computing, list.MaxItems(1) & [...#confidential_computing]])
		default_node_pool!: matchN(1, [
			#default_node_pool,
			list.MaxItems(1) & list.MinItems(1) & [...#default_node_pool],
		])
		http_proxy_config?: matchN(1, [#http_proxy_config, list.MaxItems(1) & [...#http_proxy_config]])
		identity?:          matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		ingress_application_gateway?: matchN(1, [
			#ingress_application_gateway,
			list.MaxItems(1) & [...#ingress_application_gateway],
		])
		key_management_service?: matchN(1, [#key_management_service, list.MaxItems(1) & [...#key_management_service]])
		key_vault_secrets_provider?: matchN(1, [
			#key_vault_secrets_provider,
			list.MaxItems(1) & [...#key_vault_secrets_provider],
		])
		kubelet_identity?:   matchN(1, [#kubelet_identity, list.MaxItems(1) & [...#kubelet_identity]])
		linux_profile?:      matchN(1, [#linux_profile, list.MaxItems(1) & [...#linux_profile]])
		maintenance_window?: matchN(1, [#maintenance_window, list.MaxItems(1) & [...#maintenance_window]])
		maintenance_window_auto_upgrade?: matchN(1, [
			#maintenance_window_auto_upgrade,
			list.MaxItems(1) & [...#maintenance_window_auto_upgrade],
		])
		maintenance_window_node_os?: matchN(1, [
			#maintenance_window_node_os,
			list.MaxItems(1) & [...#maintenance_window_node_os],
		])
		microsoft_defender?: matchN(1, [#microsoft_defender, list.MaxItems(1) & [...#microsoft_defender]])
		monitor_metrics?:    matchN(1, [#monitor_metrics, list.MaxItems(1) & [...#monitor_metrics]])
		network_profile?:    matchN(1, [#network_profile, list.MaxItems(1) & [...#network_profile]])
		node_provisioning_profile!: matchN(1, [
			#node_provisioning_profile,
			list.MaxItems(1) & list.MinItems(1) & [...#node_provisioning_profile],
		])
		oms_agent?:            matchN(1, [#oms_agent, list.MaxItems(1) & [...#oms_agent]])
		service_mesh_profile?: matchN(1, [#service_mesh_profile, list.MaxItems(1) & [...#service_mesh_profile]])
		service_principal?:    matchN(1, [#service_principal, list.MaxItems(1) & [...#service_principal]])
		storage_profile?:      matchN(1, [#storage_profile, list.MaxItems(1) & [...#storage_profile]])
		timeouts?:             #timeouts
		upgrade_override?:     matchN(1, [#upgrade_override, list.MaxItems(1) & [...#upgrade_override]])
		web_app_routing?:      matchN(1, [#web_app_routing, list.MaxItems(1) & [...#web_app_routing]])
		windows_profile?:      matchN(1, [#windows_profile, list.MaxItems(1) & [...#windows_profile]])
		workload_autoscaler_profile?: matchN(1, [
			#workload_autoscaler_profile,
			list.MaxItems(1) & [...#workload_autoscaler_profile],
		])

		// Whether the AI Toolchain Operator should be enabled for the Cluster.
		ai_toolchain_operator_enabled?: bool

		// The upgrade channel for this Kubernetes Cluster. Omitting this field sets this value to `none`.
		automatic_upgrade_channel?: string
		azure_policy_enabled?:      bool

		// Whether cost analysis should be enabled for this Kubernetes Cluster. The
		// `sku_tier` must be set to `Standard` or `Premium` to enable this feature.
		// Enabling this will add Kubernetes Namespace and Deployment details to the
		// Cost Analysis views in the Azure portal.
		cost_analysis_enabled?: bool

		// The current version running on the Azure Kubernetes Managed Cluster.
		current_kubernetes_version?: string

		// A list of up to 10 base64 encoded CA certificates that will be added to the trust store on nodes.
		custom_ca_trust_certificates_base64?: [...string]

		// The ID of the Disk Encryption Set which should be used for the Nodes and
		// Volumes. More information [can be found in the
		// documentation](https://learn.microsoft.com/azure/aks/azure-disk-customer-managed-keys).
		disk_encryption_set_id?: string

		// DNS prefix specified when creating the managed cluster.
		dns_prefix?: string

		// The DNS prefix to use with private clusters.
		dns_prefix_private_cluster?: string

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// The FQDN of the Azure Kubernetes Managed Cluster.
		fqdn?: string

		// Whether Image Cleaner is enabled.
		image_cleaner_enabled?:            bool
		http_application_routing_enabled?: bool

		// The interval in hours when images should be cleaned up.
		image_cleaner_interval_hours?:       number
		http_application_routing_zone_name?: string

		// This is only available when Role Based Access Control with Azure Active
		// Directory is enabled and local accounts enabled.
		kube_admin_config?: [...close({
			client_certificate?:     string
			client_key?:             string
			cluster_ca_certificate?: string
			host?:                   string
			password?:               string
			username?:               string
		})]
		id?: string

		// Raw Kubernetes config for the admin account to be used by
		// [kubectl](https://kubernetes.io/docs/reference/kubectl/overview/) and other
		// compatible tools. This is only available when Role Based Access Control with
		// Azure Active Directory is enabled and local accounts enabled.
		kube_admin_config_raw?: string

		// Raw Kubernetes config to be used by
		// [kubectl](https://kubernetes.io/docs/reference/kubectl/overview/) and other
		// compatible tools.
		kube_config_raw?: string

		// Version of Kubernetes specified when creating the AKS managed cluster. If not
		// specified, the latest recommended version will be used at provisioning time
		// (but won't auto-upgrade). AKS does not require an exact patch version to be
		// specified, minor version aliases such as `1.22` are also supported. - The
		// minor version's latest GA patch is automatically chosen in that case. More
		// details can be found in [the
		// documentation](https://learn.microsoft.com/azure/aks/supported-kubernetes-versions?tabs=azure-cli#alias-minor-version).
		kubernetes_version?: string

		// If `true` local accounts will be disabled. See [the
		// documentation](https://learn.microsoft.com/azure/aks/managed-aad#disable-local-accounts)
		// for more information.
		local_account_disabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string
		kube_config?: [...close({
			client_certificate?:     string
			client_key?:             string
			cluster_ca_certificate?: string
			host?:                   string
			password?:               string
			username?:               string
		})]

		// The name of the Managed Kubernetes Cluster to create.
		name!: string

		// The upgrade channel for this Kubernetes Cluster Nodes' OS Image.
		node_os_upgrade_channel?: string

		// The name of the Resource Group where the Kubernetes Nodes should exist.
		node_resource_group?: string

		// The ID of the Resource Group containing the resources for this Managed Kubernetes Cluster.
		node_resource_group_id?: string

		// Whether to enable the [OIDC issuer
		// feature](https://learn.microsoft.com/azure/aks/use-oidc-issuer).
		oidc_issuer_enabled?: bool

		// The OIDC issuer URL that is associated with the cluster.
		oidc_issuer_url?: string

		// The FQDN for the Azure Portal resources when Private Link has been enabled,
		// which is only resolvable inside the Virtual Network used by the Kubernetes
		// Cluster.
		portal_fqdn?: string

		// Whether this Kubernetes Cluster should have its API server only exposed on
		// internal IP addresses. This provides a Private IP Address for the Kubernetes
		// API on the Virtual Network where the Kubernetes Cluster is located.
		private_cluster_enabled?: bool

		// Whether a Public FQDN for this Private Cluster should be added.
		private_cluster_public_fqdn_enabled?: bool

		// Either the ID of Private DNS Zone which should be delegated to this Cluster,
		// `System` to have AKS manage this or `None`. In case of `None` you will need
		// to bring your own DNS server and set up resolving, otherwise, the cluster
		// will have issues after provisioning.
		private_dns_zone_id?: string

		// The FQDN for the Kubernetes Cluster when Private Link has been enabled, which
		// is only resolvable inside the Virtual Network used by the Kubernetes
		// Cluster.
		private_fqdn?:              string
		open_service_mesh_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether Role Based Access Control for the Kubernetes Cluster should be enabled.
		role_based_access_control_enabled?: bool

		// Whether to enable run command for the cluster.
		run_command_enabled?: bool

		// The SKU Tier that should be used for this Kubernetes Cluster.
		sku_tier?: string

		// The support plan which should be used for this Kubernetes Cluster.
		support_plan?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether Azure AD Workload Identity should be enabled for the Cluster.
		workload_identity_enabled?: bool
	})

	#aci_connector_linux: close({
		connector_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]
		subnet_name!: string
	})

	#api_server_access_profile: close({
		// Set of authorized IP ranges to allow access to API server, e.g. [`198.51.100.0/24`].
		authorized_ip_ranges?: [...string]

		// The ID of the Subnet where the API server endpoint is delegated to.
		subnet_id?: string

		// Whether to enable Virtual Network integration for the API Server.
		virtual_network_integration_enabled?: bool
	})

	#auto_scaler_profile: close({
		// Detect similar node groups and balance the number of nodes between them.
		balance_similar_node_groups?: bool

		// Whether DaemonSet pods will be gracefully terminated from empty nodes.
		daemonset_eviction_for_empty_nodes_enabled?: bool

		// Whether DaemonSet pods will be gracefully terminated from non-empty nodes.
		daemonset_eviction_for_occupied_nodes_enabled?: bool

		// Maximum number of empty nodes that can be deleted at the same time.
		empty_bulk_delete_max?: string

		// Expander to use.
		expander?: string

		// Whether DaemonSet pods will be ignored when calculating resource utilization for scale down.
		ignore_daemonsets_utilization_enabled?: bool

		// Maximum number of seconds the cluster autoscaler waits for pod termination
		// when trying to scale down a node.
		max_graceful_termination_sec?: string

		// Maximum time the autoscaler waits for a node to be provisioned.
		max_node_provisioning_time?: string

		// Maximum Number of allowed unready nodes.
		max_unready_nodes?: number

		// Maximum percentage of unready nodes the cluster autoscaler will stop if the
		// percentage is exceeded.
		max_unready_percentage?: number

		// For scenarios like burst/batch scale where you don't want CA to act before
		// the kubernetes scheduler could schedule all the pods, you can tell CA to
		// ignore unscheduled pods before they're a certain age.
		new_pod_scale_up_delay?: string

		// How long after the scale up of AKS nodes the scale down evaluation resumes.
		scale_down_delay_after_add?: string

		// How long after node deletion that scale down evaluation resumes.
		scale_down_delay_after_delete?: string

		// How long after scale down failure that scale down evaluation resumes.
		scale_down_delay_after_failure?: string

		// How long a node should be unneeded before it is eligible for scale down.
		scale_down_unneeded?: string

		// How long an unready node should be unneeded before it is eligible for scale down.
		scale_down_unready?: string

		// Node utilization level, defined as sum of requested resources divided by
		// capacity, below which a node can be considered for scale down.
		scale_down_utilization_threshold?: string

		// How often the AKS Cluster should be re-evaluated for scale up/down.
		scan_interval?: string

		// If `true` cluster autoscaler will never delete nodes with pods with local
		// storage, for example, EmptyDir or HostPath.
		skip_nodes_with_local_storage?: bool

		// If `true` cluster autoscaler will never delete nodes with pods from
		// kube-system (except for DaemonSet or mirror pods).
		skip_nodes_with_system_pods?: bool
	})

	#azure_active_directory_role_based_access_control: close({
		// A list of Object IDs of Azure Active Directory Groups which should have Admin
		// Role on the Cluster.
		admin_group_object_ids?: [...string]

		// Whether Role Based Access Control based on Azure AD is enabled.
		azure_rbac_enabled?: bool

		// The Tenant ID used for Azure Active Directory Application. If this isn't
		// specified the Tenant ID of the current Subscription is used.
		tenant_id?: string
	})

	#bootstrap_profile: close({
		// The artifact source. The source where the artifacts are downloaded from.
		artifact_source?: string

		// The resource ID of Azure Container Registry.
		container_registry_id?: string
	})

	#confidential_computing: close({sgx_quote_helper_enabled!: bool})

	#default_node_pool: close({
		kubelet_config?: matchN(1, [
			_#defs."/$defs/default_node_pool/$defs/kubelet_config",
			list.MaxItems(1) & [..._#defs."/$defs/default_node_pool/$defs/kubelet_config"],
		])
		linux_os_config?: matchN(1, [
			_#defs."/$defs/default_node_pool/$defs/linux_os_config",
			list.MaxItems(1) & [..._#defs."/$defs/default_node_pool/$defs/linux_os_config"],
		])
		node_network_profile?: matchN(1, [
			_#defs."/$defs/default_node_pool/$defs/node_network_profile",
			list.MaxItems(1) & [..._#defs."/$defs/default_node_pool/$defs/node_network_profile"],
		])
		security?: matchN(1, [
			_#defs."/$defs/default_node_pool/$defs/security",
			list.MaxItems(1) & [..._#defs."/$defs/default_node_pool/$defs/security"],
		])
		upgrade_settings?: matchN(1, [
			_#defs."/$defs/default_node_pool/$defs/upgrade_settings",
			list.MaxItems(1) & [..._#defs."/$defs/default_node_pool/$defs/upgrade_settings"],
		])

		// Whether [the Kubernetes Auto
		// Scaler](https://learn.microsoft.com/azure/aks/cluster-autoscaler) should be
		// enabled for this Node Pool.
		auto_scaling_enabled?: bool

		// The ID of the Capacity Reservation Group within which this AKS Cluster should be created.
		capacity_reservation_group_id?: string

		// Whether the nodes in this Node Pool should have Federal Information
		// Processing Standard enabled. `temporary_name_for_rotation` must be specified
		// when changing this block.
		fips_enabled?: bool

		// The driver type for GPU nodes.
		gpu_driver?: string

		// The GPU MIG instance profile for supported GPU VM SKU.
		gpu_instance?: string

		// Whether the nodes in the Default Node Pool should have host encryption
		// enabled. `temporary_name_for_rotation` must be specified when changing this
		// property.
		host_encryption_enabled?: bool

		// The ID of the Host Group within which this AKS Cluster should be created.
		host_group_id?: string

		// The type of disk used by kubelet. `temporary_name_for_rotation` must be
		// specified when changing this block.
		kubelet_disk_type?: string

		// The maximum number of nodes which should exist in this Node Pool. If
		// specified this must be between `1` and `1000`.
		max_count?: number

		// The maximum number of pods that can run on each agent.
		// `temporary_name_for_rotation` must be specified when changing this property.
		max_pods?: number

		// The minimum number of nodes which should exist in this Node Pool. If
		// specified this must be between `1` and `1000`.
		min_count?: number

		// The name which should be used for the default Kubernetes Node Pool.
		name!: string

		// The initial number of nodes which should exist in this Node Pool. If
		// specified this must be between `1` and `1000` and between `min_count` and
		// `max_count`.
		node_count?: number

		// A map of Kubernetes labels which should be applied to nodes in the Default Node Pool.
		node_labels?: [string]: string

		// Whether nodes in this Node Pool should have a Public IP Address.
		// `temporary_name_for_rotation` must be specified when changing this property.
		node_public_ip_enabled?: bool

		// Resource ID for the Public IP Addresses Prefix for the nodes in this Node
		// Pool. `node_public_ip_enabled` should be `true`.
		node_public_ip_prefix_id?: string

		// Enabling this option will taint default node pool with
		// `CriticalAddonsOnly=true:NoSchedule` taint. `temporary_name_for_rotation`
		// must be specified when changing this property.
		only_critical_addons_enabled?: bool

		// Version of Kubernetes used for the Agents. If not specified, the default node
		// pool will be created with the version specified by `kubernetes_version`. If
		// both are unspecified, the latest recommended version will be used at
		// provisioning time (but won't auto-upgrade). AKS does not require an exact
		// patch version to be specified, minor version aliases such as `1.22` are also
		// supported. - The minor version's latest GA patch is automatically chosen in
		// that case. More details can be found in [the
		// documentation](https://learn.microsoft.com/azure/aks/supported-kubernetes-versions?tabs=azure-cli#alias-minor-version).
		orchestrator_version?: string

		// The size of the OS Disk which should be used for each agent in the Node Pool.
		// `temporary_name_for_rotation` must be specified when attempting a change.
		os_disk_size_gb?: number

		// The type of disk which should be used for the Operating System.
		// `temporary_name_for_rotation` must be specified when attempting a change.
		os_disk_type?: string

		// The OS SKU used by the agent pool. If not specified, changing between
		// `AzureLinux` and `Ubuntu` does not replace the resource; otherwise
		// `temporary_name_for_rotation` must be specified when attempting a change.
		os_sku?: string

		// The ID of the Subnet where the pods in the default Node Pool should exist.
		pod_subnet_id?: string

		// The ID of the Proximity Placement Group.
		proximity_placement_group_id?: string

		// The autoscaling behaviour of the Kubernetes Cluster.
		scale_down_mode?: string

		// The ID of the Snapshot which should be used to create this default Node Pool.
		// `temporary_name_for_rotation` must be specified when changing this property.
		snapshot_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The name of the temporary node pool used to cycle the default node pool for VM resizing.
		temporary_name_for_rotation?: string

		// The type of Node Pool which should be created.
		type?: string

		// Used to specify whether the UltraSSD is enabled in the Default Node Pool. See
		// [the documentation](https://learn.microsoft.com/azure/aks/use-ultra-disks)
		// for more information. `temporary_name_for_rotation` must be specified when
		// attempting a change.
		ultra_ssd_enabled?: bool

		// The size of the Virtual Machine, such as `Standard_DS2_v2`.
		// `temporary_name_for_rotation` must be specified when attempting a resize.
		vm_size?: string

		// The ID of a Subnet where the Kubernetes Node Pool should exist.
		vnet_subnet_id?: string

		// The workload runtime used by the node pool.
		workload_runtime?: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#http_proxy_config: close({
		// The proxy address to be used when communicating over HTTP.
		http_proxy?: string

		// The proxy address to be used when communicating over HTTPS.
		https_proxy?: string

		// The list of domains that will not use the proxy for communication.
		no_proxy?: [...string]

		// The base64 encoded alternative CA certificate content in PEM format.
		trusted_ca?: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#ingress_application_gateway: close({
		effective_gateway_id?: string
		gateway_id?:           string
		gateway_name?:         string
		ingress_application_gateway_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]
		subnet_cidr?: string
		subnet_id?:   string
	})

	#key_management_service: close({
		// The ID of the Key Vault in which the key is located.
		key_vault_id?: string

		// Identifier of Azure Key Vault Key. See [key identifier
		// format](https://learn.microsoft.com/azure/key-vault/general/about-keys-secrets-certificates#vault-name-and-object-name)
		// for more details. A versioned key ID uses the legacy KMS experience, while a
		// versionless key ID uses the new KMS experience with automatic key rotation.
		// For more details, visit [KMS data encryption
		// concepts](https://learn.microsoft.com/azure/aks/kms-data-encryption-concepts).
		key_vault_key_id!: string

		// Network access of the Key Vault. `Public` means the Key Vault allows public
		// access from all networks. `Private` means the Key Vault disables public
		// access and enables Private Link.
		key_vault_network_access?: string
	})

	#key_vault_secrets_provider: close({
		secret_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]
		secret_rotation_enabled?:  bool
		secret_rotation_interval?: string
	})

	#kubelet_identity: close({
		// The Client ID of the user-defined Managed Identity to be assigned to the
		// Kubelets. If not specified a Managed Identity is created automatically.
		client_id?: string

		// The Object ID of the user-defined Managed Identity assigned to the Kubelets.
		// If not specified a Managed Identity is created automatically.
		object_id?: string

		// The ID of the User Assigned Identity assigned to the Kubelets. If not
		// specified a Managed Identity is created automatically.
		user_assigned_identity_id?: string
	})

	#linux_profile: close({
		ssh_key!: matchN(1, [
			_#defs."/$defs/linux_profile/$defs/ssh_key",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/linux_profile/$defs/ssh_key"],
		])

		// The Admin Username for the Cluster.
		admin_username!: string
	})

	#maintenance_window: close({
		allowed?: matchN(1, [
			_#defs."/$defs/maintenance_window/$defs/allowed",
			[..._#defs."/$defs/maintenance_window/$defs/allowed"],
		])
		not_allowed?: matchN(1, [
			_#defs."/$defs/maintenance_window/$defs/not_allowed",
			[..._#defs."/$defs/maintenance_window/$defs/not_allowed"],
		])
	})

	#maintenance_window_auto_upgrade: close({
		not_allowed?: matchN(1, [
			_#defs."/$defs/maintenance_window_auto_upgrade/$defs/not_allowed",
			[..._#defs."/$defs/maintenance_window_auto_upgrade/$defs/not_allowed"],
		])

		// The day of the month for the maintenance run. Required in combination with
		// AbsoluteMonthly frequency. Value between 0 and 31 (inclusive).
		day_of_month?: number

		// The day of the week for the maintenance run. Required in combination with weekly frequency.
		day_of_week?: string

		// The duration of the window for maintenance to run in hours.
		duration!: number

		// Frequency of maintenance.
		frequency!: string

		// The interval for maintenance runs. Depending on the frequency this interval
		// is week or month based.
		interval!: number

		// The date on which the maintenance window begins to take effect.
		start_date?: string

		// The time for maintenance to begin, based on the timezone determined by
		// `utc_offset`. Format is `HH:mm`.
		start_time?: string

		// Used to determine the timezone for cluster maintenance.
		utc_offset?: string

		// The instance of the allowed days specified in `day_of_week` on which the
		// maintenance occurs. Required in combination with relative monthly frequency.
		week_index?: string
	})

	#maintenance_window_node_os: close({
		not_allowed?: matchN(1, [
			_#defs."/$defs/maintenance_window_node_os/$defs/not_allowed",
			[..._#defs."/$defs/maintenance_window_node_os/$defs/not_allowed"],
		])

		// The day of the month for the maintenance run. Required in combination with
		// AbsoluteMonthly frequency. Value between 0 and 31 (inclusive).
		day_of_month?: number

		// The day of the week for the maintenance run. Required in combination with weekly frequency.
		day_of_week?: string

		// The duration of the window for maintenance to run in hours.
		duration!: number

		// Frequency of maintenance.
		frequency!: string

		// The interval for maintenance runs. Depending on the frequency this interval
		// is week or month based.
		interval!: number

		// The date on which the maintenance window begins to take effect.
		start_date?: string

		// The time for maintenance to begin, based on the timezone determined by
		// `utc_offset`. Format is `HH:mm`.
		start_time?: string

		// Used to determine the timezone for cluster maintenance.
		utc_offset?: string

		// The week in the month used for the maintenance run.
		week_index?: string
	})

	#microsoft_defender: close({
		// The ID of the Log Analytics Workspace where the audit logs collected by
		// Microsoft Defender should be sent to.
		log_analytics_workspace_id!: string
	})

	#monitor_metrics: close({
		// A comma-separated list of Kubernetes annotation keys that will be used in the
		// resource's labels metric.
		annotations_allowed?: string

		// A Comma-separated list of additional Kubernetes label keys that will be used
		// in the resource's labels metric.
		labels_allowed?: string
	})

	#network_profile: close({
		advanced_networking?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/advanced_networking",
			list.MaxItems(1) & [..._#defs."/$defs/network_profile/$defs/advanced_networking"],
		])
		load_balancer_profile?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/load_balancer_profile",
			list.MaxItems(1) & [..._#defs."/$defs/network_profile/$defs/load_balancer_profile"],
		])
		nat_gateway_profile?: matchN(1, [
			_#defs."/$defs/network_profile/$defs/nat_gateway_profile",
			list.MaxItems(1) & [..._#defs."/$defs/network_profile/$defs/nat_gateway_profile"],
		])

		// IP address within the Kubernetes service address range that will be used by
		// cluster service discovery (kube-dns).
		dns_service_ip?: string

		// A list of IP versions the Kubernetes Cluster will use to assign IP addresses
		// to its nodes and pods. `IPv4` must always be specified.
		ip_versions?: [...string]

		// The SKU of the Load Balancer used for this Kubernetes Cluster.
		load_balancer_sku?: string

		// The data plane used for building the Kubernetes network. Disabling this
		// forces a new resource to be created.
		network_data_plane?: string

		// Network mode to be used with Azure CNI.
		network_mode?: string

		// Network plugin to use for networking.
		network_plugin!: string

		// The network plugin mode used for building the Kubernetes network.
		network_plugin_mode?: string

		// Sets up network policy to be used with Azure CNI. [Network policy allows us
		// to control the traffic flow between
		// pods](https://learn.microsoft.com/azure/aks/use-network-policies).
		network_policy?: string

		// The outbound (egress) routing method which should be used for this Kubernetes Cluster.
		outbound_type?: string

		// The CIDR to use for pod IP addresses. This field can only be set when
		// `network_plugin` is set to `kubenet` or `network_plugin_mode` is set to
		// `overlay`.
		pod_cidr?: string

		// A list of CIDRs to use for pod IP addresses. For single-stack networking a
		// single IPv4 CIDR is expected. For dual-stack networking an IPv4 and IPv6
		// CIDR are expected.
		pod_cidrs?: [...string]

		// The Network Range used by the Kubernetes service.
		service_cidr?: string

		// A list of CIDRs to use for Kubernetes services. For single-stack networking a
		// single IPv4 CIDR is expected. For dual-stack networking an IPv4 and IPv6
		// CIDR are expected.
		service_cidrs?: [...string]
	})

	#node_provisioning_profile: close({
		default_node_pools?: string
		mode?:               string
	})

	#oms_agent: close({
		log_analytics_workspace_id!:      string
		msi_auth_for_monitoring_enabled?: bool
		oms_agent_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]
		retina_flow_logs_enabled?: bool
	})

	#service_mesh_profile: close({
		certificate_authority?: matchN(1, [
			_#defs."/$defs/service_mesh_profile/$defs/certificate_authority",
			list.MaxItems(1) & [..._#defs."/$defs/service_mesh_profile/$defs/certificate_authority"],
		])

		// Whether Istio External Ingress Gateway is enabled.
		external_ingress_gateway_enabled?: bool

		// Whether Istio Internal Ingress Gateway is enabled.
		internal_ingress_gateway_enabled?: bool

		// The mode of the service mesh.
		mode!: string

		// One to two Istio control plane revisions for managing minor upgrades using
		// the canary upgrade process. For example, create the resource with
		// `revisions` set to `["asm-1-27"]`. To start the canary upgrade, change
		// `revisions` to `["asm-1-27", "asm-1-28"]`. To roll back the canary upgrade,
		// revert to `["asm-1-27"]`. To confirm the upgrade, change to `["asm-1-28"]`.
		revisions!: [...string]
	})

	#service_principal: close({
		// The Client ID for the Service Principal.
		client_id!: string

		// The Client Secret for the Service Principal.
		client_secret!: string
	})

	#storage_profile: close({
		// Whether the Blob CSI driver is enabled.
		blob_driver_enabled?: bool

		// Whether the Disk CSI driver is enabled.
		disk_driver_enabled?: bool

		// Whether the File CSI driver is enabled.
		file_driver_enabled?: bool

		// Whether the Snapshot Controller is enabled.
		snapshot_controller_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#upgrade_override: close({
		// The duration, in RFC 3339 format (e.g., `2025-10-01T13:00:00Z`), the
		// `upgrade_override` values are effective. This field must be set for the
		// `upgrade_override` values to take effect. The date-time must be within the
		// next 30 days.
		effective_until?: string

		// Whether to force upgrade the cluster.
		force_upgrade_enabled!: bool
	})

	#web_app_routing: close({
		// The ingress type for the default `NginxIngressController` custom resource.
		default_nginx_controller?: string

		// The list of the DNS Zone IDs in which DNS entries are created for
		// applications deployed to the cluster when Web App Routing is enabled. If not
		// using Bring-Your-Own DNS zones this property should be set to an empty list.
		dns_zone_ids!: [...string]
		web_app_routing_identity?: [...close({
			client_id?:                 string
			object_id?:                 string
			user_assigned_identity_id?: string
		})]
	})

	#windows_profile: close({
		gmsa?: matchN(1, [
			_#defs."/$defs/windows_profile/$defs/gmsa",
			list.MaxItems(1) & [..._#defs."/$defs/windows_profile/$defs/gmsa"],
		])

		// The Admin Password for Windows VMs.
		admin_password!: string

		// The Admin Username for Windows VMs.
		admin_username!: string

		// The type of on-premise license which should be used for Node Pool Windows Virtual Machine.
		license?: string
	})

	#workload_autoscaler_profile: close({
		// Whether KEDA Autoscaler can be used for workloads.
		keda_enabled?: bool

		// Whether Vertical Pod Autoscaler should be enabled.
		vertical_pod_autoscaler_enabled?: bool
	})

	_#defs: "/$defs/default_node_pool/$defs/kubelet_config": close({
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

	_#defs: "/$defs/default_node_pool/$defs/linux_os_config": close({
		sysctl_config?: matchN(1, [
			_#defs."/$defs/default_node_pool/$defs/linux_os_config/$defs/sysctl_config",
			list.MaxItems(1) & [..._#defs."/$defs/default_node_pool/$defs/linux_os_config/$defs/sysctl_config"],
		])

		// The size of the swap file on each node in MB.
		swap_file_size_mb?: number

		// The Transparent Huge Page configuration.
		transparent_huge_page?: string

		// The defrag configuration for Transparent Huge Page.
		transparent_huge_page_defrag?: string
	})

	_#defs: "/$defs/default_node_pool/$defs/linux_os_config/$defs/sysctl_config": close({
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

	_#defs: "/$defs/default_node_pool/$defs/node_network_profile": close({
		allowed_host_ports?: matchN(1, [
			_#defs."/$defs/default_node_pool/$defs/node_network_profile/$defs/allowed_host_ports",
			[..._#defs."/$defs/default_node_pool/$defs/node_network_profile/$defs/allowed_host_ports"],
		])

		// A list of Application Security Group IDs which should be associated with this Node Pool.
		application_security_group_ids?: [...string]

		// A mapping of tags to the instance-level public IPs.
		node_public_ip_tags?: [string]: string
	})

	_#defs: "/$defs/default_node_pool/$defs/node_network_profile/$defs/allowed_host_ports": close({
		// The end of the port range.
		port_end?: number

		// The start of the port range.
		port_start?: number

		// The protocol of the port range.
		protocol?: string
	})

	_#defs: "/$defs/default_node_pool/$defs/security": close({
		// Whether to enable Secure Boot for this Node Pool.
		secure_boot_enabled?: bool

		// Whether to enable vTPM for this Node Pool.
		vtpm_enabled?: bool
	})

	_#defs: "/$defs/default_node_pool/$defs/upgrade_settings": close({
		// The amount of time in minutes to wait on eviction of pods and graceful
		// termination per node. This eviction wait time honours pod disruption budgets
		// for upgrades. If this time is exceeded, the upgrade fails. Unsetting this
		// after configuring it will force a new resource to be created.
		drain_timeout_in_minutes?: number

		// The maximum number or percentage of nodes which will be added to the Node
		// Pool size during an upgrade.
		max_surge!: string

		// The amount of time in minutes to wait after draining a node and before
		// reimaging and moving on to next node.
		node_soak_duration_in_minutes?: number

		// The action when a node is undrainable during upgrade. Unsetting this after
		// configuring it will force a new resource to be created.
		undrainable_node_behavior?: string
	})

	_#defs: "/$defs/linux_profile/$defs/ssh_key": close({
		// The Public SSH Key used to access the cluster.
		key_data!: string
	})

	_#defs: "/$defs/maintenance_window/$defs/allowed": close({
		// A day in a week.
		day!: string

		// An array of hour slots in a day. For example, specifying `1` will allow
		// maintenance from 1:00am to 2:00am. Specifying `1`, `2` will allow
		// maintenance from 1:00am to 3:00am.
		hours!: [...number]
	})

	_#defs: "/$defs/maintenance_window/$defs/not_allowed": close({
		// The end of a time span, formatted as an RFC3339 string.
		end!: string

		// The start of a time span, formatted as an RFC3339 string.
		start!: string
	})

	_#defs: "/$defs/maintenance_window_auto_upgrade/$defs/not_allowed": close({
		// The end of a time span, formatted as an RFC3339 string.
		end!: string

		// The start of a time span, formatted as an RFC3339 string.
		start!: string
	})

	_#defs: "/$defs/maintenance_window_node_os/$defs/not_allowed": close({
		// The end of a time span, formatted as an RFC3339 string.
		end!: string

		// The start of a time span, formatted as an RFC3339 string.
		start!: string
	})

	_#defs: "/$defs/network_profile/$defs/advanced_networking": close({
		// Whether observability is enabled.
		observability_enabled?: bool

		// Whether security is enabled. This can only be enabled (set to `true`) when
		// `network_plugin` is set to `azure` and `network_data_plane` is set to
		// `cilium`.
		security_enabled?: bool
	})

	_#defs: "/$defs/network_profile/$defs/load_balancer_profile": close({
		// The type of the managed inbound Load Balancer Backend Pool. See [the
		// documentation](https://learn.microsoft.com/azure/aks/load-balancer-standard#change-the-inbound-pool-type)
		// for more information.
		backend_pool_type?: string

		// The outcome (resource IDs) of the specified arguments.
		effective_outbound_ips?: [...string]

		// Desired outbound flow idle timeout in minutes for the cluster load balancer.
		idle_timeout_in_minutes?: number

		// Count of desired managed outbound IPs for the cluster load balancer.
		managed_outbound_ip_count?: number

		// The desired number of IPv6 outbound IPs created and managed by Azure for the
		// cluster load balancer.
		managed_outbound_ipv6_count?: number

		// The ID of the Public IP Addresses which should be used for outbound
		// communication for the cluster load balancer.
		outbound_ip_address_ids?: [...string]

		// The ID of the outbound Public IP Address Prefixes which should be used for
		// the cluster load balancer.
		outbound_ip_prefix_ids?: [...string]

		// Number of desired SNAT port for each VM in the clusters load balancer.
		outbound_ports_allocated?: number
	})

	_#defs: "/$defs/network_profile/$defs/nat_gateway_profile": close({
		// The outcome (resource IDs) of the specified arguments.
		effective_outbound_ips?: [...string]

		// Desired outbound flow idle timeout in minutes for the managed NAT gateway.
		idle_timeout_in_minutes?: number

		// Count of desired managed outbound IPs for the managed NAT gateway.
		managed_outbound_ip_count?: number
	})

	_#defs: "/$defs/service_mesh_profile/$defs/certificate_authority": close({
		// The certificate chain object name in Azure Key Vault.
		cert_chain_object_name!: string

		// The intermediate certificate object name in Azure Key Vault.
		cert_object_name!: string

		// The intermediate certificate private key object name in Azure Key Vault.
		key_object_name!: string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The root certificate object name in Azure Key Vault.
		root_cert_object_name!: string
	})

	_#defs: "/$defs/windows_profile/$defs/gmsa": close({
		// The DNS server for Windows gMSA. Set this to an empty string if you have
		// configured the DNS server in the VNet which was used to create the managed
		// cluster.
		dns_server!: string

		// The root domain name for Windows gMSA. Set this to an empty string if you
		// have configured the DNS server in the VNet which was used to create the
		// managed cluster.
		root_domain!: string
	})
}
