package res

azurerm_synapse_integration_runtime_self_hosted: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_integration_runtime_self_hosted")
	close({
		timeouts?: #timeouts

		// The primary integration runtime authentication key.
		authorization_key_primary?: string

		// The secondary integration runtime authentication key.
		authorization_key_secondary?: string

		// Integration runtime description.
		description?: string
		id?:          string

		// The name which should be used for this Synapse Self-hosted Integration Runtime.
		name!: string

		// The Synapse Workspace ID in which to associate the Integration Runtime with.
		synapse_workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
