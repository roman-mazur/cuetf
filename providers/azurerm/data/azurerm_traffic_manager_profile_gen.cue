package data

azurerm_traffic_manager_profile: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_traffic_manager_profile")
	close({
		timeouts?: #timeouts

		// This block specifies the DNS configuration of the Profile.
		dns_config?: [...close({
			relative_name?: string
			ttl?:           number
		})]

		// The FQDN of the created Profile.
		fqdn?: string
		id?:   string

		// The amount of endpoints to return for DNS queries to this Profile.
		maximum_return?: number

		// This block specifies the Endpoint monitoring configuration for the Profile.
		monitor_config?: [...close({
			custom_header?: [...close({
				name?:  string
				value?: string
			})]
			expected_status_code_ranges?:  [...string]
			interval_in_seconds?:          number
			path?:                         string
			port?:                         number
			protocol?:                     string
			timeout_in_seconds?:           number
			tolerated_number_of_failures?: number
		})]

		// The name of the Traffic Manager Profile.
		name!: string

		// The status of the profile.
		profile_status?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The algorithm used to route traffic.
		traffic_routing_method?: string

		// Whether Traffic View is enabled for the Traffic Manager Profile.
		traffic_view_enabled?: bool
	})

	#timeouts: close({read?: string})
}
