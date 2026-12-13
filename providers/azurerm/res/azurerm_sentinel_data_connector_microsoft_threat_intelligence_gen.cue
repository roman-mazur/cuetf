package res

azurerm_sentinel_data_connector_microsoft_threat_intelligence: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_microsoft_threat_intelligence")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Log Analytics Workspace.
		log_analytics_workspace_id!: string

		// The lookback date for the Microsoft Emerging Threat Feed in RFC3339.
		microsoft_emerging_threat_feed_lookback_date!: string

		// The name which should be used for this Microsoft Threat Intelligence Data Connector.
		name!: string

		// The ID of the tenant that this Microsoft Threat Intelligence Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
