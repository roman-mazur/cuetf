package data

azurerm_storage_sync: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_sync")
	close({
		timeouts?: #timeouts
		id?:       string

		// Incoming traffic policy.
		incoming_traffic_policy?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Storage Sync.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
