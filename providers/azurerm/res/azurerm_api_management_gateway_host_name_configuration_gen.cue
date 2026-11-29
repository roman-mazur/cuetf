package res

azurerm_api_management_gateway_host_name_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_gateway_host_name_configuration")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Service.
		api_management_id!: string

		// The certificate ID to be used for TLS connection establishment.
		certificate_id!: string

		// The name of the API Management Gateway.
		gateway_name!: string

		// The host name to use for the API Management Gateway Host Name Configuration.
		host_name!: string

		// Whether HTTP/2.0 is supported.
		http2_enabled?: bool
		id?:            string

		// The name of the API Management Gateway Host Name Configuration.
		name!: string

		// Whether the API Management Gateway requests a client certificate.
		request_client_certificate_enabled?: bool

		// Whether TLS 1.0 is supported.
		tls10_enabled?: bool

		// Whether TLS 1.1 is supported.
		tls11_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
