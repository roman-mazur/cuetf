package data

azurerm_site_recovery_protection_container: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_site_recovery_protection_container")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the protection container.
		name!: string

		// The name of the fabric that contains the protection container.
		recovery_fabric_name!: string

		// The name of the Recovery Services Vault that the protection container is associated with.
		recovery_vault_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
