package data

azurerm_postgresql_flexible_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_postgresql_flexible_server")
	close({
		timeouts?: #timeouts

		// The Administrator login for the PostgreSQL Flexible Server.
		administrator_login?: string

		// Whether the storage auto grow for PostgreSQL Flexible Server is enabled.
		auto_grow_enabled?: bool

		// The backup retention days for the PostgreSQL Flexible Server.
		backup_retention_days?: number

		// The ID of the Virtual Network subnet to create the PostgreSQL Flexible Server.
		delegated_subnet_id?: string

		// The FQDN of the PostgreSQL Flexible Server.
		fqdn?: string
		high_availability?: [...close({
			mode?:                      string
			standby_availability_zone?: string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of this PostgreSQL Flexible Server.
		name!: string

		// Whether public network access is enabled.
		public_network_access_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU Name for the PostgreSQL Flexible Server. The name of the SKU, follows
		// the `tier` + `name` pattern (e.g. `B_Standard_B1ms`, `GP_Standard_D2s_v3`,
		// `MO_Standard_E4s_v3`).
		sku_name?: string

		// The max storage allowed for the PostgreSQL Flexible Server.
		storage_mb?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The version of PostgreSQL Flexible Server to use.
		version?: string

		// The availability zone the resource is deployed to.
		zone?: string
	})

	#timeouts: close({read?: string})
}
