package res

azurerm_spring_cloud_app_redis_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_app_redis_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Spring Cloud Application Association.
		name!: string

		// The Redis Cache access key.
		redis_access_key!: string

		// The Redis Cache resource ID.
		redis_cache_id!: string

		// The Spring Cloud Application resource ID in which the Association is created.
		spring_cloud_app_id!: string

		// Whether SSL should be used when connecting to Redis.
		ssl_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
