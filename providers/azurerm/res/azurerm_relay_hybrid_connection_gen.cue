package res

azurerm_relay_hybrid_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_relay_hybrid_connection")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Azure Relay Hybrid Connection.
		name!: string

		// The name of the Azure Relay in which to create the Azure Relay Hybrid Connection.
		relay_namespace_name!: string

		// Whether client authorization is needed for this hybrid connection.
		requires_client_authorization?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The usermetadata is a placeholder to store user-defined string data for the
		// hybrid connection endpoint. For example, it can be used to store descriptive
		// data, such as a list of teams and their contact information. Also,
		// user-defined configuration settings can be stored.
		user_metadata?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
