package data

azurerm_route_filter: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_route_filter")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The Name of this Route Filter.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		rule?: [...close({
			access?:      string
			communities?: [...string]
			name?:        string
			rule_type?:   string
		})]
	})

	#timeouts: close({read?: string})
}
