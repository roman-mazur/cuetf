package res

import "list"

azurerm_bot_channel_facebook: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_facebook")
	close({
		page!:     matchN(1, [#page, list.MinItems(1) & [...#page]])
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string

		// The Facebook Application ID for the Facebook Channel.
		facebook_application_id!: string

		// The Facebook Application Secret for the Facebook Channel.
		facebook_application_secret!: string
		id?:                          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#page: close({
		// The Facebook Page Access Token for the Facebook Channel.
		access_token!: string

		// The Facebook Page ID for the Facebook Channel.
		id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
