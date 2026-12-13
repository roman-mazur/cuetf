package res

azurerm_monitor_aad_diagnostic_setting: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_aad_diagnostic_setting")
	close({
		enabled_log?: matchN(1, [#enabled_log, [...#enabled_log]])
		timeouts?:    #timeouts

		// The ID of an Event Hub Namespace Authorization Rule used to send Diagnostics Data.
		eventhub_authorization_rule_id?: string

		// The name of the Event Hub where Diagnostics Data should be sent. If not
		// specified, the default Event Hub will be used.
		eventhub_name?: string
		id?:            string

		// The ID of a Log Analytics Workspace where Diagnostics Data should be sent.
		log_analytics_workspace_id?: string

		// The name which should be used for this Monitor Azure Active Directory Diagnostic Setting.
		name!: string

		// The ID of the Storage Account where logs should be sent.
		storage_account_id?: string
	})

	#enabled_log: close({
		// The log category for the Azure Active Directory Diagnostic.
		category!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
