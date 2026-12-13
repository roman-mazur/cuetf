package res

azurerm_api_management_identity_provider_google: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_identity_provider_google")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// Client ID for Google Sign-in.
		client_id!: string

		// Client secret for Google Sign-in.
		client_secret!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
