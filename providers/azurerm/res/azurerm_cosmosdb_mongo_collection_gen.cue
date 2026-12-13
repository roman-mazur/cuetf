package res

import "list"

azurerm_cosmosdb_mongo_collection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_mongo_collection")
	close({
		autoscale_settings?: matchN(1, [#autoscale_settings, list.MaxItems(1) & [...#autoscale_settings]])
		index?:              matchN(1, [#index, [...#index]])
		timeouts?:           #timeouts

		// The name of the Cosmos DB Account in which the Cosmos DB Mongo Collection is created.
		account_name!: string

		// If present and the value is set to `-1`, it is equal to infinity, and items
		// don't expire by default. If present and the value is set to some number `n`
		// - items will expire `n` seconds after their last modified time.
		analytical_storage_ttl?: number

		// The name of the Cosmos DB Mongo Database in which the Cosmos DB Mongo Collection is created.
		database_name!: string

		// If the value is `-1`, items are not automatically expired.
		default_ttl_seconds?: number
		id?:                  string

		// The name of the Cosmos DB Mongo Collection.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the key to partition on for sharding. There must not be any other unique index keys.
		shard_key?: string

		// The throughput of the MongoDB collection (RU/s). The minimum value is `400`.
		// This must be set upon database creation otherwise it cannot be updated
		// without a manual terraform destroy-apply.
		throughput?: number
		system_indexes?: [...close({
			keys?:   [...string]
			unique?: bool
		})]
	})

	#autoscale_settings: close({
		// The maximum throughput (RU/s).
		max_throughput?: number
	})

	#index: close({
		// The list of user settable keys for each Cosmos DB Mongo Collection.
		keys!: [...string]

		// Whether the index is unique.
		unique?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
