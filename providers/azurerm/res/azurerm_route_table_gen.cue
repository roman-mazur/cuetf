package res

azurerm_route_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_route_table")
	close({
		timeouts?: #timeouts

		// Boolean flag which controls propagation of routes learned by BGP on that Route Table.
		bgp_route_propagation_enabled?: bool
		id?:                            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Route Table.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The collection of Subnets associated with this Route Table.
		subnets?: [...string]
		route?: [...close({
			address_prefix?:         string
			name?:                   string
			next_hop_in_ip_address?: string
			next_hop_type?:          string
		})]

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
