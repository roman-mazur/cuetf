package res

import "list"

azurerm_arc_kubernetes_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_arc_kubernetes_cluster")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The base64-encoded public certificate used by the agent to do the initial
		// handshake to the backend services in Azure.
		agent_public_key_certificate!: string

		// Version of the agent running on the cluster resource.
		agent_version?: string

		// The distribution running on this Arc Kubernetes Cluster.
		distribution?: string
		id?:           string

		// The infrastructure on which the Arc Kubernetes Cluster is running on.
		infrastructure?: string

		// The Kubernetes version of the cluster resource.
		kubernetes_version?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Arc Kubernetes Cluster.
		name!: string

		// The cluster offering.
		offering?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Number of CPU cores present in the cluster resource.
		total_core_count?: number

		// Number of nodes present in the cluster resource.
		total_node_count?: number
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
