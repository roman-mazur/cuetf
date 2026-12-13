package res

azurerm_stream_analytics_output_cosmosdb: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_output_cosmosdb")
	close({
		timeouts?: #timeouts

		// The authentication mode for the CosmosDB database.
		authentication_mode?: string

		// The name of the CosmosDB container.
		container_name!: string

		// The account key for the CosmosDB database.
		cosmosdb_account_key!: string

		// The ID of the CosmosDB database.
		cosmosdb_sql_database_id!: string

		// The name of the field in output events used to specify the primary key which
		// insert or update operations are based on.
		document_id?: string
		id?:          string

		// The name of the Stream Analytics Output.
		name!: string

		// The name of the field in output events used to specify the key for
		// partitioning output across collections. If `container_name` contains
		// `{partition}` token, this property is required to be specified.
		partition_key?: string

		// The ID of the Stream Analytics Job.
		stream_analytics_job_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
