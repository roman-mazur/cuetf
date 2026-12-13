package data

azurerm_billing_enrollment_account_scope: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_billing_enrollment_account_scope")
	close({
		timeouts?: #timeouts

		// The Billing Account Name of the Enterprise Account.
		billing_account_name!: string

		// The Enrollment Account Name in the above Enterprise Account.
		enrollment_account_name!: string
		id?:                      string
	})

	#timeouts: close({read?: string})
}
