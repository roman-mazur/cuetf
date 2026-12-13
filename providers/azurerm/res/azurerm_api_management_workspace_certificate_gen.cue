package res

azurerm_api_management_workspace_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_workspace_certificate")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Workspace.
		api_management_workspace_id!: string

		// The base64-encoded string containing the certificate in PKCS#12 (.pfx) format.
		certificate_data_base64?: string

		// The expiration date of the API Management Workspace Certificate.
		expiration?: string
		id?:         string

		// The ID of the Key Vault Secret.
		key_vault_secret_id?: string

		// The name of the API Management Workspace Certificate.
		name!: string

		// The password used to access the `certificate_data_base64`.
		password?: string

		// The subject name of the API Management Workspace Certificate.
		subject?: string

		// The thumbprint of the API Management Workspace Certificate.
		thumbprint?: string

		// The client ID of user-assigned identity to be used for accessing the `key_vault_secret_id`.
		user_assigned_identity_client_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
