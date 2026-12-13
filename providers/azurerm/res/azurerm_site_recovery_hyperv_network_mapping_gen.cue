package res

azurerm_site_recovery_hyperv_network_mapping: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_hyperv_network_mapping")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the HyperV network mapping.
		name!: string

		// The ID of the Recovery Services Vault where the HyperV network mapping should be created.
		recovery_vault_id!: string

		// The Name of the primary network.
		source_network_name!: string

		// The name of source System Center Virtual Machine Manager where the source network exists.
		source_system_center_virtual_machine_manager_name!: string

		// The ID of the recovery network.
		target_network_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
