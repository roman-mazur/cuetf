package res

azurerm_storage_share_file: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_share_file")
	close({
		timeouts?: #timeouts

		// Sets the file's Content-Disposition header.
		content_disposition?: string

		// Which content encodings have been applied to the file.
		content_encoding?: string

		// The length in bytes of the file content.
		content_length?: number

		// The MD5 sum of the file contents.
		content_md5?: string

		// The content type of the share file.
		content_type?: string
		id?:           string

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string

		// The name (or path) of the File that should be created within this File Share.
		name!: string

		// The Storage Share directory that you would like the file placed into.
		path?: string

		// An absolute path to a file on the local system.
		source?: string

		// The content for this file specified inline.
		source_content?: string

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
