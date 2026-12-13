package res

import "list"

azurerm_frontdoor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_frontdoor")
	close({
		backend_pool!: matchN(1, [#backend_pool, list.MinItems(1) & [...#backend_pool]])
		backend_pool_health_probe!: matchN(1, [
			#backend_pool_health_probe,
			list.MaxItems(5000) & list.MinItems(1) & [...#backend_pool_health_probe],
		])
		backend_pool_load_balancing!: matchN(1, [
			#backend_pool_load_balancing,
			list.MaxItems(5000) & list.MinItems(1) & [...#backend_pool_load_balancing],
		])
		backend_pool_settings?: matchN(1, [#backend_pool_settings, [...#backend_pool_settings]])
		frontend_endpoint!: matchN(1, [
			#frontend_endpoint,
			list.MaxItems(500) & list.MinItems(1) & [...#frontend_endpoint],
		])
		routing_rule!: matchN(1, [#routing_rule, list.MaxItems(500) & list.MinItems(1) & [...#routing_rule]])
		timeouts?:     #timeouts

		// A map/dictionary of Backend Pool Health Probe Names (key) to the Backend Pool
		// Health Probe ID (value).
		backend_pool_health_probes?: [string]: string

		// A map/dictionary of Backend Pool Load Balancing Setting Names (key) to the
		// Backend Pool Load Balancing Setting ID (value).
		backend_pool_load_balancing_settings?: [string]: string

		// A map/dictionary of Backend Pool Names (key) to the Backend Pool ID (value).
		backend_pools?: [string]: string
		cname?: string

		// A friendly name for the Front Door service.
		friendly_name?: string
		explicit_resource_order?: [...close({
			backend_pool_health_probe_ids?:   [...string]
			backend_pool_ids?:                [...string]
			backend_pool_load_balancing_ids?: [...string]
			frontend_endpoint_ids?:           [...string]
			routing_rule_ids?:                [...string]
		})]

		// A map/dictionary of Frontend Endpoint Names (key) to the Frontend Endpoint ID (value).
		frontend_endpoints?: [string]: string

		// Whether the Front Door Load Balancer should be enabled.
		load_balancer_enabled?: bool

		// The name of the Front Door service.
		name!:                string
		header_frontdoor_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string

		// A map/dictionary of Routing Rule Names (key) to the Routing Rule ID (value).
		routing_rules?: [string]: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#backend_pool: close({
		backend!: matchN(1, [
			_#defs."/$defs/backend_pool/$defs/backend",
			list.MaxItems(500) & list.MinItems(1) & [..._#defs."/$defs/backend_pool/$defs/backend"],
		])

		// The name of the `backend_pool_health_probe` block within this resource to use
		// for this `Backend Pool`.
		health_probe_name!: string

		// The ID of the Azure Front Door Backend Pool.
		id?: string

		// The name of the `backend_pool_load_balancing` block within this resource to
		// use for this `Backend Pool`.
		load_balancing_name!: string

		// The name of the Backend Pool.
		name!: string
	})

	#backend_pool_health_probe: close({
		// Whether this health probe is enabled.
		enabled?: bool

		// The ID of the Azure Front Door Backend Health Probe.
		id?: string

		// The number of seconds between each Health Probe.
		interval_in_seconds?: number

		// The name of the Health Probe.
		name!: string

		// The path to use for the Health Probe.
		path?: string

		// The HTTP method the health probe uses when querying the backend pool instances.
		probe_method?: string

		// Protocol scheme to use for the Health Probe.
		protocol?: string
	})

	#backend_pool_load_balancing: close({
		// The additional latency in milliseconds for probes to fall into the lowest latency bucket.
		additional_latency_milliseconds?: number

		// The ID of the Azure Front Door Backend Load Balancer.
		id?: string

		// The name of the Load Balancer.
		name!: string

		// The number of samples to consider for load balancing decisions.
		sample_size?: number

		// The number of samples within the sample period that must succeed.
		successful_samples_required?: number
	})

	#backend_pool_settings: close({
		// The send and receive timeout on forwarding request to the backend. When the
		// timeout is reached, the request fails and returns.
		backend_pools_send_receive_timeout_seconds?: number

		// Enforce certificate name check on `HTTPS` requests to all backend pools, this
		// setting will have no effect on `HTTP` requests.
		enforce_backend_pools_certificate_name_check!: bool
	})

	#frontend_endpoint: close({
		// The host name of the `frontend_endpoint`. To use a name.azurefd.net domain,
		// the name value must match the Front Door name.
		host_name!: string

		// The ID of the Azure Front Door Frontend Endpoint.
		id?: string

		// The name of the `frontend_endpoint`.
		name!: string

		// Whether to allow session affinity on this host.
		session_affinity_enabled?: bool

		// The TTL to use in seconds for session affinity, if applicable.
		session_affinity_ttl_seconds?: number

		// The Web Application Firewall Policy `ID` for each host.
		web_application_firewall_policy_link_id?: string
	})

	#routing_rule: close({
		forwarding_configuration?: matchN(1, [
			_#defs."/$defs/routing_rule/$defs/forwarding_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/routing_rule/$defs/forwarding_configuration"],
		])
		redirect_configuration?: matchN(1, [
			_#defs."/$defs/routing_rule/$defs/redirect_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/routing_rule/$defs/redirect_configuration"],
		])

		// Protocol schemes to match for the Backend Routing Rule.
		accepted_protocols!: [...string]

		// `Enable` or `Disable` use of this Backend Routing Rule.
		enabled?: bool

		// The names of the `frontend_endpoint` blocks within this resource to associate
		// with this `routing_rule`.
		frontend_endpoints!: [...string]

		// The ID of the Azure Front Door Backend Routing Rule.
		id?: string

		// The name of the Routing Rule.
		name!: string

		// The route patterns for the Backend Routing Rule.
		patterns_to_match!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/backend_pool/$defs/backend": close({
		// Location of the backend (IP address or FQDN).
		address!: string

		// Whether the backend is enabled.
		enabled?: bool

		// The value to use as the host header sent to the backend.
		host_header!: string

		// The HTTP TCP port number.
		http_port!: number

		// The HTTPS TCP port number.
		https_port!: number

		// Priority to use for load balancing. Higher priorities will not be used for
		// load balancing if any lower priority backend is healthy.
		priority?: number

		// Weight of this endpoint for load balancing purposes.
		weight?: number
	})

	_#defs: "/$defs/routing_rule/$defs/forwarding_configuration": close({
		// The name of the Backend Pool to forward the incoming traffic to.
		backend_pool_name!: string

		// The minimum caching duration (in ISO8601 notation e.g. `P1DT2H` for 1 day and
		// 2 hours). Needs to be greater than 0 and smaller than 365 days.
		// `cache_duration` works only in combination with `cache_enabled` set to
		// `true`.
		cache_duration?: string

		// Whether to enable caching.
		cache_enabled?: bool

		// The cache behaviour in relation to query string parameters.
		cache_query_parameter_strip_directive?: string

		// A list of query parameters. Works only in combination with
		// `cache_query_parameter_strip_directive` set to `StripAllExcept` or
		// `StripOnly`.
		cache_query_parameters?: [...string]

		// Whether to use dynamic compression when caching.
		cache_use_dynamic_compression?: bool

		// Path to use when constructing the request to forward to the backend. This
		// functions as a URL Rewrite.
		custom_forwarding_path?: string

		// Protocol to use when redirecting.
		forwarding_protocol?: string
	})

	_#defs: "/$defs/routing_rule/$defs/redirect_configuration": close({
		// The destination fragment in the portion of URL after `#`. Set this to add a
		// fragment to the redirect URL.
		custom_fragment?: string

		// Set this to change the URL for the redirection.
		custom_host?: string

		// The path to retain as per the incoming request, or update in the URL for the redirection.
		custom_path?: string

		// Replace any existing query string from the incoming request URL.
		custom_query_string?: string

		// Protocol to use when redirecting.
		redirect_protocol!: string

		// Status code for the redirect.
		redirect_type!: string
	})
}
