package data

azurerm_key_vault_certificates: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_certificates")
	close({
		timeouts?: #timeouts
		certificates?: [...close({
			enabled?: bool
			id?:      string
			name?:    string
			tags?: [string]: string
		})]

		// Whether to include certificates which are not completely provisioned.
		include_pending?: bool
		id?:              string

		// The ID of the Key Vault.
		key_vault_id!: string

		// List containing names of certificates that exist in this Key Vault.
		names?: [...string]
	})

	#timeouts: close({read?: string})
}
