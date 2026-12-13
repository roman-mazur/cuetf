package res

azurerm_lb_nat_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb_nat_pool")
	close({
		timeouts?: #timeouts

		// The port used for the internal endpoint.
		backend_port!: number

		// Whether the floating IPs are enabled for this Load Balancer Rule. A floating
		// IP is reassigned to a secondary server in case the primary server fails.
		// Required to configure a SQL AlwaysOn Availability Group.
		floating_ip_enabled?:          bool
		frontend_ip_configuration_id?: string

		// The name of the frontend IP configuration exposing this rule.
		frontend_ip_configuration_name!: string

		// The last port number in the range of external ports that will be used to
		// provide Inbound NAT to NICs associated with this Load Balancer.
		frontend_port_end!: number

		// The first port number in the range of external ports that will be used to
		// provide Inbound NAT to NICs associated with this Load Balancer.
		frontend_port_start!: number

		// The idle timeout in minutes for TCP connections.
		idle_timeout_in_minutes?: number
		id?:                      string

		// The ID of the Load Balancer in which to create the NAT pool.
		loadbalancer_id!: string

		// The name of the NAT pool.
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
