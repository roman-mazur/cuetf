package res

azurerm_storage_sync_cloud_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_sync_cloud_endpoint")
	close({
		timeouts?: #timeouts

		// The Storage Share name to be synchronized in this Storage Sync Cloud Endpoint.
		file_share_name!: string
		id?:              string

		// The name which should be used for this Storage Sync Cloud Endpoint.
		name!: string

		// The ID of the Storage Account where the Storage Share exists.
		storage_account_id!: string

		// The Tenant ID of the Storage Account where the Storage Share exists.
		storage_account_tenant_id?: string

		// The ID of the Storage Sync Group where this Cloud Endpoint should be created.
		storage_sync_group_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
