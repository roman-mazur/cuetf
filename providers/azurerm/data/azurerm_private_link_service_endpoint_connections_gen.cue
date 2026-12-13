package data

azurerm_private_link_service_endpoint_connections: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_link_service_endpoint_connections")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		private_endpoint_connections?: [...close({
			action_required?:       string
			connection_id?:         string
			connection_name?:       string
			description?:           string
			private_endpoint_id?:   string
			private_endpoint_name?: string
			status?:                string
		})]

		// The resource ID of the Private Link Service.
		service_id!: string

		// The name of the Private Link Service.
		service_name?: string
	})

	#timeouts: close({read?: string})
}
