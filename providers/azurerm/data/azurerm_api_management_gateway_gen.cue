package data

azurerm_api_management_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_management_gateway")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Service in which the Gateway exists.
		api_management_id!: string

		// The description of the API Management Gateway.
		description?: string
		id?:          string

		// The name of the API Management Gateway.
		name!: string
		location_data?: [...close({
			city?:     string
			district?: string
			name?:     string
			region?:   string
		})]
	})

	#timeouts: close({read?: string})
}
