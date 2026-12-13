package res

azurerm_cosmosdb_postgresql_role: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_postgresql_role")
	close({
		timeouts?: #timeouts

		// The resource ID of the Azure Cosmos DB for PostgreSQL Cluster.
		cluster_id!: string
		id?:         string

		// The name which should be used for this Azure Cosmos DB for PostgreSQL Role.
		name!: string

		// The password of the Azure Cosmos DB for PostgreSQL Role.
		password!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
