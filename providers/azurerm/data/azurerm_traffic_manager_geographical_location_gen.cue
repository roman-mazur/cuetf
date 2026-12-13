package data

azurerm_traffic_manager_geographical_location: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_traffic_manager_geographical_location")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Location, for example `World`, `Europe` or `Germany`.
		name!: string
	})

	#timeouts: close({read?: string})
}
