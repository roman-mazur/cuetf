package data

azurerm_cosmosdb_sql_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cosmosdb_sql_database")
	close({
		timeouts?: #timeouts

		// The name of the Cosmos DB SQL Database to create the table within.
		account_name!:       string
		autoscale_settings?: [...close({max_throughput?: number})]

		// The name of the Cosmos DB SQL Database.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The throughput of SQL database (RU/s).
		throughput?: number
	})

	#timeouts: close({read?: string})
}
