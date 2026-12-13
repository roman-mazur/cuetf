package res

azurerm_stream_analytics_job_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_job_schedule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The time at which the Stream Analytics Job last produced an output.
		last_output_time?: string

		// The starting mode of the Stream Analytics Job.
		start_mode!: string

		// The time in ISO8601 format at which the Stream Analytics Job should be
		// started e.g. `2022-04-01T00:00:00Z`. This property can only be specified if
		// `start_mode` is set to `CustomTime`.
		start_time?: string

		// The ID of the Stream Analytics Job that should be scheduled or started.
		stream_analytics_job_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
