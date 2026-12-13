package res

azurerm_logic_app_integration_account_map: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account_map")
	close({
		timeouts?: #timeouts

		// The content of the Logic App Integration Account Map.
		content!: string
		id?:      string

		// The name of the Logic App Integration Account.
		integration_account_name!: string

		// The type of the Logic App Integration Account Map.
		map_type!: string

		// The metadata of the Logic App Integration Account Map.
		metadata?: [string]: string

		// The name which should be used for this Logic App Integration Account Map.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
