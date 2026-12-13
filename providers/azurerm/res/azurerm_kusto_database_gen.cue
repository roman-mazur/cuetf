package res

azurerm_kusto_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_database")
	close({
		timeouts?: #timeouts

		// The name of the Kusto Cluster this database will be added to.
		cluster_name!: string

		// The time the data that should be kept in cache for fast queries as ISO 8601
		// timespan. For more information see: [ISO 8601
		// Timespan](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		hot_cache_period?: string
		id?:               string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Kusto Database to create.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The size of the database in bytes.
		size?: number

		// The time the data should be kept before it stops being accessible to queries
		// as ISO 8601 timespan. For more information see: [ISO 8601
		// Timespan](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		soft_delete_period?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
