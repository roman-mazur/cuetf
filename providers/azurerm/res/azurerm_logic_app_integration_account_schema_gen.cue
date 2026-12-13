package res

azurerm_logic_app_integration_account_schema: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account_schema")
	close({
		timeouts?: #timeouts

		// The content of the Logic App Integration Account Schema.
		content!: string

		// The file name of the Logic App Integration Account Schema.
		file_name?: string
		id?:        string

		// The name of the Logic App Integration Account.
		integration_account_name!: string

		// The metadata of the Logic App Integration Account Schema.
		metadata?: string

		// The name which should be used for this Logic App Integration Account Schema.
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
