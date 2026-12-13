package res

azurerm_network_interface_nat_rule_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_interface_nat_rule_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Name of the IP Configuration within the Network Interface which should be
		// connected to the NAT Rule.
		ip_configuration_name!: string

		// The ID of the Load Balancer NAT Rule which this Network Interface which should be connected to.
		nat_rule_id!: string

		// The ID of the Network Interface.
		network_interface_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
