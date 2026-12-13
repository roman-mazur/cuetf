package res

azurerm_log_analytics_saved_search: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_saved_search")
	close({
		timeouts?: #timeouts

		// The category that the Saved Search will be listed under.
		category!: string

		// The name that Saved Search will be displayed as.
		display_name!: string

		// The function alias if the query serves as a function.
		function_alias?: string

		// The function parameters if the query serves as a function. For more examples
		// and proper syntax refer to [this
		// document](https://learn.microsoft.com/azure/data-explorer/kusto/query/functions/user-defined-functions).
		function_parameters?: [...string]
		id?:                  string

		// The ID of the Log Analytics Workspace that the Saved Search will be associated with.
		log_analytics_workspace_id!: string

		// The name of the Log Analytics Saved Search.
		name!: string

		// The query expression for the saved search.
		query!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
