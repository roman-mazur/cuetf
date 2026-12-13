package res

azurerm_redis_linked_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_redis_linked_server")
	close({
		timeouts?: #timeouts

		// The geo-replicated primary hostname for this linked server.
		geo_replicated_primary_host_name?: string
		id?:                               string

		// The ID of the linked Redis Cache.
		linked_redis_cache_id!: string

		// The Azure Region in which to provision the resource.
		linked_redis_cache_location!: string

		// The name of the linked server.
		name?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The role of the linked Redis Cache (e.g. `Secondary`).
		server_role!: string

		// The name of the Redis Cache to link with (e.g. the primary role).
		target_redis_cache_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
