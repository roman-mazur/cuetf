package res

import "list"

azurerm_log_analytics_workspace_table_custom_log: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_workspace_table_custom_log")
	close({
		column!:   matchN(1, [#column, list.MinItems(1) & [...#column]])
		timeouts?: #timeouts

		// The description of the table.
		description?: string

		// The display name of the table.
		display_name?: string
		id?:           string

		// The name of the Log Analytics Workspace Table Custom Log.
		name!: string

		// The system how to handle and charge the logs ingested to the table.
		plan?: string

		// The table's retention in days.
		retention_in_days?: number

		// A list of solutions associated with the table.
		solutions?: [...string]

		// The table's total retention in days.
		total_retention_in_days?: number
		standard_column?: [...close({
			description?:  string
			display_name?: string
			name?:         string
			type?:         string
		})]

		// The object ID of the Log Analytics Workspace that contains the table.
		workspace_id!: string
	})

	#column: close({
		// The description of the column.
		description?: string

		// The display name of the column.
		display_name?: string

		// The name of the column.
		name!: string

		// The data type of the column.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
