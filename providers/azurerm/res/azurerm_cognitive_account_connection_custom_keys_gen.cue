package res

azurerm_cognitive_account_connection_custom_keys: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account_connection_custom_keys")
	close({
		timeouts?: #timeouts

		// The category of the connection.
		category!: string

		// The ID of the Cognitive Account.
		cognitive_account_id!: string

		// A mapping of custom keys for authentication. All values in this map are sensitive.
		custom_keys!: [string]: string
		id?: string

		// A mapping of metadata key-value pairs for the connection.
		metadata?: [string]: string

		// The name of the Cognitive Services Account Connection.
		name!: string

		// The target endpoint or resource for the connection.
		target!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
