package data

azurerm_cdn_frontdoor_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cdn_frontdoor_endpoint")
	close({
		timeouts?: #timeouts

		// Whether this Front Door Endpoint is enabled.
		enabled?: bool

		// The host name of the Front Door Endpoint, in the format
		// `{endpointName}.{dnsZone}` (for example, `contoso.azureedge.net`).
		host_name?: string
		id?:        string

		// The name of the Front Door Endpoint.
		name!: string

		// The name of the Front Door Profile within which Front Door Endpoint exists.
		profile_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
