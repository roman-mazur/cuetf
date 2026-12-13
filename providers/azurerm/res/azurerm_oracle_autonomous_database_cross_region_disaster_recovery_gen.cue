package res

azurerm_oracle_autonomous_database_cross_region_disaster_recovery: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_autonomous_database_cross_region_disaster_recovery")
	close({
		timeouts?: #timeouts

		// Whether auto-scaling is enabled for the Autonomous Database CPU core count.
		auto_scaling_enabled?: bool

		// Whether auto-scaling is enabled for the Autonomous Database storage.
		auto_scaling_for_storage_enabled?: bool

		// The backup retention period in days.
		backup_retention_period_in_days?: number

		// The character set for the Autonomous Database.
		character_set?: string

		// The compute amount available to the database.
		compute_count?: number

		// The compute model of the Autonomous Database.
		compute_model?: string

		// A list of customer contact email addresses.
		customer_contacts?: [...string]

		// The maximum storage that can be allocated for the database in terabytes.
		data_storage_size_in_tb?: number

		// The Oracle Database version for the Autonomous Database.
		database_version?: string

		// The Autonomous Database workload type.
		database_workload?: string

		// The user-friendly name for the Autonomous Database.
		display_name!: string
		id?:           string

		// The Oracle license model that applies to the Autonomous Database.
		license_model?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether the Autonomous Database requires mTLS connections.
		mtls_connection_required?: bool

		// The name for this Cross Region Disaster Recovery Autonomous Database.
		name!: string

		// The national character set for the Autonomous Database.
		national_character_set?: string

		// Type of recovery.
		remote_disaster_recovery_type?: string

		// If true, 7 days of backups are replicated across regions.
		replicate_automatic_backups_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the source (primary) Autonomous Database.
		source_autonomous_database_id!: string

		// The ID of the subnet in the target region.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
