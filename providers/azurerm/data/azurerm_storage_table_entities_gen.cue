package data

azurerm_storage_table_entities: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_table_entities")
	close({
		timeouts?: #timeouts

		// The filter used to retrieve the entities.
		filter!: string
		id?:     string

		// A list of properties to select from the returned Storage Table Entities.
		select?: [...string]
		items?: [...close({
			partition_key?: string
			properties?: [string]: string
			row_key?: string
		})]

		// The Storage Table ID where the entities exist.
		storage_table_id!: string
	})

	#timeouts: close({read?: string})
}
