package res

azurerm_data_share_dataset_kusto_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_share_dataset_kusto_database")
	close({
		timeouts?: #timeouts

		// The name of the Data Share Dataset.
		display_name?: string
		id?:           string

		// The location of the Kusto Cluster.
		kusto_cluster_location?: string

		// The resource ID of the Kusto Cluster Database to be shared with the receiver.
		kusto_database_id!: string

		// The name which should be used for this Data Share Kusto Database Dataset.
		name!: string

		// The resource ID of the Data Share where this Data Share Kusto Database Dataset should be created.
		share_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
