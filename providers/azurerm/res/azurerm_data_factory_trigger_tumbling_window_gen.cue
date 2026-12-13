package res

import "list"

azurerm_data_factory_trigger_tumbling_window: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_trigger_tumbling_window")
	close({
		pipeline!:           matchN(1, [#pipeline, list.MaxItems(1) & list.MinItems(1) & [...#pipeline]])
		retry?:              matchN(1, [#retry, list.MaxItems(1) & [...#retry]])
		timeouts?:           #timeouts
		trigger_dependency?: matchN(1, [#trigger_dependency, [...#trigger_dependency]])

		// Whether the Data Factory Tumbling Window Trigger is activated.
		activated?: bool

		// A map of additional properties to associate with the Data Factory Tumbling Window Trigger.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Tumbling Window Trigger.
		annotations?: [...string]

		// The ID of Data Factory in which to associate the Trigger with.
		data_factory_id!: string

		// How long the trigger waits before triggering new run. Formatted as an `D.HH:MM:SS`.
		delay?: string

		// The description for the Data Factory Tumbling Window Trigger.
		description?: string

		// The end time of Tumbling Window, formatted as an RFC3339 string.
		end_time?: string

		// The frequency of Tumbling Window.
		frequency!: string
		id?:        string

		// The interval of Tumbling Window.
		interval!: number

		// The max number for simultaneous trigger run fired by Tumbling Window.
		max_concurrency?: number

		// The name of the Data Factory Tumbling Window Trigger.
		name!: string

		// The start time of Tumbling Window, formatted as an RFC3339 string.
		start_time!: string
	})

	#pipeline: close({
		// The Data Factory Pipeline name that the trigger will act on.
		name!: string

		// The Data Factory Pipeline parameters that the trigger will act on.
		parameters?: [string]: string
	})

	#retry: close({
		// The maximum retry attempts if the pipeline run failed.
		count!: number

		// The Interval in seconds between each retry if the pipeline run failed.
		interval?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#trigger_dependency: close({
		// The offset of the dependency trigger.
		offset?: string

		// The size of the dependency tumbling window.
		size?: string

		// The dependency trigger name. If not specified, it will use self dependency.
		trigger_name?: string
	})
}
