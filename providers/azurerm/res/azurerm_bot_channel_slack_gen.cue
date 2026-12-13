package res

azurerm_bot_channel_slack: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_slack")
	close({
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string

		// The Client ID that will be used to authenticate with Slack.
		client_id!: string

		// The Client Secret that will be used to authenticate with Slack.
		client_secret!: string
		id?:            string

		// The Slack Landing Page URL.
		landing_page_url?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Signing Secret that will be used to sign the requests.
		signing_secret?: string

		// The Verification Token that will be used to authenticate with Slack.
		verification_token!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
