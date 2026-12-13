package res

azurerm_sentinel_data_connector_microsoft_cloud_app_security: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_microsoft_cloud_app_security")
	close({
		timeouts?: #timeouts

		// Whether the alerts should be enabled.
		alerts_enabled?: bool

		// Whether the Discovery Logs should be enabled.
		discovery_logs_enabled?: bool
		id?:                     string

		// The ID of the Log Analytics Workspace that this Microsoft Cloud App Security
		// Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Microsoft Cloud App Security Data Connector.
		name!: string

		// The ID of the Tenant that this Microsoft Cloud App Security Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
