package res

azurerm_mssql_job: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_job")
	close({
		timeouts?: #timeouts

		// The description of the Elastic Job.
		description?: string
		id?:          string

		// The ID of the Elastic Job Agent.
		job_agent_id!: string

		// The name which should be used for this Elastic Job.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
