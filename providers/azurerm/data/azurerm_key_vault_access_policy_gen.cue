package data

azurerm_key_vault_access_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_access_policy")
	close({
		timeouts?: #timeouts

		// The certificate permissions for the access policy.
		certificate_permissions?: [...string]
		id?:                      string

		// The key permissions for the access policy.
		key_permissions?: [...string]

		// The name of the Management Template.
		name!: string

		// The secret permissions for the access policy.
		secret_permissions?: [...string]
	})

	#timeouts: close({read?: string})
}
