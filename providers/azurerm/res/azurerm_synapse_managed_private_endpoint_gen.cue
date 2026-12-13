package res

azurerm_synapse_managed_private_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_managed_private_endpoint")
	close({
		timeouts?: #timeouts

		// A list of fully qualified domain names to assign to the Synapse Private Endpoint.
		fully_qualified_domain_names?: [...string]
		id?:                           string

		// The name which should be used for this Managed Private Endpoint.
		name!: string

		// The sub resource name which the Synapse Private Endpoint can connect to.
		subresource_name!: string

		// The ID of the Synapse Workspace on which to create the Managed Private Endpoint.
		synapse_workspace_id!: string

		// The ID of the Private Link Enabled Remote Resource which this Synapse Private
		// Endpoint should be connected to.
		target_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
