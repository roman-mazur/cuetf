package res

azurerm_bot_channel_email: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_email")
	close({
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string

		// The email address that the Bot will authenticate with.
		email_address!: string

		// The email password that the Bot will authenticate with.
		email_password?: string
		id?:             string

		// The Azure Region in which to provision the resource.
		location!: string

		// The magic code used to set up OAuth authentication.
		magic_code?: string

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
