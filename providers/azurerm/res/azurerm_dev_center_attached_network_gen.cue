package res

azurerm_dev_center_attached_network: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_attached_network")
	close({
		timeouts?: #timeouts

		// The ID of the Dev Center.
		dev_center_id!: string
		id?:            string

		// The name of this Dev Center Attached Network.
		name!: string

		// The ID of the Dev Center Network Connection.
		network_connection_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
