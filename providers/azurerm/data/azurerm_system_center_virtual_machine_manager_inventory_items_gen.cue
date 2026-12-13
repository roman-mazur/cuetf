package data

azurerm_system_center_virtual_machine_manager_inventory_items: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_system_center_virtual_machine_manager_inventory_items")
	close({
		timeouts?: #timeouts
		id?:       string

		// The inventory type of the System Center Virtual Machine Manager Inventory Item.
		inventory_type!: string
		inventory_items?: [...close({
			id?:   string
			name?: string
			uuid?: string
		})]

		// The ID of the System Center Virtual Machine Manager Server.
		system_center_virtual_machine_manager_server_id!: string
	})

	#timeouts: close({read?: string})
}
