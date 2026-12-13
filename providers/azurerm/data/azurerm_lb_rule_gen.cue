package data

azurerm_lb_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_lb_rule")
	close({
		timeouts?: #timeouts

		// A reference to a Backend Address Pool over which this Load Balancing Rule operates.
		backend_address_pool_id?: string

		// The port used for internal connections on the endpoint.
		backend_port?: number

		// If outbound SNAT is enabled for this Load Balancer Rule.
		disable_outbound_snat?: bool

		// If Floating IPs are enabled for this Load Balancer Rule.
		floating_ip_enabled?: bool

		// The name of the frontend IP configuration to which the rule is associated.
		frontend_ip_configuration_name?: string

		// The port for the external endpoint.
		frontend_port?: number
		id?:            string

		// The idle timeout in minutes for TCP connections.
		idle_timeout_in_minutes?: number

		// The load balancing distribution type used by the Load Balancer.
		load_distribution?: string

		// The ID of the Load Balancer Rule.
		loadbalancer_id!: string

		// The name of this Load Balancer Rule.
		name!: string

		// A reference to a Probe used by this Load Balancing Rule.
		probe_id?: string

		// The transport protocol for the external endpoint.
		protocol?: string

		// If TCP Reset is enabled for this Load Balancer Rule.
		tcp_reset_enabled?: bool
	})

	#timeouts: close({read?: string})
}
