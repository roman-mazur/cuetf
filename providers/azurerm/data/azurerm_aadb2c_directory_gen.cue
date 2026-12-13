package data

azurerm_aadb2c_directory: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_aadb2c_directory")
	close({
		timeouts?: #timeouts

		// The type of billing for the AAD B2C tenant.
		billing_type?: string

		// Location in which the B2C tenant is hosted and data resides. See [official
		// docs](https://aka.ms/B2CDataResidency) for more information.
		data_residency_location?: string

		// Domain name of the B2C tenant, including the `.onmicrosoft.com` suffix.
		domain_name!: string

		// The date from which the billing type took effect. May not be populated until
		// after the first billing cycle.
		effective_start_date?: string
		id?:                   string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Billing SKU for the B2C tenant. See [official
		// docs](https://aka.ms/b2cBilling) for more information.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Tenant ID for the AAD B2C tenant.
		tenant_id?: string
	})

	#timeouts: close({read?: string})
}
