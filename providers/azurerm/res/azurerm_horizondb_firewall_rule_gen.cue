package res

azurerm_horizondb_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_horizondb_firewall_rule")
	close({
		timeouts?: #timeouts

		// The last IPv4 address in the allowed range.
		end_ip_address!: string

		// The ID of the HorizonDB Pool.
		horizondb_pool_id!: string
		id?:                string

		// The name of the HorizonDB Firewall Rule.
		name!: string

		// The first IPv4 address in the allowed range.
		start_ip_address!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
