package data

azurerm_mssql_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_mssql_database")
	close({
		timeouts?: #timeouts

		// The collation of the database.
		collation?: string

		// The ID of the elastic pool containing this database.
		elastic_pool_id?: string

		// The type of enclave being used by the database.
		enclave_type?: string
		id?:           string

		// The license type to apply for this database.
		license_type?: string
		identity?: [...close({
			identity_ids?: [...string]
			type?:         string
		})]

		// The max size of the database in gigabytes.
		max_size_gb?: number

		// The name of the MS SQL Database.
		name!: string

		// The number of readonly secondary replicas associated with the database to
		// which readonly application intent connections may be routed.
		read_replica_count?: number

		// If enabled, connections that have application intent set to readonly in their
		// connection string may be routed to a readonly secondary replica.
		read_scale?: bool

		// The ID of the MS SQL Server on which to read the database.
		server_id!: string

		// The name of the SKU of the database.
		sku_name?: string

		// The Storage Account type used to store backups for this database.
		storage_account_type?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Whether Transparent Data Encryption is enabled.
		transparent_data_encryption_enabled?: bool

		// Whether TDE automatically rotates the encryption Key to latest version.
		transparent_data_encryption_key_automatic_rotation_enabled?: bool

		// The Key Vault Key URI to be used as the `Customer Managed Key` (CMK/BYOK) for
		// the `Transparent Data Encryption` (TDE) layer.
		transparent_data_encryption_key_vault_key_id?: string

		// Whether this database is zone redundant, which means the replicas of this
		// database will be spread across multiple Availability Zones.
		zone_redundant?: bool
	})

	#timeouts: close({read?: string})
}
