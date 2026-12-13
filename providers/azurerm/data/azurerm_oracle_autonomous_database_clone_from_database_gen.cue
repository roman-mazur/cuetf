package data

azurerm_oracle_autonomous_database_clone_from_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_autonomous_database_clone_from_database")
	close({
		timeouts?: #timeouts

		// The current amount of storage in use for user and system data, in terabytes (TB).
		actual_used_data_storage_size_in_tb?: number

		// The amount of storage currently allocated for the database tables and billed
		// for, rounded up. When auto-scaling is not enabled, this value is equal to
		// the `data_storage_size_in_tb` value. You can compare this value to the
		// `actual_used_data_storage_size_in_tb` value to determine if a manual shrink
		// operation is appropriate for your allocated storage.
		allocated_storage_size_in_tb?: number

		// A list of IP addresses on the access control list.
		allowed_ip_addresses?: [...string]

		// Whether auto scaling is enabled for the Autonomous Database CPU core count.
		auto_scaling_enabled?: bool

		// Whether auto scaling is enabled for the Autonomous Database storage.
		auto_scaling_for_storage_enabled?: bool

		// A list of Oracle Database versions available for a database upgrade. If there
		// are no version upgrades available, this list is empty.
		available_upgrade_versions?: [...string]

		// The backup retention period in days.
		backup_retention_period_in_days?: number

		// The character set for the autonomous database.
		character_set?: string

		// The compute amount (CPUs) available to the database.
		compute_count?: number

		// The compute model of the Autonomous Database.
		compute_model?: string

		// The connection string used to connect to the Autonomous Database.
		connection_strings?: [...string]

		// The number of CPU cores to be made available to the database. When the ECPU
		// is selected, the value for cpuCoreCount is 0.
		cpu_core_count?: number

		// A list of Customer's contact email addresses.
		customer_contacts?: [...string]

		// The quantity of data in the database, in gigabytes.
		data_storage_size_in_gb?: number

		// The maximum storage that can be allocated for the database, in terabytes.
		data_storage_size_in_tb?: number

		// The Oracle Database version for Autonomous Database.
		database_version?: string

		// The Autonomous Database workload type.
		database_workload?: string

		// The display name for the Autonomous Database.
		display_name?: string

		// The number of seconds of data loss for a Data Guard failover.
		failed_data_recovery_in_seconds?: number
		id?:                              string

		// The area assigned to In-Memory tables in Autonomous Database.
		in_memory_area_in_gb?: number

		// The Oracle license model that applied to the Oracle Autonomous Database.
		license_model?: string

		// Information about the current lifecycle state.
		lifecycle_details?: string

		// The current state of the backup.
		lifecycle_state?: string

		// Parameter that allows users to select an acceptable maximum data loss limit
		// in seconds, up to which Automatic Failover will be triggered when necessary
		// for a Local Autonomous Data Guard.
		local_adg_auto_failover_max_data_loss_limit_in_seconds?: number

		// Whether the Autonomous Database has local (in-region) Data Guard enabled. Not
		// applicable to cross-region Autonomous Data Guard associations, or to
		// Autonomous Databases using dedicated Exadata infrastructure or Exadata
		// Cloud@Customer infrastructure.
		local_data_guard_enabled?: bool

		// The Azure Region in which the resource exists.
		location?: string

		// The amount of memory in gigabytes per ECPU or OCPU.
		memory_per_oracle_compute_unit_in_gb?: number
		long_term_backup_schedule?: [...close({
			enabled?:                  bool
			repeat_cadence?:           string
			retention_period_in_days?: number
			time_of_backup_in_utc?:    string
		})]

		// Whether the Autonomous Database requires mTLS connections.
		mtls_connection_required?: bool

		// The name of this autonomous database clone from database.
		name!: string

		// The national character set for the autonomous database.
		national_character_set?: string

		// The URL of the resource in the OCI console.
		oci_url?: string

		// The
		// [OCID](https://docs.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of the autonomous database.
		ocid?:                            string
		next_long_term_backup_timestamp?: string

		// The list of
		// [OCIDs](https://docs.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of standby databases located in Autonomous Data Guard remote regions that
		// are associated with the source database. For Autonomous Database Serverless
		// instances, standby databases located in the same region as the source
		// primary database do not have OCIDs.
		peer_database_ids?: [...string]

		// Whether the Autonomous Database version is a preview version.
		preview?: bool

		// Whether the Autonomous Database version is a preview version with service terms accepted.
		preview_version_with_service_terms_accepted?: bool

		// The Private Endpoint IP address for the resource.
		private_endpoint_ip?: string

		// The Private Endpoint label for the resource.
		private_endpoint_label?: string

		// The Private Endpoint for the resource.
		private_endpoint_url?: string

		// An array of CPU values that an Autonomous Database can be scaled to.
		provisionable_cpus?: [...number]

		// Whether reconnect clone is enabled.
		reconnect_clone_enabled?: bool

		// Whether the clone is a refreshable clone.
		refreshable_clone?: bool

		// The current refreshable status of the clone.
		refreshable_status?: string

		// Whether the Autonomous Database has Cross Region Data Guard enabled. Not
		// applicable to Autonomous Databases using dedicated Exadata infrastructure or
		// Exadata Cloud@Customer infrastructure.
		remote_data_guard_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The URL of the Service Console for the Autonomous Database.
		service_console_url?: string

		// The ID of the source Autonomous Database from which this clone was created.
		source_autonomous_database_id?: string

		// The URL of the SQL web developer portal.
		sql_web_developer_url?: string

		// The ID to an Azure Resource Manager subnet the resource is associated with.
		subnet_id?: string

		// The list of regions that support the creation of an Autonomous Database clone
		// or an Autonomous Data Guard standby database.
		supported_regions_to_clone_to?: [...string]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The timestamp the Autonomous Database was created.
		time_created_in_utc?: string

		// The timestamp the Autonomous Data Guard role was switched for the Autonomous
		// Database. For databases that have standbys in both the primary Data Guard
		// region and a remote Data Guard standby region, this is the latest timestamp
		// of either the database using the "primary" role in the primary Data Guard
		// region, or database located in the remote Data Guard standby region.
		time_data_guard_role_changed_in_utc?: string

		// The timestamp the Always Free database will be automatically deleted because
		// of inactivity. If the database is in the STOPPED state and without activity
		// until this time, it will be deleted.
		time_deletion_of_free_autonomous_database_in_utc?: string

		// The timestamp that Autonomous Data Guard was enabled for an Autonomous
		// Database where the standby was provisioned in the same region as the primary
		// database.
		time_local_data_guard_enabled_in_utc?: string

		// The timestamp when maintenance will begin.
		time_maintenance_begin_in_utc?: string

		// The timestamp when maintenance will end.
		time_maintenance_end_in_utc?: string

		// The timestamp of the last failover operation.
		time_of_last_failover_in_utc?: string

		// The timestamp when the last refresh happened.
		time_of_last_refresh_in_utc?: string

		// The refresh point timestamp (UTC). The refresh point is the time to which the
		// database was most recently refreshed. Data created after the refresh point
		// is not included in the refresh.
		time_of_last_refresh_point_in_utc?: string

		// The timestamp of the last switchover operation for the Autonomous Database.
		time_of_last_switchover_in_utc?: string

		// The timestamp the Always Free database will be stopped because of inactivity.
		// If this time is reached without any database activity, the database will
		// automatically be put into the STOPPED state.
		time_reclamation_of_free_autonomous_database_in_utc?: string

		// The time until reconnect clone is enabled.
		time_until_reconnect_in_utc?: string

		// The storage space consumed by Autonomous Database in gigabytes.
		used_data_storage_size_in_gb?: number

		// The amount of storage that has been used, in terabytes.
		used_data_storage_size_in_tb?: number

		// The ID to an Azure Resource Manager Virtual Network resource.
		virtual_network_id?: string
	})

	#timeouts: close({read?: string})
}
