package res

azurerm_data_factory_dataset_http: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_dataset_http")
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

		// The relative URL based on the URL in the HTTP Linked Service.
		relative_url?: string

		// The body for the HTTP request.
		request_body?: string

		// The HTTP method for the HTTP request. (e.g. GET, POST).
		request_method?: string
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
