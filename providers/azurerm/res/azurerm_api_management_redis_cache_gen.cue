package res

azurerm_api_management_redis_cache: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_redis_cache")
	close({
		timeouts?: #timeouts

		// The resource ID of the API Management Service from which to create this external cache.
		api_management_id!: string

		// The location where to use cache from.
		cache_location?: string

		// The connection string to the Cache for Redis.
		connection_string!: string

		// The description of the API Management Redis Cache.
		description?: string
		id?:          string

		// The name which should be used for this API Management Redis Cache.
		name!: string

		// The resource ID of the Cache for Redis.
		redis_cache_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
