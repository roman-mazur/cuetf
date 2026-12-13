package data

azurerm_storage_containers: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_containers")
	close({
		timeouts?: #timeouts
		containers?: [...close({
			data_plane_id?:       string
			name?:                string
			resource_manager_id?: string
		})]

		// A prefix match used for the Storage Container `name` field.
		name_prefix?: string
		id?:          string

		// The ID of the Storage Account that the Storage Containers reside in.
		storage_account_id!: string
	})

	#timeouts: close({read?: string})
}
