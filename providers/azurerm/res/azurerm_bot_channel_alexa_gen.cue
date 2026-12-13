package res

azurerm_bot_channel_alexa: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_alexa")
	close({
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Alexa skill ID for the Alexa Channel.
		skill_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
