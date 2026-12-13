package res

azurerm_eventhub_consumer_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventhub_consumer_group")
	close({
		timeouts?: #timeouts

		// The name of the EventHub.
		eventhub_name!: string
		id?:            string

		// The name of the EventHub Consumer Group resource.
		name!: string

		// The name of the grandparent EventHub Namespace.
		namespace_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The user metadata.
		user_metadata?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
