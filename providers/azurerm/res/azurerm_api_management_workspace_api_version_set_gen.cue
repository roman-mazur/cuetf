package res

azurerm_api_management_workspace_api_version_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_workspace_api_version_set")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Workspace.
		api_management_workspace_id!: string

		// The description of the API Management Workspace API Version Set.
		description?: string

		// The display name of the API Management Workspace API Version Set.
		display_name!: string
		id?:           string

		// The name of the API Management Workspace API Version Set.
		name!: string

		// The name of the header to read from inbound requests to determine the API version.
		version_header_name?: string

		// The name of the query string parameter to read from inbound requests to
		// determine the API version.
		version_query_name?: string

		// Where in a request that the API Version should be read from.
		versioning_scheme!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
