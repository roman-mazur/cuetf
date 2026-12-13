package data

azurerm_lb_outbound_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_lb_outbound_rule")
	close({
		timeouts?: #timeouts

		// The number of outbound ports used for NAT.
		allocated_outbound_ports?: number

		// The ID of the Backend Address Pool. Outbound traffic is randomly load
		// balanced across IPs in the backend IPs.
		backend_address_pool_id?: string
		frontend_ip_configuration?: [...close({
			id?:   string
			name?: string
		})]

		// The timeout for the TCP idle connection.
		idle_timeout_in_minutes?: number
		id?:                      string

		// The ID of the Load Balancer in which the Outbound Rule exists.
		loadbalancer_id!: string

		// The name of this Load Balancer Outbound Rule.
		name!: string

		// The transport protocol for the external endpoint.
		protocol?: string

		// Whether the bidirectional TCP Reset on TCP flow idle timeout or unexpected
		// connection termination is enabled. This value is useful when the protocol is
		// set to TCP.
		tcp_reset_enabled?: bool
	})

	#timeouts: close({read?: string})
}
