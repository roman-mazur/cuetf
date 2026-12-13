package data

azurerm_oracle_adbs_national_character_sets: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_adbs_national_character_sets")
	close({
		timeouts?:       #timeouts
		character_sets?: [...close({character_set?: string})]

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string
	})

	#timeouts: close({read?: string})
}
