package res

azurerm_palo_alto_local_rulestack_fqdn_list: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_local_rulestack_fqdn_list")
	close({
		timeouts?: #timeouts

		// The comment for Audit purposes.
		audit_comment?: string

		// The description for the FQDN List.
		description?: string

		// A list of Fully Qualified Domain Names.
		fully_qualified_domain_names!: [...string]
		id?:                           string

		// The name which should be used for this Palo Alto Local Rulestack FQDN List.
		name!: string

		// The ID of the Palo Alto Local Rulestack.
		rulestack_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
