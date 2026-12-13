package res

azurerm_sentinel_data_connector_threat_intelligence: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_threat_intelligence")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Log Analytics Workspace that this Threat Intelligence Data Connector resides in.
		log_analytics_workspace_id!: string

		// The lookback date for this Threat Intelligence Data Connector in RFC3339.
		lookback_date?: string

		// The name which should be used for this Threat Intelligence Data Connector.
		name!: string

		// The ID of the tenant that this Threat Intelligence Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
