package res

azurerm_sentinel_alert_rule_ms_security_incident: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_alert_rule_ms_security_incident")
	close({
		timeouts?: #timeouts

		// The GUID of the alert rule template which is used to create this Sentinel Scheduled Alert Rule.
		alert_rule_template_guid?: string

		// The description of this Sentinel MS Security Incident Alert Rule.
		description?: string

		// The friendly name of this Sentinel MS Security Incident Alert Rule.
		display_name!: string

		// Only create incidents when the alert display name doesn't contain text from this list.
		display_name_exclude_filter?: [...string]

		// Only create incidents when the alert display name contain text from this
		// list, leave empty to apply no filter.
		display_name_filter?: [...string]

		// Whether this Sentinel MS Security Incident Alert Rule should be enabled.
		enabled?: bool
		id?:      string

		// The ID of the Log Analytics Workspace this Sentinel MS Security Incident Alert Rule belongs to.
		log_analytics_workspace_id!: string

		// The name which should be used for this Sentinel MS Security Incident Alert Rule.
		name!: string

		// The Microsoft Security Service from where the alert will be generated.
		product_filter!: string

		// Only create incidents from alerts when alert severity level is contained in this list.
		severity_filter!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
