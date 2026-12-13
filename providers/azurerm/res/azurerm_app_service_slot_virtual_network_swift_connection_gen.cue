package res

azurerm_app_service_slot_virtual_network_swift_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_slot_virtual_network_swift_connection")
	close({
		timeouts?: #timeouts

		// The ID of the App Service or Function App to associate to the VNet.
		app_service_id!: string
		id?:             string

		// The name of the App Service Slot or Function App Slot.
		slot_name!: string

		// The ID of the subnet the App Service will be associated to (the subnet must
		// have a `service_delegation` configured for `Microsoft.Web/serverFarms`).
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
