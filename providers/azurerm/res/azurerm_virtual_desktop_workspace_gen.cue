package res

azurerm_virtual_desktop_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_desktop_workspace")
	close({
		timeouts?: #timeouts

		// A description for the Virtual Desktop Workspace.
		description?: string

		// A friendly name for the Virtual Desktop Workspace.
		friendly_name?: string
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual Desktop Workspace.
		name!: string

		// Whether public network access is allowed for this Virtual Desktop Workspace.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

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
