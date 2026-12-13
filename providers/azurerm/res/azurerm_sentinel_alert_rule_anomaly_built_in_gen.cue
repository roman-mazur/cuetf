package res

azurerm_sentinel_alert_rule_anomaly_built_in: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_alert_rule_anomaly_built_in")
	close({
		timeouts?: #timeouts

		// The version of the Anomaly Security ML Analytics Settings.
		anomaly_settings_version?: number

		// The anomaly version of the Anomaly Alert Rule.
		anomaly_version?: string

		// The description of the Anomaly Alert Rule.
		description?: string

		// The Display Name of the built-in Anomaly Alert Rule.
		display_name?: string

		// Whether the Built-in Anomaly Alert Rule should be enabled.
		enabled!: bool

		// The frequency the Anomaly Alert Rule will be run.
		frequency?: string
		id?:        string

		// The ID of the Log Analytics Workspace.
		log_analytics_workspace_id!: string

		// Mode of the Built-in Anomaly Alert Rule.
		mode!: string

		// The Name of the built-in Anomaly Alert Rule.
		name?: string
		multi_select_observation?: [...close({
			description?:      string
			name?:             string
			supported_values?: [...string]
			values?:           [...string]
		})]

		// The ID of the anomaly settings definition ID.
		settings_definition_id?: string

		// A list of categories of attacks by which to classify the rule.
		tactics?: [...string]
		prioritized_exclude_observation?: [...close({
			description?: string
			exclude?:     string
			name?:        string
			prioritize?:  string
		})]

		// A list of techniques of attacks by which to classify the rule.
		techniques?: [...string]
		required_data_connector?: [...close({
			connector_id?: string
			data_types?:   [...string]
		})]
		single_select_observation?: [...close({
			description?:      string
			name?:             string
			supported_values?: [...string]
			value?:            string
		})]
		threshold_observation?: [...close({
			description?: string
			max?:         string
			min?:         string
			name?:        string
			value?:       string
		})]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
