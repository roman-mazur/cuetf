package data

azurerm_location: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_location")
	close({
		timeouts?: #timeouts

		// The display name of the location.
		display_name?: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string
		zone_mappings?: [...close({
			logical_zone?:  string
			physical_zone?: string
		})]
	})

	#timeouts: close({read?: string})
}
