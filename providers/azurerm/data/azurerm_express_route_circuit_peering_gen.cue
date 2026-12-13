package data

azurerm_express_route_circuit_peering: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_express_route_circuit_peering")
	close({
		timeouts?: #timeouts

		// The ASN used by Azure for the peering.
		azure_asn?: number

		// The name of the ExpressRoute Circuit in which to create the Peering.
		express_route_circuit_name!: string
		gateway_manager_etag?:       string

		// Whether IPv4 is enabled.
		ipv4_enabled?: bool
		id?:           string

		// A block describing the IPv6 configuration, if enabled.
		ipv6?: [...close({
			enabled?: bool
			microsoft_peering?: [...close({
				advertised_communities?:     [...string]
				advertised_public_prefixes?: [...string]
				customer_asn?:               number
				routing_registry_name?:      string
			})]
			primary_peer_address_prefix?:   string
			route_filter_id?:               string
			secondary_peer_address_prefix?: string
		})]

		// A block describing the Microsoft Peering configuration, if applicable.
		microsoft_peering_config?: [...close({
			advertised_communities?:     [...string]
			advertised_public_prefixes?: [...string]
			customer_asn?:               number
			routing_registry_name?:      string
		})]

		// The type of the ExpressRoute Circuit Peering.
		peering_type!: string

		// The primary port used by Azure for this peering.
		primary_azure_port?: string
		peer_asn?:           number

		// The primary peer address prefix.
		primary_peer_address_prefix?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The ID of the Route Filter.
		route_filter_id?: string

		// The secondary port used by Azure for this peering.
		secondary_azure_port?: string

		// The secondary peer address prefix.
		secondary_peer_address_prefix?: string

		// The VLAN ID used for this peering.
		vlan_id?:    number
		shared_key?: string
	})

	#timeouts: close({read?: string})
}
