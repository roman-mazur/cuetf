package res

azurerm_api_management_product_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_product_group")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The Name of the API Management Group within the API Management Service.
		group_name!: string

		// The ID of the API Management Product within the API Management Service.
		product_id!: string
		id?:         string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
