package res

azurerm_storage_mover_source_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_mover_source_endpoint")
	close({
		timeouts?: #timeouts

		// A description for the Storage Mover Source Endpoint.
		description?: string

		// The directory being exported from the server.
		export?: string

		// The host name or IP address of the server exporting the file system.
		host!: string
		id?:   string

		// The name which should be used for this Storage Mover Source Endpoint.
		name!: string

		// The NFS protocol version.
		nfs_version?: string

		// The ID of the Storage Mover for this Storage Mover Source Endpoint.
		storage_mover_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
