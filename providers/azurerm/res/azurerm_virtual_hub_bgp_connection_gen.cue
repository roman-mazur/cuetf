package res

azurerm_virtual_hub_bgp_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_hub_bgp_connection")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Virtual Hub BGP Connection.
		name!: string

		// The peer autonomous system number for the Virtual Hub BGP Connection.
		peer_asn!: number

		// The peer IP address for the Virtual Hub BGP Connection.
		peer_ip!: string

		// The ID of the Virtual Hub within which this BGP connection should be created.
		virtual_hub_id!: string

		// The ID of the Virtual Network connection.
		virtual_network_connection_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
