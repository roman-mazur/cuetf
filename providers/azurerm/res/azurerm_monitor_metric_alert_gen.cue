package res

import "list"

azurerm_monitor_metric_alert: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_metric_alert")
	close({
		action?: matchN(1, [#action, [...#action]])
		application_insights_web_test_location_availability_criteria?: matchN(1, [
			#application_insights_web_test_location_availability_criteria,
			list.MaxItems(1) & [...#application_insights_web_test_location_availability_criteria],
		])
		criteria?:         matchN(1, [#criteria, [...#criteria]])
		dynamic_criteria?: matchN(1, [#dynamic_criteria, list.MaxItems(1) & [...#dynamic_criteria]])
		timeouts?:         #timeouts

		// Whether the alerts in this Metric Alert should be auto resolved.
		auto_mitigate?: bool

		// The description of this Metric Alert.
		description?: string

		// Whether this Metric Alert should be enabled.
		enabled?: bool

		// The evaluation frequency of this Metric Alert, represented in ISO 8601 duration format.
		frequency?: string
		id?:        string

		// The name of the Metric Alert.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A set of strings of resource IDs at which the metric criteria should be applied.
		scopes!: [...string]

		// The severity of this Metric Alert.
		severity?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The location of the target resource.
		target_resource_location?: string

		// The resource type (e.g. `Microsoft.Compute/virtualMachines`) of the target resource.
		target_resource_type?: string

		// The period of time that is used to monitor alert activity, represented in ISO
		// 8601 duration format. This value must be greater than `frequency`.
		window_size?: string
	})

	#action: close({
		// The ID of the Action Group can be sourced from [the
		// `azurerm_monitor_action_group` resource](./monitor_action_group.html).
		action_group_id!: string

		// The map of custom string properties to include with the post operation. These
		// data are appended to the webhook payload.
		webhook_properties?: [string]: string
	})

	#application_insights_web_test_location_availability_criteria: close({
		// The ID of the Application Insights Resource.
		component_id!: string

		// The number of failed locations.
		failed_location_count!: number

		// The ID of the Application Insights Web Test.
		web_test_id!: string
	})

	#criteria: close({
		dimension?: matchN(1, [_#defs."/$defs/criteria/$defs/dimension", [..._#defs."/$defs/criteria/$defs/dimension"]])

		// The statistic that runs over the metric values.
		aggregation!: string

		// One of the metric names to be monitored.
		metric_name!: string

		// One of the metric namespaces to be monitored.
		metric_namespace!: string

		// The criteria operator.
		operator!: string

		// Whether to skip the metric validation to allow creating an alert rule on a
		// custom metric that isn't yet emitted.
		skip_metric_validation?: bool

		// The criteria threshold value that activates the alert.
		threshold!: number
	})

	#dynamic_criteria: close({
		dimension?: matchN(1, [
			_#defs."/$defs/dynamic_criteria/$defs/dimension",
			[..._#defs."/$defs/dynamic_criteria/$defs/dimension"],
		])

		// The statistic that runs over the metric values.
		aggregation!: string

		// The extent of deviation required to trigger an alert.
		alert_sensitivity!: string

		// The number of violations to trigger an alert.
		evaluation_failure_count?: number

		// The number of aggregated lookback points. The lookback time window is
		// calculated based on the aggregation granularity (`window_size`) and the
		// selected number of aggregated points.
		evaluation_total_count?: number

		// The [ISO8601](https://en.wikipedia.org/wiki/ISO_8601) date from which to
		// start learning the metric historical data and calculate the dynamic
		// thresholds.
		ignore_data_before?: string

		// One of the metric names to be monitored.
		metric_name!: string

		// One of the metric namespaces to be monitored.
		metric_namespace!: string

		// The criteria operator.
		operator!: string

		// Whether to skip the metric validation to allow creating an alert rule on a
		// custom metric that isn't yet emitted.
		skip_metric_validation?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/criteria/$defs/dimension": close({
		// One of the dimension names.
		name!: string

		// The dimension operator.
		operator!: string

		// The list of dimension values.
		values!: [...string]
	})

	_#defs: "/$defs/dynamic_criteria/$defs/dimension": close({
		// One of the dimension names.
		name!: string

		// The dimension operator.
		operator!: string

		// The list of dimension values.
		values!: [...string]
	})
}
