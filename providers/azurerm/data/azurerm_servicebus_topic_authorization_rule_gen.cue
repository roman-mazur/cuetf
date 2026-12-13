package data

azurerm_servicebus_topic_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_servicebus_topic_authorization_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the ServiceBus Topic Authorization Rule resource.
		name!:   string
		listen?: bool

		// The name of the ServiceBus Namespace.
		namespace_name?: string
		manage?:         bool

		// The Primary Connection String for the ServiceBus Topic authorization Rule.
		primary_connection_string?: string

		// The alias Primary Connection String for the ServiceBus Namespace, if the
		// namespace is Geo DR paired.
		primary_connection_string_alias?: string

		// The Primary Key for the ServiceBus Topic authorization Rule.
		primary_key?: string

		// The name of the Resource Group in which the ServiceBus Namespace exists.
		resource_group_name?: string

		// The Secondary Connection String for the ServiceBus Topic authorization Rule.
		secondary_connection_string?: string

		// The alias Secondary Connection String for the ServiceBus Namespace.
		secondary_connection_string_alias?: string
		queue_name?:                        string

		// The Secondary Key for the ServiceBus Topic authorization Rule.
		secondary_key?: string

		// The name of the ServiceBus Topic.
		topic_name?: string
		send?:       bool
		topic_id?:   string
	})

	#timeouts: close({read?: string})
}
