package res

azurerm_express_route_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_express_route_gateway")
	close({
		timeouts?: #timeouts

		// Specified whether this gateway accept traffic from non-Virtual WAN networks.
		allow_non_virtual_wan_traffic?: bool
		id?:                            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the ExpressRoute gateway.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The number of scale units with which to provision the ExpressRoute gateway.
		// Each scale unit is equal to 2Gbps, with support for up to 10 scale units
		// (20Gbps).
		scale_units!: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of a Virtual Hub within which the ExpressRoute gateway should be created.
		virtual_hub_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
