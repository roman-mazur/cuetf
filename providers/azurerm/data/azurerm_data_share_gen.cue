package data

azurerm_data_share: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_data_share")
	close({
		timeouts?: #timeouts

		// The ID of the Data Share Account in which the Data Share is created.
		account_id!: string

		// The description of the Data Share.
		description?: string
		id?:          string

		// The kind of the Data Share.
		kind?: string

		// The name of this Data Share.
		name!: string

		// The terms of the Data Share.
		terms?: string
		snapshot_schedule?: [...close({
			name?:       string
			recurrence?: string
			start_time?: string
		})]
	})

	#timeouts: close({read?: string})
}
