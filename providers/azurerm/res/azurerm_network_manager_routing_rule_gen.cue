package res

import "list"

azurerm_network_manager_routing_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_routing_rule")
	close({
		destination!: matchN(1, [#destination, list.MaxItems(1) & list.MinItems(1) & [...#destination]])
		next_hop!:    matchN(1, [#next_hop, list.MaxItems(1) & list.MinItems(1) & [...#next_hop]])
		timeouts?:    #timeouts

		// A description for the routing rule.
		description?: string
		id?:          string

		// The name of the Network Manager Routing Rule.
		name!: string

		// The ID of the Network Manager Routing Rule Collection.
		rule_collection_id!: string
	})

	#destination: close({
		// The destination address.
		address!: string

		// The type of destination.
		type!: string
	})

	#next_hop: close({
		// The address of the next hop.
		address?: string

		// The type of next hop.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
