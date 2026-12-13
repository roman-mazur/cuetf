package data

azurerm_mysql_flexible_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_mysql_flexible_server")
	close({
		timeouts?: #timeouts

		// The Administrator login of the MySQL Flexible Server.
		administrator_login?: string

		// The backup retention days of the MySQL Flexible Server.
		backup_retention_days?: number

		// The ID of the Virtual Network subnet the MySQL Flexible Server is created in.
		delegated_subnet_id?: string

		// The fully qualified domain name of the MySQL Flexible Server.
		fqdn?: string

		// Whether geo redundant backup is enabled.
		geo_redundant_backup_enabled?: bool
		high_availability?: [...close({
			mode?:                      string
			standby_availability_zone?: string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the MySQL Flexible Server.
		name!: string

		// The ID of the Private DNS zone of the MySQL Flexible Server.
		private_dns_zone_id?: string
		maintenance_window?: [...close({
			day_of_week?:  number
			start_hour?:   number
			start_minute?: number
		})]

		// Whether the public network access is enabled.
		public_network_access_enabled?: bool

		// The maximum number of replicas that a primary MySQL Flexible Server can have.
		replica_capacity?: number

		// The replication role of the MySQL Flexible Server.
		replication_role?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU Name of the MySQL Flexible Server.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The version of the MySQL Flexible Server.
		version?:               string
		restore_point_in_time?: string

		// The availability zone the resource is deployed to.
		zone?: string
		storage?: [...close({
			auto_grow_enabled?:  bool
			io_scaling_enabled?: bool
			iops?:               number
			size_gb?:            number
		})]
	})

	#timeouts: close({read?: string})
}
