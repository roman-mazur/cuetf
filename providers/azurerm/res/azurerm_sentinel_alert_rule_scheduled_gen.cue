package res

import "list"

azurerm_sentinel_alert_rule_scheduled: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_alert_rule_scheduled")
	close({
		alert_details_override?: matchN(1, [#alert_details_override, [...#alert_details_override]])
		entity_mapping?:         matchN(1, [#entity_mapping, list.MaxItems(10) & [...#entity_mapping]])
		event_grouping?:         matchN(1, [#event_grouping, list.MaxItems(1) & [...#event_grouping]])
		incident?:               matchN(1, [#incident, list.MaxItems(1) & [...#incident]])
		sentinel_entity_mapping?: matchN(1, [
			#sentinel_entity_mapping,
			list.MaxItems(10) & [...#sentinel_entity_mapping],
		])
		timeouts?: #timeouts

		// The GUID of the alert rule template which is used for this Sentinel Scheduled Alert Rule.
		alert_rule_template_guid?: string

		// The version of the alert rule template which is used for this Sentinel Scheduled Alert Rule.
		alert_rule_template_version?: string

		// A map of string key-value pairs of columns to be attached to this Sentinel
		// Scheduled Alert Rule. The key will appear as the field name in alerts and
		// the value is the event parameter you wish to surface in the alerts.
		custom_details?: [string]: string

		// The description of this Sentinel Scheduled Alert Rule.
		description?: string

		// The friendly name of this Sentinel Scheduled Alert Rule.
		display_name!: string

		// Whether the Sentinel Scheduled Alert Rule should be enabled.
		enabled?: bool
		id?:      string

		// The ID of the Log Analytics Workspace this Sentinel Scheduled Alert Rule belongs to.
		log_analytics_workspace_id!: string

		// The name which should be used for this Sentinel Scheduled Alert Rule.
		name!: string

		// The query of this Sentinel Scheduled Alert Rule.
		query!: string

		// The ISO 8601 timespan duration between two consecutive queries.
		query_frequency?: string

		// The ISO 8601 timespan duration, which determines the time period of the data
		// covered by the query. For example, it can query the past 10 minutes of data,
		// or the past 6 hours of data.
		query_period?: string

		// The alert severity of this Sentinel Scheduled Alert Rule.
		severity!: string

		// If `suppression_enabled` is `true`, this is ISO 8601 timespan duration, which
		// specifies the amount of time the query should stop running after alert is
		// generated.
		suppression_duration?: string

		// Whether the Sentinel NRT Alert Rules should stop running query after an alert is generated.
		suppression_enabled?: bool

		// A list of categories of attacks by which to classify the rule.
		tactics?: [...string]

		// A list of techniques of attacks by which to classify the rule.
		techniques?: [...string]

		// The alert trigger operator, combined with `trigger_threshold`, setting alert
		// threshold of this Sentinel Scheduled Alert Rule.
		trigger_operator?: string

		// The baseline number of query results generated, combined with
		// `trigger_operator`, setting alert threshold of this Sentinel Scheduled Alert
		// Rule.
		trigger_threshold?: number
	})

	#alert_details_override: close({
		dynamic_property?: matchN(1, [
			_#defs."/$defs/alert_details_override/$defs/dynamic_property",
			[..._#defs."/$defs/alert_details_override/$defs/dynamic_property"],
		])

		// The format containing columns name(s) to override the description of this Sentinel Alert Rule.
		description_format?: string

		// The format containing columns name(s) to override the name of this Sentinel Alert Rule.
		display_name_format?: string

		// The column name to take the alert severity from.
		severity_column_name?: string

		// The column name to take the alert tactics from.
		tactics_column_name?: string
	})

	#entity_mapping: close({
		field_mapping!: matchN(1, [
			_#defs."/$defs/entity_mapping/$defs/field_mapping",
			list.MaxItems(3) & list.MinItems(1) & [..._#defs."/$defs/entity_mapping/$defs/field_mapping"],
		])

		// The type of the entity.
		entity_type!: string
	})

	#event_grouping: close({
		// The aggregation type of grouping the events.
		aggregation_method!: string
	})

	#incident: close({
		grouping!: matchN(1, [
			_#defs."/$defs/incident/$defs/grouping",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/incident/$defs/grouping"],
		])

		// Whether to create an incident from alerts triggered by this Sentinel Scheduled Alert Rule.
		create_incident_enabled!: bool
	})

	#sentinel_entity_mapping: close({
		// The column name to be mapped to the identifier.
		column_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/alert_details_override/$defs/dynamic_property": close({
		// The name of the dynamic property.
		name!: string

		// The value of the dynamic property.
		value!: string
	})

	_#defs: "/$defs/entity_mapping/$defs/field_mapping": close({
		// The column name to be mapped to the identifier.
		column_name!: string

		// The identifier of the entity.
		identifier!: string
	})

	_#defs: "/$defs/incident/$defs/grouping": close({
		// A list of alert details to group by, only when the `entity_matching_method` is `Selected`.
		by_alert_details?: [...string]

		// A list of custom details keys to group by, only when the
		// `entity_matching_method` is `Selected`. Only keys defined in the
		// `custom_details` may be used.
		by_custom_details?: [...string]

		// A list of entity types to group by, only when the `entity_matching_method` is `Selected`.
		by_entities?: [...string]

		// Enable grouping incidents created from alerts triggered by this Sentinel Scheduled Alert Rule.
		enabled?: bool

		// The method used to group incidents.
		entity_matching_method?: string

		// Limit the group to alerts created within the lookback duration (in ISO 8601 duration format).
		lookback_duration?: string

		// Whether to re-open closed matching incidents.
		reopen_closed_incidents?: bool
	})
}
