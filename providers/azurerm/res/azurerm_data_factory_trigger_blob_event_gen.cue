package res

import "list"

azurerm_data_factory_trigger_blob_event: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_trigger_blob_event")
	close({
		pipeline!: matchN(1, [#pipeline, list.MinItems(1) & [...#pipeline]])
		timeouts?: #timeouts

		// Whether the Data Factory Blob Event Trigger is activated.
		activated?: bool

		// A map of additional properties to associate with the Data Factory Blob Event Trigger.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Blob Event Trigger.
		annotations?: [...string]

		// The pattern that blob path starts with for trigger to fire.
		blob_path_begins_with?: string

		// The pattern that blob path ends with for trigger to fire.
		blob_path_ends_with?: string

		// The ID of Data Factory in which to associate the Trigger with.
		data_factory_id!: string

		// The description for the Data Factory Blob Event Trigger.
		description?: string

		// List of events that will fire this trigger.
		events!: [...string]
		id?:     string

		// Whether blobs with zero bytes are ignored.
		ignore_empty_blobs?: bool

		// The name of the Data Factory Blob Event Trigger.
		name!: string

		// The ID of Storage Account in which blob event will be listened.
		storage_account_id!: string
	})

	#pipeline: close({
		// The Data Factory Pipeline name that the trigger will act on.
		name!: string

		// The Data Factory Pipeline parameters that the trigger will act on.
		parameters?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
