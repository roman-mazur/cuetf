package data

azurerm_eventhub_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventhub_cluster")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this EventHub Cluster.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// SKU name of the EventHub Cluster.
		sku_name?: string
	})

	#timeouts: close({read?: string})
}
