package data

azurerm_key_vault_certificate_issuer: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_certificate_issuer")
	close({
		timeouts?: #timeouts

		// The account number with the third-party Certificate Issuer.
		account_id?: string
		admin?: [...close({
			email_address?: string
			first_name?:    string
			last_name?:     string
			phone?:         string
		})]

		// The ID of the Key Vault.
		key_vault_id!: string
		id?:           string

		// The name of the Key Vault Certificate Issuer.
		name!: string

		// The organization ID with the third-party Certificate Issuer.
		org_id?: string

		// The name of the third-party Certificate Issuer.
		provider_name?: string
	})

	#timeouts: close({read?: string})
}
