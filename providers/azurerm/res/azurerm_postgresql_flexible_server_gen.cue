package res

import "list"

azurerm_postgresql_flexible_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_postgresql_flexible_server")
	close({
		authentication?:       matchN(1, [#authentication, list.MaxItems(1) & [...#authentication]])
		cluster?:              matchN(1, [#cluster, list.MaxItems(1) & [...#cluster]])
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		high_availability?:    matchN(1, [#high_availability, list.MaxItems(1) & [...#high_availability]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		maintenance_window?:   matchN(1, [#maintenance_window, list.MaxItems(1) & [...#maintenance_window]])
		timeouts?:             #timeouts

		// The Administrator login for the PostgreSQL Flexible Server.
		administrator_login?: string

		// The Password associated with the `administrator_login` for the PostgreSQL Flexible Server.
		administrator_password?: string

		// The Password associated with the `administrator_login` for the PostgreSQL Flexible Server.
		administrator_password_wo?: string

		// An integer value used to trigger an update for `administrator_password_wo`.
		// This property should be incremented when updating
		// `administrator_password_wo`.
		administrator_password_wo_version?: number

		// Whether the storage auto grow for PostgreSQL Flexible Server is enabled.
		auto_grow_enabled?: bool

		// The backup retention days for the PostgreSQL Flexible Server.
		backup_retention_days?: number

		// The creation mode which can be used to restore or replicate existing servers.
		create_mode?: string

		// The ID of the Virtual Network subnet to create the PostgreSQL Flexible
		// Server. The provided subnet should not have any other resource deployed in
		// it and this subnet will be delegated to the PostgreSQL Flexible Server, if
		// not already delegated.
		delegated_subnet_id?: string

		// The FQDN of the PostgreSQL Flexible Server.
		fqdn?: string

		// Whether Geo-Redundant backup is enabled on the PostgreSQL Flexible Server.
		geo_redundant_backup_enabled?: bool
		id?:                           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this PostgreSQL Flexible Server.
		name!: string

		// The point in time to restore from `source_server_id` when `create_mode` is
		// `GeoRestore`, `PointInTimeRestore`.
		point_in_time_restore_time_in_utc?: string

		// The ID of the private DNS zone to create the PostgreSQL Flexible Server.
		private_dns_zone_id?: string

		// Whether this PostgreSQL Flexible Server is publicly accessible.
		public_network_access_enabled?: bool

		// The replication role for the PostgreSQL Flexible Server.
		replication_role?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU Name for the PostgreSQL Flexible Server. The name of the SKU, follows
		// the `tier` + `name` pattern (e.g. `B_Standard_B1ms`, `B_Standard_B2ats_v2`,
		// `GP_Standard_D2s_v3`, `MO_Standard_E4s_v3`).
		sku_name?: string

		// The resource ID of the source PostgreSQL Flexible Server to be restored.
		source_server_id?: string

		// The maximum IOPS supported for storage.
		storage_iops?: number

		// The max storage allowed for the PostgreSQL Flexible Server.
		storage_mb?: number

		// The maximum throughput supported for storage in MB/s.
		storage_throughput?: number

		// The name of storage performance tier for IOPS of the PostgreSQL Flexible
		// Server. See the `storage_tier` defaults based on `storage_mb` table below.
		storage_tier?: string

		// The type of storage used for the PostgreSQL Flexible Server.
		storage_type?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The version of PostgreSQL Flexible Server to use.
		version?: string

		// The availability zone to deploy to.
		zone?: string
	})

	#authentication: close({
		// Whether Active Directory authentication is allowed to access the PostgreSQL Flexible Server.
		active_directory_auth_enabled?: bool

		// Whether password authentication is allowed to access the PostgreSQL Flexible Server.
		password_auth_enabled?: bool

		// The Tenant ID of the Azure Active Directory which is used by the Active
		// Directory authentication. `active_directory_auth_enabled` must be set to
		// `true`.
		tenant_id?: string
	})

	#cluster: close({
		default_database_name?: string

		// The number of nodes in the cluster.
		size!: number
	})

	#customer_managed_key: close({
		// The versioned/versionless ID of the geo backup Key Vault Key.
		geo_backup_key_vault_key_id?: string

		// The geo backup user Managed Identity ID for a Customer Managed Key.
		geo_backup_user_assigned_identity_id?: string

		// The versioned/versionless ID of the Key Vault Key.
		key_vault_key_id!: string

		// The primary user Managed Identity ID for a Customer Managed Key.
		primary_user_assigned_identity_id?: string
	})

	#high_availability: close({
		// The high availability mode for the PostgreSQL Flexible Server.
		mode!: string

		// The availability zone to deploy to.
		standby_availability_zone?: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#maintenance_window: close({
		// The day of week for maintenance window, where the week starts on a Sunday,
		// i.e. Sunday = `0`, Monday = `1`.
		day_of_week?: number

		// The start hour for maintenance window.
		start_hour?: number

		// The start minute for maintenance window.
		start_minute?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
