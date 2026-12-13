package res

import "list"

azurerm_eventhub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventhub")
	close({
		capture_description?:   matchN(1, [#capture_description, list.MaxItems(1) & [...#capture_description]])
		retention_description?: matchN(1, [#retention_description, list.MaxItems(1) & [...#retention_description]])
		timeouts?:              #timeouts
		id?:                    string

		// The number of days to retain the events for this Event Hub.
		message_retention?: number

		// The name of the EventHub resource.
		name!: string

		// The ID of the EventHub Namespace.
		namespace_id!: string

		// The current number of shards on the Event Hub.
		partition_count!: number

		// The identifiers for partitions created for Event Hubs.
		partition_ids?: [...string]

		// The status of the Event Hub resource.
		status?: string
	})

	#capture_description: close({
		destination!: matchN(1, [
			_#defs."/$defs/capture_description/$defs/destination",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/capture_description/$defs/destination"],
		])

		// Whether the Capture Description is enabled.
		enabled!: bool

		// The Encoding used for the Capture Description.
		encoding!: string

		// The time interval in seconds at which the capture will happen.
		interval_in_seconds?: number

		// The amount of data built up in your EventHub before a Capture Operation occurs.
		size_limit_in_bytes?: number

		// Whether empty files should not be emitted if no events occur during the Capture time window.
		skip_empty_archives?: bool
	})

	#retention_description: close({
		// The Cleanup Policy for the EventHub.
		cleanup_policy!: string

		// The number of hours to retain the events for this Event Hub. The value is
		// only used when `cleanup_policy` is `Delete`.
		retention_time_in_hours?: number

		// The number of hours to retain the tombstones markers of a compacted Event
		// Hub. The value is only used when `cleanup_policy` is `Compact`.
		tombstone_retention_time_in_hours?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/capture_description/$defs/destination": close({
		// The Blob naming convention for archiving. e.g.
		// `{Namespace}/{EventHub}/{PartitionId}/{Year}/{Month}/{Day}/{Hour}/{Minute}/{Second}`.
		// Here all the parameters (Namespace, EventHub, etc.) are mandatory
		// irrespective of order.
		archive_name_format!: string

		// The name of the Container within the Blob Storage Account where messages should be archived.
		blob_container_name!: string

		// The Name of the Destination where the capture should take place.
		name!: string

		// The ID of the Blob Storage Account where messages should be archived.
		storage_account_id!: string

		// The ID of the User Assigned Identity that is used to authenticate the Blob
		// Storage Account where messages should be archived.
		storage_authentication_id?: string

		// The identity used to authenticate the Blob Storage Account where messages should be archived.
		storage_authentication_type?: string
	})
}
