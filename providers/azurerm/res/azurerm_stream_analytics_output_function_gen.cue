package res

azurerm_stream_analytics_output_function: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_output_function")
	close({
		timeouts?: #timeouts

		// The API key for the Function.
		api_key!: string

		// The maximum number of events in each batch that's sent to the function.
		batch_max_count?: number

		// The maximum batch size in bytes that's sent to the function.
		batch_max_in_bytes?: number

		// The name of the Function App.
		function_app!: string

		// The name of the function in the Function App.
		function_name!: string
		id?:            string

		// The name which should be used for this Stream Analytics Output.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
