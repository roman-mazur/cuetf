package data

azurerm_cdn_frontdoor_firewall_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cdn_frontdoor_firewall_policy")
	close({
		timeouts?: #timeouts

		// The Front Door Firewall Policy Captcha cookie lifetime in minutes.
		captcha_cookie_expiration_in_minutes?: number

		// The enabled state of the Front Door Firewall Policy.
		enabled?: bool

		// The Front Door Profiles frontend endpoints associated with this Front Door Firewall Policy.
		frontend_endpoint_ids?: [...string]
		id?:                    string

		// The Front Door Firewall Policy JavaScript challenge cookie lifetime in minutes.
		js_challenge_cookie_expiration_in_minutes?: number

		// The Front Door Firewall Policy mode.
		mode?: string

		// The name of the Front Door Firewall Policy.
		name!: string

		// The redirect URL for the client.
		redirect_url?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU's pricing tier for this Front Door Firewall Policy.
		sku_name?: string
	})

	#timeouts: close({read?: string})
}
