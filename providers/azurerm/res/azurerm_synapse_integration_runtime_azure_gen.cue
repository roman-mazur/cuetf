package res

azurerm_synapse_integration_runtime_azure: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_integration_runtime_azure")
	close({
		timeouts?: #timeouts

		// Compute type of the cluster which will execute data flow job.
		compute_type?: string

		// Core count of the cluster which will execute data flow job.
		core_count?: number

		// Integration runtime description.
		description?: string
		id?:          string

		// The Azure Region where the Synapse Azure Integration Runtime should exist.
		// Use `AutoResolve` to create an auto-resolve integration runtime.
		location!: string

		// The name which should be used for this Synapse Azure Integration Runtime.
		name!: string

		// The Synapse Workspace ID in which to associate the Integration Runtime with.
		synapse_workspace_id!: string

		// Time to live (in minutes) setting of the cluster which will execute data flow job.
		time_to_live_min?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
