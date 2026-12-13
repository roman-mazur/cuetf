package res

azurerm_cosmosdb_postgresql_coordinator_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_postgresql_coordinator_configuration")
	close({
		timeouts?: #timeouts

		// The resource ID of the Azure Cosmos DB for PostgreSQL Cluster where we want
		// to change configuration.
		cluster_id!: string
		id?:         string

		// The name of the Coordinator Configuration on Azure Cosmos DB for PostgreSQL Cluster.
		name!: string

		// The value of the Coordinator Configuration on Azure Cosmos DB for PostgreSQL Cluster.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
