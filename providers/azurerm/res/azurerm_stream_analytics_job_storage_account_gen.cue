package res

azurerm_stream_analytics_job_storage_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_job_storage_account")
	close({
		timeouts?: #timeouts

		// The authentication mode for the Stream Analytics Job's Storage Account.
		authentication_mode!: string
		id?:                  string

		// The Storage Account Key for accessing the Storage Account of the Stream Analytics Job.
		storage_account_key?: string

		// The Storage Account name for the Stream Analytics Job.
		storage_account_name!: string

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
