package res

scaleway_job_trigger: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/scaleway_job_trigger")
	close({
		// The creation time of the trigger.
		created_at?: string

		// The configuration of the CRON trigger.
		cron_config!: close({
			// The arguments passed to the startup command used by the triggered job.
			args?: [...string]

			// The CRON schedule in UNIX format.
			schedule!: string

			// The startup command that will be used by the triggered job.
			startup_command?: [...string]

			// The timezone for the CRON schedule.
			timezone!: string
		})

		// The ID of the trigger.
		id?: string

		// The ID of the job definition to trigger.
		job_definition_id!: string

		// The name of the trigger. If not provided, a random name will be generated.
		name?: string

		// The region in which the trigger exists.
		region?: string

		// The Scaleway Resource Name (SRN) of the trigger.
		srn?: string

		// The last update time of the trigger.
		updated_at?: string
	})
}
