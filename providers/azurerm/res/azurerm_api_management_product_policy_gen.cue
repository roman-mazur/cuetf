package res

azurerm_api_management_product_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_product_policy")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The ID of the API Management Product within the API Management Service.
		product_id!: string
		id?:         string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The XML Content for this Policy.
		xml_content?: string

		// A link to a Policy XML Document, which must be publicly available.
		xml_link?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
