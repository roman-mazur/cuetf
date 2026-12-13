package data

azurerm_storage_blob: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_storage_blob")
	close({
		timeouts?: #timeouts

		// The access tier of the storage blob.
		access_tier?: string

		// The cache control directive that is set on the blob.
		cache_control?: string

		// The MD5 sum of the blob contents.
		content_md5?: string

		// The content type of the storage blob.
		content_type?: string

		// The encryption scope for this blob.
		encryption_scope?: string
		id?:               string

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string

		// The name of the Blob.
		name!: string

		// The source URI used to copy the blob, if it was created from another blob.
		source_uri?: string

		// The ID of the Storage Container where the Blob exists.
		storage_container_id!: string

		// The type of the storage blob.
		type?: string

		// The URL of the storage blob.
		url?: string
	})

	#timeouts: close({read?: string})
}
