package res

azurerm_network_manager_admin_rule_collection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_admin_rule_collection")
	close({
		timeouts?: #timeouts

		// A description of the Network Manager Admin Rule Collection.
		description?: string
		id?:          string

		// The name which should be used for this Network Manager Admin Rule Collection.
		name!: string

		// A list of Network Group IDs which this Network Manager Admin Rule Collection applies to.
		network_group_ids!: [...string]

		// The ID of the Network Manager Security Admin Configuration.
		security_admin_configuration_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
