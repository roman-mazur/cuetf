package res

azurerm_api_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_connection")
	close({
		timeouts?: #timeouts

		// A display name for this API Connection.
		display_name?: string
		id?:           string

		// The ID of the Managed API which this API Connection is linked to.
		managed_api_id!: string

		// The name which should be used for this API Connection.
		name!: string

		// A map of parameter values associated with this API Connection.
		parameter_values?: [string]: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
