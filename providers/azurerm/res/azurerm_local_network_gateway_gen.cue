package res

import "list"

azurerm_local_network_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_local_network_gateway")
	close({
		bgp_settings?: matchN(1, [#bgp_settings, list.MaxItems(1) & [...#bgp_settings]])
		timeouts?:     #timeouts

		// The list of string CIDRs representing the address spaces the gateway exposes.
		address_space?: [...string]

		// The gateway IP address to connect with.
		gateway_address?: string

		// The gateway FQDN to connect with.
		gateway_fqdn?: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Local Network Gateway.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#bgp_settings: close({
		// The BGP speaker's ASN.
		asn!: number

		// The BGP peering address and BGP identifier of this BGP speaker.
		bgp_peering_address!: string

		// The weight added to routes learned from this BGP speaker.
		peer_weight?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
