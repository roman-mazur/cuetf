package res

azurerm_storage_account_static_website: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_account_static_website")
	close({
		timeouts?: #timeouts

		// The absolute path to a custom webpage that should be used when a request is
		// made which does not correspond to an existing file.
		error_404_document?: string
		id?:                 string

		// The webpage that Azure Storage serves for requests to the root of a website
		// or any subfolder. For example, index.html.
		index_document?: string

		// The ID of the Storage Account to set Static Website on.
		storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
