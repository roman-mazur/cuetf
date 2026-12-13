package res

azurerm_web_pubsub_custom_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_web_pubsub_custom_certificate")
	close({
		timeouts?: #timeouts

		// The certificate version of the Web PubSub Custom Certificate.
		certificate_version?: string

		// The certificate ID of the Web PubSub Custom Certificate.
		custom_certificate_id!: string
		id?:                    string

		// The name of the Web PubSub Custom Certificate.
		name!: string

		// The Web PubSub ID of the Web PubSub Custom Certificate.
		web_pubsub_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
