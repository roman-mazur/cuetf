package res

azurerm_traffic_manager_external_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_traffic_manager_external_endpoint")
	close({
		custom_header?: matchN(1, [#custom_header, [...#custom_header]])
		subnet?:        matchN(1, [#subnet, [...#subnet]])
		timeouts?:      #timeouts

		// If Always Serve is enabled, probing for endpoint health will be disabled and
		// endpoints will be included in the traffic routing method.
		always_serve_enabled?: bool

		// Whether the endpoint is enabled.
		enabled?: bool

		// The Azure location of the Endpoint, this must be specified for Profiles using
		// the `Performance` routing method.
		endpoint_location?: string

		// A list of Geographic Regions used to distribute traffic, such as `WORLD`,
		// `UK` or `DE`. The same location can't be specified in two endpoints. [See
		// the Geographic Hierarchies documentation for more
		// information](https://learn.microsoft.com/rest/api/trafficmanager/geographichierarchies/getdefault).
		geo_mappings?: [...string]
		id?:           string

		// The name of the External Endpoint.
		name!: string

		// The priority of this Endpoint, this must be specified for Profiles using the
		// `Priority` traffic routing method. Supports values between 1 and 1000, with
		// no Endpoints sharing the same value. If omitted the value will be computed
		// in order of creation.
		priority?: number

		// The ID of the Traffic Manager Profile that this External Endpoint should be created within.
		profile_id!: string

		// The FQDN DNS name of the target.
		target!: string

		// How much traffic should be distributed to this endpoint, this must be
		// specified for Profiles using the Weighted traffic routing method.
		weight?: number
	})

	#custom_header: close({
		// The name of the custom header.
		name!: string

		// The value of custom header. Applicable for HTTP and HTTPS protocol.
		value!: string
	})

	#subnet: close({
		// The first IP Address in this subnet.
		first!: string

		// The last IP Address in this subnet.
		last?: string

		// The block size (number of leading bits in the subnet mask).
		scope?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
