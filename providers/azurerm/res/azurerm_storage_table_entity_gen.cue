package res

azurerm_storage_table_entity: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_table_entity")
	close({
		timeouts?: #timeouts

		// A map of key/value pairs that describe the entity to be inserted/merged in to the Storage Table.
		entity!: [string]: string
		id?: string

		// The key for the partition where the entity will be inserted/merged.
		partition_key!: string

		// The key for the row where the entity will be inserted/merged.
		row_key!: string

		// The ID of the Storage Table in which this entity will be placed.
		storage_table_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
