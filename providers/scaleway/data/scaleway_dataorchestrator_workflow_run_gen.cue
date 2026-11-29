package data

scaleway_dataorchestrator_workflow_run: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/scaleway_dataorchestrator_workflow_run")
	close({
		// Creation timestamp.
		created_at?: string

		// Error message of the workflow run, if any.
		error_message?: string

		// The ID of the workflow run, in the `{region}/{id}` format.
		id?: string

		// Output of the workflow run, if any.
		output?: string

		// Project ID.
		project_id?: string

		// Region of the workflow run.
		region?: string

		// UUID of the workflow run. Can be a regional ID.
		run_id!: string

		// Scaleway Resource Name.
		srn?: string

		// Status of the workflow run.
		status?: string

		// Termination timestamp, if any.
		terminated_at?: string

		// Trigger type of the workflow run.
		trigger_type?: string

		// Last update timestamp.
		updated_at?: string

		// ID of the workflow definition.
		workflow_definition_id?: string

		// DSL snapshot used for this run.
		workflow_dsl?: string

		// ID of the workflow version that was run.
		workflow_version_id?: string
	})
}
