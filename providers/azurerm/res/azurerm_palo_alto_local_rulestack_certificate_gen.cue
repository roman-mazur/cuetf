package res

azurerm_palo_alto_local_rulestack_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_local_rulestack_certificate")
	close({
		timeouts?: #timeouts

		// The comment for Audit purposes.
		audit_comment?: string

		// The description for the Certificate.
		description?: string
		id?:          string

		// The `versionless_id` of the Key Vault Certificate to use.
		key_vault_certificate_id?: string

		// The name which should be used for this Palo Alto Networks Rulestack Certificate.
		name!: string

		// The ID of the Palo Alto Local Rulestack.
		rulestack_id!: string

		// Whether a Self Signed Certificate should be used.
		self_signed?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
