package res

azurerm_cosmosdb_sql_trigger: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_trigger")
	close({
		timeouts?: #timeouts

		// Body of the Trigger.
		body!: string

		// The ID of the Cosmos DB SQL Container to create the SQL Trigger within.
		container_id!: string
		id?:           string

		// The name which should be used for this SQL Trigger.
		name!: string

		// The operation the trigger is associated with.
		operation!: string

		// Type of the Trigger.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
