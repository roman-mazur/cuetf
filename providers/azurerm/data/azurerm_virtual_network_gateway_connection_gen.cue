package data

azurerm_virtual_network_gateway_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_network_gateway_connection")
	close({
		timeouts?: #timeouts

		// The authorization key associated with the Express Route Circuit. This field
		// is present only if the type is an ExpressRoute connection.
		authorization_key?: string

		// If `true`, BGP (Border Gateway Protocol) is enabled for this connection.
		bgp_enabled?:         bool
		connection_protocol?: string

		// The dead peer detection timeout of this connection in seconds.
		dpd_timeout_seconds?: number

		// The ID of the Express Route Circuit (i.e. when `type` is `ExpressRoute`).
		express_route_circuit_id?: string
		egress_bytes_transferred?: number

		// If `true`, data packets will bypass ExpressRoute Gateway for data forwarding.
		// This is only valid for ExpressRoute connections.
		express_route_gateway_bypass?: bool

		// Use private local Azure IP for the connection.
		local_azure_ip_address_enabled?: bool

		// The ID of the Local Network Gateway when a Site-to-Site connection (i.e. when `type` is `IPsec`).
		local_network_gateway_id?: string
		id?:                       string

		// The Azure Region in which the resource exists.
		location?:                  string
		ingress_bytes_transferred?: number

		// The name of the Virtual Network Gateway Connection.
		name!: string
		ipsec_policy?: [...close({
			dh_group?:         string
			ike_encryption?:   string
			ike_integrity?:    string
			ipsec_encryption?: string
			ipsec_integrity?:  string
			pfs_group?:        string
			sa_datasize?:      number
			sa_lifetime?:      number
		})]

		// The ID of the peer Virtual Network Gateway when a VNet-to-VNet connection
		// (i.e. when `type` is `Vnet2Vnet`).
		peer_virtual_network_gateway_id?: string

		// If `true`, data packets will bypass the Express Route gateway when accessing
		// private-links. This is only valid for ExpressRoute connections, on the
		// conditions described in [the relevant section in the Azure
		// documentation](https://learn.microsoft.com/azure/expressroute/expressroute-howto-linkvnet-arm#fastpath-virtual-network-peering-user-defined-routes-udrs-and-private-link-support-for-expressroute-direct-connections).
		private_link_fast_path_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The routing weight.
		routing_weight?: number

		// The shared IPSec key.
		shared_key?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The type of connection.
		type?: string

		// If `true`, policy-based traffic selectors are enabled for this connection.
		// Enabling policy-based traffic selectors requires an `ipsec_policy` block.
		use_policy_based_traffic_selectors?: bool
		resource_guid?:                      string

		// The ID of the Virtual Network Gateway in which the connection is created.
		virtual_network_gateway_id?: string
		traffic_selector_policy?: [...close({
			local_address_cidrs?:  [...string]
			remote_address_cidrs?: [...string]
		})]
	})

	#timeouts: close({read?: string})
}
