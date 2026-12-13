package res

import "list"

azurerm_express_route_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_express_route_connection")
	close({
		routing?:  matchN(1, [#routing, list.MaxItems(1) & [...#routing]])
		timeouts?: #timeouts

		// The authorization key to establish the Express Route Connection.
		authorization_key?: string

		// The ID of the Express Route Circuit Peering that this Express Route Connection connects with.
		express_route_circuit_peering_id!: string

		// Specified whether Fast Path is enabled for Virtual Wan Firewall Hub.
		express_route_gateway_bypass_enabled?: bool

		// The ID of the Express Route Gateway that this Express Route Connection connects with.
		express_route_gateway_id!: string
		id?:                       string

		// Whether Internet security is enabled for this Express Route Connection.
		internet_security_enabled?: bool

		// The name which should be used for this Express Route Connection.
		name!: string

		// The routing weight associated to the Express Route Connection.
		routing_weight?: number
	})

	#routing: close({
		propagated_route_table?: matchN(1, [
			_#defs."/$defs/routing/$defs/propagated_route_table",
			list.MaxItems(1) & [..._#defs."/$defs/routing/$defs/propagated_route_table"],
		])

		// The ID of the Virtual Hub Route Table associated with this Express Route Connection.
		associated_route_table_id?: string

		// The ID of the Route Map associated with this Express Route Connection for inbound routes.
		inbound_route_map_id?: string

		// The ID of the Route Map associated with this Express Route Connection for outbound routes.
		outbound_route_map_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/routing/$defs/propagated_route_table": close({
		// The list of labels to logically group Route Tables.
		labels?: [...string]

		// A list of IDs of the Virtual Hub Route Table to propagate routes from Express
		// Route Connection to the Route Table.
		route_table_ids?: [...string]
	})
}
