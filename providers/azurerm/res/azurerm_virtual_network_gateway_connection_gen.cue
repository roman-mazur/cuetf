package res

import "list"

azurerm_virtual_network_gateway_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_network_gateway_connection")
	close({
		custom_bgp_addresses?:    matchN(1, [#custom_bgp_addresses, list.MaxItems(1) & [...#custom_bgp_addresses]])
		ipsec_policy?:            matchN(1, [#ipsec_policy, list.MaxItems(1) & [...#ipsec_policy]])
		timeouts?:                #timeouts
		traffic_selector_policy?: matchN(1, [#traffic_selector_policy, [...#traffic_selector_policy]])

		// The authorization key associated with the Express Route Circuit. This field
		// is required only if the type is an ExpressRoute connection.
		authorization_key?: string

		// If `true`, BGP (Border Gateway Protocol) is enabled for this connection.
		bgp_enabled?: bool

		// Connection mode to use.
		connection_mode?: string

		// The IKE protocol version to use.
		connection_protocol?: string

		// The dead peer detection timeout of this connection in seconds.
		dpd_timeout_seconds?: number

		// A list of the egress NAT Rule IDs.
		egress_nat_rule_ids?: [...string]

		// The ID of the Express Route Circuit when creating an ExpressRoute connection
		// (i.e. when `type` is `ExpressRoute`). The Express Route Circuit can be in
		// the same or in a different subscription.
		express_route_circuit_id?: string

		// If `true`, data packets will bypass ExpressRoute Gateway for data forwarding.
		// This is only valid for ExpressRoute connections.
		express_route_gateway_bypass?: bool
		id?:                           string

		// A list of the ingress NAT Rule IDs.
		ingress_nat_rule_ids?: [...string]

		// Use private local Azure IP for the connection.
		local_azure_ip_address_enabled?: bool

		// The ID of the Local Network Gateway when creating Site-to-Site connection
		// (i.e. when `type` is `IPsec`).
		local_network_gateway_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the connection.
		name!: string

		// The ID of the peer Virtual Network Gateway when creating a VNet-to-VNet
		// connection (i.e. when `type` is `Vnet2Vnet`). The peer Virtual Network
		// Gateway can be in the same or in a different subscription.
		peer_virtual_network_gateway_id?: string

		// Bypass the Express Route gateway when accessing private-links. When enabled
		// `express_route_gateway_bypass` must be set to `true`.
		private_link_fast_path_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The routing weight.
		routing_weight?: number

		// The shared IPSec key. A key could be provided if a Site-to-Site, VNet-to-VNet
		// or ExpressRoute connection is created.
		shared_key?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of connection. Each connection type requires different mandatory
		// arguments (refer to the examples above).
		type!: string

		// If `true`, policy-based traffic selectors are enabled for this connection.
		// Enabling policy-based traffic selectors requires an `ipsec_policy` block.
		use_policy_based_traffic_selectors?: bool

		// The ID of the Virtual Network Gateway in which the connection will be created.
		virtual_network_gateway_id!: string
	})

	#custom_bgp_addresses: close({
		// Single IP address that is part of the `azurerm_virtual_network_gateway`
		// ip_configuration (first one).
		primary!: string

		// Single IP address that is part of the `azurerm_virtual_network_gateway`
		// ip_configuration (second one).
		secondary?: string
	})

	#ipsec_policy: close({
		// The DH group used in IKE phase 1 for initial SA.
		dh_group!: string

		// The IKE encryption algorithm.
		ike_encryption!: string

		// The IKE integrity algorithm.
		ike_integrity!: string

		// The IPSec encryption algorithm.
		ipsec_encryption!: string

		// The IPSec integrity algorithm.
		ipsec_integrity!: string

		// The DH group used in IKE phase 2 for new child SA.
		pfs_group!: string

		// The IPSec SA payload size in KB.
		sa_datasize?: number

		// The IPSec SA lifetime in seconds.
		sa_lifetime?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#traffic_selector_policy: close({
		// List of local CIDRs.
		local_address_cidrs!: [...string]

		// List of remote CIDRs.
		remote_address_cidrs!: [...string]
	})
}
