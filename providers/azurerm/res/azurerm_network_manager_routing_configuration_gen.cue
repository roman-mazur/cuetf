package res

azurerm_network_manager_routing_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_routing_configuration")
	close({
		timeouts?: #timeouts

		// The description of the Network Manager Routing Configuration.
		description?: string
		id?:          string

		// The name which should be used for this Network Manager Routing Configuration.
		name!: string

		// The ID of the Network Manager.
		network_manager_id!: string

		// The Route Table usage mode for the Network Manager Routing Configuration.
		route_table_usage_mode?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
