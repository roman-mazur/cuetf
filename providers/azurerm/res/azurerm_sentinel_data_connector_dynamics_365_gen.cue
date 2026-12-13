package res

azurerm_sentinel_data_connector_dynamics_365: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_dynamics_365")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Log Analytics Workspace that this Dynamics 365 Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Dynamics 365 Data Connector.
		name!: string

		// The ID of the tenant that this Dynamics 365 Data Connector connects to.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
