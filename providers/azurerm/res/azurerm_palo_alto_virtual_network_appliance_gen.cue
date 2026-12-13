package res

azurerm_palo_alto_virtual_network_appliance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_virtual_network_appliance")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Palo Alto Local Network Virtual Appliance.
		name!: string

		// The ID of the Virtual Hub to deploy this appliance onto.
		virtual_hub_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
