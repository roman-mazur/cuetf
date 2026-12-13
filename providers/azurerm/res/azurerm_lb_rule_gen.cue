package res

azurerm_lb_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb_rule")
	close({
		timeouts?: #timeouts

		// A list of reference to a Backend Address Pool over which this Load Balancing Rule operates.
		backend_address_pool_ids?: [...string]

		// The port used for internal connections on the endpoint. A port of `0` means "Any Port".
		backend_port!: number

		// Whether SNAT is enabled for this Load Balancer Rule.
		disable_outbound_snat?: bool

		// Whether the Floating IPs are enabled for this Load Balancer Rule. A floating
		// IP is reassigned to a secondary server in case the primary server fails.
		// Required to configure a SQL AlwaysOn Availability Group.
		floating_ip_enabled?:          bool
		frontend_ip_configuration_id?: string

		// The name of the frontend IP configuration to which the rule is associated.
		frontend_ip_configuration_name!: string

		// The port for the external endpoint. Port numbers for each Rule must be unique
		// within the Load Balancer. A port of `0` means "Any Port".
		frontend_port!: number

		// The idle timeout in minutes for TCP connections.
		idle_timeout_in_minutes?: number
		id?:                      string

		// The load balancing distribution type to be used by the Load Balancer.
		load_distribution?: string

		// The ID of the Load Balancer in which to create the Rule.
		loadbalancer_id!: string

		// The name of the LB Rule.
		name!: string

		// A reference to a Probe used by this Load Balancing Rule.
		probe_id?: string

		// The transport protocol for the external endpoint.
		protocol!: string

		// Whether TCP Reset is enabled for this Load Balancer Rule.
		tcp_reset_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
