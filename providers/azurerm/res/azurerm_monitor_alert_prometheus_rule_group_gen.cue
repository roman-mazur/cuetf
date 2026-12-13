package res

import "list"

azurerm_monitor_alert_prometheus_rule_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_alert_prometheus_rule_group")
	close({
		rule!:     matchN(1, [#rule, list.MinItems(1) & [...#rule]])
		timeouts?: #timeouts

		// The name of the Managed Kubernetes Cluster.
		cluster_name?: string

		// The description of the Alert Management Prometheus Rule Group.
		description?: string
		id?:          string

		// The interval in which to run the Alert Management Prometheus Rule Group
		// represented in ISO 8601 duration format.
		interval?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Alert Management Prometheus Rule Group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether this Alert Management Prometheus Rule Group is enabled.
		rule_group_enabled?: bool

		// The resource ID of the Azure Monitor Workspace.
		scopes!: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#rule: close({
		action?: matchN(1, [
			_#defs."/$defs/rule/$defs/action",
			list.MaxItems(5) & [..._#defs."/$defs/rule/$defs/action"],
		])
		alert_resolution?: matchN(1, [
			_#defs."/$defs/rule/$defs/alert_resolution",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/alert_resolution"],
		])

		// The Alert rule name.
		alert?: string

		// A set of informational labels that can be used to store longer additional
		// information such as alert descriptions or runbook links.
		annotations?: [string]: string

		// Whether this rule is enabled.
		enabled?: bool

		// The Prometheus Query Language expression to evaluate. For more details see
		// [this doc](https://prometheus.io/docs/prometheus/latest/querying/basics).
		// Evaluate at the period given by `interval` and record the result as a new
		// set of time series with the metric name given by `record`.
		expression!: string

		// The amount of time alert must be active before firing, represented in ISO 8601 duration format.
		for?: string

		// The labels to add or overwrite before storing the result.
		labels?: [string]: string

		// The recorded metrics name.
		record?: string

		// The severity of the alerts fired by the rule.
		severity?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/rule/$defs/action": close({
		// The resource ID of the monitor action group.
		action_group_id!: string

		// The properties of an action group object.
		action_properties?: [string]: string
	})

	_#defs: "/$defs/rule/$defs/alert_resolution": close({
		// Whether the alert is automatically resolved.
		auto_resolved?: bool

		// The alert auto-resolution interval, represented in ISO 8601 duration format.
		time_to_resolve?: string
	})
}
