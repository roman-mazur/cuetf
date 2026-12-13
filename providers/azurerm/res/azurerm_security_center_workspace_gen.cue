package res

azurerm_security_center_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_workspace")
	close({
		timeouts?: #timeouts
		id?:       string

		// The scope of VMs to send their security data to the desired workspace, unless
		// overridden by a setting with more specific scope.
		scope!: string

		// The ID of the Log Analytics Workspace to save the data in.
		workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
