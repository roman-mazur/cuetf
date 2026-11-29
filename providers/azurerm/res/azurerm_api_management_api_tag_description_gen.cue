package res

azurerm_api_management_api_tag_description: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_tag_description")
	close({
		timeouts?: #timeouts

		// The ID of the API Management API Tag.
		api_tag_id!: string

		// The description of the Tag.
		description?: string

		// The description of the external documentation resources describing the tag.
		external_documentation_description?: string

		// The URL of external documentation resources describing the tag.
		external_documentation_url?: string
		id?:                         string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
