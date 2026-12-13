package res

azurerm_mssql_job_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_job_schedule")
	close({
		timeouts?: #timeouts

		// Whether the Elastic Job Schedule should be enabled.
		enabled?: bool

		// The end time of the schedule.
		end_time?: string
		id?:       string

		// The interval between job executions.
		interval?: string

		// The ID of the Elastic Job.
		job_id!: string

		// The start time of the schedule.
		start_time?: string

		// The type of schedule.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
