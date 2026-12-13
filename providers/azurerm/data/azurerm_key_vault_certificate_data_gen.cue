package data

azurerm_key_vault_certificate_data: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_certificate_data")
	close({
		timeouts?: #timeouts

		// Amount of certificates in the chain in case Key Vault Certificate is a bundle
		// (e.g. has an intermediate certificate).
		certificates_count?: number

		// Expiry date of certificate in RFC3339 format.
		expires?: string

		// The raw Key Vault Certificate data represented as a hexadecimal string.
		hex?: string
		id?:  string

		// The Key Vault Certificate Key.
		key?: string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The name of the Key Vault Secret.
		name!: string

		// Not Before date of certificate in RFC3339 format.
		not_before?: string

		// The Key Vault Certificate in PEM format.
		pem?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The version of the certificate to look up.
		version?: string
	})

	#timeouts: close({read?: string})
}
