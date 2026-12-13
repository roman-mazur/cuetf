package res

import "list"

azurerm_cosmosdb_sql_container: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_container")
	close({
		autoscale_settings?: matchN(1, [#autoscale_settings, list.MaxItems(1) & [...#autoscale_settings]])
		conflict_resolution_policy?: matchN(1, [
			#conflict_resolution_policy,
			list.MaxItems(1) & [...#conflict_resolution_policy],
		])
		indexing_policy?: matchN(1, [#indexing_policy, list.MaxItems(1) & [...#indexing_policy]])
		timeouts?:        #timeouts
		unique_key?:      matchN(1, [#unique_key, [...#unique_key]])

		// The name of the Cosmos DB Account to create the container within.
		account_name!: string

		// If present and the value is set to `-1`, it is equal to infinity, and items
		// don't expire by default. If present and the value is set to some number `n`
		// - items will expire `n` seconds after their last modified time.
		analytical_storage_ttl?: number

		// The name of the Cosmos DB SQL Database to create the container within.
		database_name!: string

		// If missing, items are not expired automatically. If present and the value is
		// set to `-1`, it is equal to infinity, and items don't expire by default. If
		// present and the value is set to some number `n` - items will expire `n`
		// seconds after their last modified time.
		default_ttl?: number
		id?:          string

		// The name of the Cosmos DB SQL Container.
		name!: string

		// Define a partition key kind.
		partition_key_kind?: string

		// A list of partition key paths.
		partition_key_paths!: [...string]

		// Define a partition key version. This should be set to `2` to use large partition keys.
		partition_key_version?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The throughput of SQL container (RU/s). The minimum value is `400`. This must
		// be set upon container creation otherwise it cannot be updated without a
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

	#indexing_policy: close({
		composite_index?: matchN(1, [
			_#defs."/$defs/indexing_policy/$defs/composite_index",
			[..._#defs."/$defs/indexing_policy/$defs/composite_index"],
		])
		excluded_path?: matchN(1, [
			_#defs."/$defs/indexing_policy/$defs/excluded_path",
			[..._#defs."/$defs/indexing_policy/$defs/excluded_path"],
		])
		included_path?: matchN(1, [
			_#defs."/$defs/indexing_policy/$defs/included_path",
			[..._#defs."/$defs/indexing_policy/$defs/included_path"],
		])
		spatial_index?: matchN(1, [
			_#defs."/$defs/indexing_policy/$defs/spatial_index",
			[..._#defs."/$defs/indexing_policy/$defs/spatial_index"],
		])

		// The indexing mode.
		indexing_mode?: string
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

	_#defs: "/$defs/indexing_policy/$defs/composite_index": close({
		index!: matchN(1, [
			_#defs."/$defs/indexing_policy/$defs/composite_index/$defs/index",
			list.MinItems(1) & [..._#defs."/$defs/indexing_policy/$defs/composite_index/$defs/index"],
		])
	})

	_#defs: "/$defs/indexing_policy/$defs/composite_index/$defs/index": close({
		// Order of the index.
		order!: string

		// Path to apply the indexing behaviour to.
		path!: string
	})

	_#defs: "/$defs/indexing_policy/$defs/excluded_path": close({
		// Path that is excluded from indexing.
		path!: string
	})

	_#defs: "/$defs/indexing_policy/$defs/included_path": close({
		// Path for which the indexing behaviour applies to.
		path!: string
	})

	_#defs: "/$defs/indexing_policy/$defs/spatial_index": close({
		// Path for which the indexing behaviour applies to. According to the service
		// design, all spatial types including `LineString`, `MultiPolygon`, `Point`,
		// and `Polygon` will be applied to the path.
		path!: string

		// A set of spatial types of the path.
		types?: [...string]
	})
}
