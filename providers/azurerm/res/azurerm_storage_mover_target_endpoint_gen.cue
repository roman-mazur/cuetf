package res

azurerm_storage_mover_target_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_mover_target_endpoint")
	close({
		timeouts?: #timeouts

		// A description for the Storage Mover Target Endpoint.
		description?: string
		id?:          string

		// The name which should be used for this Storage Mover Target Endpoint.
		name!: string

		// The ID of the Storage Account for this Storage Mover Target Endpoint.
		storage_account_id!: string

		// The name of the storage blob container for this Storage Mover Target Endpoint.
		storage_container_name!: string

		// The ID of the Storage Mover for this Storage Mover Target Endpoint.
		storage_mover_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
