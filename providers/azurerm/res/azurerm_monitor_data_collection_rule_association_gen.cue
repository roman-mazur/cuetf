package res

azurerm_monitor_data_collection_rule_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_data_collection_rule_association")
	close({
		timeouts?: #timeouts

		// The ID of the Data Collection Endpoint which will be associated to the target resource.
		data_collection_endpoint_id?: string

		// The ID of the Data Collection Rule which will be associated to the target resource.
		data_collection_rule_id?: string

		// The description of the Data Collection Rule Association.
		description?: string
		id?:          string

		// The name which should be used for this Data Collection Rule Association.
		name?: string

		// The ID of the Azure Resource which to associate to a Data Collection Rule or
		// a Data Collection Endpoint.
		target_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
