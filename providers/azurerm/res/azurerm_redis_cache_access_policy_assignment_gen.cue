package res

azurerm_redis_cache_access_policy_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_redis_cache_access_policy_assignment")
	close({
		timeouts?: #timeouts

		// The name of the Access Policy to be assigned.
		access_policy_name!: string
		id?:                 string

		// The name of the Redis Cache Access Policy Assignment.
		name!: string

		// The principal ID to be assigned the Access Policy.
		object_id!: string

		// The alias of the principal ID. User-friendly name for object ID. Also
		// represents username for token based authentication.
		object_id_alias!: string

		// The ID of the Redis Cache.
		redis_cache_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
