package data

azurerm_mssql_elasticpool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_mssql_elasticpool")
	close({
		timeouts?: #timeouts

		// The type of enclave being used by the elastic pool.
		enclave_type?: string

		// The number of high availability replicas for the elastic pool.
		high_availability_replica_count?: number
		id?:                              string

		// The license type to apply for this elastic pool.
		license_type?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The max data size of the elastic pool in bytes.
		max_size_bytes?: number

		// The max data size of the elastic pool in gigabytes.
		max_size_gb?: number

		// The name of the elastic pool.
		name!: string

		// The maximum capacity any one database can consume.
		per_db_max_capacity?: number

		// The minimum capacity all databases are guaranteed.
		per_db_min_capacity?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The name of the SQL Server which contains the elastic pool.
		server_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		sku?: [...close({
			capacity?: number
			family?:   string
			name?:     string
			tier?:     string
		})]

		// Whether this elastic pool is zone redundant.
		zone_redundant?: bool
	})

	#timeouts: close({read?: string})
}
