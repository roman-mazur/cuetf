package data

azurerm_storage_account_static_website: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_account_static_website")
	close({
		timeouts?: #timeouts

		// The absolute path to a custom webpage that is used when a request is made
		// which does not correspond to an existing file.
		error_404_document?: string
		id?:                 string

		// The webpage that Azure Storage serves for requests to the root of a website or any subfolder.
		index_document?: string

		// The ID of the Storage Account where the Static Website exists.
		storage_account_id!: string
	})

	#timeouts: close({read?: string})
}
