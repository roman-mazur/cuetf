package data

scaleway_dataorchestrator_workflow: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/scaleway_dataorchestrator_workflow")
	close({
		// Creation timestamp.
		created_at?: string

		// Cron schedule of the workflow, if any.
		cron_schedule?: close({
			// Overlap policy.
			overlap?: string

			// UNIX cron expression.
			schedule?: string

			// Timezone identifier.
			timezone_identifier?: string
		})

		// Description of the workflow definition.
		description?: string

		// Environment variables of the workflow.
		environment_variables?: [string]: string

		// The ID of the workflow definition, in the `{region}/{id}` format.
		id?: string

		// Name of the workflow definition.
		name?: string

		// Project ID.
		project_id?: string

		// Region of the workflow.
		region?: string

		// Scaleway Resource Name.
		srn?: string

		// Last update timestamp.
		updated_at?: string

		// Description of the current workflow version.
		version_description?: string

		// ID of the current workflow version.
		version_id?: string

		// Name of the current workflow version.
		version_name?: string

		// Current workflow version DSL (YAML).
		workflow_dsl?: string

		// UUID of the workflow definition. Can be a regional ID.
		workflow_id!: string
	})
}
