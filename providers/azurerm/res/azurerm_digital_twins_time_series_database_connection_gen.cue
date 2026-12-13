package res

azurerm_digital_twins_time_series_database_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_digital_twins_time_series_database_connection")
	close({
		timeouts?: #timeouts

		// The ID of the Digital Twins.
		digital_twins_id!: string

		// Name of the Event Hub Consumer Group.
		eventhub_consumer_group_name?: string

		// Name of the Event Hub.
		eventhub_name!: string

		// URI of the Event Hub Namespace.
		eventhub_namespace_endpoint_uri!: string

		// The ID of the Event Hub Namespace.
		eventhub_namespace_id!: string
		id?:                    string

		// The ID of the Kusto Cluster.
		kusto_cluster_id!: string

		// URI of the Kusto Cluster.
		kusto_cluster_uri!: string

		// Name of the Kusto Database.
		kusto_database_name!: string

		// Name of the Kusto Table.
		kusto_table_name?: string

		// The name which should be used for this Digital Twins Time Series Database Connection.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
