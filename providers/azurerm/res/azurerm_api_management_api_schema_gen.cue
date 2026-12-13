package res

azurerm_api_management_api_schema: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_schema")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The name of the API within the API Management Service where this API Schema should be created.
		api_name!: string

		// Types definitions. Used for Swagger/OpenAPI v2/v3 schemas only.
		components?: string

		// The content type of the API Schema.
		content_type!: string

		// Types definitions. Used for Swagger/OpenAPI v1 schemas only.
		definitions?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string

		// A unique identifier for this API Schema.
		schema_id!: string

		// The JSON escaped string defining the document representing the Schema.
		value?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
