package res

azurerm_data_factory_linked_service_cosmosdb: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_cosmosdb")
	close({
		timeouts?: #timeouts

		// The endpoint of the Azure CosmosDB account.
		account_endpoint?: string

		// The account key of the Azure Cosmos DB account.
		account_key?: string

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The connection string.
		connection_string?: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The name of the database.
		database?: string

		// The description for the Data Factory Linked Service.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
