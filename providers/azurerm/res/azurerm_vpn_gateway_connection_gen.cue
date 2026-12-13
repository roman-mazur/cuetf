package res

import "list"

azurerm_vpn_gateway_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vpn_gateway_connection")
	close({
		routing?:                 matchN(1, [#routing, list.MaxItems(1) & [...#routing]])
		timeouts?:                #timeouts
		traffic_selector_policy?: matchN(1, [#traffic_selector_policy, [...#traffic_selector_policy]])
		vpn_link!:                matchN(1, [#vpn_link, list.MinItems(1) & [...#vpn_link]])
		id?:                      string

		// Whether Internet Security is enabled for this VPN Connection.
		internet_security_enabled?: bool

		// The name which should be used for this VPN Gateway Connection.
		name!: string

		// The ID of the remote VPN Site, which will connect to the VPN Gateway.
		remote_vpn_site_id!: string

		// The ID of the VPN Gateway that this VPN Gateway Connection belongs to.
		vpn_gateway_id!: string
	})

	#routing: close({
		propagated_route_table?: matchN(1, [
			_#defs."/$defs/routing/$defs/propagated_route_table",
			list.MaxItems(1) & [..._#defs."/$defs/routing/$defs/propagated_route_table"],
		])

		// The ID of the Route Table associated with this VPN Connection.
		associated_route_table!: string

		// The resource ID of the Route Map associated with this Routing Configuration
		// for inbound learned routes.
		inbound_route_map_id?: string

		// The resource ID of the Route Map associated with this Routing Configuration
		// for outbound advertised routes.
		outbound_route_map_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#traffic_selector_policy: close({
		// A list of local address spaces in CIDR format for this VPN Gateway Connection.
		local_address_ranges!: [...string]

		// A list of remote address spaces in CIDR format for this VPN Gateway Connection.
		remote_address_ranges!: [...string]
	})

	#vpn_link: close({
		custom_bgp_address?: matchN(1, [
			_#defs."/$defs/vpn_link/$defs/custom_bgp_address",
			[..._#defs."/$defs/vpn_link/$defs/custom_bgp_address"],
		])
		ipsec_policy?: matchN(1, [
			_#defs."/$defs/vpn_link/$defs/ipsec_policy",
			[..._#defs."/$defs/vpn_link/$defs/ipsec_policy"],
		])

		// The expected connection bandwidth in MBPS.
		bandwidth_mbps?: number

		// Whether the BGP should be enabled.
		bgp_enabled?: bool

		// The connection mode of this VPN Link.
		connection_mode?: string

		// The dead peer detection timeout of this connection in seconds.
		dpd_timeout_seconds?: number

		// A list of the egress NAT Rule IDs.
		egress_nat_rule_ids?: [...string]

		// A list of the ingress NAT Rule IDs.
		ingress_nat_rule_ids?: [...string]

		// Whether to use local Azure IP to initiate connection.
		local_azure_ip_address_enabled?: bool

		// The name which should be used for this VPN Link Connection.
		name!: string

		// Whether to enable policy-based traffic selectors.
		policy_based_traffic_selector_enabled?: bool

		// The protocol used for this VPN Link Connection.
		protocol?: string

		// Whether the rate limit should be enabled.
		ratelimit_enabled?: bool

		// Routing weight for this VPN Link Connection.
		route_weight?: number

		// SharedKey for this VPN Link Connection.
		shared_key?: string

		// The ID of the connected VPN Site Link.
		vpn_site_link_id!: string
	})

	_#defs: "/$defs/routing/$defs/propagated_route_table": close({
		// A list of labels to assign to this Route Table.
		labels?: [...string]

		// A list of Route Table IDs to be associated with this VPN Gateway Connection.
		route_table_ids!: [...string]
	})

	_#defs: "/$defs/vpn_link/$defs/custom_bgp_address": close({
		// The custom BGP IP address which belongs to the IP Configuration.
		ip_address!: string

		// The ID of the IP Configuration which belongs to the VPN Gateway.
		ip_configuration_id!: string
	})

	_#defs: "/$defs/vpn_link/$defs/ipsec_policy": close({
		// The DH Group used in IKE Phase 1 for initial SA.
		dh_group!: string

		// The IPSec encryption algorithm (IKE phase 1).
		encryption_algorithm!: string

		// The IKE encryption algorithm (IKE phase 2).
		ike_encryption_algorithm!: string

		// The IKE integrity algorithm (IKE phase 2).
		ike_integrity_algorithm!: string

		// The IPSec integrity algorithm (IKE phase 1).
		integrity_algorithm!: string

		// The Pfs Group used in IKE Phase 2 for the new child SA.
		pfs_group!: string

		// The IPSec Security Association (also called Quick Mode or Phase 2 SA) payload
		// size in KB for the site to site VPN tunnel.
		sa_data_size_kb!: number

		// The IPSec Security Association (also called Quick Mode or Phase 2 SA)
		// lifetime in seconds for the site to site VPN tunnel.
		sa_lifetime_sec!: number
	})
}
