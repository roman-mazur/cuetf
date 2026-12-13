package res

azurerm_virtual_desktop_application: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_desktop_application")
	close({
		timeouts?: #timeouts

		// Resource ID for a Virtual Desktop Application Group to associate with the
		// Virtual Desktop Application.
		application_group_id!: string

		// Whether this published application can be launched with command line
		// arguments provided by the client, command line arguments specified at
		// publish time, or no command line arguments at all.
		command_line_argument_policy!: string

		// Command Line Arguments for Virtual Desktop Application.
		command_line_arguments?: string

		// Option to set a description for the Virtual Desktop Application.
		description?: string

		// Option to set a friendly name for the Virtual Desktop Application.
		friendly_name?: string

		// The index of the icon you wish to use.
		icon_index?: number

		// The path for an icon which will be used for this Virtual Desktop Application.
		icon_path?: string
		id?:        string

		// The name of the Virtual Desktop Application.
		name!: string

		// The file path location of the app on the Virtual Desktop OS.
		path!: string

		// Whether to show the RemoteApp program in the RD Web Access server.
		show_in_portal?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
