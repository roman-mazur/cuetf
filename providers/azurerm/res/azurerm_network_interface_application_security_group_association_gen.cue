package res

azurerm_network_interface_application_security_group_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_interface_application_security_group_association")
	close({
		timeouts?: #timeouts

		// The ID of the Application Security Group which this Network Interface which
		// should be connected to.
		application_security_group_id!: string
		id?:                            string

		// The ID of the Network Interface.
		network_interface_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
