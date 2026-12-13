package res

azurerm_app_service_certificate_order: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_certificate_order")
	close({
		timeouts?: #timeouts

		// Reasons why App Service Certificate is not renewable at the current moment.
		app_service_certificate_not_renewable_reasons?: [...string]

		// True if the certificate should be automatically renewed when it expires; otherwise, false.
		auto_renew?: bool

		// State of the Key Vault Secret.
		certificates?: [...close({
			certificate_name?:      string
			key_vault_id?:          string
			key_vault_secret_name?: string
			provisioning_state?:    string
		})]

		// Last CSR that was created for this order.
		csr?: string

		// The Distinguished Name for the App Service Certificate Order.
		distinguished_name?: string

		// Domain verification token.
		domain_verification_token?: string

		// Certificate expiration time.
		expiration_time?: string
		id?:              string

		// Certificate thumbprint intermediate certificate.
		intermediate_thumbprint?: string

		// Whether the private key is external.
		is_private_key_external?: bool

		// Certificate key size.
		key_size?: number

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the certificate.
		name!: string

		// Certificate product type, such as `Standard` or `WildCard`.
		product_type?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Certificate thumbprint for root certificate.
		root_thumbprint?: string

		// Certificate thumbprint for signed certificate.
		signed_certificate_thumbprint?: string

		// Current order status.
		status?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Duration in years (must be between `1` and `3`).
		validity_in_years?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
