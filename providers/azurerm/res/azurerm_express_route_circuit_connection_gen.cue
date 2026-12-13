package res

azurerm_express_route_circuit_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_express_route_circuit_connection")
	close({
		timeouts?: #timeouts

		// The IPv4 address space from which to allocate customer address for global reach.
		address_prefix_ipv4!: string

		// The IPv6 address space from which to allocate customer addresses for global reach.
		address_prefix_ipv6?: string

		// The authorization key which is associated with the Express Route Circuit Connection.
		authorization_key?: string
		id?:                string

		// The name which should be used for this Express Route Circuit Connection.
		name!: string

		// The ID of the peered Express Route Circuit Private Peering.
		peer_peering_id!: string

		// The ID of the Express Route Circuit Private Peering that this Express Route
		// Circuit Connection connects with.
		peering_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
