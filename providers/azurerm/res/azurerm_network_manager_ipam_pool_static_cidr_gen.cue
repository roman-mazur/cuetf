package res

azurerm_network_manager_ipam_pool_static_cidr: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_ipam_pool_static_cidr")
	close({
		timeouts?: #timeouts

		// A list of IPv4 or IPv6 IP address prefixes which will be allocated to the Static CIDR.
		address_prefixes?: [...string]
		id?:               string

		// The ID of the Network Manager IP Address Management (IPAM) Pool.
		ipam_pool_id!: string

		// The name which should be used for this Network Manager IPAM Pool Static CIDR.
		name!: string

		// The number of IP addresses to allocate to the Static CIDR.
		number_of_ip_addresses_to_allocate?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
