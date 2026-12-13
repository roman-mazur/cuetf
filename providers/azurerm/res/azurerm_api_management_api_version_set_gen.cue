package res

azurerm_api_management_api_version_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_version_set")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The description of API Version Set.
		description?: string

		// The display name of this API Version Set.
		display_name!: string

		// The name of the API Version Set. May only contain alphanumeric characters and
		// dashes up to 80 characters in length.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Header which should be read from Inbound Requests which defines the API Version.
		version_header_name?: string

		// The name of the Query String which should be read from Inbound Requests which
		// defines the API Version.
		version_query_name?: string

		// Where in an Inbound HTTP Request that the API Version should be read from.
		versioning_scheme!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
