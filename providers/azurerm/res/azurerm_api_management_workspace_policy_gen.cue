package res

azurerm_api_management_workspace_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_workspace_policy")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Workspace.
		api_management_workspace_id!: string
		id?:                          string

		// The API Management Workspace Policy as an XML string.
		xml_content?: string

		// A publicly accessible URL to a policy XML document.
		xml_link?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
