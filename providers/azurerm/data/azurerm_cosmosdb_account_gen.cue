package data

azurerm_cosmosdb_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cosmosdb_account")
	close({
		timeouts?: #timeouts

		// Whether automatic failover is enabled for this CosmosDB Account.
		automatic_failover_enabled?: bool

		// Capabilities enabled on this Cosmos DB account.
		capabilities?: [...close({name?: string})]
		consistency_policy?: [...close({
			consistency_level?:       string
			max_interval_in_seconds?: number
			max_staleness_prefix?:    number
		})]

		// The endpoint used to connect to the CosmosDB account.
		endpoint?: string

		// Whether the Free Tier pricing option is enabled for this CosmosDB Account.
		// You can have up to one free tier Azure Cosmos DB account per Azure
		// subscription.
		free_tier_enabled?: bool

		// A list of IP ranges associated with this CosmosDB account.
		ip_range_filter?: [...string]
		geo_location?: [...close({
			failover_priority?: number
			id?:                string
			location?:          string
		})]

		// Whether Virtual Network filtering is enabled for this Cosmos DB account.
		is_virtual_network_filter_enabled?: bool
		id?:                                string

		// The Key Vault Key URI for CMK encryption.
		key_vault_key_id?: string

		// The Kind of the CosmosDB account.
		kind?: string

		// The Azure Region in which the resource exists.
		location?: string

		// Whether multiple write locations are enabled for this Cosmos DB account.
		multiple_write_locations_enabled?: bool

		// The name of the CosmosDB Account.
		name!: string

		// The Offer Type to be used by this CosmosDB Account.
		offer_type?: string

		// The primary key for the CosmosDB account.
		primary_key?: string

		// The primary Mongodb connection string for the CosmosDB account.
		primary_mongodb_connection_string?: string

		// The primary read-only Key for the CosmosDB account.
		primary_readonly_key?: string

		// The primary readonly Mongodb connection string for the CosmosDB account.
		primary_readonly_mongodb_connection_string?: string

		// The primary read-only SQL connection string for the CosmosDB account.
		primary_readonly_sql_connection_string?: string

		// The primary SQL connection string for the CosmosDB Account.
		primary_sql_connection_string?: string

		// A list of read endpoints available for this CosmosDB account.
		read_endpoints?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary key for the CosmosDB account.
		secondary_key?: string

		// The secondary Mongodb connection string for the CosmosDB account.
		secondary_mongodb_connection_string?: string

		// The secondary read-only key for the CosmosDB account.
		secondary_readonly_key?: string

		// The secondary readonly Mongodb connection string for the CosmosDB account.
		secondary_readonly_mongodb_connection_string?: string

		// The secondary read-only SQL connection string for the CosmosDB account.
		secondary_readonly_sql_connection_string?: string

		// The secondary SQL connection string for the CosmosDB Account.
		secondary_sql_connection_string?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Subnets that are allowed to access this CosmosDB account.
		virtual_network_rule?: [...close({id?: string})]

		// A list of write endpoints available for this CosmosDB account.
		write_endpoints?: [...string]
	})

	#timeouts: close({read?: string})
}
