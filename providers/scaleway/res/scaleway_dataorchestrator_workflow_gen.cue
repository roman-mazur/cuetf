package res

scaleway_dataorchestrator_workflow: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/scaleway_dataorchestrator_workflow")
	close({
		// Creation timestamp of the workflow definition.
		created_at?: string

		// Optional cron schedule for the workflow.
		cron_schedule?: close({
			// Overlap policy: `forbid`, `buffer_one`, `buffer_all`, or `allow_all`.
			overlap?: string

			// UNIX cron expression (e.g. `0 6 * * *`).
			schedule!: string

			// Timezone in tz database format (e.g. `Europe/Paris`).
			timezone_identifier!: string
		})

		// Description of the workflow definition. Omit the attribute to leave it empty;
		// an empty string is not allowed.
		description?: string

		// Environment variables of the workflow definition.
		environment_variables?: [string]: string

		// The ID of the workflow definition, in the `{region}/{id}` format.
		id?: string

		// Name of the workflow definition. If omitted, a random name is generated.
		name?: string

		// Project ID. Defaults to the provider project ID.
		project_id?: string

		// Region of the workflow. Only `fr-par` is currently supported.
		region?: string

		// Scaleway Resource Name of the workflow definition.
		srn?: string

		// Last update timestamp of the workflow definition.
		updated_at?: string

		// Description of the current workflow version. Omit the attribute to leave it
		// empty; an empty string is not allowed.
		version_description?: string

		// ID of the current workflow version.
		version_id?: string

		// Name of the current workflow version (3-50 chars: letters, digits, `-`, `_`).
		// Defaults to `v1-0-0` on create.
		version_name?: string

		// Open Workflow Specification YAML for the current workflow version.
		workflow_dsl!: string
	})
}
