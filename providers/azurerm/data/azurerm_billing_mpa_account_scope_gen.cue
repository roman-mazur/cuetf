package data

azurerm_billing_mpa_account_scope: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_billing_mpa_account_scope")
	close({
		timeouts?: #timeouts

		// The Billing Account Name of the MPA account.
		billing_account_name!: string

		// The Customer Name in the above Billing Account.
		customer_name!: string
		id?:            string
	})

	#timeouts: close({read?: string})
}
