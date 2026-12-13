package res

import "list"

azurerm_vpn_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vpn_gateway")
	close({
		bgp_settings?: matchN(1, [#bgp_settings, list.MaxItems(1) & [...#bgp_settings]])
		timeouts?:     #timeouts

		// Whether BGP route translation for NAT on this VPN Gateway is enabled.
		bgp_route_translation_for_nat_enabled?: bool
		id?:                                    string

		// The Azure Region in which to provision the resource.
		location!: string
		ip_configuration?: [...close({
			id?:                 string
			private_ip_address?: string
			public_ip_address?:  string
		})]

		// The name which should be used for this VPN Gateway.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Azure routing preference lets you choose how your traffic routes between
		// Azure and the internet. You can choose to route traffic either via the
		// Microsoft network (default value, `Microsoft Network`), or via the ISP
		// network (public internet, set to `Internet`). More context of the
		// configuration can be found in the [Microsoft
		// Docs](https://learn.microsoft.com/azure/virtual-wan/virtual-wan-site-to-site-portal#gateway)
		// to create a VPN Gateway.
		routing_preference?: string

		// The Scale Unit for this VPN Gateway.
		scale_unit?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Hub within which this VPN Gateway should be created.
		virtual_hub_id!: string
	})

	#bgp_settings: close({
		instance_0_bgp_peering_address?: matchN(1, [
			_#defs."/$defs/bgp_settings/$defs/instance_0_bgp_peering_address",
			list.MaxItems(1) & [..._#defs."/$defs/bgp_settings/$defs/instance_0_bgp_peering_address"],
		])
		instance_1_bgp_peering_address?: matchN(1, [
			_#defs."/$defs/bgp_settings/$defs/instance_1_bgp_peering_address",
			list.MaxItems(1) & [..._#defs."/$defs/bgp_settings/$defs/instance_1_bgp_peering_address"],
		])

		// The ASN of the BGP Speaker.
		asn!: number

		// The Address which should be used for the BGP Peering.
		bgp_peering_address?: string

		// The weight added to Routes learned from this BGP Speaker.
		peer_weight!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/bgp_settings/$defs/instance_0_bgp_peering_address": close({
		// A list of custom BGP peering addresses to assign to this instance.
		custom_ips!: [...string]

		// The list of default BGP peering addresses which belong to the pre-defined VPN
		// Gateway IP configuration.
		default_ips?: [...string]

		// The pre-defined ID of VPN Gateway IP Configuration.
		ip_configuration_id?: string

		// The list of tunnel public IP addresses which belong to the pre-defined VPN
		// Gateway IP configuration.
		tunnel_ips?: [...string]
	})

	_#defs: "/$defs/bgp_settings/$defs/instance_1_bgp_peering_address": close({
		// A list of custom BGP peering addresses to assign to this instance.
		custom_ips!: [...string]

		// The list of default BGP peering addresses which belong to the pre-defined VPN
		// Gateway IP configuration.
		default_ips?: [...string]

		// The pre-defined ID of VPN Gateway IP Configuration.
		ip_configuration_id?: string

		// The list of tunnel public IP addresses which belong to the pre-defined VPN
		// Gateway IP configuration.
		tunnel_ips?: [...string]
	})
}
