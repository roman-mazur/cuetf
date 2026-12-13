package res

azurerm_iothub_endpoint_storage_container: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_endpoint_storage_container")
	close({
		timeouts?: #timeouts

		// Type used to authenticate against the storage endpoint.
		authentication_type?: string

		// Time interval at which blobs are written to storage.
		batch_frequency_in_seconds?: number

		// The connection string for the endpoint. This attribute can only be specified
		// and is mandatory when `authentication_type` is `keyBased`.
		connection_string?: string

		// The name of Storage Container in the Storage Account.
		container_name!: string

		// Encoding that is used to serialize messages to blobs.
		encoding?: string

		// URI of the Storage Container endpoint. This corresponds to the
		// `primary_blob_endpoint` of the parent Storage Account. This attribute can
		// only be specified and is mandatory when `authentication_type` is
		// `identityBased`.
		endpoint_uri?: string

		// File name format for the blob. All parameters are mandatory but can be reordered.
		file_name_format?: string
		id?:               string

		// ID of the User Managed Identity used to authenticate against the storage endpoint.
		identity_id?: string

		// The IoTHub ID for the endpoint.
		iothub_id!: string

		// Maximum number of bytes for each blob written to storage.
		max_chunk_size_in_bytes?: number

		// The name of the endpoint. The name must be unique across endpoint types. The
		// following names are reserved: `events`, `operationsMonitoringEvents`,
		// `fileNotifications` and `$default`.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The subscription ID for the endpoint.
		subscription_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
