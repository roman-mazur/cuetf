package res

azurerm_key_vault_access_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_access_policy")
	close({
		timeouts?: #timeouts

		// The object ID of an Application in Azure Active Directory.
		application_id?: string

		// List of certificate permissions.
		certificate_permissions?: [...string]
		id?:                      string

		// A list of key permissions.
		key_permissions?: [...string]

		// The ID of the Key Vault.
		key_vault_id!: string

		// The object ID of a user, Service Principal or security group in the Azure
		// Active Directory tenant for the vault. The object ID of a Service Principal
		// can be fetched from `azuread_service_principal.object_id`. The object ID
		// must be unique for the list of access policies.
		object_id!: string

		// List of secret permissions.
		secret_permissions?: [...string]

		// List of storage permissions.
		storage_permissions?: [...string]

		// The Azure Active Directory tenant ID that should be used for authenticating
		// requests to the Key Vault.
		tenant_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
