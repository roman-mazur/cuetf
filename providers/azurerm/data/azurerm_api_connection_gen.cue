package data

azurerm_api_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_connection")
	close({
		timeouts?: #timeouts

		// The display name of the API Connection.
		display_name?: string
		id?:           string

		// The Azure Region in which the resource exists.
		location?: string

		// The ID of the Managed API that this connection is linked to.
		managed_api_id?: string

		// The name of the API Connection.
		name!: string

		// A mapping of parameter names to their values for the API Connection.
		parameter_values?: [string]: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
