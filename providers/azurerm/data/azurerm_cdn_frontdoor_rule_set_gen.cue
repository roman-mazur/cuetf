package data

azurerm_cdn_frontdoor_rule_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cdn_frontdoor_rule_set")
	close({
		timeouts?: #timeouts

		// The ID of the Front Door Profile within which this Front Door Rule Set exists.
		cdn_frontdoor_profile_id?: string
		id?:                       string

		// The name of the Front Door Rule Set to retrieve.
		name!: string

		// The name of the Front Door Profile where this Front Door Rule Set exists.
		profile_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
