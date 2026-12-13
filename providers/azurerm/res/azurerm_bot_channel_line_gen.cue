package res

import "list"

azurerm_bot_channel_line: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_line")
	close({
		line_channel!: matchN(1, [#line_channel, list.MinItems(1) & [...#line_channel]])
		timeouts?:     #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#line_channel: close({
		// The access token which is used to call the Line Channel API.
		access_token!: string

		// The secret which is used to access the Line Channel.
		secret!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
