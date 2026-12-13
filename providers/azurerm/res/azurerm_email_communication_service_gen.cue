package res

azurerm_email_communication_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_email_communication_service")
	close({
		timeouts?: #timeouts

		// The location where the Email Communication Service stores its data at rest.
		data_location!: string
		id?:            string

		// The name of the Email Communication Service resource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
