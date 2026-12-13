package data

azurerm_lb_backend_address_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_lb_backend_address_pool")
	close({
		timeouts?: #timeouts
		backend_address?: [...close({
			inbound_nat_rule_port_mapping?: [...close({
				backend_port?:          number
				frontend_port?:         number
				inbound_nat_rule_name?: string
			})]
			ip_address?:         string
			name?:               string
			virtual_network_id?: string
		})]

		// A list of references to IP addresses defined in network interfaces.
		backend_ip_configurations?: [...close({id?: string})]

		// A list of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool.
		inbound_nat_rules?: [...string]
		id?:                string

		// A list of the Load Balancing Rules associated with this Backend Address Pool.
		load_balancing_rules?: [...string]

		// The ID of the Load Balancer in which the Backend Address Pool exists.
		loadbalancer_id!: string

		// The name of the Backend Address Pool.
		name!: string

		// A list of the Load Balancing Outbound Rules associated with this Backend Address Pool.
		outbound_rules?: [...string]
	})

	#timeouts: close({read?: string})
}
