package res

azurerm_servicebus_namespace_disaster_recovery_config: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_servicebus_namespace_disaster_recovery_config")
	close({
		timeouts?: #timeouts

		// The Shared access policies used to access the connection string for the alias.
		alias_authorization_rule_id?: string

		// The primary access key for the authorization rule `RootManageSharedAccessKey`.
		default_primary_key?: string

		// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_key?: string
		id?:                    string

		// The name of the Disaster Recovery Config. This is the alias DNS name that will be created.
		name!: string

		// The ID of the Service Bus Namespace to replicate to.
		partner_namespace_id!: string

		// The alias Primary Connection String for the ServiceBus Namespace.
		primary_connection_string_alias?: string

		// The ID of the primary Service Bus Namespace to replicate.
		primary_namespace_id!: string

		// The alias Secondary Connection String for the ServiceBus Namespace.
		secondary_connection_string_alias?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
