package res

azurerm_palo_alto_local_rulestack_prefix_list: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_local_rulestack_prefix_list")
	close({
		timeouts?: #timeouts

		// The comment for Audit purposes.
		audit_comment?: string

		// The description for the Prefix List.
		description?: string
		id?:          string

		// The name which should be used for this Palo Alto Local Rulestack Prefix List.
		name!: string

		// A list of Prefixes.
		prefix_list!: [...string]

		// The ID of the Local Rulestack on which to create this Prefix List.
		rulestack_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
