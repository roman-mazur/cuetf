package res

azurerm_bot_channel_ms_teams: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_ms_teams")
	close({
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string

		// Whether to enable Microsoft Teams channel calls.
		calling_enabled?: bool

		// The webhook for Microsoft Teams channel calls.
		calling_web_hook?: string

		// The deployment environment for Microsoft Teams channel calls.
		deployment_environment?: string
		id?:                     string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
