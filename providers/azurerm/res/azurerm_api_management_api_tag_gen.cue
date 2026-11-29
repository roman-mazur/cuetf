package res

azurerm_api_management_api_tag: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_tag")
	close({
		timeouts?: #timeouts

		// The ID of the API Management API.
		api_id!: string
		id?:     string

		// The name of the tag.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
