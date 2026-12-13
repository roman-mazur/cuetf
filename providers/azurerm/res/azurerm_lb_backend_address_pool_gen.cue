package res

azurerm_lb_backend_address_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb_backend_address_pool")
	close({
		timeouts?:         #timeouts
		tunnel_interface?: matchN(1, [#tunnel_interface, [...#tunnel_interface]])

		// The Backend IP Configurations associated with this Backend Address Pool.
		backend_ip_configurations?: [...string]
		id?:                        string

		// An array of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool.
		inbound_nat_rules?: [...string]

		// The Load Balancing Rules associated with this Backend Address Pool.
		load_balancing_rules?: [...string]

		// The ID of the Load Balancer in which to create the Backend Address Pool.
		loadbalancer_id!: string

		// The name of the Backend Address Pool.
		name!: string

		// An array of the Load Balancing Outbound Rules associated with this Backend Address Pool.
		outbound_rules?: [...string]

		// The backend address synchronous mode for the Backend Address Pool.
		synchronous_mode?: string

		// The ID of the Virtual Network within which the Backend Address Pool should exist.
		virtual_network_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#tunnel_interface: close({
		// The unique identifier of this Gateway Load Balancer Tunnel Interface.
		identifier!: number

		// The port number that this Gateway Load Balancer Tunnel Interface listens to.
		port!: number

		// The protocol used for this Gateway Load Balancer Tunnel Interface.
		protocol!: string

		// The traffic type of this Gateway Load Balancer Tunnel Interface.
		type!: string
	})
}
