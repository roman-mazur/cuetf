package data

azurerm_stream_analytics_job: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_stream_analytics_job")
	close({
		timeouts?: #timeouts

		// The compatibility level for this job.
		compatibility_level?: string

		// The Data Locale of the Job.
		data_locale?: string

		// The maximum tolerable delay in seconds where events arriving late could be included.
		events_late_arrival_max_delay_in_seconds?: number

		// The maximum tolerable delay in seconds where out-of-order events can be
		// adjusted to be back in order.
		events_out_of_order_max_delay_in_seconds?: number

		// The policy which should be applied to events which arrive out of order in the input event stream.
		events_out_of_order_policy?: string
		id?:                         string

		// The Job ID assigned by the Stream Analytics Job.
		job_id?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The time at which the Stream Analytics Job last produced an output.
		last_output_time?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Stream Analytics Job.
		name!: string

		// The policy which should be applied to events which arrive at the output and
		// cannot be written to the external storage due to being malformed (such as
		// missing column values, column values of wrong type or size).
		output_error_policy?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU Name to use for the Stream Analytics Job.
		sku_name?: string

		// The starting mode set for this Stream Analytics Job.
		start_mode?: string

		// The time at which this Stream Analytics Job was scheduled to start.
		start_time?: string

		// The number of streaming units that this Stream Analytics Job uses.
		streaming_units?: number

		// The query that will be run in this Stream Analytics Job, [written in Stream
		// Analytics Query Language
		// (SAQL)](https://msdn.microsoft.com/library/azure/dn834998).
		transformation_query?: string
	})

	#timeouts: close({read?: string})
}
