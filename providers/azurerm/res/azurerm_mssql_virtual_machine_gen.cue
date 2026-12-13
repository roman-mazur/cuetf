package res

import "list"

azurerm_mssql_virtual_machine: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_virtual_machine")
	close({
		assessment?:             matchN(1, [#assessment, list.MaxItems(1) & [...#assessment]])
		auto_backup?:            matchN(1, [#auto_backup, list.MaxItems(1) & [...#auto_backup]])
		auto_patching?:          matchN(1, [#auto_patching, list.MaxItems(1) & [...#auto_patching]])
		key_vault_credential?:   matchN(1, [#key_vault_credential, list.MaxItems(1) & [...#key_vault_credential]])
		sql_instance?:           matchN(1, [#sql_instance, list.MaxItems(1) & [...#sql_instance]])
		storage_configuration?:  matchN(1, [#storage_configuration, list.MaxItems(1) & [...#storage_configuration]])
		timeouts?:               #timeouts
		wsfc_domain_credential?: matchN(1, [#wsfc_domain_credential, list.MaxItems(1) & [...#wsfc_domain_credential]])
		id?:                     string

		// Whether R Services should be enabled.
		r_services_enabled?: bool

		// The SQL Server port.
		sql_connectivity_port?: number

		// The connectivity type used for this SQL Server.
		sql_connectivity_type?: string

		// The SQL Server sysadmin login password.
		sql_connectivity_update_password?: string

		// The SQL Server sysadmin login to create.
		sql_connectivity_update_username?: string

		// The SQL Server license type.
		sql_license_type?: string

		// The ID of the SQL Virtual Machine Group that the SQL Virtual Machine belongs to.
		sql_virtual_machine_group_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Machine.
		virtual_machine_id!: string
	})

	#assessment: close({
		schedule?: matchN(1, [
			_#defs."/$defs/assessment/$defs/schedule",
			list.MaxItems(1) & [..._#defs."/$defs/assessment/$defs/schedule"],
		])

		// Whether Assessment should be enabled.
		enabled?: bool

		// Whether Assessment should be run immediately.
		run_immediately?: bool
	})

	#auto_backup: close({
		manual_schedule?: matchN(1, [
			_#defs."/$defs/auto_backup/$defs/manual_schedule",
			list.MaxItems(1) & [..._#defs."/$defs/auto_backup/$defs/manual_schedule"],
		])

		// Encryption password to use. Setting a password will enable encryption.
		encryption_password?: string

		// Retention period of backups, in days.
		retention_period_in_days!: number

		// Access key for the Storage Account where backups will be kept.
		storage_account_access_key!: string

		// Blob endpoint for the Storage Account where backups will be kept.
		storage_blob_endpoint!: string

		// Include or exclude system databases from auto backup.
		system_databases_backup_enabled?: bool
	})

	#auto_patching: close({
		// The day of week to apply the patch on.
		day_of_week!: string

		// The size of the Maintenance Window in minutes.
		maintenance_window_duration_in_minutes!: number

		// The Hour, in the Virtual Machine Time-Zone when the patching maintenance window should begin.
		maintenance_window_starting_hour!: number
	})

	#key_vault_credential: close({
		// The Azure Key Vault URL.
		key_vault_url!: string

		// The credential name.
		name!: string

		// The Service Principal name to access Key Vault.
		service_principal_name!: string

		// The Service Principal name secret to access Key Vault.
		service_principal_secret!: string
	})

	#sql_instance: close({
		// Whether the SQL Server is optimized for adhoc workloads.
		adhoc_workloads_optimization_enabled?: bool

		// Collation of the SQL Server.
		collation?: string

		// Whether Instant File Initialization is enabled for the SQL Server.
		instant_file_initialization_enabled?: bool

		// Whether Lock Pages in Memory is enabled for the SQL Server.
		lock_pages_in_memory_enabled?: bool

		// Maximum Degree of Parallelism of the SQL Server.
		max_dop?: number

		// Maximum amount memory that SQL Server Memory Manager can allocate to the SQL Server process.
		max_server_memory_mb?: number

		// Minimum amount memory that SQL Server Memory Manager can allocate to the SQL Server process.
		min_server_memory_mb?: number
	})

	#storage_configuration: close({
		data_settings?: matchN(1, [
			_#defs."/$defs/storage_configuration/$defs/data_settings",
			list.MaxItems(1) & [..._#defs."/$defs/storage_configuration/$defs/data_settings"],
		])
		log_settings?: matchN(1, [
			_#defs."/$defs/storage_configuration/$defs/log_settings",
			list.MaxItems(1) & [..._#defs."/$defs/storage_configuration/$defs/log_settings"],
		])
		temp_db_settings?: matchN(1, [
			_#defs."/$defs/storage_configuration/$defs/temp_db_settings",
			list.MaxItems(1) & [..._#defs."/$defs/storage_configuration/$defs/temp_db_settings"],
		])

		// The type of disk configuration to apply to the SQL Server.
		disk_type!: string

		// The type of storage workload.
		storage_workload_type!: string

		// Whether to set system databases (except tempDb) location to newly created data storage.
		system_db_on_data_disk_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#wsfc_domain_credential: close({
		// The account password used for creating cluster.
		cluster_bootstrap_account_password!: string

		// The account password used for operating cluster.
		cluster_operator_account_password!: string

		// The account password under which SQL service will run on all participating
		// SQL Virtual Machines in the cluster.
		sql_service_account_password!: string
	})

	_#defs: "/$defs/assessment/$defs/schedule": close({
		// What day of the week the assessment will be run.
		day_of_week!: string

		// How many months between assessment runs.
		monthly_occurrence?: number

		// What time the assessment will be run.
		start_time!: string

		// How many weeks between assessment runs.
		weekly_interval?: number
	})

	_#defs: "/$defs/auto_backup/$defs/manual_schedule": close({
		// A list of days on which backup can take place.
		days_of_week?: [...string]

		// Frequency of full backups.
		full_backup_frequency!: string

		// Start hour of a given day during which full backups can take place.
		full_backup_start_hour!: number

		// Duration of the time window of a given day during which full backups can take place, in hours.
		full_backup_window_in_hours!: number

		// Frequency of log backups, in minutes.
		log_backup_frequency_in_minutes!: number
	})

	_#defs: "/$defs/storage_configuration/$defs/data_settings": close({
		// The SQL Server default path.
		default_file_path!: string

		// A list of Logical Unit Numbers for the disks.
		luns!: [...number]
	})

	_#defs: "/$defs/storage_configuration/$defs/log_settings": close({
		// The SQL Server default path.
		default_file_path!: string

		// A list of Logical Unit Numbers for the disks.
		luns!: [...number]
	})

	_#defs: "/$defs/storage_configuration/$defs/temp_db_settings": close({
		// The SQL Server default file count.
		data_file_count?: number

		// The SQL Server default file size.
		data_file_growth_in_mb?: number

		// The SQL Server default file size.
		data_file_size_mb?: number

		// The SQL Server default path.
		default_file_path!: string

		// The SQL Server default file size.
		log_file_growth_mb?: number

		// The SQL Server default file size.
		log_file_size_mb?: number

		// A list of Logical Unit Numbers for the disks.
		luns!: [...number]
	})
}
