package res

azurerm_log_analytics_workspace_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_workspace_table")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of a table in a Log Analytics Workspace.
		name!: string

		// The system how to handle and charge the logs ingested to the table.
		plan?: string

		// The table's retention in days.
		retention_in_days?: number

		// The table's total retention in days.
		total_retention_in_days?: number

		// The object ID of the Log Analytics Workspace that contains the table.
		workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
