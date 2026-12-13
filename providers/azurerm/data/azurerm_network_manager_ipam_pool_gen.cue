package data

azurerm_network_manager_ipam_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_manager_ipam_pool")
	close({
		timeouts?: #timeouts

		// A list of IPv4 or IPv6 IP address prefixes assigned to the Network Manager IPAM Pool.
		address_prefixes?: [...string]

		// The description of the Network Manager IPAM Pool.
		description?: string

		// The display name of the Network Manager IPAM Pool.
		display_name?: string
		id?:           string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Network Manager IPAM Pool.
		name!: string

		// The ID of the Network Manager.
		network_manager_id!: string

		// The name of the parent IPAM Pool.
		parent_pool_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
