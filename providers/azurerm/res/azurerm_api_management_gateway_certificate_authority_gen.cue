package res

azurerm_api_management_gateway_certificate_authority: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_gateway_certificate_authority")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Service.
		api_management_id!: string

		// The name of the API Management Certificate.
		certificate_name!: string

		// The name of the API Management Gateway.
		gateway_name!: string
		id?:           string

		// Whether the API Management Gateway Certificate Authority is trusted.
		is_trusted?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
