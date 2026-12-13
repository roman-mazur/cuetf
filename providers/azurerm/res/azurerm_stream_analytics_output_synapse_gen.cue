package res

azurerm_stream_analytics_output_synapse: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_output_synapse")
	close({
		timeouts?: #timeouts

		// The name of the Azure SQL database.
		database!: string
		id?:       string

		// The name of the Stream Output.
		name!: string

		// The password that will be used to connect to the Azure SQL database.
		password!: string

		// The name of the Resource Group where the Stream Analytics Job exists.
		resource_group_name!: string

		// The name of the SQL server containing the Azure SQL database.
		server!: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string

		// The name of the table in the Azure SQL database.
		table!: string

		// The user name that will be used to connect to the Azure SQL database.
		user!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
