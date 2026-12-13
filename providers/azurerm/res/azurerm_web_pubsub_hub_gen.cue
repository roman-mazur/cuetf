package res

import "list"

azurerm_web_pubsub_hub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_web_pubsub_hub")
	close({
		event_handler?:  matchN(1, [#event_handler, [...#event_handler]])
		event_listener?: matchN(1, [#event_listener, [...#event_listener]])
		timeouts?:       #timeouts

		// Whether to allow anonymous connections to this hub.
		anonymous_connections_enabled?: bool
		id?:                            string

		// The name of the Web Pubsub hub service.
		name!: string

		// The ID of the Web Pub/Sub Service.
		web_pubsub_id!: string
	})

	#event_handler: close({
		auth?: matchN(1, [
			_#defs."/$defs/event_handler/$defs/auth",
			list.MaxItems(1) & [..._#defs."/$defs/event_handler/$defs/auth"],
		])

		// The list of system events.
		system_events?: [...string]

		// The Event Handler URL Template. Two predefined parameters `{hub}` and
		// `{event}` are available to use in the template. The value of the
		// EventHandler URL is dynamically calculated when the client request comes in.
		// Example: `http://example.com/api/{hub}/{event}`.
		url_template!: string

		// The matching event names. There are 3 kinds of patterns supported: * `*`
		// matches any event name * `,` Combine multiple events with `,` for example
		// `event1,event2`, it matches event `event1` and `event2` * The single event
		// name, for example `event1`, it matches `event1`.
		user_event_pattern?: string
	})

	#event_listener: close({
		// The Event Hub name to receive the events.
		eventhub_name!: string

		// The Event Hub namespace name to receive the events.
		eventhub_namespace_name!: string

		// The list of system events.
		system_event_name_filter?: [...string]

		// The list of matching user event names. `["*"]` can be used to match all events.
		user_event_name_filter?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/event_handler/$defs/auth": close({
		// The identity ID of the target resource.
		managed_identity_id!: string
	})
}
