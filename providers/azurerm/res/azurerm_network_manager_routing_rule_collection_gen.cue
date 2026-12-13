package res

azurerm_network_manager_routing_rule_collection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_routing_rule_collection")
	close({
		timeouts?: #timeouts

		// Whether to enable the BGP route propagation.
		bgp_route_propagation_enabled?: bool

		// The description of the Network Manager Routing Rule Collection.
		description?: string
		id?:          string

		// The name which should be used for this Network Manager Routing Rule Collection.
		name!: string

		// A list of Network Group IDs which this Network Manager Routing Rule Collection applies to.
		network_group_ids!: [...string]

		// The ID of the Network Manager Routing Configuration.
		routing_configuration_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
