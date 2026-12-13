package data

azurerm_stack_hci_storage_path: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_stack_hci_storage_path")
	close({
		timeouts?: #timeouts

		// The ID of the Custom Location where the Stack HCI Storage Path exists.
		custom_location_id?: string
		id?:                 string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Stack HCI Storage Path.
		name!: string

		// The file path on the disk where the Stack HCI Storage Path was created.
		path?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
