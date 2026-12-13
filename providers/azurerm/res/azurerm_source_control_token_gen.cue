package res

azurerm_source_control_token: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_source_control_token")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Access Token.
		token!: string

		// The Access Token Secret.
		token_secret?: string

		// The Token type.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
