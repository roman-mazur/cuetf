package data

azurerm_managed_redis: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_managed_redis")
	close({
		timeouts?: #timeouts
		customer_managed_key?: [...close({
			key_vault_key_id?:          string
			user_assigned_identity_id?: string
		})]

		// Whether high availability is enabled for the Managed Redis instance.
		high_availability_enabled?: bool
		default_database?: [...close({
			access_keys_authentication_enabled?:  bool
			client_protocol?:                     string
			clustering_policy?:                   string
			eviction_policy?:                     string
			geo_replication_group_name?:          string
			geo_replication_linked_database_ids?: [...string]
			id?:                                  string
			module?: [...close({
				args?:    string
				name?:    string
				version?: string
			})]
			persistence_append_only_file_backup_frequency?: string
			persistence_redis_database_backup_frequency?:   string
			port?:                                          number
			primary_access_key?:                            string
			secondary_access_key?:                          string
		})]

		// The DNS hostname of the Managed Redis instance.
		hostname?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Managed Redis instance.
		name!: string
		id?:   string

		// The public network access setting for the Managed Redis instance.
		public_network_access?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU name of the Managed Redis instance.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
