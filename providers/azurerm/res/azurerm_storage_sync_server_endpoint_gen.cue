package res

azurerm_storage_sync_server_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_sync_server_endpoint")
	close({
		timeouts?: #timeouts

		// Whether Cloud Tiering is Enabled.
		cloud_tiering_enabled?: bool
		id?:                    string

		// How the server initially downloads the Azure file share data.
		initial_download_policy?: string

		// How to handle the local cache.
		local_cache_mode?: string

		// The name which should be used for this Storage Sync.
		name!: string

		// The ID of the Registered Server that will be associate with the Storage Sync Server Endpoint.
		registered_server_id!: string

		// The path on the Windows Server to be synced to the Azure file share.
		server_local_path!: string

		// The ID of the Storage Sync Group where the Storage Sync Server Endpoint should exist.
		storage_sync_group_id!: string

		// Files older than the specified age will be tiered to the cloud.
		tier_files_older_than_days?: number

		// The percentage of free space on the volume to preserve.
		volume_free_space_percent?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
