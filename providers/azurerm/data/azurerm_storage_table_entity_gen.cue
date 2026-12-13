package data

azurerm_storage_table_entity: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_table_entity")
	close({
		timeouts?: #timeouts

		// A map of key/value pairs that describe the entity to be stored in the Storage Table.
		entity?: [string]: string
		id?: string

		// The key for the partition where the entity will be retrieved.
		partition_key!: string

		// The key for the row where the entity will be retrieved.
		row_key!: string

		// The Storage Table ID where the entity exists.
		storage_table_id!: string
	})

	#timeouts: close({read?: string})
}
