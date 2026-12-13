package res

azurerm_api_management_workspace_policy_fragment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_workspace_policy_fragment")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Workspace'.
		api_management_workspace_id!: string

		// The description for the API Management Workspace Policy Fragment.
		description?: string
		id?:          string

		// The name of the API Management Workspace Policy Fragment.
		name!: string

		// The XML content of the API Management Workspace Policy Fragment.
		xml_content!: string

		// The XML format of the API Management Workspace Policy Fragment.
		xml_format?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
