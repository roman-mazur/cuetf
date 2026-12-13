package res

import "list"

azurerm_point_to_site_vpn_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_point_to_site_vpn_gateway")
	close({
		connection_configuration!: matchN(1, [
			#connection_configuration,
			list.MinItems(1) & [...#connection_configuration],
		])
		timeouts?: #timeouts

		// A list of IP Addresses of DNS Servers for the Point-to-Site VPN Gateway.
		dns_servers?: [...string]
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Point-to-Site VPN Gateway.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the Routing Preference for the Public IP Interface of the VPN Gateway is enabled.
		routing_preference_internet_enabled?: bool

		// The [Scale
		// Unit](https://learn.microsoft.com/azure/virtual-wan/virtual-wan-faq#what-is-a-virtual-wan-gateway-scale-unit)
		// for this Point-to-Site VPN Gateway.
		scale_unit!: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Hub where this Point-to-Site VPN Gateway should exist.
		virtual_hub_id!: string

		// The ID of the VPN Server Configuration which this Point-to-Site VPN Gateway should use.
		vpn_server_configuration_id!: string
	})

	#connection_configuration: close({
		route?: matchN(1, [
			_#defs."/$defs/connection_configuration/$defs/route",
			list.MaxItems(1) & [..._#defs."/$defs/connection_configuration/$defs/route"],
		])
		vpn_client_address_pool!: matchN(1, [
			_#defs."/$defs/connection_configuration/$defs/vpn_client_address_pool",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/connection_configuration/$defs/vpn_client_address_pool"
			],
		])

		// Whether Internet Security should be enabled to secure internet traffic.
		internet_security_enabled?: bool

		// The name which should be used for this Connection Configuration.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/connection_configuration/$defs/route": close({
		propagated_route_table?: matchN(1, [
			_#defs."/$defs/connection_configuration/$defs/route/$defs/propagated_route_table",
			list.MaxItems(1) & [..._#defs."/$defs/connection_configuration/$defs/route/$defs/propagated_route_table"],
		])

		// The Virtual Hub Route Table resource ID associated with this Routing Configuration.
		associated_route_table_id!: string

		// The resource ID of the Route Map associated with this Routing Configuration
		// for inbound learned routes.
		inbound_route_map_id?: string

		// The resource ID of the Route Map associated with this Routing Configuration
		// for outbound advertised routes.
		outbound_route_map_id?: string
	})

	_#defs: "/$defs/connection_configuration/$defs/route/$defs/propagated_route_table": close({
		// The list of Virtual Hub Route Table resource ID which the routes will be propagated to.
		ids!: [...string]

		// The list of labels to logically group Virtual Hub Route Tables which the
		// routes will be propagated to.
		labels?: [...string]
	})

	_#defs: "/$defs/connection_configuration/$defs/vpn_client_address_pool": close({
		// A list of CIDR Ranges which should be used as Address Prefixes.
		address_prefixes!: [...string]
	})
}
