package res

azurerm_stack_hci_storage_path: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_storage_path")
	close({
		timeouts?: #timeouts

		// The ID of Custom Location where the Azure Stack HCI Storage Path should exist.
		custom_location_id!: string
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Azure Stack HCI Storage Path.
		name!: string

		// The file path on the disk to create the Storage Path.
		path!: string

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
