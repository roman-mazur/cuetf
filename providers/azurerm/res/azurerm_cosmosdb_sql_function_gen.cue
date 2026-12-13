package res

azurerm_cosmosdb_sql_function: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_function")
	close({
		timeouts?: #timeouts

		// Body of the User Defined Function.
		body!: string

		// The ID of the Cosmos DB SQL Container to create the SQL User Defined Function within.
		container_id!: string
		id?:           string

		// The name which should be used for this SQL User Defined Function.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
