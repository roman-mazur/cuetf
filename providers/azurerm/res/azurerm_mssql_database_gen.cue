package res

import "list"

azurerm_mssql_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_database")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		import?:   matchN(1, [#import, list.MaxItems(1) & [...#import]])
		long_term_retention_policy?: matchN(1, [
			#long_term_retention_policy,
			list.MaxItems(1) & [...#long_term_retention_policy],
		])
		short_term_retention_policy?: matchN(1, [
			#short_term_retention_policy,
			list.MaxItems(1) & [...#short_term_retention_policy],
		])
		threat_detection_policy?: matchN(1, [#threat_detection_policy, list.MaxItems(1) & [...#threat_detection_policy]])
		timeouts?: #timeouts

		// Time in minutes after which database is automatically paused. A value of `-1`
		// means that automatic pause is disabled. This property is only settable for
		// Serverless databases.
		auto_pause_delay_in_minutes?: number

		// The collation of the database.
		collation?: string

		// The create mode of the database. Mutually exclusive with `import`.
		create_mode?: string

		// The ID of the source database from which to create the new database. This
		// should only be used for databases with `create_mode` values that use another
		// database as reference.
		creation_source_database_id?: string

		// The ID of the elastic pool containing this database.
		elastic_pool_id?: string

		// The type of enclave to be used by the elastic pool. When `enclave_type` is
		// not specified (e.g., the default) enclaves are not enabled on the database.
		// Once enabled (e.g., by specifying `Default` or `VBS`) removing the
		// `enclave_type` field from the configuration file will force the creation of
		// a new resource.
		enclave_type?: string

		// A boolean that specifies if the Geo Backup Policy is enabled.
		geo_backup_enabled?: bool
		id?:                 string

		// A boolean that specifies if this is a ledger database.
		ledger_enabled?: bool

		// The license type applied to this database.
		license_type?: string

		// The name of the Public Maintenance Configuration window to apply to the database.
		maintenance_configuration_name?: string

		// The max size of the database in gigabytes.
		max_size_gb?: number

		// Minimal capacity that database will always have allocated, if not paused.
		// This property is only settable for Serverless databases.
		min_capacity?: number

		// The name of the MS SQL Database.
		name!: string

		// The number of readonly secondary replicas associated with the database to
		// which readonly application intent connections may be routed. This property
		// is only settable for Hyperscale edition databases.
		read_replica_count?: number

		// If enabled, connections that have application intent set to readonly in their
		// connection string may be routed to a readonly secondary replica. This
		// property is only settable for Premium and Business Critical databases.
		read_scale?: bool

		// The ID of the database to be recovered. This property is only applicable when
		// the `create_mode` is `Recovery`.
		recover_database_id?: string

		// The ID of the Recovery Services Recovery Point ID to be restored. This
		// property is only applicable when the `create_mode` is `Recovery`.
		recovery_point_id?: string

		// The ID of the database to be restored. This property is only applicable when
		// the `create_mode` is `Restore`.
		restore_dropped_database_id?: string

		// The ID of the long term retention backup to be restored. This property is
		// only applicable when the `create_mode` is `RestoreLongTermRetentionBackup`.
		restore_long_term_retention_backup_id?: string

		// The point in time (ISO8601 format) of the source database that will be
		// restored to create the new database. This property is only settable for
		// `create_mode`= `PointInTimeRestore` databases.
		restore_point_in_time?: string

		// The name of the sample schema to apply when creating this database.
		sample_name?: string

		// How the replica of this database is made.
		secondary_type?: string

		// The ID of the MS SQL Server on which to create the database.
		server_id!: string

		// The name of the SKU used by the database. For example, `GP_S_Gen5_2`,
		// `HS_Gen4_1`, `BC_Gen5_2`, `ElasticPool`, `Basic`, `S0`, `P2`, `DW100c`,
		// `DS100`.
		sku_name?: string

		// The Storage Account type used to store backups for this database.
		storage_account_type?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// If set to true, Transparent Data Encryption will be enabled on the database.
		transparent_data_encryption_enabled?: bool

		// Boolean flag to specify whether TDE automatically rotates the encryption Key to latest version.
		transparent_data_encryption_key_automatic_rotation_enabled?: bool

		// The fully versioned `Key Vault` `Key` URL (e.g.
		// `'https://<YourVaultName>.vault.azure.net/keys/<YourKeyName>/<YourKeyVersion>`)
		// to be used as the `Customer Managed Key` (CMK/BYOK) for the `Transparent
		// Data Encryption` (TDE) layer.
		transparent_data_encryption_key_vault_key_id?: string

		// Whether this database is zone redundant, which means the replicas of this
		// database will be spread across multiple Availability Zones. This property is
		// only settable for Premium and Business Critical databases.
		zone_redundant?: bool
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#import: close({
		// The name of the SQL administrator.
		administrator_login!: string

		// The password of the SQL administrator.
		administrator_login_password!: string

		// The type of authentication used to access the server.
		authentication_type!: string

		// The resource ID for the Storage Account used to store BACPAC file. If set,
		// Private Endpoint connection will be created for the Storage Account. Must
		// match Storage Account used for storage_uri parameter.
		storage_account_id?: string

		// The access key for the Storage Account.
		storage_key!: string

		// The type of access key for the Storage Account.
		storage_key_type!: string

		// The blob URI of the .bacpac file.
		storage_uri!: string
	})

	#long_term_retention_policy: close({
		// The monthly retention policy for an LTR backup in an ISO 8601 format.
		monthly_retention?: string

		// The week of year to take the yearly backup. Value has to be between `1` and `52`.
		week_of_year?: number

		// The weekly retention policy for an LTR backup in an ISO 8601 format.
		weekly_retention?: string

		// The yearly retention policy for an LTR backup in an ISO 8601 format.
		yearly_retention?: string
	})

	#short_term_retention_policy: close({
		// The hours between each differential backup. This is only applicable to live
		// databases but not dropped databases. Value has to be `12` or `24`.
		backup_interval_in_hours?: number

		// Point In Time Restore configuration. Value has to be between `1` and `35`.
		retention_days!: number
	})

	#threat_detection_policy: close({
		// A list of alerts which should be disabled.
		disabled_alerts?: [...string]

		// Whether the account administrators should receive an email when this alert is triggered.
		email_account_admins_enabled?: bool

		// A list of email addresses which alerts should be sent to.
		email_addresses?: [...string]

		// The number of days to keep in the Threat Detection audit logs.
		retention_days?: number

		// The State of the Policy.
		state?: string

		// The identifier key of the Threat Detection audit Storage Account.
		storage_account_access_key?: string

		// The blob storage endpoint (e.g. <https://example.blob.core.windows.net>).
		// This blob storage will hold all Threat Detection audit logs.
		storage_endpoint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
