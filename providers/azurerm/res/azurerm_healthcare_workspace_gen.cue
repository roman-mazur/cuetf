package res

azurerm_healthcare_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_healthcare_workspace")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Healthcare Workspace.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		private_endpoint_connection?: [...close({
			id?:   string
			name?: string
		})]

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
