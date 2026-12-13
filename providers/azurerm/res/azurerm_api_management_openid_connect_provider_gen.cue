package res

azurerm_api_management_openid_connect_provider: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_openid_connect_provider")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The Client ID used for the Client Application.
		client_id!: string

		// The Client Secret used for the Client Application.
		client_secret!: string

		// A description of this OpenID Connect Provider.
		description?: string

		// A user-friendly name for this OpenID Connect Provider.
		display_name!: string

		// The URI of the Metadata endpoint.
		metadata_endpoint!: string
		id?:                string

		// The name of the OpenID Connect Provider which should be created within the
		// API Management Service.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
