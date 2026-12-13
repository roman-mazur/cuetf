package res

azurerm_monitor_diagnostic_setting: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_diagnostic_setting")
	close({
		enabled_log?:    matchN(1, [#enabled_log, [...#enabled_log]])
		enabled_metric?: matchN(1, [#enabled_metric, [...#enabled_metric]])
		timeouts?:       #timeouts

		// The ID of an Event Hub Namespace Authorization Rule used to send Diagnostics Data.
		eventhub_authorization_rule_id?: string

		// The name of the Event Hub where Diagnostics Data should be sent.
		eventhub_name?: string
		id?:            string

		// When set to `Dedicated`, logs sent to a Log Analytics Workspace will go into
		// resource specific tables, instead of the legacy `AzureDiagnostics` table.
		log_analytics_destination_type?: string

		// The ID of a Log Analytics Workspace where Diagnostics Data should be sent.
		log_analytics_workspace_id?: string

		// The name of the Diagnostic Setting.
		name!: string

		// The ID of the market partner solution where Diagnostics Data should be sent.
		// For potential partner integrations, [click to learn more about partner
		// integration](https://learn.microsoft.com/azure/partner-solutions/overview).
		partner_solution_id?: string

		// The ID of the Storage Account where logs should be sent.
		storage_account_id?: string

		// The ID of an existing Resource on which to configure Diagnostic Settings.
		target_resource_id!: string
	})

	#enabled_log: close({
		// The name of a Diagnostic Log Category for this Resource.
		category?: string

		// The name of a Diagnostic Log Category Group for this Resource.
		category_group?: string
	})

	#enabled_metric: close({
		// The name of a Diagnostic Metric Category for this Resource.
		category!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
