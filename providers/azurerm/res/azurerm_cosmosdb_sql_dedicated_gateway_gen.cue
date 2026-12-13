package res

azurerm_cosmosdb_sql_dedicated_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_dedicated_gateway")
	close({
		timeouts?: #timeouts

		// The resource ID of the CosmosDB Account.
		cosmosdb_account_id!: string
		id?:                  string

		// The instance count for the CosmosDB SQL Dedicated Gateway.
		instance_count!: number

		// The instance size for the CosmosDB SQL Dedicated Gateway.
		instance_size!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
