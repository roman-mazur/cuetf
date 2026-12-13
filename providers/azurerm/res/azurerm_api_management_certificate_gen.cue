package res

azurerm_api_management_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_certificate")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The base-64 encoded certificate data, which must be a PFX file.
		data?: string

		// The Expiration Date of this Certificate, formatted as an RFC3339 string.
		expiration?: string

		// The Client ID of the User Assigned Managed Identity to use for retrieving certificate.
		key_vault_identity_client_id?: string
		id?:                           string

		// The ID of the Key Vault Secret containing the SSL Certificate, which must be
		// of the type `application/x-pkcs12`.
		key_vault_secret_id?: string

		// The name of the API Management Certificate.
		name!: string

		// The password used for this certificate.
		password?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Subject of this Certificate.
		subject?: string

		// The Thumbprint of this Certificate.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
