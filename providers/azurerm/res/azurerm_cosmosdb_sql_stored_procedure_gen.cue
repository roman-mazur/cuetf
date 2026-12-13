package res

azurerm_cosmosdb_sql_stored_procedure: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_stored_procedure")
	close({
		timeouts?: #timeouts

		// The name of the Cosmos DB Account to create the stored procedure within.
		account_name!: string

		// The body of the stored procedure.
		body!: string

		// The name of the Cosmos DB SQL Container to create the stored procedure within.
		container_name!: string

		// The name of the Cosmos DB SQL Database to create the stored procedure within.
		database_name!: string
		id?:            string

		// The name of the Cosmos DB SQL Stored Procedure.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
