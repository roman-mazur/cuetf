package res

import "list"

azurerm_data_factory_dataset_delimited_text: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_dataset_delimited_text")
	close({
		azure_blob_fs_location?: matchN(1, [#azure_blob_fs_location, list.MaxItems(1) & [...#azure_blob_fs_location]])
		azure_blob_storage_location?: matchN(1, [
			#azure_blob_storage_location,
			list.MaxItems(1) & [...#azure_blob_storage_location],
		])
		http_server_location?: matchN(1, [#http_server_location, list.MaxItems(1) & [...#http_server_location]])
		schema_column?:        matchN(1, [#schema_column, [...#schema_column]])
		timeouts?:             #timeouts

		// A map of additional properties to associate with the Data Factory Dataset.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Dataset.
		annotations?: [...string]

		// The column delimiter.
		column_delimiter?: string

		// The compression codec used to read/write text files. These values are case sensitive.
		compression_codec?: string

		// The compression ratio for the Data Factory Dataset. These values are case sensitive.
		compression_level?: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Dataset.
		description?: string

		// The encoding format for the file.
		encoding?: string

		// The escape character.
		escape_character?: string

		// When used as input, treat the first row of data as headers. When used as
		// output, write the headers into the output as the first row of data.
		first_row_as_header?: bool

		// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
		folder?: string
		id?:     string

		// The Data Factory Linked Service name in which to associate the Dataset with.
		linked_service_name!: string

		// The name of the Data Factory Dataset. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// The null value string.
		null_value?: string

		// A map of parameters to associate with the Data Factory Dataset.
		parameters?: [string]: string

		// The quote character.
		quote_character?: string

		// The row delimiter.
		row_delimiter?: string
	})

	#azure_blob_fs_location: close({
		// Whether the `file_system` is using dynamic expression, function or system variables.
		dynamic_file_system_enabled?: bool

		// Whether the `filename` is using dynamic expression, function or system variables.
		dynamic_filename_enabled?: bool

		// Whether the `path` is using dynamic expression, function or system variables.
		dynamic_path_enabled?: bool

		// The storage Data Lake gen2 file system on the Azure Blob Storage Account hosting the file.
		file_system?: string

		// The filename of the file.
		filename?: string

		// The folder path to the file.
		path?: string
	})

	#azure_blob_storage_location: close({
		// The container on the Azure Blob Storage Account hosting the file.
		container!: string

		// Whether the `container` is using dynamic expression, function or system variables.
		dynamic_container_enabled?: bool

		// Whether the `filename` is using dynamic expression, function or system variables.
		dynamic_filename_enabled?: bool

		// Whether the `path` is using dynamic expression, function or system variables.
		dynamic_path_enabled?: bool

		// The filename of the file.
		filename?: string

		// The folder path to the file. This can be an empty string.
		path?: string
	})

	#http_server_location: close({
		// Whether the `filename` is using dynamic expression, function or system variables.
		dynamic_filename_enabled?: bool

		// Whether the `path` is using dynamic expression, function or system variables.
		dynamic_path_enabled?: bool

		// The filename of the file on the web server.
		filename!: string

		// The folder path to the file on the web server.
		path!: string

		// The base URL to the web server hosting the file.
		relative_url!: string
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
