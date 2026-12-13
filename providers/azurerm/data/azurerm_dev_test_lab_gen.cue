package data

azurerm_dev_test_lab: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dev_test_lab")
	close({
		timeouts?: #timeouts

		// The ID of the Storage Account used for Artifact Storage.
		artifacts_storage_account_id?: string

		// The ID of the Default Premium Storage Account for this Dev Test Lab.
		default_premium_storage_account_id?: string

		// The ID of the Default Storage Account for this Dev Test Lab.
		default_storage_account_id?: string
		id?:                         string

		// The ID of the Key used for this Dev Test Lab.
		key_vault_id?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Dev Test Lab.
		name!: string

		// The ID of the Storage Account used for Storage of Premium Data Disk.
		premium_data_disk_storage_account_id?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The type of storage used by the Dev Test Lab.
		storage_type?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The unique immutable identifier of the Dev Test Lab.
		unique_identifier?: string
	})

	#timeouts: close({read?: string})
}
