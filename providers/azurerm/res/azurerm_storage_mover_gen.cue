package res

azurerm_storage_mover: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_mover")
	close({
		timeouts?: #timeouts

		// A description for the Storage Mover.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Storage Mover.
		name!: string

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
