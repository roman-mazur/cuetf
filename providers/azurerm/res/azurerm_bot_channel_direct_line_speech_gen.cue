package res

azurerm_bot_channel_direct_line_speech: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_channel_direct_line_speech")
	close({
		timeouts?: #timeouts

		// The name of the Bot Resource this channel will be associated with.
		bot_name!: string

		// The ID of the Cognitive Account this Bot Channel should be associated with.
		cognitive_account_id?: string

		// The access key to access the Cognitive Service.
		cognitive_service_access_key?: string

		// The supported Azure location where the Cognitive Service resource exists.
		// Either `cognitive_account_id` or both `cognitive_service_access_key` and
		// `cognitive_service_location` must be specified.
		cognitive_service_location?: string

		// The custom speech model ID for the Direct Line Speech Channel.
		custom_speech_model_id?: string

		// The custom voice deployment ID for the Direct Line Speech Channel.
		custom_voice_deployment_id?: string
		id?:                         string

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
