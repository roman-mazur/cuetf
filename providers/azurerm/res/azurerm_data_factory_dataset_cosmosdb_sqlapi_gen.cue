package res

azurerm_data_factory_dataset_cosmosdb_sqlapi: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_dataset_cosmosdb_sqlapi")
	close({
		schema_column?: matchN(1, [#schema_column, [...#schema_column]])
		timeouts?:      #timeouts
		additional_properties?: [string]: string
		annotations?:         [...string]
		collection_name?:     string
		data_factory_id!:     string
		description?:         string
		folder?:              string
		id?:                  string
		linked_service_name!: string
		name!:                string
		parameters?: [string]: string
	})

	#schema_column: close({
		description?: string
		name!:        string
		type?:        string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
