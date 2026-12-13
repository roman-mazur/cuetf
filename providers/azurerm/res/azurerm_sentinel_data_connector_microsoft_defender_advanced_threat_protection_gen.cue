package res

azurerm_sentinel_data_connector_microsoft_defender_advanced_threat_protection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_microsoft_defender_advanced_threat_protection")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Log Analytics Workspace that this Microsoft Defender Advanced
		// Threat Protection Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Microsoft Defender Advanced Threat
		// Protection Data Connector.
		name!: string

		// The ID of the tenant that this Microsoft Defender Advanced Threat Protection
		// Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
