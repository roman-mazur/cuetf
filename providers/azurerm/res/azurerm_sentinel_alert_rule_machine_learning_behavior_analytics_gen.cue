package res

azurerm_sentinel_alert_rule_machine_learning_behavior_analytics: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_alert_rule_machine_learning_behavior_analytics")
	close({
		timeouts?: #timeouts

		// The GUID of the alert rule template which is used for this Sentinel Machine
		// Learning Behavior Analytics Alert Rule.
		alert_rule_template_guid!: string

		// Whether this Sentinel Machine Learning Behavior Analytics Alert Rule should be enabled.
		enabled?: bool
		id?:      string

		// The ID of the Log Analytics Workspace this Sentinel Machine Learning Behavior
		// Analytics Alert Rule belongs to.
		log_analytics_workspace_id!: string

		// The name which should be used for this Sentinel Machine Learning Behavior Analytics Alert Rule.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
