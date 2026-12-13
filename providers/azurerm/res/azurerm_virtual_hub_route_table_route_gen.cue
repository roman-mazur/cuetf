package res

azurerm_virtual_hub_route_table_route: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub_route_table_route")
	close({
		timeouts?: #timeouts

		// A list of destination addresses for this route.
		destinations!: [...string]

		// The type of destinations.
		destinations_type!: string
		id?:                string

		// The name which should be used for this route.
		name!: string

		// The next hop's resource ID.
		next_hop!: string

		// The type of next hop.
		next_hop_type?: string

		// The ID of the Virtual Hub Route Table to link this route to.
		route_table_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
