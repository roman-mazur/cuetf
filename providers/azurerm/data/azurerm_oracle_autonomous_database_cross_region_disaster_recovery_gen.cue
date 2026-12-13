package data

azurerm_oracle_autonomous_database_cross_region_disaster_recovery: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_autonomous_database_cross_region_disaster_recovery")
	close({
		timeouts?: #timeouts

		// The current amount of storage in use for user and system data in terabytes.
		actual_used_data_storage_size_in_tb?: number

		// The amount of storage currently allocated for the database tables and billed for, rounded up.
		allocated_storage_size_in_tb?: number

		// Whether auto-scaling is enabled for the Autonomous Database CPU core count.
		auto_scaling_enabled?: bool

		// Whether auto-scaling is enabled for the Autonomous Database storage.
		auto_scaling_for_storage_enabled?: bool

		// A list of Oracle Database versions available for a database upgrade.
		available_upgrade_versions?: [...string]

		// The backup retention period in days.
		backup_retention_period_in_days?: number

		// The character set for the Autonomous Database.
		character_set?: string

		// The compute amount available to the database.
		compute_count?: number

		// The number of CPU cores available to the database.
		cpu_core_count?: number

		// A list of customer contact email addresses.
		customer_contacts?: [...string]

		// The quantity of data in the database in gigabytes.
		data_storage_size_in_gb?: number

		// The maximum storage that can be allocated for the database in terabytes.
		data_storage_size_in_tb?: number

		// The database type.
		database_type?: string

		// The Oracle Database version for the Autonomous Database.
		database_version?: string

		// The Autonomous Database workload type.
		database_workload?: string

		// The user-friendly name for the Cross Region Disaster Recovery Autonomous Database.
		display_name?: string

		// The number of seconds of data loss for Data Guard failover.
		failed_data_recovery_in_seconds?: number
		id?:                              string

		// The area assigned to in-memory tables in the Autonomous Database.
		in_memory_area_in_gb?: number

		// The Oracle license model that applies to the Autonomous Database.
		license_model?: string

		// Information about the current lifecycle state.
		lifecycle_details?: string

		// The maximum data loss limit in seconds for local ADG automatic failover.
		local_adg_auto_failover_maximum_data_loss_limit_in_seconds?: number

		// Whether local (in-region) Data Guard is enabled.
		local_data_guard_enabled?: bool

		// The Azure Region in which the resource exists.
		location?: string

		// The amount of memory in gigabytes per ECPU or OCPU.
		memory_per_oracle_compute_unit_in_gb?: number

		// Whether the Autonomous Database requires mTLS connections.
		mtls_connection_required?: bool

		// The name of this Cross Region Disaster Recovery Autonomous Database.
		name!: string

		// The national character set for the Autonomous Database.
		national_character_set?: string

		// The timestamp when the next long-term backup would be created.
		next_long_term_backup_timestamp_in_utc?: string

		// The URL of the resource in the OCI console.
		oci_url?: string

		// The OCID of the Autonomous Database.
		ocid?: string

		// The IDs of standby databases associated with the source database.
		peer_database_ids?: [...string]

		// Whether the Autonomous Database version is a preview version.
		preview?: bool

		// Whether the preview version terms were accepted.
		preview_version_with_service_terms_accepted?: bool

		// The Private Endpoint IP address for the resource.
		private_endpoint_ip?: string

		// The Private Endpoint label for the resource.
		private_endpoint_label?: string

		// The Private Endpoint URL for the resource.
		private_endpoint_url?: string

		// An array of CPU values that an Autonomous Database can be scaled to.
		provisionable_cpus?: [...number]

		// Whether cross-region Data Guard is enabled.
		remote_data_guard_enabled?: bool

		// Type of recovery.
		remote_disaster_recovery_type?: string

		// If true, backups are replicated across regions.
		replicate_automatic_backups_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The URL of the service console.
		service_console_url?: string

		// The ID of the source (primary) Autonomous Database.
		source_autonomous_database_id?: string

		// The Azure Region where the source Autonomous Database is located.
		source_location?: string

		// The OCID of the source Autonomous Database.
		source_ocid?: string

		// The source type used for the Cross Region Disaster Recovery Autonomous Database.
		source_type?: string

		// The URL of SQL Web Developer.
		sql_web_developer_url?: string

		// The ID of the subnet associated with this database.
		subnet_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The date and time the Autonomous Database was created.
		time_created_in_utc?: string

		// The timestamp when the Data Guard role was last switched.
		time_data_guard_role_changed_in_utc?: string

		// The timestamp when an inactive Always Free database is deleted.
		time_deletion_of_free_autonomous_database_in_utc?: string

		// The timestamp when local Data Guard was enabled.
		time_local_data_guard_enabled_in_utc?: string

		// The timestamp when maintenance begins.
		time_maintenance_begin_in_utc?: string

		// The timestamp when maintenance ends.
		time_maintenance_end_in_utc?: string

		// The timestamp of the last failover operation.
		time_of_last_failover_in_utc?: string

		// The timestamp when the last refresh happened.
		time_of_last_refresh_in_utc?: string

		// The refresh point timestamp.
		time_of_last_refresh_point_in_utc?: string

		// The timestamp of the last switchover operation.
		time_of_last_switchover_in_utc?: string

		// The timestamp when an inactive Always Free database is stopped.
		time_reclamation_of_free_autonomous_database_in_utc?: string

		// The amount of used data storage in gigabytes.
		used_data_storage_size_in_gb?: number

		// The amount of used data storage in terabytes.
		used_data_storage_size_in_tb?: number

		// The ID of an Azure Resource Manager Virtual Network resource.
		virtual_network_id?: string
	})

	#timeouts: close({read?: string})
}
