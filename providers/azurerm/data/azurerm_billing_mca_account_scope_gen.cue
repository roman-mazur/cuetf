package data

azurerm_billing_mca_account_scope: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_billing_mca_account_scope")
	close({
		timeouts?: #timeouts

		// The Billing Account Name of the MCA account.
		billing_account_name!: string

		// The Billing Profile Name in the above Billing Account.
		billing_profile_name!: string
		id?:                   string

		// The Invoice Section Name in the above Billing Profile.
		invoice_section_name!: string
	})

	#timeouts: close({read?: string})
}
