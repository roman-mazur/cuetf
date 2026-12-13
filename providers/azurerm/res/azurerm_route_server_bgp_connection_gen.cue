package res

azurerm_route_server_bgp_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_route_server_bgp_connection")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Route Server BGP Connection.
		name!: string

		// The peer autonomous system number for the Route Server BGP Connection.
		peer_asn!: number

		// The peer IP address for the Route Server BGP Connection.
		peer_ip!: string

		// The ID of the Route Server within which this BGP connection should be created.
		route_server_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
