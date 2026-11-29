package res

azurerm_api_management_api_release: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_release")
	close({
		timeouts?: #timeouts

		// The ID of the API Management API.
		api_id!: string
		id?:     string

		// The name which should be used for this API Management API Release.
		name!: string

		// The Release Notes.
		notes?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
