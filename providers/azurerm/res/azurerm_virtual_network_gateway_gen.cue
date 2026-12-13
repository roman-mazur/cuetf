package res

import "list"

azurerm_virtual_network_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_network_gateway")
	close({
		bgp_settings?:     matchN(1, [#bgp_settings, list.MaxItems(1) & [...#bgp_settings]])
		custom_route?:     matchN(1, [#custom_route, list.MaxItems(1) & [...#custom_route]])
		ip_configuration!: matchN(1, [#ip_configuration, list.MaxItems(3) & list.MinItems(1) & [...#ip_configuration]])
		policy_group?:     matchN(1, [#policy_group, [...#policy_group]])
		timeouts?:         #timeouts
		vpn_client_configuration?: matchN(1, [
			#vpn_client_configuration,
			list.MaxItems(1) & [...#vpn_client_configuration],
		])

		// If `true`, an active-active Virtual Network Gateway will be created. An
		// active-active gateway requires a `HighPerformance` or an `UltraPerformance`
		// SKU. If `false`, an active-standby gateway will be created.
		active_active?: bool

		// If `true`, BGP (Border Gateway Protocol) will be enabled for this Virtual Network Gateway.
		bgp_enabled?: bool

		// Whether BGP Route Translation for NAT is enabled.
		bgp_route_translation_for_nat_enabled?: bool

		// The ID of the Local Network Gateway through which outbound Internet traffic
		// from the Virtual Network in which the gateway is created will be routed
		// (*forced tunnelling*). Refer to the [Azure documentation on forced
		// tunnelling](https://learn.microsoft.com/azure/vpn-gateway/vpn-gateway-forced-tunneling-rm).
		// If not specified, forced tunnelling is disabled.
		default_local_network_gateway_id?: string

		// Whether DNS forwarding is enabled.
		dns_forwarding_enabled?: bool

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// The Generation of the Virtual Network Gateway.
		generation?: string
		id?:         string

		// Whether IP Sec Replay Protection is enabled.
		ip_sec_replay_protection_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The maximum scale unit for the Virtual Network Gateway.
		maximum_scale_unit?: number

		// The minimum scale unit for the Virtual Network Gateway.
		minimum_scale_unit?: number

		// The name of the Virtual Network Gateway.
		name!: string

		// Whether private IP should be enabled on this gateway for connections.
		private_ip_address_enabled?: bool

		// Whether remote VNet traffic that is used to configure this gateway to accept
		// traffic from other Azure Virtual Networks is enabled.
		remote_vnet_traffic_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Configuration of the size and capacity of the Virtual Network Gateway. A
		// `PolicyBased` gateway only supports the `Basic` SKU. Further, the
		// `UltraPerformance` and `ErGwScale` SKU is only supported by an
		// `ExpressRoute` gateway.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of the Virtual Network Gateway.
		type!: string

		// Whether remote VNet traffic that is used to configure this gateway to accept
		// traffic from remote Virtual WAN networks is enabled.
		virtual_wan_traffic_enabled?: bool

		// The routing type of the Virtual Network Gateway.
		vpn_type?: string
	})

	#bgp_settings: close({
		peering_addresses?: matchN(1, [
			_#defs."/$defs/bgp_settings/$defs/peering_addresses",
			list.MaxItems(2) & [..._#defs."/$defs/bgp_settings/$defs/peering_addresses"],
		])

		// The Autonomous System Number (ASN) to use as part of the BGP.
		asn?: number

		// The weight added to routes which have been learned through BGP peering.
		peer_weight?: number
	})

	#custom_route: close({
		// A list of address blocks reserved for this Virtual Network in CIDR notation.
		address_prefixes?: [...string]
	})

	#ip_configuration: close({
		// A user-defined name of the IP configuration.
		name?: string

		// How the private IP address of the gateway's virtual interface is assigned.
		private_ip_address_allocation?: string

		// The ID of the public IP address to associate with the Virtual Network Gateway.
		public_ip_address_id?: string

		// The ID of the gateway subnet of a Virtual Network in which the Virtual
		// Network Gateway will be created. It is mandatory that the associated subnet
		// is named `GatewaySubnet`. Therefore, each Virtual Network can contain at
		// most a single Virtual Network Gateway.
		subnet_id!: string
	})

	#policy_group: close({
		policy_member!: matchN(1, [
			_#defs."/$defs/policy_group/$defs/policy_member",
			list.MinItems(1) & [..._#defs."/$defs/policy_group/$defs/policy_member"],
		])

		// Whether this is a Default Virtual Network Gateway Policy Group.
		is_default?: bool

		// The name of the Virtual Network Gateway Policy Group.
		name!: string

		// The priority for the Virtual Network Gateway Policy Group.
		priority?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#vpn_client_configuration: close({
		ipsec_policy?: matchN(1, [
			_#defs."/$defs/vpn_client_configuration/$defs/ipsec_policy",
			list.MaxItems(1) & [..._#defs."/$defs/vpn_client_configuration/$defs/ipsec_policy"],
		])
		radius_server?: matchN(1, [
			_#defs."/$defs/vpn_client_configuration/$defs/radius_server",
			[..._#defs."/$defs/vpn_client_configuration/$defs/radius_server"],
		])
		revoked_certificate?: matchN(1, [
			_#defs."/$defs/vpn_client_configuration/$defs/revoked_certificate",
			[..._#defs."/$defs/vpn_client_configuration/$defs/revoked_certificate"],
		])
		root_certificate?: matchN(1, [
			_#defs."/$defs/vpn_client_configuration/$defs/root_certificate",
			[..._#defs."/$defs/vpn_client_configuration/$defs/root_certificate"],
		])
		virtual_network_gateway_client_connection?: matchN(1, [
			_#defs."/$defs/vpn_client_configuration/$defs/virtual_network_gateway_client_connection",
			[..._#defs."/$defs/vpn_client_configuration/$defs/virtual_network_gateway_client_connection"],
		])

		// The client ID of the Azure VPN application. See [Create an Active Directory
		// (AD) tenant for P2S OpenVPN protocol
		// connections](https://learn.microsoft.com/azure/vpn-gateway/openvpn-azure-ad-tenant-multi-app)
		// for values.
		aad_audience?: string

		// The STS URL for your tenant.
		aad_issuer?: string

		// AzureAD Tenant URL.
		aad_tenant?: string

		// The address space out of which IP addresses for VPN clients will be taken.
		// You can provide more than one address space, e.g. in CIDR notation.
		address_space!: [...string]

		// The address of the Radius server.
		radius_server_address?: string

		// The secret used by the Radius server.
		radius_server_secret?: string

		// List of the VPN authentication types for the Virtual Network Gateway.
		vpn_auth_types?: [...string]

		// List of the protocols supported by the VPN client. Values `SSTP` and `IkeV2`
		// are incompatible with the use of `aad_tenant`, `aad_audience` and
		// `aad_issuer`.
		vpn_client_protocols?: [...string]
	})

	_#defs: "/$defs/bgp_settings/$defs/peering_addresses": close({
		// A list of Azure custom APIPA addresses assigned to the BGP peer of the Virtual Network Gateway.
		apipa_addresses?: [...string]

		// A list of peering address assigned to the BGP peer of the Virtual Network Gateway.
		default_addresses?: [...string]

		// The name of the IP configuration of this Virtual Network Gateway. In case
		// there are multiple `ip_configuration` blocks defined, this property is
		// **required** to specify.
		ip_configuration_name?: string

		// A list of tunnel IP addresses assigned to the BGP peer of the Virtual Network Gateway.
		tunnel_ip_addresses?: [...string]
	})

	_#defs: "/$defs/policy_group/$defs/policy_member": close({
		// The name of the Virtual Network Gateway Policy Group Member.
		name!: string

		// The VPN Policy Member attribute type.
		type!: string

		// The value of attribute that is used for this Virtual Network Gateway Policy Group Member.
		value!: string
	})

	_#defs: "/$defs/vpn_client_configuration/$defs/ipsec_policy": close({
		// The DH Group, used in IKE Phase 1.
		dh_group!: string

		// The IKE encryption algorithm, used for IKE Phase 2.
		ike_encryption!: string

		// The IKE encryption integrity algorithm, used for IKE Phase 2.
		ike_integrity!: string

		// The IPSec encryption algorithm, used for IKE phase 1.
		ipsec_encryption!: string

		// The IPSec integrity algorithm, used for IKE phase 1.
		ipsec_integrity!: string

		// The Pfs Group, used in IKE Phase 2.
		pfs_group!: string

		// The IPSec Security Association payload size in KB for a Site-to-Site VPN tunnel.
		sa_data_size_in_kilobytes!: number

		// The IPSec Security Association lifetime in seconds for a Site-to-Site VPN tunnel.
		sa_lifetime_in_seconds!: number
	})

	_#defs: "/$defs/vpn_client_configuration/$defs/radius_server": close({
		// The address of the Radius Server.
		address!: string

		// The score of the Radius Server determines the priority of the server.
		score!: number

		// The secret that is used to communicate with the Radius Server.
		secret!: string
	})

	_#defs: "/$defs/vpn_client_configuration/$defs/revoked_certificate": close({
		// The name of the certificate resource.
		name!: string

		// The public data of the certificate.
		thumbprint!: string
	})

	_#defs: "/$defs/vpn_client_configuration/$defs/root_certificate": close({
		// A user-defined name of the root certificate.
		name!: string

		// The public certificate of the root certificate authority. The certificate
		// must be provided in Base-64 encoded X.509 format (PEM). In particular, this
		// argument *must not* include the `-----BEGIN CERTIFICATE-----` or `-----END
		// CERTIFICATE-----` markers, nor any newlines.
		public_cert_data!: string
	})

	_#defs: "/$defs/vpn_client_configuration/$defs/virtual_network_gateway_client_connection": close({
		// A list of address prefixes for P2S VPN Client.
		address_prefixes!: [...string]

		// The name of the Virtual Network Gateway Client Connection.
		name!: string

		// A list of names of Virtual Network Gateway Policy Groups.
		policy_group_names!: [...string]
	})
}
