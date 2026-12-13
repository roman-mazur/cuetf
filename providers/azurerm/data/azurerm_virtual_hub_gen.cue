package data

azurerm_virtual_hub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_hub")
	close({
		timeouts?: #timeouts

		// The Address Prefix used for this Virtual Hub.
		address_prefix?: string

		// The ID of the default Route Table in the Virtual Hub.
		default_route_table_id?: string
		id?:                     string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Virtual Hub.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Autonomous System Number of the Virtual Hub BGP router.
		virtual_router_asn?: number

		// The IP addresses of the Virtual Hub BGP router.
		virtual_router_ips?: [...string]

		// The ID of the Virtual WAN within which the Virtual Hub exists.
		virtual_wan_id?: string
	})

	#timeouts: close({read?: string})
}
