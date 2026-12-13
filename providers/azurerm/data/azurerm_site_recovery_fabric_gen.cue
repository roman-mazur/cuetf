package data

azurerm_site_recovery_fabric: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_site_recovery_fabric")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Site Recovery Replication Fabric.
		name!: string

		// The name of the Recovery Services Vault that the Site Recovery Replication
		// Fabric is associated with.
		recovery_vault_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
