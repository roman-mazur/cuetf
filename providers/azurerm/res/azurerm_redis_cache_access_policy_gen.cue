package res

azurerm_redis_cache_access_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_redis_cache_access_policy")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Redis Cache Access Policy.
		name!: string

		// Permissions that are going to be assigned to this Redis Cache Access Policy.
		permissions!: string

		// The ID of the Redis Cache.
		redis_cache_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
