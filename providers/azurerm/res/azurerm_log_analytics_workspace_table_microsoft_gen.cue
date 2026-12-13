package res

azurerm_log_analytics_workspace_table_microsoft: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_workspace_table_microsoft")
	close({
		column?:   matchN(1, [#column, [...#column]])
		timeouts?: #timeouts

		// A description of the table.
		description?: string

		// The display name of the table.
		display_name?: string
		id?:           string

		// A list of table labels.
		labels?: [...string]

		// The name which should be used for this Log Analytics Workspace Table Microsoft.
		name!: string

		// The table retention in days, between `4` and `730`.
		retention_in_days?: number

		// The list of solutions associated with this table.
		solutions?: [...string]

		// The table total retention in days, between `4` and `4383`.
		total_retention_in_days?: number
		standard_column?: [...close({
			description?:        string
			display_by_default?: bool
			display_name?:       string
			hidden?:             bool
			name?:               string
			type?:               string
			type_hint?:          string
		})]

		// The ID of the Log Analytics Workspace.
		workspace_id!: string
	})

	#column: close({
		// The description of the column.
		description?: string

		// Whether the column defaults to being displayed.
		display_by_default?: bool

		// The display name of the column.
		display_name?: string

		// Whether the column is hidden.
		hidden?: bool

		// The name which should be used for this column.
		name!: string

		// The column data type.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
