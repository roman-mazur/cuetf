package data

azurerm_servicebus_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_servicebus_topic")
	close({
		timeouts?: #timeouts

		// The ISO 8601 timespan duration of the idle interval after which the Topic is
		// automatically deleted, minimum of 5 minutes.
		auto_delete_on_idle?: string

		// Boolean flag which controls if server-side batched operations are enabled.
		batched_operations_enabled?: bool

		// The ISO 8601 timespan duration of TTL of messages sent to this topic if no
		// TTL value is set on the message itself.
		default_message_ttl?: string

		// The ISO 8601 timespan duration during which duplicates can be detected.
		duplicate_detection_history_time_window?: string

		// Boolean flag which controls whether Express Entities are enabled. An express
		// topic holds a message in memory temporarily before writing it to persistent
		// storage.
		express_enabled?: bool
		id?:              string

		// Integer value which controls the size of memory allocated for the topic. For
		// supported values see the "Queue/topic size" section of [this
		// document](https://learn.microsoft.com/azure/service-bus-messaging/service-bus-quotas).
		max_size_in_megabytes?: number

		// Integer value which controls the maximum size of a message allowed on the topic for Premium SKU.
		maximum_message_size_in_kb?: number

		// The name of this Service Bus Topic.
		name!: string

		// The ID of the ServiceBus Namespace where the Service Bus Topic exists.
		namespace_id!: string

		// Boolean flag which controls whether to enable the topic to be partitioned
		// across multiple message brokers.
		partitioning_enabled?: bool

		// Boolean flag which controls whether the Topic requires duplicate detection.
		requires_duplicate_detection?: bool

		// The Status of the Service Bus Topic.
		status?: string

		// Boolean flag which controls whether the Topic supports ordering.
		support_ordering?: bool
	})

	#timeouts: close({read?: string})
}
