package res

import "list"

azurerm_cosmosdb_mongo_role_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_mongo_role_definition")
	close({
		privilege?: matchN(1, [#privilege, [...#privilege]])
		timeouts?:  #timeouts

		// The resource ID of the Mongo DB.
		cosmos_mongo_database_id!: string
		id?:                       string

		// A list of Mongo Roles which are inherited to the Mongo Role Definition.
		inherited_role_names?: [...string]

		// The user-friendly name for the Mongo Role Definition.
		role_name!: string
	})

	#privilege: close({
		resource!: matchN(1, [
			_#defs."/$defs/privilege/$defs/resource",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/privilege/$defs/resource"],
		])

		// A list of actions that are allowed.
		actions!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/privilege/$defs/resource": close({
		// The name of the Mongo DB Collection that the Role Definition is applied.
		collection_name?: string

		// The name of the Mongo DB that the Role Definition is applied.
		db_name?: string
	})
}
