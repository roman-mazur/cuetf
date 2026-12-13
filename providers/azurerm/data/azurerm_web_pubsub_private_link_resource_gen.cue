package data

azurerm_web_pubsub_private_link_resource: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_web_pubsub_private_link_resource")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of an existing Web Pubsub Resource which Private Link Resource should be retrieved for.
		web_pubsub_id!: string
		shared_private_link_resource_types?: [...close({
			description?:      string
			subresource_name?: string
		})]
	})

	#timeouts: close({read?: string})
}
