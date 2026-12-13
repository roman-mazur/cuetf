package res

import "list"

azurerm_cosmosdb_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_account")
	close({
		analytical_storage?: matchN(1, [#analytical_storage, list.MaxItems(1) & [...#analytical_storage]])
		backup?:             matchN(1, [#backup, list.MaxItems(1) & [...#backup]])
		capabilities?:       matchN(1, [#capabilities, [...#capabilities]])
		capacity?:           matchN(1, [#capacity, list.MaxItems(1) & [...#capacity]])
		consistency_policy!: matchN(1, [
			#consistency_policy,
			list.MaxItems(1) & list.MinItems(1) & [...#consistency_policy],
		])
		cors_rule?:            matchN(1, [#cors_rule, list.MaxItems(1) & [...#cors_rule]])
		geo_location!:         matchN(1, [#geo_location, list.MinItems(1) & [...#geo_location]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		restore?:              matchN(1, [#restore, list.MaxItems(1) & [...#restore]])
		timeouts?:             #timeouts
		virtual_network_rule?: matchN(1, [#virtual_network_rule, [...#virtual_network_rule]])

		// Whether write operations on metadata resources (databases, containers,
		// throughput) via account keys are enabled.
		access_key_metadata_writes_enabled?: bool

		// Whether to enable the Analytical Storage option for this Cosmos DB account.
		// Enabling and then disabling analytical storage forces a new resource to be
		// created.
		analytical_storage_enabled?: bool

		// Whether to enable automatic failover for this Cosmos DB account.
		automatic_failover_enabled?: bool

		// Whether to enable burst capacity for this Cosmos DB account.
		burst_capacity_enabled?: bool

		// The creation mode for the CosmosDB Account.
		create_mode?: string

		// The default identity for accessing the Key Vault.
		default_identity_type?: string

		// The endpoint used to connect to the CosmosDB account.
		endpoint?: string

		// Whether to enable the Free Tier pricing option for this Cosmos DB account.
		free_tier_enabled?: bool
		id?:                string

		// A set of IP addresses or IP address ranges in CIDR form to be included as the
		// allowed list of client IPs for a given database account. For example
		// `["55.0.1.0/24", "55.0.2.0/24"]`.
		ip_range_filter?: [...string]

		// Whether to enable Virtual Network filtering for this Cosmos DB account.
		is_virtual_network_filter_enabled?: bool

		// A versionless Key Vault Key ID for CMK encryption.
		key_vault_key_id?: string

		// The Kind of CosmosDB Account to create.
		kind?: string

		// Whether local authentication is enabled, when disabled only MSI and AAD can
		// be used exclusively for authentication.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The minimal TLS version for the CosmosDB account.
		minimal_tls_version?: string

		// The Server Version of a MongoDB account.
		mongo_server_version?: string

		// Whether to enable multiple write locations for this Cosmos DB account.
		multiple_write_locations_enabled?: bool

		// The name of the CosmosDB Account.
		name!: string

		// Whether to allow Azure services to bypass ACLs.
		network_acl_bypass_for_azure_services?: bool

		// The list of resource IDs for Network ACL Bypass for this Cosmos DB account.
		network_acl_bypass_ids?: [...string]

		// The Offer Type to use for this CosmosDB Account.
		offer_type!: string

		// Whether partition merge on the Cosmos DB account is enabled.
		partition_merge_enabled?: bool

		// The Primary key for the CosmosDB Account.
		primary_key?: string

		// Primary Mongodb connection string for the CosmosDB Account.
		primary_mongodb_connection_string?: string

		// The Primary read-only Key for the CosmosDB Account.
		primary_readonly_key?: string

		// Primary readonly Mongodb connection string for the CosmosDB Account.
		primary_readonly_mongodb_connection_string?: string

		// Primary readonly SQL connection string for the CosmosDB Account.
		primary_readonly_sql_connection_string?: string

		// Primary SQL connection string for the CosmosDB Account.
		primary_sql_connection_string?: string

		// Whether public network access is allowed for this CosmosDB account.
		public_network_access_enabled?: bool

		// A list of read endpoints available for this CosmosDB account.
		read_endpoints?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Secondary key for the CosmosDB Account.
		secondary_key?: string

		// Secondary Mongodb connection string for the CosmosDB Account.
		secondary_mongodb_connection_string?: string

		// The Secondary read-only key for the CosmosDB Account.
		secondary_readonly_key?: string

		// Secondary readonly Mongodb connection string for the CosmosDB Account.
		secondary_readonly_mongodb_connection_string?: string

		// Secondary readonly SQL connection string for the CosmosDB Account.
		secondary_readonly_sql_connection_string?: string

		// Secondary SQL connection string for the CosmosDB Account.
		secondary_sql_connection_string?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A list of write endpoints available for this CosmosDB account.
		write_endpoints?: [...string]
	})

	#analytical_storage: close({
		// The schema type of the Analytical Storage for this Cosmos DB account.
		schema_type!: string
	})

	#backup: close({
		// The interval in minutes between two backups.
		interval_in_minutes?: number

		// The time in hours that each backup is retained.
		retention_in_hours?: number

		// The storage redundancy is used to indicate the type of backup residency.
		storage_redundancy?: string

		// The continuous backup tier.
		tier?: string

		// The type of the `backup`.
		type!: string
	})

	#capabilities: close({
		// The name of the capability.
		name!: string
	})

	#capacity: close({
		// The total throughput limit imposed on this Cosmos DB account (RU/s). `-1` means no limit.
		total_throughput_limit!: number
	})

	#consistency_policy: close({
		// The Consistency Level to use for this CosmosDB Account.
		consistency_level!: string

		// When used with the Bounded Staleness consistency level, this value represents
		// the time amount of staleness (in seconds) tolerated.
		max_interval_in_seconds?: number

		// When used with the Bounded Staleness consistency level, this value represents
		// the number of stale requests tolerated.
		max_staleness_prefix?: number
	})

	#cors_rule: close({
		// A list of headers that are allowed to be a part of the cross-origin request.
		allowed_headers!: [...string]

		// A list of HTTP headers that are allowed to be executed by the origin.
		allowed_methods!: [...string]

		// A list of origin domains that will be allowed by CORS.
		allowed_origins!: [...string]

		// A list of response headers that are exposed to CORS clients.
		exposed_headers!: [...string]

		// The number of seconds the client should cache a preflight response.
		max_age_in_seconds?: number
	})

	#geo_location: close({
		// The failover priority of the region. A failover priority of `0` indicates a
		// write region. The maximum value for a failover priority = (total number of
		// regions - 1). Failover priority values must be unique for each of the
		// regions in which the database account exists.
		failover_priority!: number

		// The ID of the location.
		id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether zone redundancy should be enabled for this region.
		zone_redundant?: bool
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

	#restore: close({
		database?: matchN(1, [_#defs."/$defs/restore/$defs/database", [..._#defs."/$defs/restore/$defs/database"]])
		gremlin_database?: matchN(1, [
			_#defs."/$defs/restore/$defs/gremlin_database",
			[..._#defs."/$defs/restore/$defs/gremlin_database"],
		])

		// The creation time of the database or the collection (Datetime Format `RFC 3339`).
		restore_timestamp_in_utc!: string

		// The resource ID of the restorable database account from which the restore has
		// to be initiated. The example is
		// `/subscriptions/{subscriptionId}/providers/Microsoft.DocumentDB/locations/{location}/restorableDatabaseAccounts/{restorableDatabaseAccountName}`.
		source_cosmosdb_account_id!: string

		// A list of specific tables available for restore.
		tables_to_restore?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#virtual_network_rule: close({
		// The ID of the Virtual Network subnet.
		id!: string

		// Whether to add the specified subnet as a Virtual Network rule even if its
		// CosmosDB service endpoint is not active.
		ignore_missing_vnet_service_endpoint?: bool
	})

	_#defs: "/$defs/restore/$defs/database": close({
		// A list of the collection names for the restore request.
		collection_names?: [...string]

		// The database name for the restore request.
		name!: string
	})

	_#defs: "/$defs/restore/$defs/gremlin_database": close({
		// A list of the Graph names for the restore request.
		graph_names?: [...string]

		// The Gremlin Database name for the restore request.
		name!: string
	})
}
