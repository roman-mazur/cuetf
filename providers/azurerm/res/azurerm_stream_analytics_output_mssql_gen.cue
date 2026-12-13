package res

azurerm_stream_analytics_output_mssql: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_output_mssql")
	close({
		timeouts?: #timeouts

		// The authentication mode for the Stream Output.
		authentication_mode?: string

		// The MS SQL database name where the reference table exists.
		database!: string
		id?:       string

		// The max batch count to write to the SQL Database.
		max_batch_count?: number

		// The max writer count for the SQL Database.
		max_writer_count?: number

		// The name of the Stream Output.
		name!: string

		// Password used together with username, to login to the Microsoft SQL Server.
		password?: string

		// The name of the Resource Group where the Stream Analytics Job exists.
		resource_group_name!: string

		// The SQL server URL.
		server!: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string

		// Table in the database that the output points to.
		table!: string

		// Username used to login to the Microsoft SQL Server.
		user?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
