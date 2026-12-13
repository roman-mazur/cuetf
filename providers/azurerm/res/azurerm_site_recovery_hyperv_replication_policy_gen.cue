package res

azurerm_site_recovery_hyperv_replication_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_hyperv_replication_policy")
	close({
		timeouts?: #timeouts

		// The frequency at which to create application consistent recovery points.
		application_consistent_snapshot_frequency_in_hours!: number
		id?:                                                 string

		// The name of the replication policy.
		name!: string

		// The duration in hours for which the recovery points need to be stored.
		recovery_point_retention_in_hours!: number

		// The ID of the vault that should be updated.
		recovery_vault_id!: string

		// How frequently data should be synchronized between source and target locations.
		replication_interval_in_seconds!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
