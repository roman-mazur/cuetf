package res

azurerm_network_manager_static_member: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_static_member")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Network Manager Static Member.
		name!: string

		// The ID of the Network Manager Group.
		network_group_id!: string

		// The region of the Network Manager Static Member.
		region?: string

		// The Resource ID of the Virtual Network or Subnet used as the Static Member.
		target_virtual_network_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
