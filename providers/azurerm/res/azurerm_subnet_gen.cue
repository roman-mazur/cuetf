package res

import "list"

azurerm_subnet: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_subnet")
	close({
		delegation?:                           matchN(1, [#delegation, [...#delegation]])
		ip_address_pool?:                      matchN(1, [#ip_address_pool, list.MaxItems(1) & [...#ip_address_pool]])
		service_endpoint?:                     matchN(1, [#service_endpoint, [...#service_endpoint]])
		timeouts?:                             #timeouts
		address_prefixes?:                     [...string]
		default_outbound_access_enabled?:      bool
		id?:                                   string
		name!:                                 string
		network_security_group_id?:            string
		network_security_group_id_wo?:         string
		network_security_group_id_wo_version?: number
		private_endpoint_network_policies?:    string
		private_link_service_network_policies_enabled?: bool
		resource_group_name!:                           string
		route_table_id?:                                string
		route_table_id_wo?:                             string
		route_table_id_wo_version?:                     number
		service_endpoint_policy_ids?:                   [...string]
		sharing_scope?:                                 string
		virtual_network_name!:                          string
	})

	#delegation: close({
		service_delegation!: matchN(1, [
			_#defs."/$defs/delegation/$defs/service_delegation",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/delegation/$defs/service_delegation"],
		])
		name!: string
	})

	#ip_address_pool: close({
		allocated_ip_address_prefixes?: [...string]
		id!:                            string
		number_of_ip_addresses!:        string
	})

	#service_endpoint: close({
		network_identifier?: string
		service!:            string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/delegation/$defs/service_delegation": close({
		actions?: [...string]
		name!:    string
	})
}
