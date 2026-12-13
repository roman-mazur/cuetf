package res

azurerm_site_recovery_protection_container: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_protection_container")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the protection container.
		name!: string

		// Name of fabric that should contain this protection container.
		recovery_fabric_name!: string

		// The name of the vault that should be updated.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
