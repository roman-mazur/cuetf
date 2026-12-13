package res

import "list"

azurerm_data_factory_dataset_binary: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_dataset_binary")
	close({
		azure_blob_storage_location?: matchN(1, [
			#azure_blob_storage_location,
			list.MaxItems(1) & [...#azure_blob_storage_location],
		])
		compression?:          matchN(1, [#compression, list.MaxItems(1) & [...#compression]])
		http_server_location?: matchN(1, [#http_server_location, list.MaxItems(1) & [...#http_server_location]])
		sftp_server_location?: matchN(1, [#sftp_server_location, list.MaxItems(1) & [...#sftp_server_location]])
		timeouts?:             #timeouts

		// A map of additional properties to associate with the Data Factory Binary Dataset.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Binary Dataset.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Dataset.
		description?: string

		// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
		folder?: string
		id?:     string

		// The Data Factory Linked Service name in which to associate the Binary Dataset with.
		linked_service_name!: string

		// The name of the Data Factory Binary Dataset. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A list of parameters to associate with the Data Factory Binary Dataset.
		parameters?: [string]: string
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

		// The filename of the file in the blob container.
		filename?: string

		// The folder path to the file in the blob container.
		path?: string
	})

	#compression: close({
		// The level of compression.
		level?: string

		// The type of compression used during transport.
		type!: string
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

	#sftp_server_location: close({
		// Whether the `filename` is using dynamic expression, function or system variables.
		dynamic_filename_enabled?: bool

		// Whether the `path` is using dynamic expression, function or system variables.
		dynamic_path_enabled?: bool

		// The filename of the file on the SFTP server.
		filename!: string

		// The folder path to the file on the SFTP server.
		path!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
