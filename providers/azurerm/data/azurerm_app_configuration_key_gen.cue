package data

azurerm_app_configuration_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_app_configuration_key")
	close({
		timeouts?: #timeouts

		// The ID of the App Configuration.
		configuration_store_id!: string

		// The content type of the App Configuration Key.
		content_type?: string

		// The ETag of the key.
		etag?: string
		id?:   string

		// The name of the App Configuration Key.
		key!: string

		// The label of the App Configuration Key.
		label?: string

		// Whether this App Configuration Key is locked to prevent changes.
		locked?: bool

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The type of the App Configuration Key.
		type?: string

		// The value of the App Configuration Key.
		value?: string

		// The ID of the vault secret this App Configuration Key refers to, when `type` is `vault`.
		vault_key_reference?: string
	})

	#timeouts: close({read?: string})
}
