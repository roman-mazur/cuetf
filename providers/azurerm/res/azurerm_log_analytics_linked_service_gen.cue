package res

azurerm_log_analytics_linked_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_linked_service")
	close({
		timeouts?: #timeouts
		id?:       string

		// The generated name of the Linked Service. The format for this attribute is
		// always `<workspace name>/<linked service type>` (e.g.
		// `workspace1/Automation` or `workspace1/Cluster`).
		name?: string

		// The ID of the readable Resource that will be linked to the workspace. This
		// should be used for linking to an Automation Account resource.
		read_access_id?: string

		// The ID of the Log Analytics Workspace that will contain the Log Analytics
		// Linked Service resource.
		workspace_id!:        string
		resource_group_name!: string

		// The ID of the writable Resource that will be linked to the workspace. This
		// should be used for linking to a Log Analytics Cluster resource.
		write_access_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
