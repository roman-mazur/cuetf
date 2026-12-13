package res

azurerm_bot_channel_web_chat: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_web_chat")
	close({
		site?:     matchN(1, [#site, [...#site]])
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#site: close({
		// Whether the endpoint parameters are enabled for this site.
		endpoint_parameters_enabled?: bool

		// The name of the site.
		name!: string

		// Whether the storage site is enabled for detailed logging.
		storage_enabled?: bool

		// Whether the user upload is enabled for this site.
		user_upload_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
