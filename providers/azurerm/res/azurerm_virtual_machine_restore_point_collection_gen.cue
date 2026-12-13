package res

azurerm_virtual_machine_restore_point_collection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_restore_point_collection")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual Machine Restore Point Collection.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Virtual Machine that will be associated with this Virtual
		// Machine Restore Point Collection.
		source_virtual_machine_id!: string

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
