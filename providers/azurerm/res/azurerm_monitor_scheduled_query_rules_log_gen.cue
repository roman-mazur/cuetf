package res

import "list"

azurerm_monitor_scheduled_query_rules_log: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_scheduled_query_rules_log")
	close({
		criteria!: matchN(1, [#criteria, list.MaxItems(1) & list.MinItems(1) & [...#criteria]])
		timeouts?: #timeouts

		// A list of IDs of Resources referred into query.
		authorized_resource_ids?: [...string]

		// The resource URI over which log search query is to be run.
		data_source_id!: string

		// The description of the scheduled query rule.
		description?: string

		// Whether this scheduled query rule is enabled.
		enabled?: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the scheduled query rule.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#criteria: close({
		dimension!: matchN(1, [
			_#defs."/$defs/criteria/$defs/dimension",
			list.MinItems(1) & [..._#defs."/$defs/criteria/$defs/dimension"],
		])

		// Name of the metric. Supported metrics are listed in the Azure Monitor
		// [Microsoft.OperationalInsights/workspaces](https://learn.microsoft.com/azure/azure-monitor/platform/metrics-supported#microsoftoperationalinsightsworkspaces)
		// metrics namespace.
		metric_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/criteria/$defs/dimension": close({
		// Name of the dimension.
		name!: string

		// Operator for dimension values.
		operator?: string

		// List of dimension values.
		values!: [...string]
	})
}
