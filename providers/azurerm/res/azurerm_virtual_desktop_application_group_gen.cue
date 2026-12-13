package res

azurerm_virtual_desktop_application_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_desktop_application_group")
	close({
		timeouts?: #timeouts

		// Option to set the display name for the default sessionDesktop desktop when
		// `type` is set to `Desktop`. A value here is mandatory for connections to the
		// desktop using the Windows 365 portal. Without it the connection will hang at
		// 'Loading Client'.
		default_desktop_display_name?: string

		// Option to set a description for the Virtual Desktop Application Group.
		description?: string

		// Option to set a friendly name for the Virtual Desktop Application Group.
		friendly_name?: string

		// Resource ID for a Virtual Desktop Host Pool to associate with the Virtual
		// Desktop Application Group.
		host_pool_id!: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual Desktop Application Group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Type of Virtual Desktop Application Group.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
