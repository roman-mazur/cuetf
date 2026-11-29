package res

import "list"

scaleway_k8s_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/scaleway_k8s_pool")
	close({
		startup_taints?: matchN(1, [#startup_taints, [...#startup_taints]])
		taints?:         matchN(1, [#taints, [...#taints]])
		timeouts?:       #timeouts
		upgrade_policy?: matchN(1, [#upgrade_policy, list.MaxItems(1) & [...#upgrade_policy]])

		// Enable the autohealing on the pool
		autohealing?: bool

		// Enable the autoscaling on the pool
		autoscaling?: bool

		// The ID of the cluster on which this pool will be created
		cluster_id!: string

		// Container runtime for the pool
		container_runtime?: string

		// The date and time of the creation of the pool
		created_at?: string

		// The actual size of the pool
		current_size?: number
		id?:           string

		// The Kubelet arguments to be used by this pool
		kubelet_args?: [string]: string

		// Kubernetes labels applied and reconciled on the nodes.
		labels?: [string]: string

		// Maximum size of the pool
		max_size?: number

		// Minimum size of the pool
		min_size?: number

		// The name of the pool
		name?: string

		// Server type of the pool servers
		node_type!: string

		// List of nodes in the pool
		nodes?: [...close({
			id?:   string
			name?: string
			private_ips?: [...close({
				address?: string
				id?:      string
			})]
			public_ip?:    string
			public_ip_v6?: string
			srn?:          string
			status?:       string
		})]

		// ID of the placement group
		placement_group_id?: string

		// ID of the private network in which the nodes are attached. Should be a member
		// of the same VPC as the cluster.
		private_network_id?: string

		// Defines if the public IP should be removed from the nodes.
		public_ip_disabled?: bool

		// The region you want to attach the resource to
		region?: string

		// The size of the system volume of the nodes in gigabyte
		root_volume_size_in_gb?: number

		// System volume type of the nodes composing the pool
		root_volume_type?: string

		// The ID of the security group
		security_group_id?: string

		// Size of the pool
		size!: number

		// The Scaleway Resource Name (SRN) of the pool
		srn?: string

		// The status of the pool
		status?: string

		// The tags associated with the pool
		tags?: [...string]

		// The date and time of the last update of the pool
		updated_at?: string

		// User data applied and reconciled with the pool, as a map of key to content
		user_data?: [string]: string

		// The Kubernetes version of the pool
		version?: string

		// Whether to wait for the pool to be ready
		wait_for_pool_ready?: bool

		// The zone you want to attach the resource to
		zone?: string
	})

	#startup_taints: close({
		// Effect of the taint
		effect!: string

		// Key of the taint
		key!: string

		// Value of the taint
		value!: string
	})

	#taints: close({
		// Effect of the taint
		effect!: string

		// Key of the taint
		key!: string

		// Value of the taint
		value!: string
	})

	#timeouts: close({
		create?:  string
		default?: string
		update?:  string
	})

	#upgrade_policy: close({
		// The maximum number of nodes to be created during the upgrade
		max_surge?: number

		// The maximum number of nodes that can be not ready at the same time
		max_unavailable?: number
	})
}
