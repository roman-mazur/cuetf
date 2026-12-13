package res

azurerm_bot_channel_sms: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_sms")
	close({
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The phone number for the SMS Channel.
		phone_number!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The account security identifier (SID) for the SMS Channel.
		sms_channel_account_security_id!: string

		// The authorization token for the SMS Channel.
		sms_channel_auth_token!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
