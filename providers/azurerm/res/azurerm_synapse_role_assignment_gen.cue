package res

azurerm_synapse_role_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_role_assignment")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Principal (User, Group or Service Principal) to assign the
		// Synapse Role Definition to.
		principal_id!: string

		// The type of the principal.
		principal_type?: string

		// The role name of the Synapse Built-In Role.
		role_name!: string

		// The Synapse Spark Pool which the Synapse Role Assignment applies to.
		synapse_spark_pool_id?: string

		// The Synapse Workspace which the Synapse Role Assignment applies to.
		synapse_workspace_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
