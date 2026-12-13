package res

azurerm_lb_nat_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb_nat_rule")
	close({
		timeouts?: #timeouts

		// A reference to backendAddressPool resource.
		backend_address_pool_id?:     string
		backend_ip_configuration_id?: string

		// The port used for internal connections on the endpoint.
		backend_port!: number

		// Whether the Floating IPs are enabled for this Load Balancer Rule. A floating
		// IP is reassigned to a secondary server in case the primary server fails.
		// Required to configure a SQL AlwaysOn Availability Group.
		floating_ip_enabled?: bool

		// The name of the frontend IP configuration exposing this rule.
		frontend_ip_configuration_name!: string
		frontend_ip_configuration_id?:   string

		// The port for the external endpoint. Port numbers for each Rule must be unique
		// within the Load Balancer.
		frontend_port?: number

		// The port range end for the external endpoint. This property is used together
		// with BackendAddressPool and FrontendPortRangeStart. Individual inbound NAT
		// rule port mappings will be created for each backend address from
		// BackendAddressPool. Acceptable values range from 1 to 65534, inclusive.
		frontend_port_end?: number

		// The port range start for the external endpoint. This property is used
		// together with BackendAddressPool and FrontendPortRangeEnd. Individual
		// inbound NAT rule port mappings will be created for each backend address from
		// BackendAddressPool. Acceptable values range from 1 to 65534, inclusive.
		frontend_port_start?: number

		// The idle timeout in minutes for TCP connections.
		idle_timeout_in_minutes?: number

		// The ID of the Load Balancer in which to create the NAT Rule.
		loadbalancer_id!: string
		id?:              string

		// The name of the NAT Rule.
		name!: string

		// The transport protocol for the external endpoint.
		protocol!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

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
