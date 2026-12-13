package res

import "list"

azurerm_arc_kubernetes_provisioned_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_arc_kubernetes_provisioned_cluster")
	close({
		azure_active_directory?: matchN(1, [#azure_active_directory, list.MaxItems(1) & [...#azure_active_directory]])
		identity!:               matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?:               #timeouts

		// The version of the agent running on the cluster resource.
		agent_version?: string

		// Whether the Arc agents will be upgraded automatically to the latest version.
		arc_agent_auto_upgrade_enabled?: bool

		// The version of the Arc agents to be installed on the cluster.
		arc_agent_desired_version?: string

		// The distribution running on this Arc Kubernetes Provisioned Cluster.
		distribution?: string
		id?:           string

		// The infrastructure on which the Arc Kubernetes Provisioned Cluster is running on.
		infrastructure?: string

		// The Kubernetes version of the cluster resource.
		kubernetes_version?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Arc Kubernetes Provisioned Cluster.
		name!: string

		// The cluster offering.
		offering?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The number of CPU cores present in the cluster resource.
		total_core_count?: number

		// The number of nodes present in the cluster resource.
		total_node_count?: number
	})

	#azure_active_directory: close({
		// A list of IDs of Microsoft Entra ID Groups. All members of the specified
		// Microsoft Entra ID Groups have the cluster administrator access to the
		// Kubernetes cluster.
		admin_group_object_ids?: [...string]

		// Whether to enable Azure RBAC for Kubernetes authorization.
		azure_rbac_enabled?: bool

		// The Tenant ID to use for authentication. If not specified, the Tenant of the
		// Arc Kubernetes Cluster will be used.
		tenant_id?: string
	})

	#identity: close({
		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
