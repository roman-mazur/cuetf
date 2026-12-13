package res

import "list"

azurerm_monitor_alert_processing_rule_action_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_alert_processing_rule_action_group")
	close({
		condition?:            matchN(1, [#condition, list.MaxItems(1) & [...#condition]])
		schedule?:             matchN(1, [#schedule, list.MaxItems(1) & [...#schedule]])
		timeouts?:             #timeouts
		add_action_group_ids!: [...string]

		// A description for the Alert Processing Rule.
		description?: string

		// Whether the Alert Processing Rule should be enabled.
		enabled?: bool

		// The name which should be used for this Alert Processing Rule.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A list of resource IDs which will be the target of the alert processing rule.
		scopes!: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#condition: close({
		alert_context?: matchN(1, [
			_#defs."/$defs/condition/$defs/alert_context",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/alert_context"],
		])
		alert_rule_id?: matchN(1, [
			_#defs."/$defs/condition/$defs/alert_rule_id",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/alert_rule_id"],
		])
		alert_rule_name?: matchN(1, [
			_#defs."/$defs/condition/$defs/alert_rule_name",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/alert_rule_name"],
		])
		description?: matchN(1, [
			_#defs."/$defs/condition/$defs/description",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/description"],
		])
		monitor_condition?: matchN(1, [
			_#defs."/$defs/condition/$defs/monitor_condition",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/monitor_condition"],
		])
		monitor_service?: matchN(1, [
			_#defs."/$defs/condition/$defs/monitor_service",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/monitor_service"],
		])
		severity?: matchN(1, [
			_#defs."/$defs/condition/$defs/severity",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/severity"],
		])
		signal_type?: matchN(1, [
			_#defs."/$defs/condition/$defs/signal_type",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/signal_type"],
		])
		target_resource?: matchN(1, [
			_#defs."/$defs/condition/$defs/target_resource",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/target_resource"],
		])
		target_resource_group?: matchN(1, [
			_#defs."/$defs/condition/$defs/target_resource_group",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/target_resource_group"],
		])
		target_resource_type?: matchN(1, [
			_#defs."/$defs/condition/$defs/target_resource_type",
			list.MaxItems(1) & [..._#defs."/$defs/condition/$defs/target_resource_type"],
		])
	})

	#schedule: close({
		recurrence?: matchN(1, [
			_#defs."/$defs/schedule/$defs/recurrence",
			list.MaxItems(1) & [..._#defs."/$defs/schedule/$defs/recurrence"],
		])

		// The Alert Processing Rule effective start time (Y-m-d'T'H:M:S).
		effective_from?: string

		// The Alert Processing Rule effective end time (Y-m-d'T'H:M:S).
		effective_until?: string

		// The time zone (e.g. Pacific Standard time, Eastern Standard Time).
		time_zone?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/condition/$defs/alert_context": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/alert_rule_id": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/alert_rule_name": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/description": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/monitor_condition": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/monitor_service": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/severity": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/signal_type": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/target_resource": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/target_resource_group": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/condition/$defs/target_resource_type": close({
		// The operator for a given condition.
		operator!: string

		// A list of values to match for a given condition.
		values!: [...string]
	})

	_#defs: "/$defs/schedule/$defs/recurrence": close({
		daily?: matchN(1, [
			_#defs."/$defs/schedule/$defs/recurrence/$defs/daily",
			[..._#defs."/$defs/schedule/$defs/recurrence/$defs/daily"],
		])
		monthly?: matchN(1, [
			_#defs."/$defs/schedule/$defs/recurrence/$defs/monthly",
			[..._#defs."/$defs/schedule/$defs/recurrence/$defs/monthly"],
		])
		weekly?: matchN(1, [
			_#defs."/$defs/schedule/$defs/recurrence/$defs/weekly",
			[..._#defs."/$defs/schedule/$defs/recurrence/$defs/weekly"],
		])
	})

	_#defs: "/$defs/schedule/$defs/recurrence/$defs/daily": close({
		// The recurrence end time (H:M:S).
		end_time!: string

		// The recurrence start time (H:M:S).
		start_time!: string
	})

	_#defs: "/$defs/schedule/$defs/recurrence/$defs/monthly": close({
		// A list of dayOfMonth to recurrence.
		days_of_month!: [...number]

		// The recurrence end time (H:M:S).
		end_time?: string

		// The recurrence start time (H:M:S).
		start_time?: string
	})

	_#defs: "/$defs/schedule/$defs/recurrence/$defs/weekly": close({
		// A list of dayOfWeek to recurrence.
		days_of_week!: [...string]

		// The recurrence end time (H:M:S).
		end_time?: string

		// The recurrence start time (H:M:S).
		start_time?: string
	})
}
