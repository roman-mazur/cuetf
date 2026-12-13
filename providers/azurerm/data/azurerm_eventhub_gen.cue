package data

azurerm_eventhub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventhub")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this EventHub.
		name!: string

		// The name of the EventHub Namespace where the EventHub exists.
		namespace_name!: string

		// The number of partitions in the EventHub.
		partition_count?: number

		// The identifiers for the partitions of this EventHub.
		partition_ids?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
