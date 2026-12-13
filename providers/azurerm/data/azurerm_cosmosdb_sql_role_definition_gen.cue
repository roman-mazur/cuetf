package data

azurerm_cosmosdb_sql_role_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cosmosdb_sql_role_definition")
	close({
		timeouts?: #timeouts

		// The name of the Cosmos DB Account.
		account_name!: string

		// A list of fully qualified scopes at or below which Role Assignments may be
		// created using this Cosmos DB SQL Role Definition.
		assignable_scopes?: [...string]
		id?:                string

		// The role name of the Cosmos DB SQL Role Definition.
		name?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		permissions?:         [...close({data_actions?: [...string]})]

		// The GUID as the name of the Cosmos DB SQL Role Definition.
		role_definition_id!: string

		// The type of the Cosmos DB SQL Role Definition.
		type?: string
	})

	#timeouts: close({read?: string})
}
