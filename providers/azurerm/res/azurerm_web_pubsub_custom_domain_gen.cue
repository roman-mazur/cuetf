package res

azurerm_web_pubsub_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_web_pubsub_custom_domain")
	close({
		timeouts?: #timeouts

		// The custom domain name of the Web PubSub Custom Domain.
		domain_name!: string
		id?:          string

		// The name of the Web PubSub Custom Domain.
		name!: string

		// The Web PubSub Custom Certificate ID of the Web PubSub Custom Domain.
		web_pubsub_custom_certificate_id!: string

		// The Web PubSub ID of the Web PubSub Custom Domain.
		web_pubsub_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
