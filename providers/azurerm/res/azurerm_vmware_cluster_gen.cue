package res

azurerm_vmware_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vmware_cluster")
	close({
		timeouts?: #timeouts

		// The count of the Azure VMware Solution Cluster nodes.
		cluster_node_count!: number

		// A number that identifies this Cluster in its Azure VMware Solution Private Cloud.
		cluster_number?: number

		// A list of hosts in the Azure VMware Solution Cluster.
		hosts?: [...string]
		id?:    string

		// The name which should be used for this Azure VMware Solution Cluster.
		name!: string

		// The Cluster SKU to use.
		sku_name!: string

		// The ID of the Azure VMware Solution Private Cloud in which to create this Cluster.
		vmware_cloud_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
