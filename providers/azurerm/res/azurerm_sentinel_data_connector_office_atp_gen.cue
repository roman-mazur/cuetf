package res

azurerm_sentinel_data_connector_office_atp: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_office_atp")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Log Analytics Workspace that this Office ATP Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Office ATP Data Connector.
		name!: string

		// The ID of the tenant that this Office ATP Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
