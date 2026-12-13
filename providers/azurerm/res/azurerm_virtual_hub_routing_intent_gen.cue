package res

import "list"

azurerm_virtual_hub_routing_intent: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub_routing_intent")
	close({
		routing_policy!: matchN(1, [#routing_policy, list.MinItems(1) & [...#routing_policy]])
		timeouts?:       #timeouts
		id?:             string

		// The name which should be used for this Virtual Hub Routing Intent.
		name!: string

		// The resource ID of the Virtual Hub.
		virtual_hub_id!: string
	})

	#routing_policy: close({
		// A list of destinations which this routing policy is applicable to.
		destinations!: [...string]

		// The unique name for the routing policy.
		name!: string

		// The resource ID of the next hop on which this routing policy is applicable to.
		next_hop!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
