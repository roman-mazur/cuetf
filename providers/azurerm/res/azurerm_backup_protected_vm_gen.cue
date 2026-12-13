package res

azurerm_backup_protected_vm: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_backup_protected_vm")
	close({
		timeouts?: #timeouts

		// The ID of the backup policy to use.
		backup_policy_id?: string

		// A list of Disks' Logical Unit Numbers (LUN) to be excluded for VM Protection.
		exclude_disk_luns?: [...number]
		id?:                string

		// A list of Disks' Logical Unit Numbers (LUN) to be included for VM Protection.
		include_disk_luns?: [...number]

		// The protection state of the backup.
		protection_state?: string

		// The name of the Recovery Services Vault to use.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Virtual Machine to back up.
		source_vm_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
