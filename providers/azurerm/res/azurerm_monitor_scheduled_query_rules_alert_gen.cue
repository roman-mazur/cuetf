package res

import "list"

azurerm_monitor_scheduled_query_rules_alert: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_scheduled_query_rules_alert")
	close({
		action!:   matchN(1, [#action, list.MaxItems(1) & list.MinItems(1) & [...#action]])
		timeouts?: #timeouts
		trigger!:  matchN(1, [#trigger, list.MaxItems(1) & list.MinItems(1) & [...#trigger]])

		// List of Resource IDs referred into query.
		authorized_resource_ids?: [...string]

		// Whether the alerts in this Metric Alert should be auto resolved.
		auto_mitigation_enabled?: bool

		// The resource URI over which log search query is to be run.
		data_source_id!: string

		// The description of the scheduled query rule.
		description?: string

		// Whether this scheduled query rule is enabled.
		enabled?: bool

		// Frequency (in minutes) at which rule condition should be evaluated.
		frequency!: number
		id?:        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the scheduled query rule.
		name!: string

		// Log search query.
		query!: string

		// The type of query results. If set to `ResultCount`, `query` must include an
		// `AggregatedValue` column of a numeric type, for example, `Heartbeat |
		// summarize AggregatedValue = count() by bin(TimeGenerated, 5m)`.
		query_type?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Severity of the alert.
		severity?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Time (in minutes) for which Alerts should be throttled or suppressed.
		throttling?: number

		// Time window for which data needs to be fetched for query (must be greater
		// than or equal to `frequency`).
		time_window!: number
	})

	#action: close({
		// List of action group reference resource IDs.
		action_group!: [...string]

		// Custom payload to be sent for all webhook payloads in alerting action.
		custom_webhook_payload?: string

		// Custom subject override for all email IDs in Azure action group.
		email_subject?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#trigger: close({
		metric_trigger?: matchN(1, [
			_#defs."/$defs/trigger/$defs/metric_trigger",
			list.MaxItems(1) & [..._#defs."/$defs/trigger/$defs/metric_trigger"],
		])

		// Evaluation operation for rule.
		operator!: string

		// Result or count threshold based on which rule should be triggered.
		threshold!: number
	})

	_#defs: "/$defs/trigger/$defs/metric_trigger": close({
		// Evaluation of metric on a particular column.
		metric_column?: string

		// Metric Trigger Type.
		metric_trigger_type!: string

		// Evaluation operation for rule.
		operator!: string

		// The threshold of the metric trigger.
		threshold!: number
	})
}
