package res

azurerm_relay_namespace_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_relay_namespace_authorization_rule")
	close({
		timeouts?: #timeouts
		id?:       string

		// Grants listen access to this Authorization Rule.
		listen?: bool

		// Grants manage access to this Authorization Rule. When this property is `true`
		// - both `listen` and `send` must be set to `true` too.
		manage?: bool

		// The name which should be used for this Azure Relay Namespace Authorization Rule.
		name!: string

		// Name of the Azure Relay Namespace for which this Azure Relay Namespace
		// Authorization Rule will be created.
		namespace_name!: string

		// The Primary Connection String for the Azure Relay Namespace Authorization Rule.
		primary_connection_string?: string

		// The Primary Key for the Azure Relay Namespace Authorization Rule.
		primary_key?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Secondary Connection String for the Azure Relay Namespace Authorization Rule.
		secondary_connection_string?: string

		// The Secondary Key for the Azure Relay Namespace Authorization Rule.
		secondary_key?: string

		// Grants send access to this Authorization Rule.
		send?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
