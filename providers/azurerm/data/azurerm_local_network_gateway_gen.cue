package data

azurerm_local_network_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_local_network_gateway")
	close({
		timeouts?: #timeouts

		// The list of string CIDRs representing the address spaces the gateway exposes.
		address_space?: [...string]
		bgp_settings?: [...close({
			asn?:                 number
			bgp_peering_address?: string
			peer_weight?:         number
		})]

		// The gateway IP address the Local Network Gateway uses.
		gateway_address?: string

		// The gateway FQDN the Local Network Gateway uses.
		gateway_fqdn?: string

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Local Network Gateway.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
