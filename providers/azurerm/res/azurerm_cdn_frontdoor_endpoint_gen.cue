package res

azurerm_cdn_frontdoor_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_endpoint")
	close({
		timeouts?: #timeouts

		// The ID of the Front Door Profile within which this Front Door Endpoint should exist.
		cdn_frontdoor_profile_id!: string

		// Whether this Front Door Endpoint is enabled.
		enabled?: bool

		// The host name of the Front Door Endpoint, in the format
		// `{endpointName}.{dnsZone}` (for example, `contoso.azureedge.net`).
		host_name?: string
		id?:        string

		// The name which should be used for this Front Door Endpoint.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
