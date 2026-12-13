package res

import "list"

azurerm_express_route_circuit: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_express_route_circuit")
	close({
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// Allow the circuit to interact with classic (RDFE) resources.
		allow_classic_operations?: bool

		// The authorization key. This can be used to set up an ExpressRoute Circuit
		// with an ExpressRoute Port from another subscription.
		authorization_key?: string

		// The bandwidth in Gbps of the circuit being created on the Express Route Port.
		bandwidth_in_gbps?: number

		// The bandwidth in Mbps of the circuit being created on the Service Provider.
		bandwidth_in_mbps?: number

		// The ID of the Express Route Port this Express Route Circuit is based on.
		express_route_port_id?: string
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the ExpressRoute circuit.
		name!: string

		// The name of the peering location and **not** the Azure resource location.
		peering_location?: string

		// Enable [rate
		// limiting](https://learn.microsoft.com/azure/expressroute/rate-limit) for the
		// circuit. Only works with ExpressRoute Ports.
		rate_limiting_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The string needed by the service provider to provision the ExpressRoute circuit.
		service_key?: string

		// The name of the ExpressRoute Service Provider.
		service_provider_name?: string

		// The ExpressRoute circuit provisioning state from your chosen service provider.
		service_provider_provisioning_state?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#sku: close({
		// The billing mode for bandwidth.
		family!: string

		// The service tier.
		tier!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
