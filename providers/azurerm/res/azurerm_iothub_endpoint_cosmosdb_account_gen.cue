package res

azurerm_iothub_endpoint_cosmosdb_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_endpoint_cosmosdb_account")
	close({
		timeouts?: #timeouts

		// The type used to authenticate against the Cosmos DB Account endpoint.
		authentication_type?: string

		// The name of the Cosmos DB Container in the Cosmos DB Database.
		container_name!: string

		// The name of the Cosmos DB Database in the Cosmos DB Account.
		database_name!: string

		// The URI of the Cosmos DB Account.
		endpoint_uri!: string
		id?:           string

		// The ID of the User Managed Identity used to authenticate against the Cosmos DB Account endpoint.
		identity_id?: string

		// The ID of the IoT Hub to create the endpoint.
		iothub_id!: string

		// The name of the endpoint. The name must be unique across endpoint types. The
		// following names are reserved: `events`, `operationsMonitoringEvents`,
		// `fileNotifications` and `$default`.
		name!: string

		// The name of the partition key associated with the Cosmos DB Container.
		partition_key_name?: string

		// The template for generating a synthetic partition key value for use within
		// the Cosmos DB Container.
		partition_key_template?: string

		// The primary key of the Cosmos DB Account.
		primary_key?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary key of the Cosmos DB Account.
		secondary_key?: string

		// The subscription ID for the endpoint.
		subscription_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
