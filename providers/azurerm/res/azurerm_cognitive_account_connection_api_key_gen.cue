package res

azurerm_cognitive_account_connection_api_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account_connection_api_key")
	close({
		timeouts?: #timeouts

		// The API key for authentication. This field is sensitive.
		api_key!: string

		// The category of the connection.
		category!: string

		// The ID of the Cognitive Account.
		cognitive_account_id!: string
		id?:                   string

		// A mapping of metadata key-value pairs for the connection.
		metadata?: [string]: string

		// The name of the Cognitive Services Account Connection.
		name!: string

		// The target endpoint or resource for the connection.
		target?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
