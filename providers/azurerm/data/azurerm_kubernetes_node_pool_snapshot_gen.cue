package data

azurerm_kubernetes_node_pool_snapshot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_kubernetes_node_pool_snapshot")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Kubernetes Node Pool Snapshot.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The ID of the source Node Pool.
		source_node_pool_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
