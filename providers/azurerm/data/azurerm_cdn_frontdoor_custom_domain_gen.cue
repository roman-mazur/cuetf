package data

azurerm_cdn_frontdoor_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cdn_frontdoor_custom_domain")
	close({
		timeouts?: #timeouts

		// The ID of the Front Door Profile which the Front Door Custom Domain is bound to.
		cdn_frontdoor_profile_id?: string

		// The ID of the Azure DNS Zone which should be used for this Front Door Custom Domain.
		dns_zone_id?: string

		// The date and time that the token expires.
		expiration_date?: string

		// The host name of the domain.
		host_name?: string
		id?:        string

		// The name of the Front Door Custom Domain.
		name!: string

		// The name of the Front Door Profile which the Front Door Custom Domain is bound to.
		profile_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The challenge used for DNS TXT record or file based validation.
		validation_token?: string
		tls?: [...close({
			cdn_frontdoor_secret_id?: string
			certificate_type?:        string
			cipher_suite?: [...close({
				custom_ciphers?: [...close({
					tls12?: [...string]
					tls13?: [...string]
				})]
				type?: string
			})]
			minimum_version?: string
		})]
	})

	#timeouts: close({read?: string})
}
