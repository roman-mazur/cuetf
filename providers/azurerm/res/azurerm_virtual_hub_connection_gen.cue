package res

import "list"

azurerm_virtual_hub_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub_connection")
	close({
		routing?:  matchN(1, [#routing, list.MaxItems(1) & [...#routing]])
		timeouts?: #timeouts
		id?:       string

		// Whether Internet Security should be enabled to secure internet traffic.
		internet_security_enabled?: bool

		// The name which should be used for this Connection, which must be unique within the Virtual Hub.
		name!: string

		// The ID of the Virtual Network which the Virtual Hub should be connected to.
		remote_virtual_network_id!: string

		// The ID of the Virtual Hub within which this connection should be created.
		virtual_hub_id!: string
	})

	#routing: close({
		propagated_route_table?: matchN(1, [
			_#defs."/$defs/routing/$defs/propagated_route_table",
			list.MaxItems(1) & [..._#defs."/$defs/routing/$defs/propagated_route_table"],
		])
		static_vnet_route?: matchN(1, [
			_#defs."/$defs/routing/$defs/static_vnet_route",
			[..._#defs."/$defs/routing/$defs/static_vnet_route"],
		])

		// The ID of the Route Table associated with this Virtual Hub connection.
		associated_route_table_id?: string

		// The resource ID of the Route Map associated with this Routing Configuration
		// for inbound learned routes.
		inbound_route_map_id?: string

		// The resource ID of the Route Map associated with this Routing Configuration
		// for outbound advertised routes.
		outbound_route_map_id?: string

		// The static VNet local route override criteria that is used to determine
		// whether NVA in spoke VNet is bypassed for traffic with destination in spoke
		// VNet.
		static_vnet_local_route_override_criteria?: string

		// Whether the static routes should be propagated to the Virtual Hub.
		static_vnet_propagate_static_routes_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/routing/$defs/propagated_route_table": close({
		// The list of labels to assign to this Route Table.
		labels?: [...string]

		// A list of Route Table IDs to be associated with this Virtual Hub Connection.
		route_table_ids?: [...string]
	})

	_#defs: "/$defs/routing/$defs/static_vnet_route": close({
		// A list of CIDR Ranges which should be used as Address Prefixes.
		address_prefixes?: [...string]

		// The name which should be used for this Static Route.
		name?: string

		// The IP Address which should be used for the Next Hop.
		next_hop_ip_address?: string
	})
}
