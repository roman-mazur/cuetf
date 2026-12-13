package data

azurerm_private_endpoint_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_endpoint_connection")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The Name of the Private Endpoint.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		network_interface?: [...close({
			id?:   string
			name?: string
		})]
		private_service_connection?: [...close({
			name?:               string
			private_ip_address?: string
			request_response?:   string
			status?:             string
		})]
	})

	#timeouts: close({read?: string})
}
