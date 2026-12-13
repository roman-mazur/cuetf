package res

import "list"

azurerm_dynatrace_tag_rules: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dynatrace_tag_rules")
	close({
		log_rule?:    matchN(1, [#log_rule, list.MaxItems(1) & [...#log_rule]])
		metric_rule?: matchN(1, [#metric_rule, list.MaxItems(1) & [...#metric_rule]])
		timeouts?:    #timeouts
		id?:          string

		// Name of the Dynatrace monitor.
		monitor_id!: string

		// Name of the Dynatrace tag rules.
		name!: string
	})

	#log_rule: close({
		filtering_tag?: matchN(1, [
			_#defs."/$defs/log_rule/$defs/filtering_tag",
			[..._#defs."/$defs/log_rule/$defs/filtering_tag"],
		])

		// Send Activity logs.
		send_activity_logs_enabled?: bool

		// Send Azure Active Directory logs.
		send_azure_active_directory_logs_enabled?: bool

		// Send Subscription logs.
		send_subscription_logs_enabled?: bool
	})

	#metric_rule: close({
		filtering_tag?: matchN(1, [
			_#defs."/$defs/metric_rule/$defs/filtering_tag",
			[..._#defs."/$defs/metric_rule/$defs/filtering_tag"],
		])

		// If sending metrics is enabled.
		sending_metrics_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/log_rule/$defs/filtering_tag": close({
		// Action of the filtering tag.
		action!: string

		// Name of the filtering tag.
		name!: string

		// Value of the filtering tag.
		value!: string
	})

	_#defs: "/$defs/metric_rule/$defs/filtering_tag": close({
		// Action of the filtering tag.
		action!: string

		// Name of the filtering tag.
		name!: string

		// Value of the filtering tag.
		value!: string
	})
}
