package data

azurerm_data_factory_trigger_schedules: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_data_factory_trigger_schedules")
	close({
		timeouts?: #timeouts

		// The ID of the Azure Data Factory to fetch trigger schedules from.
		data_factory_id!: string
		id?:              string

		// A list of trigger schedule names available in this Azure Data Factory.
		items?: [...string]
	})

	#timeouts: close({read?: string})
}
