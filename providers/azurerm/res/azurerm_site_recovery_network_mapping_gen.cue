package res

azurerm_site_recovery_network_mapping: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_network_mapping")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the network mapping.
		name!: string

		// The name of the vault that should be updated.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the primary network.
		source_network_id!: string

		// The ASR fabric where mapping should be created.
		source_recovery_fabric_name!: string

		// The ID of the recovery network.
		target_network_id!: string

		// The Azure Site Recovery fabric object corresponding to the recovery Azure region.
		target_recovery_fabric_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
