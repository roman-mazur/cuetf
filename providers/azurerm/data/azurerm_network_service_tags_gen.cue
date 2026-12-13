package data

azurerm_network_service_tags: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_service_tags")
	close({
		timeouts?: #timeouts

		// List of address prefixes for the service type (and optionally a specific region).
		address_prefixes?: [...string]
		id?:               string

		// List of IPv4 addresses for the service type (and optionally a specific region).
		ipv4_cidrs?: [...string]

		// List of IPv6 addresses for the service type (and optionally a specific region).
		ipv6_cidrs?: [...string]

		// The Azure Region in which to provision the resource.
		location!: string

		// The Azure Region in which to provision the resource.
		location_filter?: string

		// The name of this Service Tags block.
		name?: string

		// The type of the service for which address prefixes will be fetched. Available
		// service tags can be found here: [Available service
		// tags](https://learn.microsoft.com/azure/virtual-network/service-tags-overview#available-service-tags).
		service!: string
	})

	#timeouts: close({read?: string})
}
