package res

azurerm_data_protection_backup_instance_blob_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_instance_blob_storage")
	close({
		timeouts?: #timeouts

		// The ID of the Backup Policy.
		backup_policy_id!: string
		id?:               string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Backup Instance Blob Storage.
		name!: string

		// The protection state of the Backup Instance Blob Storage.
		protection_state?: string

		// The list of the container names of the source Storage Account.
		storage_account_container_names?: [...string]

		// The ID of the source Storage Account.
		storage_account_id!: string

		// The ID of the Backup Vault within which the Backup Instance Blob Storage should exist.
		vault_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
