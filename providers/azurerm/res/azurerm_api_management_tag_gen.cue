package res

azurerm_api_management_tag: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_tag")
	close({
		timeouts?: #timeouts

		// The ID of the API Management.
		api_management_id!: string

		// The display name of the API Management Tag.
		display_name?: string
		id?:           string

		// The name which should be used for this API Management Tag. The name must be
		// unique in the API Management Service.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
