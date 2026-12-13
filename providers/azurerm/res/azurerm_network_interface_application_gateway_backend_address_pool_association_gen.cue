package res

azurerm_network_interface_application_gateway_backend_address_pool_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_interface_application_gateway_backend_address_pool_association")
	close({
		timeouts?: #timeouts

		// The ID of the Application Gateway's Backend Address Pool which this Network
		// Interface which should be connected to.
		backend_address_pool_id!: string
		id?:                      string

		// The Name of the IP Configuration within the Network Interface which should be
		// connected to the Backend Address Pool.
		ip_configuration_name!: string

		// The ID of the Network Interface.
		network_interface_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
