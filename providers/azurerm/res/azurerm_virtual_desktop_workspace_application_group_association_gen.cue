package res

azurerm_virtual_desktop_workspace_application_group_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_desktop_workspace_application_group_association")
	close({
		timeouts?: #timeouts

		// The resource ID for the Virtual Desktop Application Group.
		application_group_id!: string
		id?:                   string

		// The resource ID for the Virtual Desktop Workspace.
		workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
