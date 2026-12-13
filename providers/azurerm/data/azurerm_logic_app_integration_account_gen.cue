package data

azurerm_logic_app_integration_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_logic_app_integration_account")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Logic App Integration Account.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU name of the Logic App Integration Account.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
