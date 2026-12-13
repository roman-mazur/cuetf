package res

import "list"

azurerm_stream_analytics_stream_input_iothub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_stream_input_iothub")
	close({
		serialization!: matchN(1, [#serialization, list.MaxItems(1) & list.MinItems(1) & [...#serialization]])
		timeouts?:      #timeouts

		// The IoT Hub endpoint to connect to (e.g. messages/events,
		// messages/operationsMonitoringEvents, etc.).
		endpoint!: string

		// The name of an Event Hub Consumer Group that should be used to read events
		// from the Event Hub. Specifying distinct consumer group names for multiple
		// inputs allows each of those inputs to receive the same events from the Event
		// Hub.
		eventhub_consumer_group_name!: string
		id?:                           string

		// The name or the URI of the IoT Hub.
		iothub_namespace!: string

		// The name of the Stream Input IoTHub.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The shared access policy key for the specified shared access policy.
		shared_access_policy_key!: string

		// The shared access policy name for the Event Hub, Service Bus Queue, Service Bus Topic, etc.
		shared_access_policy_name!: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string
	})

	#serialization: close({
		// The encoding of the incoming data in the case of input and the encoding of
		// outgoing data in the case of output. It currently can only be set to `UTF8`.
		encoding?: string

		// The delimiter that will be used to separate comma-separated value (CSV) records.
		field_delimiter?: string

		// The serialization format to use.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
