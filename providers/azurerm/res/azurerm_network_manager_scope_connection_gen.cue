package res

azurerm_network_manager_scope_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_scope_connection")
	close({
		timeouts?: #timeouts

		// The connection state of the Network Manager Scope Connection.
		connection_state?: string

		// A description of the Network Manager Scope Connection.
		description?: string
		id?:          string

		// The name which should be used for this Network Manager Scope Connection.
		name!: string

		// The ID of the Network Manager Scope Connection.
		network_manager_id!: string

		// The Resource ID of the target scope which the Network Manager is connected to.
		target_scope_id!: string

		// The Tenant ID of the Resource which the Network Manager is connected to.
		tenant_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
