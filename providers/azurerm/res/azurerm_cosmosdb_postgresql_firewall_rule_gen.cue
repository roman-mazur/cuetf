package res

azurerm_cosmosdb_postgresql_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_postgresql_firewall_rule")
	close({
		timeouts?: #timeouts

		// The resource ID of the Azure Cosmos DB for PostgreSQL Cluster.
		cluster_id!: string

		// The end IP address of the Azure Cosmos DB for PostgreSQL Firewall Rule.
		end_ip_address!: string
		id?:             string

		// The name which should be used for the Azure Cosmos DB for PostgreSQL Firewall Rule.
		name!: string

		// The start IP address of the Azure Cosmos DB for PostgreSQL Firewall Rule.
		start_ip_address!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
