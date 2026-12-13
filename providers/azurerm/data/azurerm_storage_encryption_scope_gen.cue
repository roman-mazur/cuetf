package data

azurerm_storage_encryption_scope: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_encryption_scope")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Key Vault Key.
		key_vault_key_id?: string

		// The name of this Storage Encryption Scope.
		name!: string

		// The source of the Storage Encryption Scope.
		source?: string

		// The ID of the Storage Account where this Storage Encryption Scope exists.
		storage_account_id!: string
	})

	#timeouts: close({read?: string})
}
