package res

azurerm_site_recovery_vmware_replication_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_vmware_replication_policy")
	close({
		timeouts?: #timeouts

		// The frequency at which to create application consistent recovery points. Must
		// between `0` to `720`.
		application_consistent_snapshot_frequency_in_minutes!: number
		id?:                                                   string

		// The name which should be used for this Classic Replication Policy.
		name!: string

		// The period up to which the recovery points will be retained. Must between `0` to `21600`.
		recovery_point_retention_in_minutes!: number

		// ID of the Recovery Services Vault.
		recovery_vault_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
