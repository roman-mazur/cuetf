package res

import "list"

azurerm_cdn_frontdoor_origin: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_origin")
	close({
		private_link?: matchN(1, [#private_link, list.MaxItems(1) & [...#private_link]])
		timeouts?:     #timeouts

		// The ID of the Front Door Origin Group within which this Front Door Origin should exist.
		cdn_frontdoor_origin_group_id!: string

		// Whether certificate name checks are enabled for this origin.
		certificate_name_check_enabled!: bool

		// Whether the origin should be enabled.
		enabled?: bool

		// The IPv4 address, IPv6 address or Domain name of the Origin.
		host_name!: string

		// The value of the HTTP port.
		http_port?: number

		// The value of the HTTPS port.
		https_port?: number
		id?:         string

		// The name which should be used for this Front Door Origin.
		name!: string

		// The host header value (an IPv4 address, IPv6 address or Domain name) which is
		// sent to the origin with each request. If unspecified the hostname from the
		// request will be used.
		origin_host_header?: string

		// Priority of origin in given origin group for load balancing. Higher
		// priorities will not be used for load balancing if any lower priority origin
		// is healthy.
		priority?: number

		// The weight of the origin in a given origin group for load balancing.
		weight?: number
	})

	#private_link: close({
		// The Azure Region in which to provision the resource.
		location!: string

		// The ID of the Azure Resource to connect to via the Private Link.
		private_link_target_id!: string

		// The request message that will be submitted to the `private_link_target_id`
		// when requesting the Private Link endpoint connection.
		request_message?: string

		// The type of target for this Private Link Endpoint.
		target_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
