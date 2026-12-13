package res

azurerm_data_protection_backup_instance_data_lake_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_instance_data_lake_storage")
	close({
		timeouts?: #timeouts

		// The ID of the Backup Policy.
		backup_policy_data_lake_storage_id!: string

		// The ID of the Data Protection Backup Vault.
		data_protection_backup_vault_id!: string
		id?:                              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Backup Instance Data Lake Storage.
		name!: string

		// The protection state of the Backup Instance Data Lake Storage.
		protection_state?: string

		// The ID of the Storage Account.
		storage_account_id!: string

		// The names of the Storage Containers of the source Storage Account.
		storage_container_names!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
