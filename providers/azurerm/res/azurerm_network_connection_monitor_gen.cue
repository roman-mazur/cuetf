package res

import "list"

azurerm_network_connection_monitor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_connection_monitor")
	close({
		endpoint!:           matchN(1, [#endpoint, list.MinItems(1) & [...#endpoint]])
		test_configuration!: matchN(1, [#test_configuration, list.MinItems(1) & [...#test_configuration]])
		test_group!:         matchN(1, [#test_group, list.MinItems(1) & [...#test_group]])
		timeouts?:           #timeouts
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Network Connection Monitor.
		name!: string

		// The ID of the Network Watcher.
		network_watcher_id!: string

		// The description of the Network Connection Monitor.
		notes?: string

		// A list of IDs of the Log Analytics Workspace which will accept the output
		// from the Network Connection Monitor.
		output_workspace_resource_ids?: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#endpoint: close({
		filter?: matchN(1, [
			_#defs."/$defs/endpoint/$defs/filter",
			list.MaxItems(1) & [..._#defs."/$defs/endpoint/$defs/filter"],
		])

		// The IP address or domain name of the Network Connection Monitor endpoint.
		address?: string

		// The test coverage for the Network Connection Monitor endpoint.
		coverage_level?: string

		// A list of IPv4/IPv6 subnet masks or IPv4/IPv6 IP addresses to be excluded to
		// the Network Connection Monitor endpoint.
		excluded_ip_addresses?: [...string]

		// A list of IPv4/IPv6 subnet masks or IPv4/IPv6 IP addresses to be included to
		// the Network Connection Monitor endpoint.
		included_ip_addresses?: [...string]

		// The name of the endpoint for the Network Connection Monitor.
		name!: string

		// The resource ID which is used as the endpoint by the Network Connection Monitor.
		target_resource_id?: string

		// The endpoint type of the Network Connection Monitor.
		target_resource_type?: string
	})

	#test_configuration: close({
		http_configuration?: matchN(1, [
			_#defs."/$defs/test_configuration/$defs/http_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/test_configuration/$defs/http_configuration"],
		])
		icmp_configuration?: matchN(1, [
			_#defs."/$defs/test_configuration/$defs/icmp_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/test_configuration/$defs/icmp_configuration"],
		])
		success_threshold?: matchN(1, [
			_#defs."/$defs/test_configuration/$defs/success_threshold",
			list.MaxItems(1) & [..._#defs."/$defs/test_configuration/$defs/success_threshold"],
		])
		tcp_configuration?: matchN(1, [
			_#defs."/$defs/test_configuration/$defs/tcp_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/test_configuration/$defs/tcp_configuration"],
		])

		// The name of test configuration for the Network Connection Monitor.
		name!: string

		// The preferred IP version which is used in the test evaluation.
		preferred_ip_version?: string

		// The protocol used to evaluate tests.
		protocol!: string

		// The time interval in seconds at which the test evaluation will happen.
		test_frequency_in_seconds?: number
	})

	#test_group: close({
		// A list of destination endpoint names.
		destination_endpoints!: [...string]

		// Whether the test group should be enabled.
		enabled?: bool

		// The name of the test group for the Network Connection Monitor.
		name!: string

		// A list of source endpoint names.
		source_endpoints!: [...string]

		// A list of test configuration names.
		test_configuration_names!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/endpoint/$defs/filter": close({
		item?: matchN(1, [
			_#defs."/$defs/endpoint/$defs/filter/$defs/item",
			[..._#defs."/$defs/endpoint/$defs/filter/$defs/item"],
		])

		// The behaviour type of this endpoint filter. Currently the only.
		type?: string
	})

	_#defs: "/$defs/endpoint/$defs/filter/$defs/item": close({
		// The address of the filter item.
		address?: string

		// The type of items included in the filter.
		type?: string
	})

	_#defs: "/$defs/test_configuration/$defs/http_configuration": close({
		request_header?: matchN(1, [
			_#defs."/$defs/test_configuration/$defs/http_configuration/$defs/request_header",
			[..._#defs."/$defs/test_configuration/$defs/http_configuration/$defs/request_header"],
		])

		// The HTTP method for the HTTP request.
		method?: string

		// The path component of the URI. It only accepts the absolute path.
		path?: string

		// The port for the HTTP connection.
		port?: number

		// Whether HTTPS should be preferred over HTTP in cases where the choice is not explicit.
		prefer_https?: bool

		// The HTTP status codes to consider successful. For instance, `2xx`, `301-304` and `418`.
		valid_status_code_ranges?: [...string]
	})

	_#defs: "/$defs/test_configuration/$defs/http_configuration/$defs/request_header": close({
		// The name of the HTTP header.
		name!: string

		// The value of the HTTP header.
		value!: string
	})

	_#defs: "/$defs/test_configuration/$defs/icmp_configuration": close({
		// Whether path evaluation with trace route should be enabled.
		trace_route_enabled?: bool
	})

	_#defs: "/$defs/test_configuration/$defs/success_threshold": close({
		// The maximum percentage of failed checks permitted for a test to be successful.
		checks_failed_percent?: number

		// The maximum round-trip time in milliseconds permitted for a test to be successful.
		round_trip_time_ms?: number
	})

	_#defs: "/$defs/test_configuration/$defs/tcp_configuration": close({
		// The destination port behaviour for the TCP connection.
		destination_port_behavior?: string

		// The port for the TCP connection.
		port!: number

		// Whether path evaluation with trace route should be enabled.
		trace_route_enabled?: bool
	})
}
