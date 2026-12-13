package res

azurerm_network_interface_security_group_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_interface_security_group_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Network Interface.
		network_interface_id!: string

		// The ID of the Network Security Group which should be attached to the Network Interface.
		network_security_group_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
