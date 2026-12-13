package res

azurerm_servicebus_queue: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_servicebus_queue")
	close({
		timeouts?: #timeouts

		// The ISO 8601 timespan duration of the idle interval after which the Queue is
		// automatically deleted, minimum of 5 minutes.
		auto_delete_on_idle?: string

		// Boolean flag which controls whether server-side batched operations are enabled.
		batched_operations_enabled?: bool

		// Boolean flag which controls whether the Queue has dead letter support when a message expires.
		dead_lettering_on_message_expiration?: bool

		// The ISO 8601 timespan duration of the TTL of messages sent to this queue.
		// This is the default value used when TTL is not set on a message itself.
		default_message_ttl?: string

		// The ISO 8601 timespan duration during which duplicates can be detected.
		duplicate_detection_history_time_window?: string

		// Boolean flag which controls whether Express Entities are enabled. An express
		// queue holds a message in memory temporarily before writing it to persistent
		// storage. For Premium, it MUST be set to `false`.
		express_enabled?: bool

		// The name of a Queue or Topic to automatically forward dead lettered messages to.
		forward_dead_lettered_messages_to?: string

		// The name of a Queue or Topic to automatically forward messages to. [See the
		// documentation](https://learn.microsoft.com/azure/service-bus-messaging/service-bus-auto-forwarding)
		// for more information.
		forward_to?: string
		id?:         string

		// The ISO 8601 timespan duration of a peek-lock; that is, the amount of time
		// that the message is locked for other receivers. Maximum value is 5 minutes.
		lock_duration?: string

		// Integer value which controls when a message is automatically dead lettered.
		max_delivery_count?: number

		// Integer value which controls the maximum size of a message allowed on the
		// queue for Premium SKU. For supported values see the "Large messages support"
		// section of [this
		// document](https://learn.microsoft.com/azure/service-bus-messaging/service-bus-premium-messaging#large-messages-support-preview).
		max_message_size_in_kilobytes?: number

		// Integer value which controls the size of memory allocated for the queue. For
		// supported values see the "Queue or topic size" section of [Service Bus
		// Quotas](https://learn.microsoft.com/azure/service-bus-messaging/service-bus-quotas).
		max_size_in_megabytes?: number

		// The name of the ServiceBus Queue resource.
		name!: string

		// The ID of the ServiceBus Namespace to create this queue in.
		namespace_id!: string

		// Boolean flag which controls whether to enable the queue to be partitioned
		// across multiple message brokers.
		partitioning_enabled?: bool

		// Boolean flag which controls whether the Queue requires duplicate detection.
		requires_duplicate_detection?: bool

		// Boolean flag which controls whether the Queue requires sessions. This will
		// allow ordered handling of unbounded sequences of related messages. With
		// sessions enabled a queue can guarantee first-in-first-out delivery of
		// messages.
		requires_session?: bool

		// The status of the Queue. `Restoring` is not accepted.
		status?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
