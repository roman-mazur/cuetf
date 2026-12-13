package res

azurerm_mssql_job_target_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_job_target_group")
	close({
		job_target?: matchN(1, [#job_target, [...#job_target]])
		timeouts?:   #timeouts
		id?:         string

		// The ID of the Elastic Job Agent.
		job_agent_id!: string

		// The name which should be used for this Job Target Group.
		name!: string
	})

	#job_target: close({
		// The name of the MS SQL Database.
		database_name?: string

		// The name of the MS SQL Elastic Pool.
		elastic_pool_name?: string

		// The ID of the job credential to use during execution of jobs.
		job_credential_id?: string

		// The membership type for this job target.
		membership_type?: string

		// The name of the MS SQL Server.
		server_name!: string

		// The job target type. This value is computed based on `server_name`,
		// `database_name`, and `elastic_pool_name`.
		type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
