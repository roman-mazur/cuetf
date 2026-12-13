package data

azurerm_cdn_frontdoor_origin_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cdn_frontdoor_origin_group")
	close({
		timeouts?: #timeouts

		// The ID of the Front Door Profile within which this Front Door Origin Group exists.
		cdn_frontdoor_profile_id?: string
		health_probe?: [...close({
			interval_in_seconds?: number
			path?:                string
			protocol?:            string
			request_type?:        string
		})]

		// The name of the Front Door Origin Group.
		name!: string
		id?:   string

		// The name of the Front Door Profile within which Front Door Origin Group exists.
		profile_name!: string
		load_balancing?: [...close({
			additional_latency_in_milliseconds?: number
			sample_size?:                        number
			successful_samples_required?:        number
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Whether session affinity is enabled on this host.
		session_affinity_enabled?:                                  bool
		restore_traffic_time_to_healed_or_new_endpoint_in_minutes?: number
	})

	#timeouts: close({read?: string})
}
