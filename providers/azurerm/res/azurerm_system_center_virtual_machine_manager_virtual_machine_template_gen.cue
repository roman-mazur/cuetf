package res

azurerm_system_center_virtual_machine_manager_virtual_machine_template: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_system_center_virtual_machine_manager_virtual_machine_template")
	close({
		timeouts?: #timeouts

		// The ID of the Custom Location.
		custom_location_id!: string
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the System Center Virtual Machine Manager Virtual Machine Template.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the System Center Virtual Machine Manager Server Inventory Item.
		system_center_virtual_machine_manager_server_inventory_item_id!: string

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
