package res

azurerm_network_manager_ipam_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_ipam_pool")
	close({
		timeouts?: #timeouts

		// A list of IPv4 or IPv6 IP address prefixes.
		address_prefixes!: [...string]

		// The description of the Network Manager IPAM Pool.
		description?: string

		// The display name for the Network Manager IPAM Pool.
		display_name?: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Network Manager IPAM Pool.
		name!: string

		// The ID of the Network Manager.
		network_manager_id!: string

		// The name of the parent IPAM Pool.
		parent_pool_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
