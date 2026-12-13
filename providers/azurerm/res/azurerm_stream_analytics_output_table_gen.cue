package res

azurerm_stream_analytics_output_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_output_table")
	close({
		timeouts?: #timeouts

		// The number of records for a batch operation.
		batch_size!: number

		// A list of the column names to be removed from output event entities.
		columns_to_remove?: [...string]
		id?:                string

		// The name of the Stream Output.
		name!: string

		// The name of the output column that contains the partition key.
		partition_key!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the output column that contains the row key.
		row_key!: string

		// The Access Key which should be used to connect to this Storage Account.
		storage_account_key!: string

		// The name of the Storage Account.
		storage_account_name!: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string

		// The name of the table where the stream should be output to.
		table!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
