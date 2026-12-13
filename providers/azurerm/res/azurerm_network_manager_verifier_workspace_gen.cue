package res

azurerm_network_manager_verifier_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_verifier_workspace")
	close({
		timeouts?: #timeouts

		// The description of the Network Manager Verifier Workspace.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Network Manager Verifier Workspace.
		name!: string

		// The ID of the Network Manager.
		network_manager_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
