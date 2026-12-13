package res

azurerm_data_factory_managed_private_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_managed_private_endpoint")
	close({
		timeouts?: #timeouts

		// The ID of the Data Factory on which to create the Managed Private Endpoint.
		data_factory_id!: string

		// Fully qualified domain names.
		fqdns?: [...string]
		id?:    string

		// The name which should be used for this Managed Private Endpoint.
		name!: string

		// The sub resource name which the Data Factory Private Endpoint can connect to.
		subresource_name?: string

		// The ID of the Private Link Enabled Remote Resource which this Data Factory
		// Private Endpoint should be connected to.
		target_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
