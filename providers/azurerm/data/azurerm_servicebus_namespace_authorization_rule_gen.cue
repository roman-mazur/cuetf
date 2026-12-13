package data

azurerm_servicebus_namespace_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_servicebus_namespace_authorization_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the ServiceBus Namespace Authorization Rule.
		name!: string

		// The ID of the ServiceBus Namespace where the Service Bus Namespace Authorization Rule exists.
		namespace_id!: string

		// The primary connection string for the authorization rule.
		primary_connection_string?: string

		// The alias Primary Connection String for the ServiceBus Namespace, if the
		// namespace is Geo DR paired.
		primary_connection_string_alias?: string

		// The primary access key for the authorization rule.
		primary_key?: string

		// The secondary connection string for the authorization rule.
		secondary_connection_string?: string

		// The alias Secondary Connection String for the ServiceBus Namespace.
		secondary_connection_string_alias?: string

		// The secondary access key for the authorization rule.
		secondary_key?: string
	})

	#timeouts: close({read?: string})
}
