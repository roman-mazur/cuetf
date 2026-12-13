package res

azurerm_route_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_route_server")
	close({
		timeouts?: #timeouts

		// Whether to enable route exchange between Azure Route Server and the gateway(s).
		branch_to_branch_traffic_enabled?: bool

		// The hub routing preference.
		hub_routing_preference?: string
		id?:                     string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Route Server.
		name!: string

		// The ID of the Public IP Address. This option is required since September 1st 2021.
		public_ip_address_id!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the Route Server.
		sku!:           string
		routing_state?: string

		// The ID of the Subnet that the Route Server will reside.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		virtual_router_asn?: number
		virtual_router_ips?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
