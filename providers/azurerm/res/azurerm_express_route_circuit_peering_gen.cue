package res

import "list"

azurerm_express_route_circuit_peering: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_express_route_circuit_peering")
	close({
		ipv6?: matchN(1, [#ipv6, list.MaxItems(1) & [...#ipv6]])
		microsoft_peering_config?: matchN(1, [
			#microsoft_peering_config,
			list.MaxItems(1) & [...#microsoft_peering_config],
		])
		timeouts?: #timeouts

		// The ASN used by Azure.
		azure_asn?: number

		// The name of the ExpressRoute Circuit in which to create the Peering.
		express_route_circuit_name!: string
		gateway_manager_etag?:       string

		// A boolean value indicating whether the IPv4 peering is enabled.
		ipv4_enabled?: bool
		id?:           string

		// Either a 16-bit or a 32-bit ASN. Can either be public or private.
		peer_asn?: number

		// The type of the ExpressRoute Circuit Peering.
		peering_type!: string

		// The Primary Port used by Azure for this Peering.
		primary_azure_port?: string

		// A `/30` subnet for the primary link.
		primary_peer_address_prefix?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Route Filter. Only available when `peering_type` is set to `MicrosoftPeering`.
		route_filter_id?: string

		// The Secondary Port used by Azure for this Peering.
		secondary_azure_port?: string

		// A `/30` subnet for the secondary link.
		secondary_peer_address_prefix?: string

		// The shared key.
		shared_key?: string

		// A valid VLAN ID to establish this peering on.
		vlan_id!: number
	})

	#ipv6: close({
		microsoft_peering?: matchN(1, [
			_#defs."/$defs/ipv6/$defs/microsoft_peering",
			list.MaxItems(1) & [..._#defs."/$defs/ipv6/$defs/microsoft_peering"],
		])
		enabled?:                       bool
		primary_peer_address_prefix!:   string
		route_filter_id?:               string
		secondary_peer_address_prefix!: string
	})

	#microsoft_peering_config: close({
		advertised_communities?:     [...string]
		advertised_public_prefixes!: [...string]
		customer_asn?:               number
		routing_registry_name?:      string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/ipv6/$defs/microsoft_peering": close({
		advertised_communities?:     [...string]
		advertised_public_prefixes?: [...string]
		customer_asn?:               number
		routing_registry_name?:      string
	})
}
