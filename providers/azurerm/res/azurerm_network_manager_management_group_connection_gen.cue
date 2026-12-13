package res

azurerm_network_manager_management_group_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_management_group_connection")
	close({
		timeouts?: #timeouts

		// The connection state of the Network Manager Management Group Connection.
		connection_state?: string

		// A description of the Network Manager Management Group Connection.
		description?: string
		id?:          string

		// The ID of the target Management Group.
		management_group_id!: string

		// The name which should be used for this Network Manager Management Group Connection.
		name!: string

		// The ID of the Network Manager which the Management Group is connected to.
		network_manager_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
