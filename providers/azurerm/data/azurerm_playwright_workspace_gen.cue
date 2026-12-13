package data

azurerm_playwright_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_playwright_workspace")
	close({
		timeouts?: #timeouts

		// The data plane service API URI of the Playwright Workspace.
		dataplane_uri?: string
		id?:            string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Playwright Workspace.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The ID in GUID format of the Playwright Workspace.
		uuid?: string
	})

	#timeouts: close({read?: string})
}
