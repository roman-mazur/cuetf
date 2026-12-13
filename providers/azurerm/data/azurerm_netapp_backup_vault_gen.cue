package data

azurerm_netapp_backup_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_netapp_backup_vault")
	close({
		timeouts?: #timeouts

		// The name of the NetApp Account in which the NetApp Vault exists.
		account_name!: string
		id?:           string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the NetApp Backup Vault.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
