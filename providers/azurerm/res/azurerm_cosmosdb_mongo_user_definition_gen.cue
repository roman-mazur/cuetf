package res

azurerm_cosmosdb_mongo_user_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_mongo_user_definition")
	close({
		timeouts?: #timeouts

		// The resource ID of the Mongo DB.
		cosmos_mongo_database_id!: string
		id?:                       string

		// A list of Mongo Roles that are inherited to the Mongo User Definition.
		inherited_role_names?: [...string]

		// The password for the Mongo User Definition.
		password!: string

		// The username for the Mongo User Definition.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
