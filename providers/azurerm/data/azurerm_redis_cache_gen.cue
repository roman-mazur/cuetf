package data

azurerm_redis_cache: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_redis_cache")
	close({
		timeouts?: #timeouts

		// Whether access key authentication is enabled.
		access_keys_authentication_enabled?: bool

		// The size of the Redis Cache deployed.
		capacity?: number

		// The SKU family/pricing group used.
		family?: string

		// The Hostname of the Redis Instance.
		hostname?: string
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The minimum TLS version.
		minimum_tls_version?: string

		// The name of the Redis Cache.
		name!: string

		// The non-SSL Port of the Redis Instance.
		port?:                 number
		non_ssl_port_enabled?: bool

		// The Primary Access Key for the Redis Instance.
		primary_access_key?: string
		patch_schedule?: [...close({
			day_of_week?:        string
			maintenance_window?: string
			start_hour_utc?:     number
		})]

		// The primary connection string of the Redis Instance.
		primary_connection_string?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Secondary Access Key for the Redis Instance.
		secondary_access_key?: string

		// The secondary connection string of the Redis Instance.
		secondary_connection_string?: string
		private_static_ip_address?:   string

		// The SKU of Redis used.
		sku_name?: string
		redis_configuration?: [...close({
			active_directory_authentication_enabled?: bool
			aof_backup_enabled?:                      bool
			aof_storage_connection_string_0?:         string
			aof_storage_connection_string_1?:         string
			authentication_enabled?:                  bool
			data_persistence_authentication_method?:  string
			maxclients?:                              number
			maxfragmentationmemory_reserved?:         number
			maxmemory_delta?:                         number
			maxmemory_policy?:                        string
			maxmemory_reserved?:                      number
			notify_keyspace_events?:                  string
			rdb_backup_enabled?:                      bool
			rdb_backup_frequency?:                    number
			rdb_backup_max_snapshot_count?:           number
			rdb_storage_connection_string?:           string
			storage_account_subscription_id?:         string
		})]

		// The SSL Port of the Redis Instance.
		ssl_port?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of availability zones the resource is deployed to.
		zones?:       [...string]
		shard_count?: number
		subnet_id?:   string
	})

	#timeouts: close({read?: string})
}
