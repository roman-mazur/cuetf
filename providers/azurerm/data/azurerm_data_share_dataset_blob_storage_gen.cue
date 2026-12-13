package data

azurerm_data_share_dataset_blob_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_data_share_dataset_blob_storage")
	close({
		timeouts?: #timeouts

		// The name of the Storage Account container to be shared with the receiver.
		container_name?: string

		// The ID of the Data Share in which this Data Share Blob Storage Dataset should be created.
		data_share_id!: string

		// The name of the Data Share Dataset.
		display_name?: string

		// The path of the file in the Storage Container to be shared with the receiver.
		file_path?: string

		// The folder path of the file in the Storage Container to be shared with the receiver.
		folder_path?: string
		id?:          string

		// The name of this Data Share Blob Storage Dataset.
		name!: string
		storage_account?: [...close({
			name?:                string
			resource_group_name?: string
			subscription_id?:     string
		})]
	})

	#timeouts: close({read?: string})
}
