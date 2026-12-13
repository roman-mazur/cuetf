package res

import "list"

azurerm_servicebus_subscription_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_servicebus_subscription_rule")
	close({
		correlation_filter?: matchN(1, [#correlation_filter, list.MaxItems(1) & [...#correlation_filter]])
		timeouts?:           #timeouts

		// Represents a set of actions written in SQL language-based syntax that is
		// performed against a BrokeredMessage.
		action?: string

		// Type of filter to be applied to a BrokeredMessage.
		filter_type!: string
		id?:          string

		// The name of the ServiceBus Subscription Rule.
		name!: string

		// Represents a filter written in SQL language-based syntax that to be evaluated
		// against a BrokeredMessage.
		sql_filter?: string

		// The ID of the ServiceBus Subscription in which this Rule should be created.
		subscription_id!:                string
		sql_filter_compatibility_level?: number
	})

	#correlation_filter: close({
		// Content type of the message.
		content_type?: string

		// Identifier of the correlation.
		correlation_id?: string

		// Application specific label.
		label?: string

		// Identifier of the message.
		message_id?: string

		// A list of user defined properties to be included in the filter. Specified as
		// a map of name/value pairs.
		properties?: [string]: string

		// Address of the queue to reply to.
		reply_to?: string

		// Session identifier to reply to.
		reply_to_session_id?: string

		// Session identifier.
		session_id?: string

		// Address to send to.
		to?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
