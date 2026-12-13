package data

azurerm_virtual_network_peering: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_network_peering")
	close({
		timeouts?: #timeouts

		// Controls if forwarded traffic from VMs in the remote Virtual Network is allowed.
		allow_forwarded_traffic?: bool

		// Controls gatewayLinks can be used in the remote Virtual Network's link to the
		// local Virtual Network.
		allow_gateway_transit?: bool

		// Controls if the traffic from the local Virtual Network can reach the remote Virtual Network.
		allow_virtual_network_access?: bool
		id?:                           string

		// The name of this Virtual Network peering.
		name!: string

		// Whether only IPv6 address space is peered for Subnet peering.
		only_ipv6_peering_enabled?: bool

		// Whether complete Virtual Network address space is peered.
		peer_complete_virtual_networks_enabled?: bool

		// The full Azure resource ID of the remote Virtual Network.
		remote_virtual_network_id?: string

		// Controls if remote gateways can be used on the local Virtual Network.
		use_remote_gateways?: bool

		// The resource ID of the Virtual Network.
		virtual_network_id!: string
	})

	#timeouts: close({read?: string})
}
