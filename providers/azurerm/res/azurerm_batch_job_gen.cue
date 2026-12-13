package res

azurerm_batch_job: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_batch_job")
	close({
		timeouts?: #timeouts

		// The ID of the Batch Pool.
		batch_pool_id!: string

		// A map of common environment settings applied to this Batch Job.
		common_environment_properties?: [string]: string

		// The display name of this Batch Job.
		display_name?: string
		id?:           string

		// The name which should be used for this Batch Job.
		name!: string

		// The priority of this Batch Job.
		priority?: number

		// The number of retries for each Batch Task that belongs to this Batch Job. If
		// this is set to `0`, the Batch service does not retry Tasks. If this is set
		// to `-1`, the Batch service retries Batch Tasks without limit.
		task_retry_maximum?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
