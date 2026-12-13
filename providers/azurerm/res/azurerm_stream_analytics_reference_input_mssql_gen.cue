package res

azurerm_stream_analytics_reference_input_mssql: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_reference_input_mssql")
	close({
		timeouts?: #timeouts

		// The MS SQL database name where the reference data exists.
		database!: string

		// The query used to retrieve incremental changes in the reference data from the
		// MS SQL database. Cannot be set when `refresh_type` is `Static`.
		delta_snapshot_query?: string

		// The query used to retrieve the reference data from the MS SQL database.
		full_snapshot_query!: string
		id?:                  string

		// The name of the Reference Input MS SQL data.
		name!: string

		// The password to connect to the MS SQL database.
		password!: string

		// The frequency in `hh:mm:ss` with which the reference data should be retrieved
		// from the MS SQL database e.g. `00:20:00` for every 20 minutes.
		refresh_interval_duration?: string

		// Whether and how the reference data should be refreshed.
		refresh_type!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The fully qualified domain name of the MS SQL server.
		server!: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string

		// The name of the table in the Azure SQL database.
		table?: string

		// The username to connect to the MS SQL database.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
