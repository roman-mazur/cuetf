package res

azurerm_data_factory_dataset_snowflake: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_dataset_snowflake")
	close({
		schema_column?: matchN(1, [#schema_column, [...#schema_column]])
		timeouts?:      #timeouts

		// A map of additional properties to associate with the Data Factory Dataset Snowflake.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Dataset Snowflake.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Dataset Snowflake.
		description?: string

		// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
		folder?: string
		id?:     string

		// The Data Factory Linked Service name in which to associate the Dataset with.
		linked_service_name!: string

		// The name of the Data Factory Dataset Snowflake. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Dataset Snowflake.
		parameters?: [string]: string

		// The schema name of the Data Factory Dataset Snowflake.
		schema_name?: string

		// The table name of the Data Factory Dataset Snowflake.
		table_name?: string
	})

	#schema_column: close({
		// The name of the column.
		name!: string

		// The total number of digits allowed.
		precision?: number

		// The number of digits allowed to the right of the decimal point.
		scale?: number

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
