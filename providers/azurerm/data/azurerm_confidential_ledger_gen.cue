package data

azurerm_confidential_ledger: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_confidential_ledger")
	close({
		timeouts?: #timeouts
		azuread_based_service_principal?: [...close({
			ledger_role_name?: string
			principal_id?:     string
			tenant_id?:        string
		})]

		// The Identity Service Endpoint for this Confidential Ledger.
		identity_service_endpoint?: string
		certificate_based_security_principal?: [...close({
			ledger_role_name?: string
			pem_public_key?:   string
		})]

		// The Endpoint for this Confidential Ledger.
		ledger_endpoint?: string
		id?:              string

		// The type of Confidential Ledger.
		ledger_type?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Confidential Ledger.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
