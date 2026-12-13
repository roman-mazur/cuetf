package res

import "list"

azurerm_cdn_frontdoor_origin_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_origin_group")
	close({
		health_probe?:   matchN(1, [#health_probe, list.MaxItems(1) & [...#health_probe]])
		load_balancing!: matchN(1, [#load_balancing, list.MaxItems(1) & list.MinItems(1) & [...#load_balancing]])
		timeouts?:       #timeouts

		// The ID of the Front Door Profile within which this Front Door Origin Group should exist.
		cdn_frontdoor_profile_id!: string
		id?:                       string

		// The name which should be used for this Front Door Origin Group.
		name!: string

		// The amount of time which should elapse before shifting traffic to another
		// endpoint when a healthy endpoint becomes unhealthy or a new endpoint is
		// added.
		restore_traffic_time_to_healed_or_new_endpoint_in_minutes?: number

		// Whether session affinity should be enabled on this host.
		session_affinity_enabled?: bool
	})

	#health_probe: close({
		// The number of seconds between health probes.
		interval_in_seconds!: number

		// The path relative to the origin that is used to determine the health of the origin.
		path?: string

		// The protocol to use for health probe.
		protocol!: string

		// The type of health probe request that is made.
		request_type?: string
	})

	#load_balancing: close({
		// The additional latency in milliseconds for probes to fall into the lowest latency bucket.
		additional_latency_in_milliseconds?: number

		// The number of samples to consider for load balancing decisions.
		sample_size?: number

		// The number of samples within the sample period that must succeed.
		successful_samples_required?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
