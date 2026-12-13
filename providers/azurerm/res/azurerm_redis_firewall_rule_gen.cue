package res

azurerm_redis_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_redis_firewall_rule")
	close({
		timeouts?: #timeouts

		// The highest IP address included in the range.
		end_ip!: string
		id?:     string

		// The name of the Firewall Rule.
		name!: string

		// The name of the Redis Cache.
		redis_cache_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The lowest IP address included in the range.
		start_ip!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
