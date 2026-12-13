package data

azurerm_vpn_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_vpn_gateway")
	close({
		timeouts?: #timeouts
		bgp_settings?: [...close({
			asn?:                 number
			bgp_peering_address?: string
			instance_0_bgp_peering_address?: [...close({
				custom_ips?:          [...string]
				default_ips?:         [...string]
				ip_configuration_id?: string
				tunnel_ips?:          [...string]
			})]
			instance_1_bgp_peering_address?: [...close({
				custom_ips?:          [...string]
				default_ips?:         [...string]
				ip_configuration_id?: string
				tunnel_ips?:          [...string]
			})]
			peer_weight?: number
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The Name of the VPN Gateway.
		name!: string
		ip_configuration?: [...close({
			id?:                 string
			private_ip_address?: string
			public_ip_address?:  string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Scale Unit of this VPN Gateway.
		scale_unit?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Hub within which this VPN Gateway has been created.
		virtual_hub_id?: string
	})

	#timeouts: close({read?: string})
}
