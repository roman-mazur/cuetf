package data

azurerm_servicebus_queue_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_servicebus_queue_authorization_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this ServiceBus Queue Authorisation Rule.
		name!:   string
		listen?: bool

		// The name of the ServiceBus Namespace.
		namespace_name?: string
		manage?:         bool

		// The Primary Connection String for the ServiceBus Queue authorization Rule.
		primary_connection_string?: string

		// The alias Primary Connection String for the ServiceBus Namespace, if the
		// namespace is Geo DR paired.
		primary_connection_string_alias?: string

		// The Primary Key for the ServiceBus Queue authorization Rule.
		primary_key?: string

		// The name of the ServiceBus Queue.
		queue_name?: string

		// The name of the Resource Group where the ServiceBus Queue Authorisation Rule exists.
		resource_group_name?: string

		// The Secondary Connection String for the ServiceBus Queue authorization Rule.
		secondary_connection_string?: string
		queue_id?:                    string

		// The alias Secondary Connection String for the ServiceBus Namespace.
		secondary_connection_string_alias?: string

		// The Secondary Key for the ServiceBus Queue authorization Rule.
		secondary_key?: string
		send?:          bool
	})

	#timeouts: close({read?: string})
}
