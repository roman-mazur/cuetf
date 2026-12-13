package data

azurerm_data_factory_trigger_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_data_factory_trigger_schedule")
	close({
		timeouts?: #timeouts

		// Whether the Data Factory Schedule Trigger is activated.
		activated?: bool

		// List of tags that can be used for describing the Data Factory Schedule Trigger.
		annotations?: [...string]

		// The ID of the Azure Data Factory to fetch trigger schedule from.
		data_factory_id!: string

		// The Schedule Trigger's description.
		description?: string

		// The time the Schedule Trigger should end. The time will be represented in UTC.
		end_time?: string

		// The trigger frequency.
		frequency?: string
		id?:        string

		// The interval for how often the trigger occurs.
		interval?: number

		// The name of the trigger schedule.
		name!: string

		// The Data Factory Pipeline name that the trigger will act on.
		pipeline_name?: string

		// The time the Schedule Trigger will start. The time will be represented in UTC.
		start_time?: string
		schedule?: [...close({
			days_of_month?: [...number]
			days_of_week?:  [...string]
			hours?:         [...number]
			minutes?:       [...number]
			monthly?: [...close({
				week?:    number
				weekday?: string
			})]
		})]

		// The timezone of the start/end time.
		time_zone?: string
	})

	#timeouts: close({read?: string})
}
