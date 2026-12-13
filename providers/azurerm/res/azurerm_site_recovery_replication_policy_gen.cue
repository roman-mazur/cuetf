package res

azurerm_site_recovery_replication_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_replication_policy")
	close({
		timeouts?: #timeouts

		// The frequency (in minutes) at which to create application consistent recovery points.
		application_consistent_snapshot_frequency_in_minutes!: number
		id?:                                                   string

		// The name of the replication policy.
		name!: string

		// The duration in minutes for which the recovery points need to be stored.
		recovery_point_retention_in_minutes!: number

		// The name of the vault that should be updated.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
