package data

azurerm_kusto_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_kusto_database")
	close({
		timeouts?: #timeouts

		// The name of the Kusto Cluster this database is added to.
		cluster_name!: string

		// The time the data that should be kept in cache for fast queries as ISO 8601 timespan.
		hot_cache_period?: string
		id?:               string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Kusto Database.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The size of the database in bytes.
		size?: number

		// The time the data should be kept before it stops being accessible to queries
		// as ISO 8601 timespan.
		soft_delete_period?: string
	})

	#timeouts: close({read?: string})
}
