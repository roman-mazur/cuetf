package res

azurerm_storage_share_directory: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_share_directory")
	close({
		timeouts?: #timeouts
		id?:       string

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string

		// The name (or path) of the Directory that should be created within this File Share.
		name!: string

		// The Storage Share URL in which this file will be placed into.
		storage_share_url!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
