package data

azurerm_express_route_circuit: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_express_route_circuit")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the ExpressRoute circuit.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		peerings?: [...close({
			azure_asn?:                     number
			peer_asn?:                      number
			peering_type?:                  string
			primary_peer_address_prefix?:   string
			secondary_peer_address_prefix?: string
			shared_key?:                    string
			vlan_id?:                       number
		})]

		// The string needed by the service provider to provision the ExpressRoute circuit.
		service_key?: string

		// The ExpressRoute circuit provisioning state from your chosen service provider.
		service_provider_provisioning_state?: string
		service_provider_properties?: [...close({
			bandwidth_in_mbps?:     number
			peering_location?:      string
			service_provider_name?: string
		})]
		sku?: [...close({
			family?: string
			tier?:   string
		})]
	})

	#timeouts: close({read?: string})
}
