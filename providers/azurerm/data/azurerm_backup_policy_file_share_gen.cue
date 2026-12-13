package data

azurerm_backup_policy_file_share: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_backup_policy_file_share")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the File Share Backup Policy.
		name!: string

		// The name of the Recovery Services Vault.
		recovery_vault_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
