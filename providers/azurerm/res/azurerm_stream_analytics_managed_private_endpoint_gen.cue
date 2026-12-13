package res

azurerm_stream_analytics_managed_private_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_managed_private_endpoint")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Stream Analytics Managed Private Endpoint.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Stream Analytics Cluster where the Managed Private Endpoint should be created.
		stream_analytics_cluster_name!: string

		// The sub resource name which the Stream Analytics Private Endpoint can connect to.
		subresource_name!: string

		// The ID of the Private Link Enabled Remote Resource which this Stream
		// Analytics Private Endpoint should be connected to.
		target_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
