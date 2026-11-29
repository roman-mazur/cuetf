package res

azurerm_api_management_gateway_api: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_gateway_api")
	close({
		timeouts?: #timeouts

		// The Identifier of the API Management API within the API Management Service.
		api_id!: string

		// The Identifier for the API Management Gateway.
		gateway_id!: string
		id?:         string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
