package data

azurerm_oracle_autonomous_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_autonomous_database")
	close({
		timeouts?: #timeouts

		// The current amount of storage in use for user and system data, in terabytes (TB).
		actual_used_data_storage_size_in_tbs?: number

		// The amount of storage currently allocated for the database tables and billed
		// for, rounded up. When auto-scaling is not enabled, this value is equal to
		// the `dataStorageSizeInTBs` value. You can compare this value to the
		// `actualUsedDataStorageSizeInTBs` value to determine if a manual shrink
		// operation is appropriate for your allocated storage.
		allocated_storage_size_in_tbs?: number

		// The client IP access control list (ACL). This feature is available for
		// [Autonomous Database
		// Serverless](https://docs.oracle.com/en/cloud/paas/autonomous-database/index.html)
		// and on Exadata Cloud@Customer. Only clients connecting from an IP address
		// included in the ACL may access the Autonomous Database instance. If
		// `arePrimaryWhitelistedIpsUsed` is `TRUE` then Autonomous Database uses this
		// primary's IP access control list (ACL) for the disaster recovery peer called
		// `standbywhitelistedips`.
		allowed_ips?: [...number]

		// Whether auto scaling is enabled for the Autonomous Database CPU core count.
		auto_scaling_enabled?: bool

		// Whether auto scaling is enabled for the Autonomous Database storage.
		auto_scaling_for_storage_enabled?: bool

		// The database [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm).
		autonomous_database_id?: string

		// List of Oracle Database versions available for a database upgrade. If there
		// are no version upgrades available, this list is empty.
		available_upgrade_versions?: [...string]

		// Retention period, in days, for backups.
		backup_retention_period_in_days?: number

		// The character set for the autonomous database.
		character_set?: string

		// The compute amount (CPUs) available to the database.
		compute_count?: number

		// The number of CPU cores to be made available to the database. When the ECPU
		// is selected, the value for cpuCoreCount is 0. For Autonomous Database on
		// Dedicated Exadata infrastructure, the maximum number of cores is determined
		// by the infrastructure shape. See [Characteristics of Infrastructure
		// Shapes](https://docs.oracle.com/en/cloud/paas/autonomous-database/dedicated/adbaa/characteristics-of-infrastructure-shapes.html)
		// for shape details.
		cpu_core_count?: number

		// The quantity of data in the database, in gigabytes.
		data_storage_size_in_gbs?: number

		// The maximum storage that can be allocated for the database, in terabytes.
		data_storage_size_in_tbs?: number

		// The DB node storage size, in gigabytes.
		db_node_storage_size_in_gbs?: number

		// A valid Oracle Database version for Autonomous Database.
		db_version?: string

		// The user-friendly name for the Autonomous Database. The name does not have to be unique.
		display_name?: string

		// The number of seconds of data loss for a Data Guard failover.
		failed_data_recovery_in_seconds?: number
		id?:                              string

		// The area assigned to In-Memory tables in Autonomous Database.
		in_memory_area_in_gbs?: number

		// Information about the current lifecycle state.
		lifecycle_details?: string

		// Parameter that allows users to select an acceptable maximum data loss limit
		// in seconds, up to which Automatic Failover will be triggered when necessary
		// for a Local Autonomous Data Guard.
		local_adg_auto_failover_max_data_loss_limit?: number

		// Whether the Autonomous Database has local (in-region) Data Guard enabled. Not
		// applicable to cross-region Autonomous Data Guard associations, or to
		// Autonomous Databases using dedicated Exadata infrastructure or Exadata
		// Cloud@Customer infrastructure.
		local_data_guard_enabled?: bool

		// The Azure Region in which the resource exists.
		location?: string

		// The amount of memory (in GBs) enabled per ECPU or OCPU.
		memory_per_oracle_compute_unit_in_gbs?: number
		long_term_backup_schedule?: [...close({
			enabled?:                  bool
			repeat_cadence?:           string
			retention_period_in_days?: number
			time_of_backup?:           string
		})]

		// Whether the Autonomous Database requires mTLS connections.
		mtls_connection_required?: bool

		// The name of this Autonomous Database.
		name!: string

		// The national character set for the autonomous database.
		national_character_set?: string

		// The date and time when the next long-term backup would be created.
		next_long_term_backup_time_stamp?: string

		// The URL of the resource in the OCI console.
		oci_url?: string

		// The
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// of the autonomous database.
		ocid?: string

		// The list of
		// [OCIDs](https://docs.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of standby databases located in Autonomous Data Guard remote regions that
		// are associated with the source database. For Autonomous Database Serverless
		// instances, standby databases located in the same region as the source
		// primary database do not have OCIDs.
		peer_db_ids?: [...string]

		// Whether the Autonomous Database version is a preview version.
		preview?:    bool
		peer_db_id?: string

		// Whether the Autonomous Database version is a preview version with service terms accepted.
		preview_version_with_service_terms_accepted?: bool

		// The Private Endpoint for the resource.
		private_endpoint?: string

		// The Private Endpoint IP address for the resource.
		private_endpoint_ip?: string

		// The Private Endpoint label for the resource.
		private_endpoint_label?: string

		// An array of CPU values that an Autonomous Database can be scaled to.
		provisionable_cpus?: [...number]

		// Whether the Autonomous Database has Cross Region Data Guard enabled. Not
		// applicable to Autonomous Databases using dedicated Exadata infrastructure or
		// Exadata Cloud@Customer infrastructure.
		remote_data_guard_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The URL of the Service Console for the Autonomous Database.
		service_console_url?: string

		// The URL of the SQL web developer.
		sql_web_developer_url?: string

		// The
		// [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm)
		// of the subnet the resource is associated with.
		subnet_id?: string

		// The list of regions that support the creation of an Autonomous Database clone
		// or an Autonomous Data Guard standby database.
		supported_regions_to_clone_to?: [...string]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The date and time the Autonomous Database was created.
		time_created?: string

		// The date and time the Autonomous Data Guard role was switched for the
		// Autonomous Database. For databases that have standbys in both the primary
		// Data Guard region and a remote Data Guard standby region, this is the latest
		// timestamp of either the database using the "primary" role in the primary
		// Data Guard region, or database located in the remote Data Guard standby
		// region.
		time_data_guard_role_changed?: string

		// The date and time the Always Free database will be automatically deleted
		// because of inactivity. If the database is in the STOPPED state and without
		// activity until this time, it will be deleted.
		time_deletion_of_free_autonomous_database?: string

		// The date and time that Autonomous Data Guard was enabled for an Autonomous
		// Database where the standby was provisioned in the same region as the primary
		// database.
		time_local_data_guard_enabled_on?: string

		// The date and time when maintenance will begin.
		time_maintenance_begin?: string

		// The date and time when maintenance will end.
		time_maintenance_end?: string

		// The timestamp of the last failover operation.
		time_of_last_failover?: string

		// The date and time when last refresh happened.
		time_of_last_refresh?: string

		// The refresh point timestamp (UTC). The refresh point is the time to which the
		// database was most recently refreshed. Data created after the refresh point
		// is not included in the refresh.
		time_of_last_refresh_point?: string

		// The timestamp of the last switchover operation for the Autonomous Database.
		time_of_last_switchover?: string

		// The date and time the Always Free database will be stopped because of
		// inactivity. If this time is reached without any database activity, the
		// database will automatically be put into the STOPPED state.
		time_reclamation_of_free_autonomous_database?: string

		// The storage space consumed by Autonomous Database in GBs.
		used_data_storage_size_in_gbs?: number

		// The amount of storage that has been used, in terabytes.
		used_data_storage_size_in_tbs?: number

		// The ID to an Azure Resource Manager VNet resource.
		virtual_network_id?: string
	})

	#timeouts: close({read?: string})
}
