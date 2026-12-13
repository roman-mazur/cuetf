package res

azurerm_lb_backend_address_pool_address: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb_backend_address_pool_address")
	close({
		timeouts?: #timeouts

		// The IP config ID of the regional load balancer that's added to the global
		// load balancer's backend address pool.
		backend_address_ip_configuration_id?: string

		// The ID of the Backend Address Pool.
		backend_address_pool_id!: string
		id?:                      string

		// The Static IP Address which should be allocated to this Backend Address Pool.
		ip_address?: string
		inbound_nat_rule_port_mapping?: [...close({
			backend_port?:          number
			frontend_port?:         number
			inbound_nat_rule_name?: string
		})]

		// The name which should be used for this Backend Address Pool Address.
		name!: string

		// The ID of the Virtual Network within which the Backend Address Pool should exist.
		virtual_network_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
