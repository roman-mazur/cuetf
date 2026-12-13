package data

azurerm_network_manager_network_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_manager_network_group")
	close({
		timeouts?: #timeouts

		// A description of the Network Manager Network Group.
		description?: string
		id?:          string

		// The member type of the Network Manager Network Group.
		member_type?: string

		// The name of the Network Manager Network Group.
		name!: string

		// The ID of the Network Manager.
		network_manager_id!: string
	})

	#timeouts: close({read?: string})
}
