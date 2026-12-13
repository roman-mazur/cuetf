package data

azurerm_monitor_diagnostic_categories: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_monitor_diagnostic_categories")
	close({
		timeouts?: #timeouts
		id?:       string

		// A list of the supported log category groups of this resource to send to the destination.
		log_category_groups?: [...string]

		// A list of the supported log category types of this resource to send to the destination.
		log_category_types?: [...string]

		// A list of the Metric Categories supported for this Resource.
		metrics?: [...string]

		// The ID of an existing Resource which Monitor Diagnostics Categories should be retrieved for.
		resource_id!: string
	})

	#timeouts: close({read?: string})
}
