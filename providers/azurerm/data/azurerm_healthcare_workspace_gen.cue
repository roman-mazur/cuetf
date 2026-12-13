package data

azurerm_healthcare_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_healthcare_workspace")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Healthcare Workspace.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
