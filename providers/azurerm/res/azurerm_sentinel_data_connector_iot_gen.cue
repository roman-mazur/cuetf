package res

azurerm_sentinel_data_connector_iot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_iot")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Log Analytics Workspace that this Iot Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Iot Data Connector.
		name!: string

		// The ID of the subscription that this Iot Data Connector connects to.
		subscription_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
