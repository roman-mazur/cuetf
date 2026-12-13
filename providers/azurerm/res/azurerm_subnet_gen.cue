package res

import "list"

azurerm_subnet: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_subnet")
	close({
		delegation?:       matchN(1, [#delegation, [...#delegation]])
		ip_address_pool?:  matchN(1, [#ip_address_pool, list.MaxItems(1) & [...#ip_address_pool]])
		service_endpoint?: matchN(1, [#service_endpoint, [...#service_endpoint]])
		timeouts?:         #timeouts

		// The address prefixes to use for the subnet.
		address_prefixes?: [...string]

		// Enable default outbound access to the internet for the subnet.
		default_outbound_access_enabled?: bool
		id?:                              string

		// The name of the subnet.
		name!: string

		// The ID of the Network Security Group to associate with the subnet.
		network_security_group_id_wo?: string
		network_security_group_id?:    string

		// An integer that must be incremented whenever `network_security_group_id_wo` is updated.
		network_security_group_id_wo_version?: number

		// Enable or Disable network policies for the Private Endpoint on the subnet.
		private_endpoint_network_policies?: string

		// Enable or Disable network policies for the Private Link Service on the subnet.
		private_link_service_network_policies_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Route Table to associate with the subnet.
		route_table_id_wo?: string

		// An integer that must be incremented whenever `route_table_id_wo` is updated.
		route_table_id_wo_version?: number
		route_table_id?:            string

		// The list of IDs of Service Endpoint Policies to associate with the subnet.
		service_endpoint_policy_ids?: [...string]

		// The sharing scope of the subnet.
		sharing_scope?: string

		// The name of the Virtual Network to which to attach the subnet.
		virtual_network_name!: string
	})

	#delegation: close({
		service_delegation!: matchN(1, [
			_#defs."/$defs/delegation/$defs/service_delegation",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/delegation/$defs/service_delegation"],
		])

		// A name for this delegation.
		name!: string
	})

	#ip_address_pool: close({
		// The list of IP address prefixes allocated to the subnet.
		allocated_ip_address_prefixes?: [...string]

		// The ID of the Network Manager IP Address Management (IPAM) Pool.
		id!: string

		// The number of IP addresses to allocated to the subnet.
		number_of_ip_addresses!: string
	})

	#service_endpoint: close({
		// The ARM resource ID of the network identifier to associate with the service endpoint.
		network_identifier?: string

		// The name of the Service endpoint to associate with the subnet.
		service!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/delegation/$defs/service_delegation": close({
		// A list of Actions which should be delegated. This list is specific to the service to delegate to.
		actions?: [...string]

		// The name of service to delegate to.
		name!: string
	})
}
