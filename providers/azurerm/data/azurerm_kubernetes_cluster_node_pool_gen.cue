package data

azurerm_kubernetes_cluster_node_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_kubernetes_cluster_node_pool")
	close({
		timeouts?: #timeouts

		// Whether this Node Pool has Auto-Scaling enabled.
		auto_scaling_enabled?: bool

		// The eviction policy used for Virtual Machines in the Virtual Machine Scale
		// Set, when `priority` is set to `Spot`.
		eviction_policy?: string
		gpu_driver?:      string

		// The Name of the Kubernetes Cluster where this Node Pool is located.
		kubernetes_cluster_name!: string
		id?:                      string

		// The maximum number of Nodes allowed when auto-scaling is enabled.
		max_count?: number

		// The maximum number of Pods allowed on each Node in this Node Pool.
		max_pods?: number

		// The minimum number of Nodes allowed when auto-scaling is enabled.
		min_count?: number

		// The Mode for this Node Pool, specifying how these Nodes should be used (for
		// either System or User resources).
		mode?: string

		// The name of this Kubernetes Cluster Node Pool.
		name!: string

		// The current number of Nodes in the Node Pool.
		node_count?: number

		// The current node image version running on this Node Pool.
		node_image_version?: string

		// A map of Kubernetes Labels applied to each Node in this Node Pool.
		node_labels?: [string]: string

		// Whether nodes in this Node Pool have a Public IP Address.
		node_public_ip_enabled?: bool

		// Resource ID for the Public IP Addresses Prefix for the nodes in this Agent Pool.
		node_public_ip_prefix_id?: string

		// A map of Kubernetes Taints applied to each Node in this Node Pool.
		node_taints?: [...string]

		// The version of Kubernetes configured on each Node in this Node Pool.
		orchestrator_version?: string

		// The size of the OS Disk on each Node in this Node Pool.
		os_disk_size_gb?: number

		// The type of the OS Disk on each Node in this Node Pool.
		os_disk_type?: string

		// The operating system used on each Node in this Node Pool.
		os_type?: string

		// The priority of the Virtual Machines in the Virtual Machine Scale Set backing this Node Pool.
		priority?: string

		// The ID of the Proximity Placement Group where the Virtual Machine Scale Set
		// backing this Node Pool will be placed.
		proximity_placement_group_id?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The maximum price being paid for Virtual Machines in this Scale Set. `-1`
		// means the current on-demand price for a Virtual Machine.
		spot_max_price?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The size of the Virtual Machines used in the Virtual Machine Scale Set backing this Node Pool.
		vm_size?: string

		// The ID of the Subnet in which this Node Pool exists.
		vnet_subnet_id?: string
		upgrade_settings?: [...close({
			drain_timeout_in_minutes?:      number
			max_surge?:                     string
			max_unavailable?:               string
			node_soak_duration_in_minutes?: number
			undrainable_node_behavior?:     string
		})]

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
