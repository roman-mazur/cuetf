package res

azurerm_data_protection_backup_vault_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_vault_customer_managed_key")
	close({
		timeouts?: #timeouts

		// The ID of the Backup Vault.
		data_protection_backup_vault_id!: string
		id?:                              string

		// The ID of the Key Vault Key which should be used to Encrypt the data in this Backup Vault.
		key_vault_key_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
