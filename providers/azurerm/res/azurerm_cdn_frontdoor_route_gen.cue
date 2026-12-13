package res

import "list"

azurerm_cdn_frontdoor_route: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_route")
	close({
		cache?:    matchN(1, [#cache, list.MaxItems(1) & [...#cache]])
		timeouts?: #timeouts

		// The IDs of the Front Door Custom Domains which are associated with this Front Door Route.
		cdn_frontdoor_custom_domain_ids?: [...string]

		// The resource ID of the Front Door Endpoint where this Front Door Route should exist.
		cdn_frontdoor_endpoint_id!: string

		// The resource ID of the Front Door Origin Group where this Front Door Route should be created.
		cdn_frontdoor_origin_group_id!: string

		// One or more Front Door Origin resource IDs for this Front Door Route.
		cdn_frontdoor_origin_ids?: [...string]

		// A directory path on the Front Door Origin that can be used to retrieve
		// content (e.g. `contoso.cloudapp.net/originpath`).
		cdn_frontdoor_origin_path?: string

		// A list of the Front Door Rule Set IDs which should be assigned to this Front Door Route.
		cdn_frontdoor_rule_set_ids?: [...string]

		// Whether this Front Door Route is enabled.
		enabled?: bool

		// The Protocol that will be use when forwarding traffic to backends.
		forwarding_protocol?: string

		// Whether to automatically redirect HTTP traffic to HTTPS traffic.
		https_redirect_enabled?: bool
		id?:                     string

		// Whether this Front Door Route should be linked to the default endpoint.
		link_to_default_domain?: bool

		// The name which should be used for this Front Door Route.
		name!: string

		// The route patterns of the rule.
		patterns_to_match!: [...string]

		// One or more Protocols supported by this Front Door Route.
		supported_protocols!: [...string]
	})

	#cache: close({
		// Whether content compression is enabled.
		compression_enabled?: bool

		// A list of one or more `Content types` (formerly known as `MIME types`) to compress.
		content_types_to_compress?: [...string]

		// How the Front Door Route will cache requests that include query strings.
		query_string_caching_behavior?: string

		// Query strings to include or ignore.
		query_strings?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
