package res

azurerm_storage_encryption_scope: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_encryption_scope")
	close({
		timeouts?: #timeouts
		id?:       string

		// Whether to enable infrastructure encryption.
		infrastructure_encryption_required?: bool

		// The ID of the Key Vault Key.
		key_vault_key_id?: string

		// The name which should be used for this Storage Encryption Scope.
		name!: string

		// The source of the Storage Encryption Scope.
		source!: string

		// The ID of the Storage Account where this Storage Encryption Scope is created.
		storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
