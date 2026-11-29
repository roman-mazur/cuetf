package res

azurerm_api_management_global_schema: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_global_schema")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The description of the schema.
		description?: string

		// A unique identifier for this Schema.
		schema_id!: string
		id?:        string

		// The content type of the Schema.
		type!:                string
		resource_group_name!: string

		// The string defining the document representing the Schema.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
