package res

azurerm_express_route_circuit_authorization: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_express_route_circuit_authorization")
	close({
		timeouts?: #timeouts

		// The Authorization Key.
		authorization_key?: string

		// The authorization use status.
		authorization_use_status?: string

		// The name of the Express Route Circuit in which to create the Authorization.
		express_route_circuit_name!: string
		id?:                         string

		// The name of the ExpressRoute circuit.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
