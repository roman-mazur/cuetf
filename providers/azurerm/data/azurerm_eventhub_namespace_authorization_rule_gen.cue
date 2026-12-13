package data

azurerm_eventhub_namespace_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventhub_namespace_authorization_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// Whether this Authorization Rule has permissions to Listen to the Event Hub.
		listen?: bool

		// Whether this Authorization Rule has permissions to Manage to the Event Hub.
		manage?: bool

		// The name of the EventHub Authorization Rule resource.
		name!: string

		// The name of the EventHub Namespace.
		namespace_name!: string

		// The Primary Connection String for the Event Hubs authorization Rule.
		primary_connection_string?: string

		// The alias of the Primary Connection String for the Event Hubs authorization Rule.
		primary_connection_string_alias?: string

		// The Primary Key for the Event Hubs authorization Rule.
		primary_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Secondary Connection String for the Event Hubs authorization Rule.
		secondary_connection_string?: string

		// The alias of the Secondary Connection String for the Event Hubs authorization Rule.
		secondary_connection_string_alias?: string

		// The Secondary Key for the Event Hubs authorization Rule.
		secondary_key?: string

		// Whether this Authorization Rule has permissions to Send to the Event Hub.
		send?: bool
	})

	#timeouts: close({read?: string})
}
