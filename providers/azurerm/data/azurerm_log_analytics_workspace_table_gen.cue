package data

azurerm_log_analytics_workspace_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_log_analytics_workspace_table")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this Log Analytics Workspace Table.
		name!: string

		// The billing plan information for the Log Analytics Workspace Table.
		plan?: string

		// The table's data retention in days.
		retention_in_days?: number

		// The table's total data retention in days.
		total_retention_in_days?: number

		// The ID of the Log Analytics Workspace the table belongs to.
		workspace_id!: string
	})

	#timeouts: close({read?: string})
}
