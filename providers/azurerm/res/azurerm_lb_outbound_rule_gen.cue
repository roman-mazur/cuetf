package res

azurerm_lb_outbound_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb_outbound_rule")
	close({
		frontend_ip_configuration?: matchN(1, [#frontend_ip_configuration, [...#frontend_ip_configuration]])
		timeouts?:                  #timeouts

		// The number of outbound ports to be used for NAT.
		allocated_outbound_ports?: number

		// The ID of the Backend Address Pool. Outbound traffic is randomly load
		// balanced across IPs in the backend IPs.
		backend_address_pool_id!: string
		id?:                      string

		// The timeout for the TCP idle connection.
		idle_timeout_in_minutes?: number

		// The ID of the Load Balancer in which to create the Outbound Rule.
		loadbalancer_id!: string

		// The name of the Outbound Rule.
		name!: string

		// The transport protocol for the external endpoint.
		protocol!: string

		// Receive bidirectional TCP Reset on TCP flow idle timeout or unexpected
		// connection termination. This element is only used when the protocol is set
		// to TCP.
		tcp_reset_enabled?: bool
	})

	#frontend_ip_configuration: close({
		id?: string

		// The name of the Frontend IP Configuration.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
