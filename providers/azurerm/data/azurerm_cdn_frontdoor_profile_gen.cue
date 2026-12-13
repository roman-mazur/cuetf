package data

azurerm_cdn_frontdoor_profile: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cdn_frontdoor_profile")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Front Door Profile.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		log_scrubbing_rule?:  [...close({match_variable?: string})]

		// The UUID of the Front Door Profile which will be sent in the HTTP Header as
		// the `X-Azure-FDID` attribute.
		resource_guid?: string

		// The maximum response timeout in seconds.
		response_timeout_seconds?: number

		// The SKU for this Front Door Profile.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
