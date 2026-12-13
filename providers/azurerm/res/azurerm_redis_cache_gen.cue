package res

import "list"

azurerm_redis_cache: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_redis_cache")
	close({
		identity?:            matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		patch_schedule?:      matchN(1, [#patch_schedule, [...#patch_schedule]])
		redis_configuration?: matchN(1, [#redis_configuration, list.MaxItems(1) & [...#redis_configuration]])
		timeouts?:            #timeouts

		// Whether access key authentication is enabled.
		// `active_directory_authentication_enabled` must be set to `true` to disable
		// access key authentication.
		access_keys_authentication_enabled?: bool

		// The size of the Redis Cache to deploy.
		capacity!: number

		// The SKU family/pricing group to use.
		family!: string

		// The Hostname of the Redis Instance.
		hostname?: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The minimum TLS version.
		minimum_tls_version?: string

		// The name of the Redis instance.
		name!: string

		// Enable the non-SSL port (6379) - disabled by default.
		non_ssl_port_enabled?: bool

		// The non-SSL Port of the Redis Instance.
		port?: number

		// The Primary Access Key for the Redis Instance.
		primary_access_key?: string

		// The primary connection string of the Redis Instance.
		primary_connection_string?: string

		// The Static IP Address to assign to the Redis Cache when hosted inside the
		// Virtual Network. This argument implies the use of `subnet_id`.
		private_static_ip_address?: string

		// Whether public network access is allowed for this Redis Cache. `true` means
		// this resource could be accessed by both public and Private Endpoint. `false`
		// means only Private Endpoint access is allowed.
		public_network_access_enabled?: bool

		// Redis version. Only major version needed.
		redis_version?: string

		// Amount of replicas to create per master for this Redis Cache.
		replicas_per_master?: number

		// Amount of replicas to create per primary for this Redis Cache. If both
		// `replicas_per_primary` and `replicas_per_master` are set, they need to be
		// equal.
		replicas_per_primary?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Secondary Access Key for the Redis Instance.
		secondary_access_key?: string

		// The secondary connection string of the Redis Instance.
		secondary_connection_string?: string

		// *Only available when using the Premium SKU* The number of Shards to create on the Redis Cluster.
		shard_count?: number

		// The SKU of Redis to use.
		sku_name!: string

		// The SSL Port of the Redis Instance.
		ssl_port?: number

		// *Only available when using the Premium SKU* The ID of the Subnet within which
		// the Redis Cache should be deployed. This Subnet must only contain Azure
		// Cache for Redis instances without any other type of resources.
		subnet_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A mapping of tenant settings to assign to the resource.
		tenant_settings?: [string]: string

		// A set of availability zones to deploy to.
		zones?: [...string]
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

	#patch_schedule: close({
		// The Weekday name.
		day_of_week!: string

		// The ISO 8601 timespan which specifies the amount of time the Redis Cache can be updated.
		maintenance_window?: string

		// The Start Hour for maintenance in UTC.
		start_hour_utc?: number
	})

	#redis_configuration: close({
		// Enable Microsoft Entra (AAD) authentication.
		active_directory_authentication_enabled?: bool

		// Enable or disable AOF persistence for this Redis Cache.
		aof_backup_enabled?: bool

		// First Storage Account connection string for AOF persistence.
		aof_storage_connection_string_0?: string

		// Second Storage Account connection string for AOF persistence.
		aof_storage_connection_string_1?: string

		// If set to `false`, the Redis instance will be accessible without authentication.
		authentication_enabled?: bool

		// Preferred auth method to communicate to Storage Account used for data persistence.
		data_persistence_authentication_method?: string

		// Returns the max number of connected clients at the same time.
		maxclients?: number

		// Value in megabytes reserved to accommodate for memory fragmentation.
		maxfragmentationmemory_reserved?: number

		// The max-memory delta for this Redis instance.
		maxmemory_delta?: number

		// How Redis will select what to remove when `maxmemory` is reached.
		maxmemory_policy?: string

		// Value in megabytes reserved for non-cache usage e.g. failover.
		maxmemory_reserved?: number

		// Keyspace notifications allows clients to subscribe to Pub/Sub channels to
		// receive events affecting the Redis data set in some way.
		// [Reference](https://redis.io/topics/notifications#configuration).
		notify_keyspace_events?: string

		// Whether Backup is Enabled. Only supported on Premium SKUs.
		rdb_backup_enabled?: bool

		// The Backup Frequency in Minutes. Only supported on Premium SKUs.
		rdb_backup_frequency?: number

		// The maximum number of snapshots to create as a backup. Only supported for Premium SKUs.
		rdb_backup_max_snapshot_count?: number

		// The Connection String to the Storage Account. Only supported for Premium
		// SKUs. In the format:
		// `DefaultEndpointsProtocol=https;BlobEndpoint=${azurerm_storage_account.example.primary_blob_endpoint};AccountName=${azurerm_storage_account.example.name};AccountKey=${azurerm_storage_account.example.primary_access_key}`.
		rdb_storage_connection_string?: string

		// The ID of the Subscription containing the Storage Account.
		storage_account_subscription_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
