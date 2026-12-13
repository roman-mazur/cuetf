package res

azurerm_kusto_cosmosdb_data_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_cosmosdb_data_connection")
	close({
		timeouts?: #timeouts

		// The name of an existing container in the Cosmos DB database.
		cosmosdb_container_id!: string
		id?:                    string

		// The name of the database in the Kusto cluster.
		kusto_database_id!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The resource ID of a managed system or user-assigned identity. The identity
		// is used to authenticate with Cosmos DB.
		managed_identity_id!: string

		// The name of an existing mapping rule to use when ingesting the retrieved data.
		mapping_rule_name?: string

		// The name of the data connection.
		name!: string

		// If defined, the data connection retrieves Cosmos DB documents created or
		// updated after the specified retrieval start date.
		retrieval_start_date?: string

		// The case-sensitive name of the existing target table in your cluster.
		// Retrieved data is ingested into this table.
		table_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
