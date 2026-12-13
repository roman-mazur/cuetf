package res

import "list"

azurerm_cdn_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_endpoint")
	close({
		delivery_rule?:        matchN(1, [#delivery_rule, [...#delivery_rule]])
		geo_filter?:           matchN(1, [#geo_filter, [...#geo_filter]])
		global_delivery_rule?: matchN(1, [#global_delivery_rule, list.MaxItems(1) & [...#global_delivery_rule]])
		origin!:               matchN(1, [#origin, list.MinItems(1) & [...#origin]])
		timeouts?:             #timeouts

		// An array of strings that indicates a content types on which compression will
		// be applied. The value for the elements should be MIME types.
		content_types_to_compress?: [...string]

		// The Fully Qualified Domain Name of the CDN Endpoint.
		fqdn?: string
		id?:   string

		// Whether compression is to be enabled.
		is_compression_enabled?: bool

		// Whether HTTP allowed.
		is_http_allowed?: bool

		// Whether HTTPS allowed.
		is_https_allowed?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the CDN Endpoint.
		name!: string

		// The type of optimization this CDN Endpoint should optimize for.
		optimization_type?: string

		// The host header CDN provider will send along with content requests to origins.
		origin_host_header?: string

		// The path used at for origin requests.
		origin_path?: string

		// The path to a file hosted on the origin which helps accelerate delivery of
		// the dynamic content and calculate the most optimal routes for the CDN. This
		// is relative to the `origin_path`.
		probe_path?: string

		// The CDN Profile to which to attach the CDN Endpoint.
		profile_name!: string

		// Sets query string caching behaviour. `NotSet` value can be used for `Premium
		// Verizon` CDN profile.
		querystring_caching_behaviour?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#delivery_rule: close({
		cache_expiration_action?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/cache_expiration_action",
			list.MaxItems(1) & [..._#defs."/$defs/delivery_rule/$defs/cache_expiration_action"],
		])
		cache_key_query_string_action?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/cache_key_query_string_action",
			list.MaxItems(1) & [..._#defs."/$defs/delivery_rule/$defs/cache_key_query_string_action"],
		])
		cookies_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/cookies_condition",
			[..._#defs."/$defs/delivery_rule/$defs/cookies_condition"],
		])
		device_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/device_condition",
			list.MaxItems(1) & [..._#defs."/$defs/delivery_rule/$defs/device_condition"],
		])
		http_version_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/http_version_condition",
			[..._#defs."/$defs/delivery_rule/$defs/http_version_condition"],
		])
		modify_request_header_action?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/modify_request_header_action",
			[..._#defs."/$defs/delivery_rule/$defs/modify_request_header_action"],
		])
		modify_response_header_action?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/modify_response_header_action",
			[..._#defs."/$defs/delivery_rule/$defs/modify_response_header_action"],
		])
		post_arg_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/post_arg_condition",
			[..._#defs."/$defs/delivery_rule/$defs/post_arg_condition"],
		])
		query_string_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/query_string_condition",
			[..._#defs."/$defs/delivery_rule/$defs/query_string_condition"],
		])
		remote_address_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/remote_address_condition",
			[..._#defs."/$defs/delivery_rule/$defs/remote_address_condition"],
		])
		request_body_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/request_body_condition",
			[..._#defs."/$defs/delivery_rule/$defs/request_body_condition"],
		])
		request_header_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/request_header_condition",
			[..._#defs."/$defs/delivery_rule/$defs/request_header_condition"],
		])
		request_method_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/request_method_condition",
			list.MaxItems(1) & [..._#defs."/$defs/delivery_rule/$defs/request_method_condition"],
		])
		request_scheme_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/request_scheme_condition",
			list.MaxItems(1) & [..._#defs."/$defs/delivery_rule/$defs/request_scheme_condition"],
		])
		request_uri_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/request_uri_condition",
			[..._#defs."/$defs/delivery_rule/$defs/request_uri_condition"],
		])
		url_file_extension_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/url_file_extension_condition",
			[..._#defs."/$defs/delivery_rule/$defs/url_file_extension_condition"],
		])
		url_file_name_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/url_file_name_condition",
			[..._#defs."/$defs/delivery_rule/$defs/url_file_name_condition"],
		])
		url_path_condition?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/url_path_condition",
			[..._#defs."/$defs/delivery_rule/$defs/url_path_condition"],
		])
		url_redirect_action?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/url_redirect_action",
			list.MaxItems(1) & [..._#defs."/$defs/delivery_rule/$defs/url_redirect_action"],
		])
		url_rewrite_action?: matchN(1, [
			_#defs."/$defs/delivery_rule/$defs/url_rewrite_action",
			list.MaxItems(1) & [..._#defs."/$defs/delivery_rule/$defs/url_rewrite_action"],
		])

		// The Name which should be used for this Delivery Rule.
		name!: string

		// The order used for this rule. The order values should be sequential and begin at `1`.
		order!: number
	})

	#geo_filter: close({
		// The Action of the Geo Filter.
		action!: string

		// A List of two letter country codes (e.g. `US`, `GB`) to be associated with this Geo Filter.
		country_codes!: [...string]

		// The relative path applicable to geo filter.
		relative_path!: string
	})

	#global_delivery_rule: close({
		cache_expiration_action?: matchN(1, [
			_#defs."/$defs/global_delivery_rule/$defs/cache_expiration_action",
			list.MaxItems(1) & [..._#defs."/$defs/global_delivery_rule/$defs/cache_expiration_action"],
		])
		cache_key_query_string_action?: matchN(1, [
			_#defs."/$defs/global_delivery_rule/$defs/cache_key_query_string_action",
			list.MaxItems(1) & [..._#defs."/$defs/global_delivery_rule/$defs/cache_key_query_string_action"],
		])
		modify_request_header_action?: matchN(1, [
			_#defs."/$defs/global_delivery_rule/$defs/modify_request_header_action",
			[..._#defs."/$defs/global_delivery_rule/$defs/modify_request_header_action"],
		])
		modify_response_header_action?: matchN(1, [
			_#defs."/$defs/global_delivery_rule/$defs/modify_response_header_action",
			[..._#defs."/$defs/global_delivery_rule/$defs/modify_response_header_action"],
		])
		url_redirect_action?: matchN(1, [
			_#defs."/$defs/global_delivery_rule/$defs/url_redirect_action",
			list.MaxItems(1) & [..._#defs."/$defs/global_delivery_rule/$defs/url_redirect_action"],
		])
		url_rewrite_action?: matchN(1, [
			_#defs."/$defs/global_delivery_rule/$defs/url_rewrite_action",
			list.MaxItems(1) & [..._#defs."/$defs/global_delivery_rule/$defs/url_rewrite_action"],
		])
	})

	#origin: close({
		// A string that determines the hostname/IP address of the origin server. This
		// string can be a domain name, Storage Account endpoint, Web App endpoint,
		// IPv4 address or IPv6 address.
		host_name!: string

		// The HTTP port of the origin.
		http_port?: number

		// The HTTPS port of the origin.
		https_port?: number

		// The name of the origin. This is an arbitrary value. However, this value needs
		// to be unique under the endpoint.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/delivery_rule/$defs/cache_expiration_action": close({
		// The behaviour of the cache.
		behavior!: string

		// Duration of the cache. Only allowed when `behavior` is set to `Override` or
		// `SetIfMissing`. Format: `[d.]hh:mm:ss`.
		duration?: string
	})

	_#defs: "/$defs/delivery_rule/$defs/cache_key_query_string_action": close({
		// The behaviour of the cache key for query strings.
		behavior!: string

		// Comma separated list of parameter values.
		parameters?: string
	})

	_#defs: "/$defs/delivery_rule/$defs/cookies_condition": close({
		// List of values for the cookie.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// Name of the cookie.
		selector!: string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/device_condition": close({
		match_values!:     [...string]
		negate_condition?: bool
		operator?:         string
	})

	_#defs: "/$defs/delivery_rule/$defs/http_version_condition": close({
		match_values!:     [...string]
		negate_condition?: bool
		operator?:         string
	})

	_#defs: "/$defs/delivery_rule/$defs/modify_request_header_action": close({
		// Action to be executed on a header value.
		action!: string

		// The header name.
		name!: string

		// The value of the header. Only needed when `action` is set to `Append` or `overwrite`.
		value?: string
	})

	_#defs: "/$defs/delivery_rule/$defs/modify_response_header_action": close({
		// Action to be executed on a header value.
		action!: string

		// The header name.
		name!: string

		// The value of the header. Only needed when `action` is set to `Append` or `overwrite`.
		value?: string
	})

	_#defs: "/$defs/delivery_rule/$defs/post_arg_condition": close({
		// List of string values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// Name of the post arg.
		selector!: string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/query_string_condition": close({
		// List of string values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/remote_address_condition": close({
		// List of string values. For `GeoMatch` `operator` this should be a list of
		// country codes (e.g. `US` or `DE`). List of IP address if `operator` equals
		// to `IPMatch`.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string
	})

	_#defs: "/$defs/delivery_rule/$defs/request_body_condition": close({
		// List of string values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/request_header_condition": close({
		// List of header values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// Header name.
		selector!: string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/request_method_condition": close({
		match_values!:     [...string]
		negate_condition?: bool
		operator?:         string
	})

	_#defs: "/$defs/delivery_rule/$defs/request_scheme_condition": close({
		match_values!:     [...string]
		negate_condition?: bool
		operator?:         string
	})

	_#defs: "/$defs/delivery_rule/$defs/request_uri_condition": close({
		// List of string values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/url_file_extension_condition": close({
		// List of string values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/url_file_name_condition": close({
		// List of string values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/url_path_condition": close({
		// List of string values.
		match_values?:     [...string]
		negate_condition?: bool
		operator!:         string

		// A list of transforms.
		transforms?: [...string]
	})

	_#defs: "/$defs/delivery_rule/$defs/url_redirect_action": close({
		// The fragment part of the URL. This value must not start with a `#`.
		fragment?: string

		// The hostname part of the URL.
		hostname?: string

		// The path part of the URL. This value must begin with a `/`.
		path?: string

		// The protocol part of the URL.
		protocol?: string

		// The query string part of the URL. This value must not start with a `?` or `&`
		// and must be in `<key>=<value>` format separated by `&`.
		query_string?: string

		// Type of the redirect.
		redirect_type!: string
	})

	_#defs: "/$defs/delivery_rule/$defs/url_rewrite_action": close({
		// This value must start with a `/` and can't be longer than 260 characters.
		destination!: string

		// Whether preserve an unmatched path.
		preserve_unmatched_path?: bool

		// This value must start with a `/` and can't be longer than 260 characters.
		source_pattern!: string
	})

	_#defs: "/$defs/global_delivery_rule/$defs/cache_expiration_action": close({
		// The behaviour of the cache.
		behavior!: string

		// Duration of the cache. Only allowed when `behavior` is set to `Override` or
		// `SetIfMissing`. Format: `[d.]hh:mm:ss`.
		duration?: string
	})

	_#defs: "/$defs/global_delivery_rule/$defs/cache_key_query_string_action": close({
		// The behaviour of the cache key for query strings.
		behavior!: string

		// Comma separated list of parameter values.
		parameters?: string
	})

	_#defs: "/$defs/global_delivery_rule/$defs/modify_request_header_action": close({
		// Action to be executed on a header value.
		action!: string

		// The header name.
		name!: string

		// The value of the header. Only needed when `action` is set to `Append` or `overwrite`.
		value?: string
	})

	_#defs: "/$defs/global_delivery_rule/$defs/modify_response_header_action": close({
		// Action to be executed on a header value.
		action!: string

		// The header name.
		name!: string

		// The value of the header. Only needed when `action` is set to `Append` or `overwrite`.
		value?: string
	})

	_#defs: "/$defs/global_delivery_rule/$defs/url_redirect_action": close({
		// The fragment part of the URL. This value must not start with a `#`.
		fragment?: string

		// The hostname part of the URL.
		hostname?: string

		// The path part of the URL. This value must begin with a `/`.
		path?: string

		// The protocol part of the URL.
		protocol?: string

		// The query string part of the URL. This value must not start with a `?` or `&`
		// and must be in `<key>=<value>` format separated by `&`.
		query_string?: string

		// Type of the redirect.
		redirect_type!: string
	})

	_#defs: "/$defs/global_delivery_rule/$defs/url_rewrite_action": close({
		// This value must start with a `/` and can't be longer than 260 characters.
		destination!: string

		// Whether preserve an unmatched path.
		preserve_unmatched_path?: bool

		// This value must start with a `/` and can't be longer than 260 characters.
		source_pattern!: string
	})
}
