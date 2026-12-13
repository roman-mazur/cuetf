package res

azurerm_web_pubsub_shared_private_link_resource: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_web_pubsub_shared_private_link_resource")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Web Pubsub Shared Private Link Resource.
		name!: string

		// The request message for requesting approval of the Shared Private Link Enabled Remote Resource.
		request_message?: string

		// The status of a Private Endpoint connection.
		status?: string

		// The sub resource name which the Web Pubsub Private Endpoint can connect to.
		subresource_name!: string

		// The ID of the Shared Private Link Enabled Remote Resource which this Web
		// Pubsub Private Endpoint should be connected to.
		target_resource_id!: string

		// The ID of the Web Pub/Sub Service.
		web_pubsub_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
