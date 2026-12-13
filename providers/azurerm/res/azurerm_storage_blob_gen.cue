package res

azurerm_storage_blob: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_blob")
	close({
		timeouts?: #timeouts

		// The access tier of the storage blob.
		access_tier?: string

		// Controls the [cache control
		// header](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Cache-Control)
		// content of the response when blob is requested.
		cache_control?: string

		// The MD5 sum of the blob contents. Cannot be defined if `source_uri` is
		// defined, or if blob type is Append or Page.
		content_md5?: string

		// The content type of the storage blob. Cannot be defined if `source_uri` is defined.
		content_type?: string

		// The encryption scope to use for this blob.
		encryption_scope?: string
		id?:               string

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string

		// The name of the storage blob.
		name!: string

		// The number of workers per CPU core to run for concurrent uploads.
		parallelism?: number

		// Used only for `page` blobs to specify the size in bytes of the blob to be created.
		size?: number

		// An absolute path to a file on the local system. This field cannot be
		// specified for Append blobs and cannot be specified if `source_content` or
		// `source_uri` is specified.
		source?: string

		// The content for this blob which should be defined inline. This field can only
		// be specified for Block blobs and cannot be specified if `source` or
		// `source_uri` is specified.
		source_content?: string

		// The URI of an existing blob, or a file in the Azure File service, to use as
		// the source contents for the blob to be created. This field cannot be
		// specified for Append blobs and cannot be specified if `source` or
		// `source_content` is specified.
		source_uri?: string

		// The ID of the Storage Container in which this blob should be created.
		storage_container_id!: string

		// The type of the storage blob to be created.
		type!: string

		// The URL of the blob.
		url?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
