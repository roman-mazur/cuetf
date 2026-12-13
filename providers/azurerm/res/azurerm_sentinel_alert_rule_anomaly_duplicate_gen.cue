package res

azurerm_sentinel_alert_rule_anomaly_duplicate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_alert_rule_anomaly_duplicate")
	close({
		multi_select_observation?: matchN(1, [#multi_select_observation, [...#multi_select_observation]])
		prioritized_exclude_observation?: matchN(1, [
			#prioritized_exclude_observation,
			[...#prioritized_exclude_observation],
		])
		single_select_observation?: matchN(1, [#single_select_observation, [...#single_select_observation]])
		threshold_observation?:     matchN(1, [#threshold_observation, [...#threshold_observation]])
		timeouts?:                  #timeouts

		// The version of the Anomaly Security ML Analytics Settings.
		anomaly_settings_version?: number

		// The anomaly version of the Anomaly Alert Rule.
		anomaly_version?: string

		// The ID of the built-in Anomaly Alert Rule.
		built_in_rule_id!: string

		// The description of the Anomaly Alert Rule.
		description?: string

		// The Display Name of the built-in Anomaly Alert Rule.
		display_name!: string

		// Whether the Duplicated Anomaly Alert Rule should be enabled.
		enabled!: bool

		// The frequency the Anomaly Alert Rule will be run, such as `P1D`.
		frequency?: string
		id?:        string

		// Whether the current settings of the Anomaly Alert Rule equal default settings.
		is_default_settings?: bool

		// The ID of the Log Analytics Workspace.
		log_analytics_workspace_id!: string

		// Mode of the Duplicated Anomaly Alert Rule.
		mode!: string

		// The ID of the anomaly settings definition ID.
		settings_definition_id?: string
		name?:                   string

		// A list of categories of attacks by which to classify the rule.
		tactics?: [...string]
		required_data_connector?: [...close({
			connector_id?: string
			data_types?:   [...string]
		})]

		// A list of techniques of attacks by which to classify the rule.
		techniques?: [...string]
	})

	#multi_select_observation: close({
		// The description of the multi select observation.
		description?: string

		// The name of the multi select observation.
		name!: string

		// A list of supported values of the multi select observation.
		supported_values?: [...string]

		// A list of values of the multi select observation.
		values!: [...string]
	})

	#prioritized_exclude_observation: close({
		// The description of the prioritized exclude observation.
		description?: string

		// The excluded value per `description`.
		exclude?: string

		// The name of the prioritized exclude observation.
		name!: string

		// The prioritized value per `description`.
		prioritize?: string
	})

	#single_select_observation: close({
		// The description of the single select observation.
		description?: string

		// The name of the single select observation.
		name!: string

		// A list of supported values of the single select observation.
		supported_values?: [...string]

		// The value of the multi select observation.
		value!: string
	})

	#threshold_observation: close({
		// The description of the threshold observation.
		description?: string

		// The max value of the threshold observation.
		max?: string

		// The min value of the threshold observation.
		min?: string

		// The name of the threshold observation.
		name!: string

		// The value of the threshold observation.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
