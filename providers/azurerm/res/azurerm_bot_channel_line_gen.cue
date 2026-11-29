package res

import "list"

azurerm_bot_channel_line: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_line")
	close({
		line_channel!:        matchN(1, [#line_channel, list.MinItems(1) & [...#line_channel]])
		timeouts?:            #timeouts
		bot_name!:            string
		id?:                  string
		location!:            string
		resource_group_name!: string
	})

	#line_channel: close({
		access_token!: string
		secret!:       string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
