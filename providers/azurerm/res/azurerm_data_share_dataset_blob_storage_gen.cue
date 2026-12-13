package res

import "list"

azurerm_data_share_dataset_blob_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_share_dataset_blob_storage")
	close({
		storage_account!: matchN(1, [#storage_account, list.MaxItems(1) & list.MinItems(1) & [...#storage_account]])
		timeouts?:        #timeouts

		// The name of the Storage Account container to be shared with the receiver.
		container_name!: string

		// The ID of the Data Share in which this Data Share Blob Storage Dataset should be created.
		data_share_id!: string

		// The name of the Data Share Dataset.
		display_name?: string

		// The path of the file in the Storage Container to be shared with the receiver.
		file_path?: string

		// The path of the folder in the Storage Container to be shared with the receiver.
		folder_path?: string
		id?:          string

		// The name which should be used for this Data Share Blob Storage Dataset.
		name!: string
	})

	#storage_account: close({
		// The name of the Storage Account to be shared with the receiver.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The subscription ID of the Storage Account to be shared with the receiver.
		subscription_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
