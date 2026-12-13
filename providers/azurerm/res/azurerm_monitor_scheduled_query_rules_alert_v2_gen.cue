package res

import "list"

azurerm_monitor_scheduled_query_rules_alert_v2: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_scheduled_query_rules_alert_v2")
	close({
		action?:   matchN(1, [#action, list.MaxItems(1) & [...#action]])
		criteria!: matchN(1, [#criteria, list.MinItems(1) & [...#criteria]])
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The flag that indicates whether the alert should be automatically resolved.
		auto_mitigation_enabled?: bool

		// The api-version used when creating this alert rule.
		created_with_api_version?: string

		// The description of the scheduled query rule.
		description?: string

		// The display name of the alert rule.
		display_name?: string

		// The flag which indicates whether this scheduled query rule is enabled.
		enabled?: bool

		// How often the scheduled query rule is evaluated, represented in ISO 8601 duration format.
		evaluation_frequency!: string
		id?:                   string

		// True if this alert rule is a legacy Log Analytic Rule.
		is_a_legacy_log_analytics_rule?: bool

		// The flag indicates whether this Scheduled Query Rule has been configured to
		// be stored in the customer's storage.
		is_workspace_alerts_storage_configured?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// Mute actions for the chosen period of time in ISO 8601 duration format after the alert is fired.
		mute_actions_after_alert_duration?: string

		// The name which should be used for this Monitor Scheduled Query Rule.
		name!: string

		// Set this if the alert evaluation period is different from the query time
		// range. If not specified, the value is
		// `window_duration`*`number_of_evaluation_periods`.
		query_time_range_override?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The list of resource IDs that this scheduled query rule is scoped to.
		// Currently, the API supports exactly 1 resource ID in the scopes list.
		scopes!: [...string]

		// Severity of the alert. Severity decreases as the value increases.
		severity!: number

		// The flag which indicates whether the provided query should be validated.
		skip_query_validation?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// List of resource type of the target resource(s) on which the alert is
		// created/updated. For example if the scope is a Resource Group and
		// targetResourceTypes is `Microsoft.Compute/virtualMachines`, then a different
		// alert will be fired for each Virtual Machine in the Resource Group which
		// meet the alert criteria.
		target_resource_types?: [...string]

		// The period of time in ISO 8601 duration format on which the Scheduled Query
		// Rule will be executed (bin size).
		window_duration!: string

		// The flag which indicates whether this scheduled query rule check if storage is configured.
		workspace_alerts_storage_enabled?: bool
	})

	#action: close({
		// List of Action Group resource IDs to invoke when the alert fires.
		action_groups?: [...string]

		// The properties of an alert payload.
		custom_properties?: [string]: string

		// Custom subject override for all email IDs in Azure action group.
		email_subject?: string
	})

	#criteria: close({
		dimension?: matchN(1, [_#defs."/$defs/criteria/$defs/dimension", [..._#defs."/$defs/criteria/$defs/dimension"]])
		failing_periods?: matchN(1, [
			_#defs."/$defs/criteria/$defs/failing_periods",
			list.MaxItems(1) & [..._#defs."/$defs/criteria/$defs/failing_periods"],
		])

		// The column containing the metric measure number.
		metric_measure_column?: string

		// The criteria operator.
		operator!: string

		// The query to run on logs. The results returned by this query are used to populate the alert.
		query!: string

		// The column containing the resource ID. The content of the column must be a
		// URI formatted as resource ID.
		resource_id_column?: string

		// The criteria threshold value that activates the alert.
		threshold!: number

		// The type of aggregation to apply to the data points in aggregation granularity.
		time_aggregation_method!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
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
		operator!: string

		// List of dimension values. Use a wildcard `*` to collect all.
		values!: [...string]
	})

	_#defs: "/$defs/criteria/$defs/failing_periods": close({
		// The number of violations to trigger an alert.
		minimum_failing_periods_to_trigger_alert!: number

		// The number of aggregated look-back points. The look-back time window is
		// calculated based on the aggregation granularity `window_duration` and the
		// selected number of aggregated points.
		number_of_evaluation_periods!: number
	})
}
