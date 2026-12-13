package res

import "list"

azurerm_stream_analytics_output_servicebus_queue: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_output_servicebus_queue")
	close({
		serialization!: matchN(1, [#serialization, list.MaxItems(1) & list.MinItems(1) & [...#serialization]])
		timeouts?:      #timeouts

		// The authentication mode for the Stream Output.
		authentication_mode?: string
		id?:                  string

		// The name of the Stream Output.
		name!: string

		// A list of property columns to add to the Service Bus Queue output.
		property_columns?: [...string]

		// The name of the Service Bus Queue.
		queue_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The namespace that is associated with the desired Event Hub, Service Bus
		// Queue, Service Bus Topic, etc.
		servicebus_namespace!: string

		// The shared access policy key for the specified shared access policy.
		shared_access_policy_key?: string

		// The shared access policy name for the Event Hub, Service Bus Queue, Service
		// Bus Topic, etc. Required if `authentication_mode` is `ConnectionString`.
		shared_access_policy_name?: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string

		// A key-value pair of system property columns that will be attached to the
		// outgoing messages for the Service Bus Queue Output.
		system_property_columns?: [string]: string
	})

	#serialization: close({
		// The encoding of the incoming data in the case of input and the encoding of
		// outgoing data in the case of output. It currently can only be set to `UTF8`.
		encoding?: string

		// The delimiter that will be used to separate comma-separated value (CSV) records.
		field_delimiter?: string

		// The format of the JSON the output will be written in.
		format?: string

		// The serialization format used for outgoing data streams.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
