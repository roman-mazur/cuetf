package res

azurerm_mssql_job_credential: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_job_credential")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Elastic Job Agent.
		job_agent_id!: string

		// The name which should be used for this Elastic Job Credential.
		name!: string

		// The password to use for this Elastic Job credential.
		password?: string

		// The password to use for this Elastic Job credential.
		password_wo?: string

		// An integer value used to trigger an update for `password_wo`. This property
		// should be incremented when updating `password_wo`.
		password_wo_version?: number

		// The username to use for this Elastic Job credential.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
