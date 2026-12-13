package res

import "list"

azurerm_mysql_flexible_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mysql_flexible_server")
	close({
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		high_availability?:    matchN(1, [#high_availability, list.MaxItems(1) & [...#high_availability]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		maintenance_window?:   matchN(1, [#maintenance_window, list.MaxItems(1) & [...#maintenance_window]])
		storage?:              matchN(1, [#storage, list.MaxItems(1) & [...#storage]])
		timeouts?:             #timeouts

		// The Administrator login for the MySQL Flexible Server.
		administrator_login?: string

		// The Password associated with the `administrator_login` for the MySQL Flexible Server.
		administrator_password?: string

		// The Password associated with the `administrator_login` for the MySQL Flexible Server.
		administrator_password_wo?: string

		// An integer value used to trigger an update for `administrator_password_wo`.
		// This property should be incremented when updating
		// `administrator_password_wo`.
		administrator_password_wo_version?: number

		// The backup retention days for the MySQL Flexible Server.
		backup_retention_days?: number

		// The creation mode which can be used to restore or replicate existing servers.
		create_mode?: string

		// The ID of the Virtual Network subnet to create the MySQL Flexible Server.
		delegated_subnet_id?: string

		// The fully qualified domain name of the MySQL Flexible Server.
		fqdn?: string

		// Whether geo redundant backup should be enabled.
		geo_redundant_backup_enabled?: bool
		id?:                           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this MySQL Flexible Server.
		name!: string

		// The point in time to restore from the `source_server_id` when `create_mode`
		// is `PointInTimeRestore`.
		point_in_time_restore_time_in_utc?: string

		// The ID of the private DNS zone to create the MySQL Flexible Server.
		private_dns_zone_id?: string

		// Whether approved public traffic is allowed through the firewall to this server.
		public_network_access?: string

		// The maximum number of replicas that a primary MySQL Flexible Server can have.
		replica_capacity?: number

		// The replication role.
		replication_role?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU Name for the MySQL Flexible Server.
		sku_name?: string

		// The resource ID of the source MySQL Flexible Server to be restored.
		source_server_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The version of the MySQL Flexible Server to use.
		version?: string

		// The availability zone to deploy to.
		zone?: string
	})

	#customer_managed_key: close({
		// The ID of the geo backup Key Vault Key. It can't cross region and need
		// Customer Managed Key in same region as geo backup.
		geo_backup_key_vault_key_id?: string

		// The geo backup user Managed Identity ID for a Customer Managed Key. It can't
		// cross region and need identity in same region as geo backup.
		geo_backup_user_assigned_identity_id?: string

		// The ID of the Key Vault Key.
		key_vault_key_id?: string

		// The primary user Managed Identity ID for a Customer Managed Key.
		primary_user_assigned_identity_id?: string
	})

	#high_availability: close({
		// The high availability mode for the MySQL Flexible Server.
		mode!: string

		// The availability zone to deploy to.
		standby_availability_zone?: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#maintenance_window: close({
		// The day of week for maintenance window.
		day_of_week?: number

		// The start hour for maintenance window.
		start_hour?: number

		// The start minute for maintenance window.
		start_minute?: number
	})

	#storage: close({
		// Whether Storage Auto Grow should be enabled.
		auto_grow_enabled?: bool

		// Whether IOPS should be scaled automatically. If `true`, `iops` can not be set.
		io_scaling_enabled?: bool

		// The storage IOPS for the MySQL Flexible Server.
		iops?: number

		// Whether Storage Log On Disk should be enabled.
		log_on_disk_enabled?: bool

		// The max storage allowed for the MySQL Flexible Server.
		size_gb?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
