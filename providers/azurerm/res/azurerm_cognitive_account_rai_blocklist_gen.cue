package res

azurerm_cognitive_account_rai_blocklist: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account_rai_blocklist")
	close({
		timeouts?: #timeouts

		// The ID of the Cognitive Services Account.
		cognitive_account_id!: string

		// A short description for the Cognitive Account Rai Blocklist.
		description?: string
		id?:          string

		// The name of the Cognitive Account Rai Blocklist.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
