package res

azurerm_kusto_cluster_managed_private_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_cluster_managed_private_endpoint")
	close({
		timeouts?: #timeouts

		// The name of the Kusto Cluster.
		cluster_name!: string

		// The group ID in which the managed Private Endpoint is created.
		group_id!: string
		id?:       string

		// The name of the Managed Private Endpoints to create.
		name!: string

		// The ARM resource ID of the resource for which the managed Private Endpoint is created.
		private_link_resource_id!: string

		// The region of the resource to which the managed Private Endpoint is created.
		private_link_resource_region?: string

		// The user request message.
		request_message?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
