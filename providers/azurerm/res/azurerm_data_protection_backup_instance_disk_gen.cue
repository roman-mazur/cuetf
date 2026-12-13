package res

azurerm_data_protection_backup_instance_disk: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_instance_disk")
	close({
		timeouts?: #timeouts

		// The ID of the Backup Policy.
		backup_policy_id!: string

		// The ID of the source Disk.
		disk_id!: string
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Backup Instance Disk.
		name!: string

		// The protection state of the Backup Instance Disk.
		protection_state?: string

		// The name of the resource group in which to create the resource.
		snapshot_resource_group_name!: string

		// The subscription ID of the Resource Group where snapshots are stored.
		snapshot_subscription_id?: string

		// The ID of the Backup Vault within which the Backup Instance Disk should exist.
		vault_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
