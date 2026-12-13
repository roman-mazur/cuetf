package res

azurerm_sentinel_data_connector_threat_intelligence_taxii: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_threat_intelligence_taxii")
	close({
		timeouts?: #timeouts

		// The API root URI of the TAXII server.
		api_root_url!: string

		// The collection ID of the TAXII server.
		collection_id!: string

		// The friendly name which should be used for this Threat Intelligence TAXII Data Connector.
		display_name!: string
		id?:           string

		// The ID of the Log Analytics Workspace that this Threat Intelligence TAXII
		// Data Connector resides in.
		log_analytics_workspace_id!: string

		// The lookback date for the TAXII server in RFC3339.
		lookback_date?: string

		// The name which should be used for this Threat Intelligence TAXII Data Connector.
		name!: string

		// The password for the TAXII server.
		password?: string

		// The polling frequency for the TAXII server.
		polling_frequency?: string

		// The ID of the tenant that this Threat Intelligence TAXII Data Connector connects to.
		tenant_id?: string

		// The user name for the TAXII server.
		user_name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
