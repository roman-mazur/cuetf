package data

azurerm_key_vault_secrets: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_secrets")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Key Vault.
		key_vault_id!: string

		// List containing names of secrets that exist in this Key Vault.
		names?: [...string]
		secrets?: [...close({
			enabled?: bool
			id?:      string
			name?:    string
			tags?: [string]: string
		})]
	})

	#timeouts: close({read?: string})
}
