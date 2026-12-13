package data

azurerm_virtual_hub_route_table: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_hub_route_table")
	close({
		timeouts?: #timeouts
		id?:       string

		// List of labels associated with this Route Table.
		labels?: [...string]

		// The name of the Virtual Hub Route Table.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The ID of the Virtual Hub within which this Route Table is created.
		virtual_hub_id?: string
		route?: [...close({
			destinations?:      [...string]
			destinations_type?: string
			name?:              string
			next_hop?:          string
			next_hop_type?:     string
		})]
		virtual_hub_name!: string
	})

	#timeouts: close({read?: string})
}
