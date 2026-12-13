package res

import "list"

azurerm_mssql_elasticpool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_elasticpool")
	close({
		per_database_settings!: matchN(1, [
			#per_database_settings,
			list.MaxItems(1) & list.MinItems(1) & [...#per_database_settings],
		])
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// The type of enclave to be used by the elastic pool. When `enclave_type` is
		// not specified (e.g., the default) enclaves are not enabled on the elastic
		// pool. Once enabled (e.g., by specifying `Default` or `VBS`) removing the
		// `enclave_type` field from the configuration file will force the creation of
		// a new resource.
		enclave_type?: string

		// The number of high availability replicas for the elastic pool.
		high_availability_replica_count?: number
		id?:                              string

		// The license type applied to this database.
		license_type?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Public Maintenance Configuration window to apply to the elastic pool.
		maintenance_configuration_name?: string

		// The max data size of the elastic pool in bytes.
		max_size_bytes?: number

		// The max data size of the elastic pool in gigabytes.
		max_size_gb?: number

		// The name of the elastic pool. This needs to be globally unique.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the SQL Server on which to create the elastic pool.
		server_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether this elastic pool is zone redundant. `tier` needs to be `Premium` for
		// `DTU` based or `BusinessCritical` for `vCore` based `sku`.
		zone_redundant?: bool
	})

	#per_database_settings: close({
		// The maximum capacity any one database can consume.
		max_capacity!: number

		// The minimum capacity all databases are guaranteed.
		min_capacity!: number
	})

	#sku: close({
		// The scale up/out capacity, representing server's compute units. For more
		// information see the documentation for your Elasticpool configuration:
		// [vCore-based](https://learn.microsoft.com/azure/sql-database/sql-database-vcore-resource-limits-elastic-pools)
		// or
		// [DTU-based](https://learn.microsoft.com/azure/sql-database/sql-database-dtu-resource-limits-elastic-pools).
		capacity!: number

		// The `family` of hardware `Gen4`, `Gen5`, `Fsv2`, `MOPRMS`, `PRMS`, or `DC`.
		family?: string

		// The SKU Name for this Elasticpool. The name of the SKU, will be either
		// `vCore` based or `DTU` based. Possible `DTU` based values are `BasicPool`,
		// `StandardPool`, `PremiumPool` while possible `vCore` based values are
		// `GP_Gen4`, `GP_Gen5`, `GP_Fsv2`, `GP_DC`, `BC_Gen4`, `BC_Gen5`, `BC_DC`,
		// `HS_PRMS`, `HS_MOPRMS`, or `HS_Gen5`.
		name!: string

		// The tier of the particular SKU. For more information see the documentation
		// for your Elasticpool configuration:
		// [vCore-based](https://learn.microsoft.com/azure/sql-database/sql-database-vcore-resource-limits-elastic-pools)
		// or
		// [DTU-based](https://learn.microsoft.com/azure/sql-database/sql-database-dtu-resource-limits-elastic-pools).
		tier!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
