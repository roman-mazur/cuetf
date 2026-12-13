package res

azurerm_virtual_network_peering: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_network_peering")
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

		// A list of local Subnet names that are Subnet peered with remote Virtual Network.
		local_subnet_names?: [...string]

		// The name of the Virtual Network peering.
		name!: string

		// Whether only IPv6 address space is peered for Subnet peering.
		only_ipv6_peering_enabled?: bool

		// Whether complete Virtual Network address space is peered.
		peer_complete_virtual_networks_enabled?: bool

		// A list of remote Subnet names from remote Virtual Network that are Subnet peered.
		remote_subnet_names?: [...string]

		// The full Azure resource ID of the remote Virtual Network.
		remote_virtual_network_id!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of key values pairs that can be used to sync network routes from
		// the remote Virtual Network to the local Virtual Network. See [the trigger
		// example](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_peering#example-usage-triggers)
		// for an example on how to set it up.
		triggers?: [string]: string

		// Controls if remote gateways can be used on the local Virtual Network. If the
		// flag is set to `true`, and `allow_gateway_transit` on the remote peering is
		// also `true`, Virtual Network will use gateways of remote Virtual Network for
		// transit. Only one peering can have this flag set to `true`. This flag cannot
		// be set if Virtual Network already has a gateway.
		use_remote_gateways?: bool

		// The name of the Virtual Network.
		virtual_network_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
