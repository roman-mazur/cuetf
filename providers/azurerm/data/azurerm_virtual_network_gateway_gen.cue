package data

azurerm_virtual_network_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_network_gateway")
	close({
		timeouts?: #timeouts

		// Whether this is an Active-Active Gateway.
		active_active?: bool

		// Whether BGP (Border Gateway Protocol) will be enabled for this Virtual Network Gateway.
		bgp_enabled?: bool
		bgp_settings?: [...close({
			asn?:             number
			peer_weight?:     number
			peering_address?: string
		})]

		// The ID of the Local Network Gateway through which outbound Internet traffic
		// from the Virtual Network in which the gateway is created will be routed
		// (*forced tunneling*). Refer to the [Azure documentation on forced
		// tunneling](https://learn.microsoft.com/azure/vpn-gateway/vpn-gateway-forced-tunneling-rm).
		default_local_network_gateway_id?: string
		custom_route?:                     [...close({address_prefixes?: [...string]})]

		// The Generation of the Virtual Network Gateway.
		generation?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Virtual Network Gateway.
		name!: string
		id?:   string

		// Whether a private IP will be used for this gateway for connections.
		private_ip_address_enabled?: bool
		ip_configuration?: [...close({
			id?:                            string
			name?:                          string
			private_ip_address?:            string
			private_ip_address_allocation?: string
			public_ip_address_id?:          string
			subnet_id?:                     string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Configuration of the size and capacity of the Virtual Network Gateway.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The type of the Virtual Network Gateway.
		type?: string

		// The routing type of the Virtual Network Gateway.
		vpn_type?: string
		vpn_client_configuration?: [...close({
			aad_audience?:          string
			aad_issuer?:            string
			aad_tenant?:            string
			address_space?:         [...string]
			radius_server_address?: string
			radius_server_secret?:  string
			revoked_certificate?: [...close({
				name?:       string
				thumbprint?: string
			})]
			root_certificate?: [...close({
				name?:             string
				public_cert_data?: string
			})]
			vpn_client_protocols?: [...string]
		})]
	})

	#timeouts: close({read?: string})
}
