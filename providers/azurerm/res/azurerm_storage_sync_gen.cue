package res

azurerm_storage_sync: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_sync")
	close({
		timeouts?: #timeouts
		id?:       string

		// Incoming traffic policy.
		incoming_traffic_policy?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Storage Sync.
		name!: string

		// A list of registered servers owned by this Storage Sync.
		registered_servers?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
