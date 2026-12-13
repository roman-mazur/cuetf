package res

azurerm_data_factory_dataset_azure_blob: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_dataset_azure_blob")
	close({
		schema_column?: matchN(1, [#schema_column, [...#schema_column]])
		timeouts?:      #timeouts

		// A map of additional properties to associate with the Data Factory Dataset.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Dataset.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Dataset.
		description?: string

		// Whether the `filename` is using dynamic expression, function or system variables.
		dynamic_filename_enabled?: bool

		// Whether the `path` is using dynamic expression, function or system variables.
		dynamic_path_enabled?: bool

		// The filename of the Azure Blob.
		filename?: string

		// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
		folder?: string
		id?:     string

		// The Data Factory Linked Service name in which to associate the Dataset with.
		linked_service_name!: string

		// The name of the Data Factory Dataset. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Dataset.
		parameters?: [string]: string

		// The path of the Azure Blob.
		path?: string
	})

	#schema_column: close({
		// The description of the column.
		description?: string

		// The name of the column.
		name!: string

		// Type of the column. These values are case sensitive.
		type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
