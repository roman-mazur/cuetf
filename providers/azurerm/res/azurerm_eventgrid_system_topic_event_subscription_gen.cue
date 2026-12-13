package res

import "list"

azurerm_eventgrid_system_topic_event_subscription: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_system_topic_event_subscription")
	close({
		advanced_filter?: matchN(1, [#advanced_filter, list.MaxItems(1) & [...#advanced_filter]])
		azure_function_endpoint?: matchN(1, [#azure_function_endpoint, list.MaxItems(1) & [...#azure_function_endpoint]])
		dead_letter_identity?: matchN(1, [#dead_letter_identity, list.MaxItems(1) & [...#dead_letter_identity]])
		delivery_identity?:    matchN(1, [#delivery_identity, list.MaxItems(1) & [...#delivery_identity]])
		delivery_property?:    matchN(1, [#delivery_property, [...#delivery_property]])
		retry_policy?:         matchN(1, [#retry_policy, list.MaxItems(1) & [...#retry_policy]])
		storage_blob_dead_letter_destination?: matchN(1, [
			#storage_blob_dead_letter_destination,
			list.MaxItems(1) & [...#storage_blob_dead_letter_destination],
		])
		storage_queue_endpoint?: matchN(1, [#storage_queue_endpoint, list.MaxItems(1) & [...#storage_queue_endpoint]])
		subject_filter?:         matchN(1, [#subject_filter, list.MaxItems(1) & [...#subject_filter]])
		timeouts?:               #timeouts
		webhook_endpoint?:       matchN(1, [#webhook_endpoint, list.MaxItems(1) & [...#webhook_endpoint]])

		// Whether advanced filters should be evaluated against an array of values
		// instead of expecting a singular value.
		advanced_filtering_on_arrays_enabled?: bool

		// The event delivery schema for the event subscription.
		event_delivery_schema?: string

		// The ID where the Event Hub is located.
		eventhub_id?: string

		// The expiration time of the event subscription (Datetime Format `RFC 3339`).
		expiration_time_utc?: string

		// The ID where the Hybrid Connection is located.
		hybrid_connection_id?: string
		id?:                   string

		// A list of applicable event types that need to be part of the event subscription.
		included_event_types?: [...string]

		// A list of labels to assign to the event subscription.
		labels?: [...string]

		// The name of the Event Subscription.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID where the Service Bus Queue is located.
		service_bus_queue_id?: string

		// The ID where the Service Bus Topic is located.
		service_bus_topic_id?: string

		// The System Topic where the Event Subscription should be created in.
		system_topic!: string
	})

	#advanced_filter: close({
		bool_equals?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/bool_equals",
			[..._#defs."/$defs/advanced_filter/$defs/bool_equals"],
		])
		is_not_null?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/is_not_null",
			[..._#defs."/$defs/advanced_filter/$defs/is_not_null"],
		])
		is_null_or_undefined?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/is_null_or_undefined",
			[..._#defs."/$defs/advanced_filter/$defs/is_null_or_undefined"],
		])
		number_greater_than?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_greater_than",
			[..._#defs."/$defs/advanced_filter/$defs/number_greater_than"],
		])
		number_greater_than_or_equals?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_greater_than_or_equals",
			[..._#defs."/$defs/advanced_filter/$defs/number_greater_than_or_equals"],
		])
		number_in?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_in",
			[..._#defs."/$defs/advanced_filter/$defs/number_in"],
		])
		number_in_range?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_in_range",
			[..._#defs."/$defs/advanced_filter/$defs/number_in_range"],
		])
		number_less_than?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_less_than",
			[..._#defs."/$defs/advanced_filter/$defs/number_less_than"],
		])
		number_less_than_or_equals?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_less_than_or_equals",
			[..._#defs."/$defs/advanced_filter/$defs/number_less_than_or_equals"],
		])
		number_not_in?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_not_in",
			[..._#defs."/$defs/advanced_filter/$defs/number_not_in"],
		])
		number_not_in_range?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/number_not_in_range",
			[..._#defs."/$defs/advanced_filter/$defs/number_not_in_range"],
		])
		string_begins_with?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_begins_with",
			[..._#defs."/$defs/advanced_filter/$defs/string_begins_with"],
		])
		string_contains?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_contains",
			[..._#defs."/$defs/advanced_filter/$defs/string_contains"],
		])
		string_ends_with?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_ends_with",
			[..._#defs."/$defs/advanced_filter/$defs/string_ends_with"],
		])
		string_in?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_in",
			[..._#defs."/$defs/advanced_filter/$defs/string_in"],
		])
		string_not_begins_with?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_not_begins_with",
			[..._#defs."/$defs/advanced_filter/$defs/string_not_begins_with"],
		])
		string_not_contains?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_not_contains",
			[..._#defs."/$defs/advanced_filter/$defs/string_not_contains"],
		])
		string_not_ends_with?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_not_ends_with",
			[..._#defs."/$defs/advanced_filter/$defs/string_not_ends_with"],
		])
		string_not_in?: matchN(1, [
			_#defs."/$defs/advanced_filter/$defs/string_not_in",
			[..._#defs."/$defs/advanced_filter/$defs/string_not_in"],
		])
	})

	#azure_function_endpoint: close({
		// The ID of the Function where the Event Subscription will receive events. This
		// must be the functions ID in format {function_app.id}/functions/{name}.
		function_id!: string

		// Maximum number of events per batch.
		max_events_per_batch?: number

		// Preferred batch size in Kilobytes.
		preferred_batch_size_in_kilobytes?: number
	})

	#dead_letter_identity: close({
		// The type of Managed Service Identity to configure on this resource.
		type!: string

		// The user identity associated with the resource.
		user_assigned_identity?: string
	})

	#delivery_identity: close({
		// The type of Managed Service Identity to configure on this resource.
		type!: string

		// The user identity associated with the resource.
		user_assigned_identity?: string
	})

	#delivery_property: close({
		// The name of the header to forward to the destination.
		header_name!: string

		// Whether the value is secret and should be protected. When `true`, this value
		// won't be returned via Azure API requests.
		secret?: bool

		// If the `type` is `Dynamic`, then provide the payload field to be used as the
		// value. Valid source fields differ by subscription type.
		source_field?: string

		// The type of header value.
		type!: string

		// The header value. Must be provided when the `type` is `Static`.
		value?: string
	})

	#retry_policy: close({
		// The time to live (in minutes) for events. See [official
		// documentation](https://learn.microsoft.com/azure/event-grid/manage-event-delivery#set-retry-policy)
		// for more details.
		event_time_to_live!: number

		// The maximum number of delivery retry attempts for events.
		max_delivery_attempts!: number
	})

	#storage_blob_dead_letter_destination: close({
		// The ID of the Storage Account ID where the storage blob is located.
		storage_account_id!: string

		// The name of the Storage blob container that is the destination of the deadletter events.
		storage_blob_container_name!: string
	})

	#storage_queue_endpoint: close({
		// Storage Queue message time to live in seconds.
		queue_message_time_to_live_in_seconds?: number

		// The name of the Storage Queue where the Event Subscription will receive events.
		queue_name!: string

		// The ID of the Storage Account ID where the Storage Queue is located.
		storage_account_id!: string
	})

	#subject_filter: close({
		// Whether `subject_begins_with` and `subject_ends_with` are case sensitive.
		case_sensitive?: bool

		// A string to filter events for an event subscription based on a resource path prefix.
		subject_begins_with?: string

		// A string to filter events for an event subscription based on a resource path suffix.
		subject_ends_with?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#webhook_endpoint: close({
		// The Azure Active Directory Application ID or URI to get the access token that
		// will be included as the bearer token in delivery requests.
		active_directory_app_id_or_uri?: string

		// The Azure Active Directory Tenant ID to get the access token that will be
		// included as the bearer token in delivery requests.
		active_directory_tenant_id?: string

		// The base URL of the webhook where the Event Subscription will receive events.
		base_url?: string

		// Maximum number of events per batch.
		max_events_per_batch?: number

		// Preferred batch size in Kilobytes.
		preferred_batch_size_in_kilobytes?: number

		// The URL of the webhook where the Event Subscription will receive events.
		url!: string
	})

	_#defs: "/$defs/advanced_filter/$defs/bool_equals": close({
		key!:   string
		value!: bool
	})

	_#defs: "/$defs/advanced_filter/$defs/is_not_null": close({key!: string})

	_#defs: "/$defs/advanced_filter/$defs/is_null_or_undefined": close({key!: string})

	_#defs: "/$defs/advanced_filter/$defs/number_greater_than": close({
		key!:   string
		value!: number
	})

	_#defs: "/$defs/advanced_filter/$defs/number_greater_than_or_equals": close({
		key!:   string
		value!: number
	})

	_#defs: "/$defs/advanced_filter/$defs/number_in": close({
		key!:    string
		values!: [...number]
	})

	_#defs: "/$defs/advanced_filter/$defs/number_in_range": close({
		key!:    string
		values!: [...[...number]]
	})

	_#defs: "/$defs/advanced_filter/$defs/number_less_than": close({
		key!:   string
		value!: number
	})

	_#defs: "/$defs/advanced_filter/$defs/number_less_than_or_equals": close({
		key!:   string
		value!: number
	})

	_#defs: "/$defs/advanced_filter/$defs/number_not_in": close({
		key!:    string
		values!: [...number]
	})

	_#defs: "/$defs/advanced_filter/$defs/number_not_in_range": close({
		key!:    string
		values!: [...[...number]]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_begins_with": close({
		key!:    string
		values!: [...string]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_contains": close({
		key!:    string
		values!: [...string]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_ends_with": close({
		key!:    string
		values!: [...string]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_in": close({
		key!:    string
		values!: [...string]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_not_begins_with": close({
		key!:    string
		values!: [...string]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_not_contains": close({
		key!:    string
		values!: [...string]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_not_ends_with": close({
		key!:    string
		values!: [...string]
	})

	_#defs: "/$defs/advanced_filter/$defs/string_not_in": close({
		key!:    string
		values!: [...string]
	})
}
