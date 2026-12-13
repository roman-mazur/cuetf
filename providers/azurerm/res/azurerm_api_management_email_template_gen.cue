package res

azurerm_api_management_email_template: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_email_template")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The body of the Email. Its format has to be a well-formed HTML document.
		body!: string

		// The description of the Email Template.
		description?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string

		// The subject of the Email.
		subject!: string

		// The name of the Email Template.
		template_name!: string

		// The title of the Email Template.
		title?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
