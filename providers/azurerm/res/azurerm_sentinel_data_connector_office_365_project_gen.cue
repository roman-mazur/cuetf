package res

azurerm_sentinel_data_connector_office_365_project: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_office_365_project")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Log Analytics Workspace that this Office 365 Project Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Office 365 Project Data Connector.
		name!: string

		// The ID of the tenant that this Office 365 Project Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
