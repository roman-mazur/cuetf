package res

import "list"

azurerm_search_service_datasource_blob: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_search_service_datasource_blob")
	close({
		encryption_key?: matchN(1, [#encryption_key, list.MaxItems(1) & [...#encryption_key]])
		timeouts?:       #timeouts

		// The connection string to the Azure Blob Storage Account.
		connection_string_wo!: string

		// An integer value used to trigger an update for `connection_string_wo`.
		connection_string_wo_version!: number

		// The name of the Azure Blob Storage Container from which to read data.
		container_name!: string

		// A query string that filters the set of blobs in the container.
		container_query?: string

		// A description for this Search Service Blob Data Source.
		description?: string
		id?:          string

		// The name of the Search Service Blob Data Source.
		name!: string

		// The endpoint of the Search Service in which this Blob Data Source should be created.
		search_service_endpoint!: string

		// The name of the column that indicates soft deletion of a blob.
		soft_delete_column_name?: string

		// The value in the `soft_delete_column_name` column that indicates a soft-deleted blob.
		soft_delete_marker_value?: string
	})

	#encryption_key: close({
		// The Client ID of the Microsoft Entra ID application used for authentication.
		client_id?: string

		// The Client Secret of the Microsoft Entra ID application used for authentication.
		client_secret?: string

		// The ID of the Key Vault Key used for encryption.
		key_vault_key_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
