package res

import "list"

azurerm_servicebus_subscription: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_servicebus_subscription")
	close({
		client_scoped_subscription?: matchN(1, [
			#client_scoped_subscription,
			list.MaxItems(1) & [...#client_scoped_subscription],
		])
		timeouts?: #timeouts

		// The idle interval after which the subscription is automatically deleted as an
		// [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). The
		// minimum duration is `5` minutes or `PT5M`.
		auto_delete_on_idle?: string

		// Boolean flag which controls whether the Subscription supports batched operations.
		batched_operations_enabled?: bool

		// Whether the subscription is scoped to a client ID.
		client_scoped_subscription_enabled?: bool

		// Boolean flag which controls whether the Subscription has dead letter support
		// on filter evaluation exceptions.
		dead_lettering_on_filter_evaluation_error?: bool

		// Boolean flag which controls whether the Subscription has dead letter support
		// when a message expires.
		dead_lettering_on_message_expiration?: bool

		// This is the duration after which the message expires, starting from when the
		// message is sent to Service Bus. This is the value used when TimeToLive is
		// not set on a message itself.
		default_message_ttl?: string

		// The name of a Queue or Topic to automatically forward Dead Letter messages to.
		forward_dead_lettered_messages_to?: string

		// The name of a Queue or Topic to automatically forward messages to.
		forward_to?: string
		id?:         string

		// The lock duration for the subscription as an [ISO 8601
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		lock_duration?: string

		// The maximum number of deliveries.
		max_delivery_count!: number

		// The name of the ServiceBus Subscription resource.
		name!: string

		// Boolean flag which controls whether this Subscription supports the concept of a session.
		requires_session?: bool

		// The status of the Subscription.
		status?: string

		// The ID of the ServiceBus Topic to create this Subscription in.
		topic_id!: string
	})

	#client_scoped_subscription: close({
		// The Client ID of the application that created the client-scoped subscription.
		client_id?: string

		// Whether the client scoped subscription is durable. This property can only be
		// controlled from the application side.
		is_client_scoped_subscription_durable?: bool

		// Whether the client scoped subscription is shareable.
		is_client_scoped_subscription_shareable?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
