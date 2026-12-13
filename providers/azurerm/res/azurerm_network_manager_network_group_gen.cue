package res

azurerm_network_manager_network_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_network_group")
	close({
		timeouts?: #timeouts

		// A description of the Network Manager Network Group.
		description?: string
		id?:          string

		// The member type for the network group.
		member_type?: string

		// The name which should be used for this Network Manager Network Group.
		name!: string

		// The ID of the Network Manager.
		network_manager_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
