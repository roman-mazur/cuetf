package res

import "list"

azurerm_data_factory_trigger_custom_event: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_trigger_custom_event")
	close({
		pipeline!: matchN(1, [#pipeline, list.MinItems(1) & [...#pipeline]])
		timeouts?: #timeouts

		// Whether the Data Factory Custom Event Trigger is activated.
		activated?: bool

		// A map of additional properties to associate with the Data Factory Custom Event Trigger.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Custom Event Trigger.
		annotations?: [...string]

		// The ID of Data Factory in which to associate the Trigger with.
		data_factory_id!: string

		// The description for the Data Factory Custom Event Trigger.
		description?: string

		// The ID of Event Grid Topic in which event will be listened.
		eventgrid_topic_id!: string

		// List of events that will fire this trigger. At least one event must be specified.
		events!: [...string]
		id?:     string

		// The name of the Data Factory Custom Event Trigger.
		name!: string

		// The pattern that event subject starts with for trigger to fire.
		subject_begins_with?: string

		// The pattern that event subject ends with for trigger to fire.
		subject_ends_with?: string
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
