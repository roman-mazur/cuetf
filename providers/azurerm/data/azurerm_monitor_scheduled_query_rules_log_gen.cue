package data

azurerm_monitor_scheduled_query_rules_log: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_monitor_scheduled_query_rules_log")
	close({
		timeouts?: #timeouts

		// A list of IDs of Resources referred into query.
		authorized_resource_ids?: [...string]
		criteria?: [...close({
			dimension?: [...close({
				name?:     string
				operator?: string
				values?:   [...string]
			})]
			metric_name?: string
		})]

		// The resource URI over which log search query is to be run.
		data_source_id?: string

		// The description of the scheduled query rule.
		description?: string

		// Whether this scheduled query rule is enabled.
		enabled?: bool

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the scheduled query rule.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
