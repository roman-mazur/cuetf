package res

azurerm_api_management_product_tag: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_product_tag")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The name of the API Management product.
		api_management_product_id!: string

		// The name which should be used for this API Management Tag.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
