package res

import "list"

azurerm_cosmosdb_gremlin_graph: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_gremlin_graph")
	close({
		autoscale_settings?: matchN(1, [#autoscale_settings, list.MaxItems(1) & [...#autoscale_settings]])
		conflict_resolution_policy?: matchN(1, [
			#conflict_resolution_policy,
			list.MaxItems(1) & [...#conflict_resolution_policy],
		])
		index_policy?: matchN(1, [#index_policy, list.MaxItems(1) & [...#index_policy]])
		timeouts?:     #timeouts
		unique_key?:   matchN(1, [#unique_key, [...#unique_key]])

		// The name of the CosmosDB Account to create the Gremlin Graph within.
		account_name!: string

		// The time to live of Analytical Storage for this Cosmos DB Gremlin Graph. If
		// present and the value is set to `-1`, it means never expire.
		analytical_storage_ttl?: number

		// The name of the Cosmos DB Graph Database in which the Cosmos DB Gremlin Graph is created.
		database_name!: string

		// If the value is missing or set to `-1`, items don't expire.
		default_ttl?: number
		id?:          string

		// The name of the Cosmos DB Gremlin Graph.
		name!: string

		// Define a partition key.
		partition_key_path!: string

		// Define a partition key version. This should be set to `2` to use large partition keys.
		partition_key_version?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The throughput of the Gremlin graph (RU/s). The minimum value is `400`. This
		// must be set upon database creation otherwise it cannot be updated without a
		// manual terraform destroy-apply.
		throughput?: number
	})

	#autoscale_settings: close({
		// The maximum throughput (RU/s).
		max_throughput?: number
	})

	#conflict_resolution_policy: close({
		// The conflict resolution path in the case of `LastWriterWins` mode.
		conflict_resolution_path?: string

		// The procedure to resolve conflicts in the case of `Custom` mode.
		conflict_resolution_procedure?: string

		// The conflict resolution mode.
		mode!: string
	})

	#index_policy: close({
		composite_index?: matchN(1, [
			_#defs."/$defs/index_policy/$defs/composite_index",
			[..._#defs."/$defs/index_policy/$defs/composite_index"],
		])
		spatial_index?: matchN(1, [
			_#defs."/$defs/index_policy/$defs/spatial_index",
			[..._#defs."/$defs/index_policy/$defs/spatial_index"],
		])

		// Whether the indexing policy is automatic.
		automatic?: bool

		// List of paths to exclude from indexing.
		excluded_paths?: [...string]

		// List of paths to include in the indexing.
		included_paths?: [...string]

		// The indexing mode.
		indexing_mode!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#unique_key: close({
		// A list of paths to use for this unique key.
		paths!: [...string]
	})

	_#defs: "/$defs/index_policy/$defs/composite_index": close({
		index!: matchN(1, [
			_#defs."/$defs/index_policy/$defs/composite_index/$defs/index",
			list.MinItems(1) & [..._#defs."/$defs/index_policy/$defs/composite_index/$defs/index"],
		])
	})

	_#defs: "/$defs/index_policy/$defs/composite_index/$defs/index": close({
		// Order of the index.
		order!: string

		// Path to apply the indexing behaviour to.
		path!: string
	})

	_#defs: "/$defs/index_policy/$defs/spatial_index": close({
		// Path for which the indexing behaviour applies to. According to the service
		// design, all spatial types including `LineString`, `MultiPolygon`, `Point`,
		// and `Polygon` will be applied to the path.
		path!: string

		// A set of spatial types of the path.
		types?: [...string]
	})
}
