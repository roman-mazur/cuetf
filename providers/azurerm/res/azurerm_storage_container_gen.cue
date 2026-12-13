package res

azurerm_storage_container: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_container")
	close({
		timeouts?: #timeouts

		// The Access Level configured for this Container.
		container_access_type?:    string
		default_encryption_scope?: string

		// Whether to allow blobs to override the default encryption scope for this
		// container. Can only be set when specifying `default_encryption_scope`.
		encryption_scope_override_enabled?: bool

		// Whether an Immutability Policy is configured on this Storage Container.
		has_immutability_policy?: bool

		// Whether a legal hold is configured on this Storage Container.
		has_legal_hold?: bool

		// A mapping of metadata to assign to this resource.
		metadata?: [string]: string
		id?: string

		// The name of the Container which should be created within the Storage Account.
		name!: string

		// The ID of the Storage Account where the Container should be created.
		storage_account_id!: string

		// The data plane URL of the Storage Container in the format of `<storage blob
		// endpoint>/<container name>`. E.g.
		// `https://example.blob.core.windows.net/mycontainer`.
		url?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
