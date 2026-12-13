package res

azurerm_netapp_backup_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_backup_vault")
	close({
		timeouts?: #timeouts

		// The name of the NetApp account in which the NetApp Vault should be created under.
		account_name!: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the NetApp Backup Vault.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
