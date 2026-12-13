package res

azurerm_cosmosdb_sql_role_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_role_assignment")
	close({
		timeouts?: #timeouts

		// The name of the Cosmos DB Account.
		account_name!: string
		id?:           string

		// The GUID as the name of the Cosmos DB SQL Role Assignment - one will be
		// generated if not specified.
		name?: string

		// The ID of the Principal (Client) in Azure Active Directory.
		principal_id!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The resource ID of the Cosmos DB SQL Role Definition.
		role_definition_id!: string

		// The data plane resource path for which access is being granted through this
		// Cosmos DB SQL Role Assignment.
		scope!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
