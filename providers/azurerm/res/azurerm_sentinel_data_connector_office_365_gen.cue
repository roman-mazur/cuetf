package res

azurerm_sentinel_data_connector_office_365: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_office_365")
	close({
		timeouts?: #timeouts

		// Whether the Exchange data connector should be enabled.
		exchange_enabled?: bool
		id?:               string

		// The ID of the Log Analytics Workspace that this Office 365 Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Office 365 Data Connector.
		name!: string

		// Whether the SharePoint data connector should be enabled.
		sharepoint_enabled?: bool

		// Whether the Microsoft Teams data connector should be enabled.
		teams_enabled?: bool

		// The ID of the Tenant that this Office 365 Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
