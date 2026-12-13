package res

azurerm_virtual_hub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub")
	close({
		route?:    matchN(1, [#route, [...#route]])
		timeouts?: #timeouts

		// The Address Prefix which should be used for this Virtual Hub. [The address
		// prefix subnet cannot be smaller than a `/24`. Azure recommends using a
		// `/23`](https://learn.microsoft.com/azure/virtual-wan/virtual-wan-faq#what-is-the-recommended-hub-address-space-during-hub-creation).
		address_prefix?: string

		// Boolean flag to specify whether branch to branch traffic is allowed.
		branch_to_branch_traffic_enabled?: bool

		// The ID of the default Route Table in the Virtual Hub.
		default_route_table_id?: string

		// The hub routing preference.
		hub_routing_preference?: string
		id?:                     string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual Hub.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the Virtual Hub.
		sku?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Autonomous System Number of the Virtual Hub BGP router.
		virtual_router_asn?: number

		// Minimum instance capacity for the scaling configuration of the Virtual Hub Router.
		virtual_router_auto_scale_min_capacity?: number

		// The IP addresses of the Virtual Hub BGP router.
		virtual_router_ips?: [...string]

		// The ID of a Virtual WAN within which the Virtual Hub should be created.
		virtual_wan_id?: string
	})

	#route: close({
		// A list of Address Prefixes.
		address_prefixes!: [...string]

		// The IP Address that packets should be forwarded to as the Next Hop.
		next_hop_ip_address!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
