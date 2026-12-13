package res

azurerm_data_share_dataset_data_lake_gen2: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_share_dataset_data_lake_gen2")
	close({
		timeouts?: #timeouts

		// The name of the Data Share Dataset.
		display_name?: string

		// The path of the file in the Data Lake file system to be shared with the receiver.
		file_path?: string

		// The name of the Data Lake file system to be shared with the receiver.
		file_system_name!: string

		// The folder path in the Data Lake file system to be shared with the receiver.
		folder_path?: string
		id?:          string

		// The name which should be used for this Data Share Data Lake Gen2 Dataset.
		name!: string

		// The resource ID of the Data Share where this Data Share Data Lake Gen2 Dataset should be created.
		share_id!: string

		// The resource ID of the Storage Account of the Data Lake file system to be
		// shared with the receiver.
		storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
