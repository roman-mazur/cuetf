package data

azurerm_source_control_token: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_source_control_token")
	close({
		timeouts?: #timeouts
		id?:       string

		// The GitHub Token value.
		token?: string

		// The Token type.
		type!:         string
		token_secret?: string
	})

	#timeouts: close({read?: string})
}
