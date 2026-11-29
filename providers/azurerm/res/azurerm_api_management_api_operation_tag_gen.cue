package res

azurerm_api_management_api_operation_tag: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_operation_tag")
	close({
		timeouts?: #timeouts

		// The ID of the API Management API Operation.
		api_operation_id!: string

		// The display name of the API Management API Operation Tag.
		display_name!: string
		id?:           string

		// The name which should be used for this API Management API Operation Tag. The
		// name must be unique in the API Management Service.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
