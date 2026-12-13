package res

import "list"

azurerm_cosmosdb_cassandra_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_cassandra_table")
	close({
		autoscale_settings?: matchN(1, [#autoscale_settings, list.MaxItems(1) & [...#autoscale_settings]])
		schema!:             matchN(1, [#schema, list.MaxItems(1) & list.MinItems(1) & [...#schema]])
		timeouts?:           #timeouts

		// Time to live of the Analytical Storage. `-1` means the Analytical Storage never expires.
		analytical_storage_ttl?: number

		// The ID of the Cosmos DB Cassandra Keyspace to create the table within.
		cassandra_keyspace_id!: string

		// Time to live of the Cosmos DB Cassandra table. `-1` means the Cassandra table never expires.
		default_ttl?: number
		id?:          string

		// The name of the Cosmos DB Cassandra Table.
		name!: string

		// The throughput of Cassandra KeySpace (RU/s). The minimum value is `400`. This
		// must be set upon database creation otherwise it cannot be updated without a
		// manual terraform destroy-apply.
		throughput?: number
	})

	#autoscale_settings: close({
		// The maximum throughput (RU/s).
		max_throughput?: number
	})

	#schema: close({
		cluster_key?: matchN(1, [
			_#defs."/$defs/schema/$defs/cluster_key",
			[..._#defs."/$defs/schema/$defs/cluster_key"],
		])
		column!: matchN(1, [
			_#defs."/$defs/schema/$defs/column",
			list.MinItems(1) & [..._#defs."/$defs/schema/$defs/column"],
		])
		partition_key!: matchN(1, [
			_#defs."/$defs/schema/$defs/partition_key",
			list.MinItems(1) & [..._#defs."/$defs/schema/$defs/partition_key"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/schema/$defs/cluster_key": close({
		// Name of the cluster key to be created.
		name!: string

		// Order of the key.
		order_by!: string
	})

	_#defs: "/$defs/schema/$defs/column": close({
		// Name of the column to be created.
		name!: string

		// Type of the column to be created.
		type!: string
	})

	_#defs: "/$defs/schema/$defs/partition_key": close({
		// Name of the column to partition by.
		name!: string
	})
}
