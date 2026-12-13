package data

azurerm_servicebus_namespace_disaster_recovery_config: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_servicebus_namespace_disaster_recovery_config")
	close({
		timeouts?: #timeouts

		// The Shared access policies used to access the connection string for the alias.
		alias_authorization_rule_id?: string

		// The primary access key for the authorization rule `RootManageSharedAccessKey`.
		default_primary_key?: string

		// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_key?: string
		id?:                    string

		// The name of this Service Bus Disaster Recovery Config.
		name!: string

		// The ID of the Service Bus Namespace.
		namespace_id!: string

		// The ID of the Service Bus Namespace to replicate to.
		partner_namespace_id?: string

		// The alias Primary Connection String for the ServiceBus Namespace.
		primary_connection_string_alias?: string

		// The alias Secondary Connection String for the ServiceBus Namespace.
		secondary_connection_string_alias?: string
	})

	#timeouts: close({read?: string})
}
