package res

azurerm_api_management_identity_provider_aadb2c: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_identity_provider_aadb2c")
	close({
		timeouts?: #timeouts

		// The allowed AAD tenant, usually your B2C tenant domain.
		allowed_tenant!:      string
		api_management_name!: string

		// OpenID Connect discovery endpoint hostname, usually your b2clogin.com domain.
		authority!: string

		// Client ID of the Application in your B2C tenant.
		client_id!: string

		// The client library to be used in the Azure AD B2C Identity Provider.
		client_library?: string

		// Client secret of the Application in your B2C tenant.
		client_secret!: string

		// Password reset Policy Name.
		password_reset_policy?: string
		id?:                    string

		// Profile editing Policy Name.
		profile_editing_policy?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Signin Policy Name.
		signin_policy!: string

		// The tenant to use instead of Common when logging into Active Directory,
		// usually your B2C tenant domain.
		signin_tenant!: string

		// Signup Policy Name.
		signup_policy!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
