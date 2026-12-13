package data

azurerm_sentinel_alert_rule_template: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_sentinel_alert_rule_template")
	close({
		timeouts?: #timeouts

		// The display name of this Sentinel Alert Rule Template.
		display_name?: string
		id?:           string

		// The ID of the Log Analytics Workspace.
		log_analytics_workspace_id!: string

		// The name of this Sentinel Alert Rule Template.
		name?: string

		// This only applies to Sentinel NRT Alert Rule Template.
		nrt_template?: [...close({
			description?: string
			query?:       string
			severity?:    string
			tactics?:     [...string]
		})]

		// This only applies to Sentinel Scheduled Alert Rule Template.
		scheduled_template?: [...close({
			description?:       string
			query?:             string
			query_frequency?:   string
			query_period?:      string
			severity?:          string
			tactics?:           [...string]
			trigger_operator?:  string
			trigger_threshold?: number
		})]

		// This only applies to Sentinel MS Security Incident Alert Rule Template.
		security_incident_template?: [...close({
			description?:    string
			product_filter?: string
		})]
	})

	#timeouts: close({read?: string})
}
