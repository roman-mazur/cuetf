package res

azurerm_relay_hybrid_connection_authorization_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_relay_hybrid_connection_authorization_rule")
	close({
		timeouts?: #timeouts

		// Name of the Azure Relay Hybrid Connection for which this Azure Relay Hybrid
		// Connection Authorization Rule will be created.
		hybrid_connection_name!: string
		id?:                     string

		// The name which should be used for this Azure Relay Hybrid Connection Authorization Rule.
		name!:   string
		listen?: bool

		// Name of the Azure Relay Namespace for which this Azure Relay Hybrid
		// Connection Authorization Rule will be created.
		namespace_name!: string
		manage?:         bool

		// The name of the resource group in which to create the resource.
		resource_group_name!:         string
		primary_connection_string?:   string
		primary_key?:                 string
		secondary_connection_string?: string
		secondary_key?:               string
		send?:                        bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
