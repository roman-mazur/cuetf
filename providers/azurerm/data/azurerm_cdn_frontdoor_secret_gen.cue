package data

azurerm_cdn_frontdoor_secret: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cdn_frontdoor_secret")
	close({
		timeouts?: #timeouts

		// The ID of the Front Door Profile within which this Front Door Secret exists.
		cdn_frontdoor_profile_id?: string
		id?:                       string

		// The name of the Front Door Secret.
		name!: string

		// The name of the Front Door Profile within which the Front Door Secret exists.
		profile_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		secret?: [...close({
			customer_certificate?: [...close({
				expiration_date?:           string
				key_vault_certificate_id?:  string
				subject_alternative_names?: [...string]
			})]
		})]
	})

	#timeouts: close({read?: string})
}
