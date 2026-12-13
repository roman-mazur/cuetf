package res

azurerm_synapse_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_firewall_rule")
	close({
		timeouts?: #timeouts

		// The ending IP address to allow through the firewall for this rule.
		end_ip_address!: string
		id?:             string

		// The Name of the firewall rule.
		name!: string

		// The starting IP address to allow through the firewall for this rule.
		start_ip_address!: string

		// The ID of the Synapse Workspace on which to create the Firewall Rule.
		synapse_workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
