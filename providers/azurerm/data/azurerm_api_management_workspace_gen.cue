package data

azurerm_api_management_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_management_workspace")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Workspace.
		api_management_id!: string

		// The description of the API Management Workspace.
		description?: string

		// The display name of the API Management Workspace.
		display_name?: string
		id?:           string

		// The name of this API Management Workspace.
		name!: string
	})

	#timeouts: close({read?: string})
}
