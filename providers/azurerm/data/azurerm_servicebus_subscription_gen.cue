package data

azurerm_servicebus_subscription: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_servicebus_subscription")
	close({
		timeouts?: #timeouts

		// The idle interval after which the Subscription is automatically deleted.
		auto_delete_on_idle?: string

		// Whether batched operations are enabled.
		batched_operations_enabled?: bool

		// Whether the Service Bus Subscription has dead letter support on filter evaluation exceptions.
		dead_lettering_on_filter_evaluation_error?: bool

		// Whether the Service Bus Subscription has dead letter support when a message expires.
		dead_lettering_on_message_expiration?: bool

		// This is the duration after which the message expires, starting from when the
		// message is sent to Service Bus. This is the default value used when
		// TimeToLive is not set on a message itself.
		default_message_ttl?: string

		// The name of a Queue or Topic to automatically forward Dead Letter messages to.
		forward_dead_lettered_messages_to?: string

		// The name of a ServiceBus Queue or ServiceBus Topic where messages are automatically forwarded.
		forward_to?: string
		id?:         string

		// The lock duration for the subscription.
		lock_duration?: string

		// The maximum number of deliveries.
		max_delivery_count?: number

		// The name of the ServiceBus Subscription.
		name!: string

		// Whether this ServiceBus Subscription supports session.
		requires_session?: bool

		// The ID of the ServiceBus Topic where the Service Bus Subscription exists.
		topic_id!: string
	})

	#timeouts: close({read?: string})
}
