package res

azurerm_healthbot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_healthbot")
	close({
		timeouts?: #timeouts

		// The management portal URL.
		bot_management_portal_url?: string
		id?:                        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Healthbot Service resource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name which should be used for the SKU of the service.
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
