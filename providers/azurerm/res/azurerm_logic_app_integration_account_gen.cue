package res

azurerm_logic_app_integration_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account")
	close({
		timeouts?: #timeouts
		id?:       string

		// The resource ID of the Integration Service Environment.
		integration_service_environment_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Logic App Integration Account.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU name of the Logic App Integration Account.
		sku_name!: string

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
