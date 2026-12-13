package data

azurerm_app_configuration_keys: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_app_configuration_keys")
	close({
		timeouts?: #timeouts

		// The ID of the App Configuration.
		configuration_store_id!: string
		id?:                     string

		// The name of the App Configuration Keys to look up.
		key?: string
		items?: [...close({
			content_type?: string
			etag?:         string
			key?:          string
			label?:        string
			locked?:       bool
			tags?: [string]: string
			type?:                string
			value?:               string
			vault_key_reference?: string
		})]

		// The label of the App Configuration Keys tp look up.
		label?: string
	})

	#timeouts: close({read?: string})
}
