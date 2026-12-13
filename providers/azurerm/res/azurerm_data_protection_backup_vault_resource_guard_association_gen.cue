package res

azurerm_data_protection_backup_vault_resource_guard_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_vault_resource_guard_association")
	close({
		timeouts?: #timeouts

		// The ID of the Data Protection Backup Vault.
		data_protection_backup_vault_id!: string

		// The ID of the Data Protection Resource Guard.
		data_protection_resource_guard_id!: string
		id?:                                string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
