package res

import "list"

azurerm_managed_redis: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_redis")
	close({
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		default_database?:     matchN(1, [#default_database, list.MaxItems(1) & [...#default_database]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:             #timeouts

		// Whether to enable high availability for the Managed Redis instance.
		high_availability_enabled?: bool

		// DNS name of the cluster endpoint.
		hostname?: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Managed Redis instance.
		name!: string

		// The public network access setting for the Managed Redis instance.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The features and specification of the Managed Redis instance to deploy.
		// `Balanced_B3` SKU or higher is required for geo-replication.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#customer_managed_key: close({
		// The ID of the Key Vault Key used for encryption. For example:
		// `https://example-vault-name.vault.azure.net/keys/example-key-name/a1b2c3d4`.
		key_vault_key_id!: string

		// The ID of the User Assigned Identity that has access to the Key Vault Key.
		user_assigned_identity_id!: string
	})

	#default_database: close({
		module?: matchN(1, [
			_#defs."/$defs/default_database/$defs/module",
			list.MaxItems(4) & [..._#defs."/$defs/default_database/$defs/module"],
		])

		// Whether access key authentication is enabled for the database.
		access_keys_authentication_enabled?: bool

		// Whether redis clients can connect using TLS-encrypted or plaintext redis protocols.
		client_protocol?: string

		// Clustering policy specified at create time.
		clustering_policy?: string

		// The Redis eviction policy.
		eviction_policy?: string

		// The name of the geo-replication group. If provided, a geo-replication group
		// will be created for this database with itself as the only member. Use
		// [`azurerm_managed_redis_geo_replication`](managed_redis_geo_replication.html)
		// resource to manage group membership, linking and unlinking. All databases to
		// be linked have to have the same group name. Refer to the [Managed Redis
		// geo-replication
		// documentation](https://learn.microsoft.com/azure/redis/how-to-active-geo-replication)
		// for more information.
		geo_replication_group_name?: string

		// The ID of the Managed Redis Database Instance.
		id?: string

		// The frequency of Append Only File (AOF) backups. Providing this value implies
		// AOF persistence method is enabled. Refer to [the persistence
		// documentation](https://learn.microsoft.com/azure/redis/how-to-persistence)
		// to learn more.
		persistence_append_only_file_backup_frequency?: string

		// The frequency of Redis Database (RDB) backups. Providing this value implies
		// RDB persistence method is enabled. Refer to [the persistence
		// documentation](https://learn.microsoft.com/azure/redis/how-to-persistence)
		// to learn more.
		persistence_redis_database_backup_frequency?: string

		// TCP port of the database endpoint.
		port?: number

		// The Primary Access Key for the Managed Redis Database Instance. Only exported
		// if `access_keys_authentication_enabled` is set to `true`.
		primary_access_key?: string

		// The Secondary Access Key for the Managed Redis Database Instance. Only
		// exported if `access_keys_authentication_enabled` is set to `true`.
		secondary_access_key?: string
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

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/default_database/$defs/module": close({
		// Configuration options for the module (e.g. `ERROR_RATE 0.00 INITIAL_SIZE 400`).
		args?: string

		// The name which should be used for this module.
		name!: string

		// Version of the module to be used.
		version?: string
	})
}
