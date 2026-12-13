package res

azurerm_iothub_consumer_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_consumer_group")
	close({
		timeouts?: #timeouts

		// The name of the Event Hub-compatible endpoint in the IoT hub.
		eventhub_endpoint_name!: string
		id?:                     string

		// The name of the IoT Hub.
		iothub_name!: string

		// The name of this Consumer Group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
