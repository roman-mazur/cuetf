package res

import "list"

azurerm_confidential_ledger: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_confidential_ledger")
	close({
		azuread_based_service_principal!: matchN(1, [
			#azuread_based_service_principal,
			list.MinItems(1) & [...#azuread_based_service_principal],
		])
		certificate_based_security_principal?: matchN(1, [
			#certificate_based_security_principal,
			[...#certificate_based_security_principal],
		])
		timeouts?: #timeouts
		id?:       string

		// The Identity Service Endpoint for this Confidential Ledger.
		identity_service_endpoint?: string

		// The Endpoint for this Confidential Ledger.
		ledger_endpoint?: string

		// The type of Confidential Ledger.
		ledger_type!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Confidential Ledger.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#azuread_based_service_principal: close({
		// The Ledger Role to grant this AzureAD Service Principal.
		ledger_role_name!: string

		// The Principal ID of the AzureAD Service Principal.
		principal_id!: string

		// The Tenant ID for this AzureAD Service Principal.
		tenant_id!: string
	})

	#certificate_based_security_principal: close({
		// The Ledger Role to grant this Certificate Security Principal.
		ledger_role_name!: string

		// The public key, in PEM format, of the certificate used by this identity to
		// authenticate with the Confidential Ledger.
		pem_public_key!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
