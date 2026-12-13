package res

import "list"

azurerm_mssql_job_step: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_job_step")
	close({
		output_target?: matchN(1, [#output_target, list.MaxItems(1) & [...#output_target]])
		timeouts?:      #timeouts
		id?:            string

		// The initial retry interval in seconds.
		initial_retry_interval_seconds?: number

		// The ID of the Elastic Job Credential to use when executing this Elastic Job
		// Step. Omit this argument to run the step under the Job Agent's Managed
		// Identity (user-assigned).
		job_credential_id?: string

		// The ID of the Elastic Job.
		job_id!: string

		// The index at which to insert this Elastic Job Step into the Elastic Job.
		job_step_index!: number

		// The ID of the Elastic Job Target Group.
		job_target_group_id!: string

		// The maximum retry interval in seconds.
		maximum_retry_interval_seconds?: number

		// The name which should be used for this Elastic Job Step.
		name!: string

		// The number of retry attempts.
		retry_attempts?: number

		// The multiplier for time between retries.
		retry_interval_backoff_multiplier?: number

		// The T-SQL script to be executed by this Elastic Job Step.
		sql_script!: string

		// The execution timeout in seconds for this Elastic Job Step.
		timeout_seconds?: number
	})

	#output_target: close({
		// The ID of the Elastic Job Credential to use when connecting to the output destination.
		job_credential_id?: string

		// The ID of the output database.
		mssql_database_id!: string

		// The name of the output schema.
		schema_name?: string

		// The name of the output table.
		table_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
