package data

azurerm_virtual_desktop_application_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_desktop_application_group")
	close({
		timeouts?: #timeouts

		// The description of the Application Group.
		description?: string

		// The friendly name of the Application Group.
		friendly_name?: string

		// The Virtual Desktop Host Pool ID the Application Group is associated to.
		host_pool_id?: string
		id?:           string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Application Group.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The type of Application Group (`RemoteApp` or `Desktop`).
		type?: string

		// The Virtual Desktop Workspace ID the Application Group is associated to.
		workspace_id?: string
	})

	#timeouts: close({read?: string})
}
