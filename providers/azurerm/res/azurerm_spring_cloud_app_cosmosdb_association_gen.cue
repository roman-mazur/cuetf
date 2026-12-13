package res

azurerm_spring_cloud_app_cosmosdb_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_app_cosmosdb_association")
	close({
		timeouts?: #timeouts

		// The API type which should be used when connecting to the CosmosDB Account.
		api_type!: string

		// The CosmosDB Account access key.
		cosmosdb_access_key!: string

		// The ID of the CosmosDB Account.
		cosmosdb_account_id!: string

		// The name of the Cassandra Keyspace which the Spring Cloud App should be
		// associated with. Should only be set when `api_type` is `cassandra`.
		cosmosdb_cassandra_keyspace_name?: string

		// The name of the Gremlin Database which the Spring Cloud App should be
		// associated with. Should only be set when `api_type` is `gremlin`.
		cosmosdb_gremlin_database_name?: string

		// The name of the Gremlin Graph which the Spring Cloud App should be associated
		// with. Should only be set when `api_type` is `gremlin`.
		cosmosdb_gremlin_graph_name?: string

		// The name of the Mongo Database which the Spring Cloud App should be
		// associated with. Should only be set when `api_type` is `mongo`.
		cosmosdb_mongo_database_name?: string

		// The name of the SQL Database which the Spring Cloud App should be associated
		// with. Should only be set when `api_type` is `sql`.
		cosmosdb_sql_database_name?: string
		id?:                         string

		// The name of the Spring Cloud Application Association.
		name!: string

		// The ID of the Spring Cloud Application where this Association is created.
		spring_cloud_app_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
