package data

azurerm_virtual_desktop_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_desktop_workspace")
	close({
		timeouts?: #timeouts

		// The description for the Virtual Desktop Workspace.
		description?: string

		// The friendly name for the Virtual Desktop Workspace.
		friendly_name?: string
		id?:            string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Virtual Desktop Workspace to retrieve.
		name!: string

		// Whether public network access is enabled.
		public_network_access_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
