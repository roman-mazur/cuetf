package res

import "list"

azurerm_cosmosdb_sql_role_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_role_definition")
	close({
		permissions!: matchN(1, [#permissions, list.MinItems(1) & [...#permissions]])
		timeouts?:    #timeouts

		// The name of the Cosmos DB Account.
		account_name!: string

		// A list of fully qualified scopes at or below which Role Assignments may be
		// created using this Cosmos DB SQL Role Definition. It will allow application
		// of this Cosmos DB SQL Role Definition on the entire Database Account or any
		// underlying Database/Collection. Scopes higher than Database Account are not
		// enforceable as assignable scopes.
		assignable_scopes!: [...string]
		id?:                string

		// A user-friendly name for the Cosmos DB SQL Role Definition which must be
		// unique for the Database Account.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The GUID as the name of the Cosmos DB SQL Role Definition - one will be
		// generated if not specified.
		role_definition_id?: string

		// The type of the Cosmos DB SQL Role Definition.
		type?: string
	})

	#permissions: close({
		// A list of data actions that are allowed for the Cosmos DB SQL Role Definition.
		data_actions!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
