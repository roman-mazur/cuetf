package data

azurerm_extended_locations: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_extended_locations")
	close({
		timeouts?: #timeouts

		// The available extended locations for the Azure Location.
		extended_locations?: [...string]
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string
	})

	#timeouts: close({read?: string})
}
