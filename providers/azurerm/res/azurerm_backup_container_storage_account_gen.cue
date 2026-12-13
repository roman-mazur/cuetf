package res

azurerm_backup_container_storage_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_backup_container_storage_account")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the vault where the Storage Account will be registered.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Storage Account to be registered.
		storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
