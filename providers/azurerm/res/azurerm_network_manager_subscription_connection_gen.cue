package res

azurerm_network_manager_subscription_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_subscription_connection")
	close({
		timeouts?: #timeouts

		// The connection state of the Network Manager Subscription Connection.
		connection_state?: string

		// A description of the Network Manager Subscription Connection.
		description?: string
		id?:          string

		// The name which should be used for this Network Subscription Network Manager Connection.
		name!: string

		// The ID of the Network Manager which the Subscription is connected to.
		network_manager_id!: string

		// The ID of the target Subscription.
		subscription_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
