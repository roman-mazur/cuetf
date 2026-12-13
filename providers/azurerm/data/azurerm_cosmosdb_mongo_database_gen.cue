package data

azurerm_cosmosdb_mongo_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cosmosdb_mongo_database")
	close({
		timeouts?: #timeouts

		// The name of the Cosmos DB Account where the Mongo Database exists.
		account_name!: string
		id?:           string

		// The name of this Cosmos DB Mongo Database.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
