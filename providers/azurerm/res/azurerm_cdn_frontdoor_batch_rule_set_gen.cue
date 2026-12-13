package res

import "list"

azurerm_cdn_frontdoor_batch_rule_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_batch_rule_set")
	close({
		rule!:     matchN(1, [#rule, list.MaxItems(100) & list.MinItems(1) & [...#rule]])
		timeouts?: #timeouts

		// The resource ID of the Front Door Profile where this Front Door Batch Rule Set should be created.
		cdn_frontdoor_profile_id!: string

		// The ID of the Front Door Batch Rule Set.
		id?: string

		// The name which should be used for this Front Door Batch Rule Set.
		name!: string
	})

	#rule: close({
		actions!: matchN(1, [
			_#defs."/$defs/rule/$defs/actions",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/rule/$defs/actions"],
		])
		conditions?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/conditions"],
		])

		// The behaviour on a condition match.
		behaviour_on_match?: string

		// The name which should be used for this Front Door Batch Rule.
		name!: string

		// The order in which this rule will be applied for the Front Door Endpoint.
		// Rules with a lesser `order` value are applied before rules with a greater
		// `order` value.
		order!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/rule/$defs/actions": close({
		modify_request_header?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/modify_request_header",
			[..._#defs."/$defs/rule/$defs/actions/$defs/modify_request_header"],
		])
		modify_response_header?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/modify_response_header",
			[..._#defs."/$defs/rule/$defs/actions/$defs/modify_response_header"],
		])
		route_configuration_override?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/route_configuration_override",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/actions/$defs/route_configuration_override"],
		])
		url_redirect?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/url_redirect",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/actions/$defs/url_redirect"],
		])
		url_rewrite?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/url_rewrite",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/actions/$defs/url_rewrite"],
		])
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/modify_request_header": close({
		// The name of the header to modify.
		header_name!: string

		// The value to append or overwrite.
		header_value?: string

		// The action to take on `header_name`.
		operator!: string
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/modify_response_header": close({
		// The name of the header to modify.
		header_name!: string

		// The value to append or overwrite.
		header_value?: string

		// The action to take on `header_name`.
		operator!: string
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/route_configuration_override": close({
		caching!: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/route_configuration_override/$defs/caching",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/rule/$defs/actions/$defs/route_configuration_override/$defs/caching"
			],
		])
		origin_group?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/route_configuration_override/$defs/origin_group",
			list.MaxItems(1) & [
				..._#defs."/$defs/rule/$defs/actions/$defs/route_configuration_override/$defs/origin_group"
			],
		])
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/route_configuration_override/$defs/caching": close({
		// Controls how Front Door handles cache behaviour for the response.
		behaviour!: string

		// Whether compression is enabled.
		compression_enabled?: bool

		// When `behaviour` is set to `OverrideAlways` or `OverrideIfOriginMissing`,
		// this field specifies the cache duration to use and is required. The maximum.
		// If the desired maximum cache duration is less than `1` day, specify it in
		// the `HH:MM:SS` format, for example `23:59:59`.
		duration?: string

		// Controls how query strings contribute to the cache key.
		query_string_behaviour?: string

		// A list of query string parameter names. A maximum of `100` parameters may be defined.
		query_string_parameters?: [...string]
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/route_configuration_override/$defs/origin_group": close({
		// The Front Door Origin Group resource ID that the request should be routed to.
		cdn_frontdoor_origin_group_id!: string

		// The forwarding protocol the request is redirected as.
		forwarding_protocol!: string
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/url_redirect": close({
		// The fragment to use in the redirect. Leave this unset to preserve the incoming fragment.
		destination_fragment?: string

		// The host name you want the request to be redirected to. Leave this unset to
		// preserve the incoming host.
		destination_host_name?: string

		// The path to use in the redirect. Leave this unset to preserve the incoming path.
		destination_path?: string

		// The query string used in the redirect URL. Leave this unset to preserve the
		// incoming query string. The maximum allowed length for this field is `2048`
		// characters.
		query_string?: string

		// The protocol the request is redirected as.
		redirect_protocol?: string

		// The response type to return to the requestor.
		redirect_type!: string
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/url_rewrite": close({
		// The destination path to use in the rewrite.
		destination_path!: string

		// Whether to append the remaining path after the source pattern to the new destination path.
		preserve_unmatched_path_enabled?: bool

		// The source pattern in the URL path to replace.
		source_pattern!: string
	})

	_#defs: "/$defs/rule/$defs/conditions": close({
		client_port?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/client_port",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/client_port"],
		])
		device_type?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/device_type",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/device_type"],
		])
		host_name?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/host_name",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/host_name"],
		])
		http_version?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/http_version",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/http_version"],
		])
		post_argument?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/post_argument",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/post_argument"],
		])
		query_string?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/query_string",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/query_string"],
		])
		remote_address?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/remote_address",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/remote_address"],
		])
		request_body?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_body",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_body"],
		])
		request_cookies?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_cookies",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_cookies"],
		])
		request_file_extension?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_file_extension",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_file_extension"],
		])
		request_filename?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_filename",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_filename"],
		])
		request_header?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_header",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_header"],
		])
		request_method?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_method",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_method"],
		])
		request_path?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_path",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_path"],
		])
		request_scheme?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_scheme",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_scheme"],
		])
		request_url?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/request_url",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/request_url"],
		])
		server_port?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/server_port",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/server_port"],
		])
		socket_address?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/socket_address",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/socket_address"],
		])
		ssl_protocol?: matchN(1, [
			_#defs."/$defs/rule/$defs/conditions/$defs/ssl_protocol",
			[..._#defs."/$defs/rule/$defs/conditions/$defs/ssl_protocol"],
		])
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/client_port": close({
		// A condition operator.
		operator!: string

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/device_type": close({
		// A condition operator.
		operator!: string

		// The device type to match.
		values!: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/host_name": close({
		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/http_version": close({
		// A condition operator.
		operator!: string

		// A list of one or more HTTP versions to match.
		values!: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/post_argument": close({
		// A string value representing the name of the `POST` argument.
		name!: string

		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/query_string": close({
		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/remote_address": close({
		// The type of remote address to match.
		operator!: string

		// A list of CIDR ranges or country codes. If multiple values are specified,
		// they are evaluated using `OR` logic.
		values!: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_body": close({
		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_cookies": close({
		// The name of the cookie.
		name!: string

		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_file_extension": close({
		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// One or more values representing the request file extension to match. If
		// multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_filename": close({
		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_header": close({
		// The name of the request header.
		name!: string

		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_method": close({
		// A condition operator.
		operator!: string

		// A list of one or more HTTP methods. If multiple values are specified, they
		// are evaluated using `OR` logic.
		values!: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_path": close({
		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// One or more values representing the request path to match. If multiple values
		// are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_scheme": close({
		// A condition operator.
		operator!: string

		// The request protocol to match.
		values!: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/request_url": close({
		// A condition operator.
		operator!: string

		// A list of condition transforms. A maximum of `4` transforms may be defined.
		transforms?: [...string]

		// The values to match. If multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/server_port": close({
		// A condition operator.
		operator!: string

		// A list of one or more values representing the server port to match. If
		// multiple values are specified, they are evaluated using `OR` logic.
		values?: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/socket_address": close({
		// The type of match.
		operator!: string

		// One or more IP address ranges. If multiple IP address ranges are specified,
		// they are evaluated using `OR` logic.
		values!: [...string]
	})

	_#defs: "/$defs/rule/$defs/conditions/$defs/ssl_protocol": close({
		// A condition operator.
		operator!: string

		// A list of one or more SSL protocol values.
		values!: [...string]
	})
}
