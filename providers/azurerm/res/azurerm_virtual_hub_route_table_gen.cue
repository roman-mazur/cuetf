package res

azurerm_virtual_hub_route_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub_route_table")
	close({
		route?:    matchN(1, [#route, [...#route]])
		timeouts?: #timeouts
		id?:       string

		// List of labels associated with this Route Table.
		labels?: [...string]

		// The name which should be used for the Virtual Hub Route Table.
		name!: string

		// The ID of the Virtual Hub within which this Route Table should be created.
		virtual_hub_id!: string
	})

	#route: close({
		// A list of destination addresses for this route.
		destinations!: [...string]

		// The type of destinations.
		destinations_type!: string

		// The name which should be used for this route.
		name!: string

		// The next hop's resource ID.
		next_hop!: string

		// The type of next hop.
		next_hop_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
