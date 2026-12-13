package res

import "list"

azurerm_traffic_manager_profile: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_traffic_manager_profile")
	close({
		dns_config!:     matchN(1, [#dns_config, list.MaxItems(1) & list.MinItems(1) & [...#dns_config]])
		monitor_config!: matchN(1, [#monitor_config, list.MaxItems(1) & list.MinItems(1) & [...#monitor_config]])
		timeouts?:       #timeouts

		// The FQDN of the created Profile.
		fqdn?: string
		id?:   string

		// The amount of endpoints to return for DNS queries to this Profile.
		max_return?: number

		// The name of the Traffic Manager Profile.
		name!: string

		// The status of the profile.
		profile_status?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		resource_group_name!: string

		// The algorithm used to route traffic.
		traffic_routing_method!: string

		// Whether Traffic View is enabled for the Traffic Manager Profile.
		traffic_view_enabled?: bool
	})

	#dns_config: close({
		relative_name!: string

		// The TTL value of the Profile used by Local DNS resolvers and clients.
		ttl!: number
	})

	#monitor_config: close({
		custom_header?: matchN(1, [
			_#defs."/$defs/monitor_config/$defs/custom_header",
			[..._#defs."/$defs/monitor_config/$defs/custom_header"],
		])

		// A list of status code ranges in the format of `100-101`.
		expected_status_code_ranges?: [...string]

		// The interval used to check the endpoint health from a Traffic Manager probing
		// agent. You can specify two values here: `30` (normal probing) and `10` (fast
		// probing).
		interval_in_seconds?: number

		// The path used by the monitoring checks.
		path?: string

		// The port number used by the monitoring checks.
		port!: number

		// The protocol used by the monitoring checks.
		protocol!: string

		// The amount of time the Traffic Manager probing agent should wait before
		// considering that check a failure when a health check probe is sent to the
		// endpoint. If `interval_in_seconds` is set to `30`, then `timeout_in_seconds`
		// can be between `5` and `10`. If `interval_in_seconds` is set to `10`, then
		// valid values are between `5` and `9` and `timeout_in_seconds` is required.
		timeout_in_seconds?: number

		// The number of failures a Traffic Manager probing agent tolerates before
		// marking that endpoint as unhealthy.
		tolerated_number_of_failures?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/monitor_config/$defs/custom_header": close({
		// The name of the custom header.
		name!: string

		// The value of custom header. Applicable for HTTP and HTTPS protocol.
		value!: string
	})
}
