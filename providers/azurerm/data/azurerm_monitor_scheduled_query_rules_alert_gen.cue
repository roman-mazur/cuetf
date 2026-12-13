package data

azurerm_monitor_scheduled_query_rules_alert: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_monitor_scheduled_query_rules_alert")
	close({
		timeouts?: #timeouts
		action?: [...close({
			action_group?:           [...string]
			custom_webhook_payload?: string
			email_subject?:          string
		})]

		// The list of Resource IDs referred into query.
		authorized_resource_ids?: [...string]

		// The resource URI over which log search query is to be run.
		data_source_id?: string

		// The description of the scheduled query rule.
		description?: string

		// Whether this scheduled query rule is enabled.
		enabled?: bool

		// Frequency at which rule condition should be evaluated.
		frequency?: number

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the scheduled query rule.
		name!: string

		// Log search query.
		query?: string

		// The type of query results.
		query_type?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Severity of the alert.
		severity?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Time for which alerts should be throttled or suppressed.
		throttling?: number

		// Time window for which data needs to be fetched for query.
		time_window?: number
		trigger?: [...close({
			metric_trigger?: [...close({
				metric_column?:       string
				metric_trigger_type?: string
				operator?:            string
				threshold?:           number
			})]
			operator?:  string
			threshold?: number
		})]
	})

	#timeouts: close({read?: string})
}
