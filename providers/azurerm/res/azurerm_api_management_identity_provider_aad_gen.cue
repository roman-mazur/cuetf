package res

azurerm_api_management_identity_provider_aad: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_identity_provider_aad")
	close({
		timeouts?: #timeouts

		// List of allowed AAD Tenants.
		allowed_tenants!:     [...string]
		api_management_name!: string

		// Client ID of the Application in the AAD Identity Provider.
		client_id!: string

		// The client library to be used in the AAD Identity Provider.
		client_library?: string

		// Client secret of the Application in the AAD Identity Provider.
		client_secret!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string

		// The AAD Tenant to use instead of Common when logging into Active Directory.
		signin_tenant?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
