package res

azurerm_backup_protected_file_share: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_backup_protected_file_share")
	close({
		timeouts?: #timeouts

		// The ID of the backup policy to use. The policy must be an Azure File Share
		// backup policy. Other types are not supported.
		backup_policy_id!: string
		id?:               string

		// The name of the Recovery Services Vault to use.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the file share to backup.
		source_file_share_name!: string

		// The ID of the Storage Account of the file share to backup.
		source_storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
