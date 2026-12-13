package data

azurerm_subnet: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_subnet")
	close({
		timeouts?:       #timeouts
		address_prefix?: string

		// The address prefixes for the subnet.
		address_prefixes?: [...string]

		// Whether the default outbound access is enabled for the subnet.
		default_outbound_access_enabled?: bool

		// The name of the Subnet.
		name!: string
		id?:   string

		// The ID of the Network Security Group associated with the subnet.
		network_security_group_id?: string

		// Whether network policies are enabled for the Private Endpoint on the subnet.
		private_endpoint_network_policies?: string

		// Whether network policies are enabled for the Private Link Service on the subnet.
		private_link_service_network_policies_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The ID of the Route Table associated with this subnet.
		route_table_id?: string

		// The name of the Virtual Network this Subnet is located within.
		virtual_network_name!: string
		service_endpoint?: [...close({
			network_identifier?: string
			service?:            string
		})]
	})

	#timeouts: close({read?: string})
}
