package res

import "list"

azurerm_data_factory_trigger_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_trigger_schedule")
	close({
		pipeline?: matchN(1, [#pipeline, [...#pipeline]])
		schedule?: matchN(1, [#schedule, list.MaxItems(1) & [...#schedule]])
		timeouts?: #timeouts

		// Whether the Data Factory Schedule Trigger is activated.
		activated?: bool

		// List of tags that can be used for describing the Data Factory Schedule Trigger.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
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

		// The name of the Data Factory Schedule Trigger. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// The Data Factory Pipeline name that the trigger will act on.
		pipeline_name?: string

		// The pipeline parameters that the trigger will act upon.
		pipeline_parameters?: [string]: string

		// The time the Schedule Trigger will start. The time will be represented in UTC.
		start_time?: string

		// The timezone of the start/end time.
		time_zone?: string
	})

	#pipeline: close({
		// Reference pipeline name.
		name!: string

		// The pipeline parameters that the trigger will act upon.
		parameters?: [string]: string
	})

	#schedule: close({
		monthly?: matchN(1, [_#defs."/$defs/schedule/$defs/monthly", [..._#defs."/$defs/schedule/$defs/monthly"]])

		// Day(s) of the month on which the trigger is scheduled. This value can be
		// specified with a monthly frequency only.
		days_of_month?: [...number]

		// Days of the week on which the trigger is scheduled. This value can be
		// specified only with a weekly frequency.
		days_of_week?: [...string]

		// Hours of the day on which the trigger is scheduled.
		hours?: [...number]

		// Minutes of the hour on which the trigger is scheduled.
		minutes?: [...number]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/schedule/$defs/monthly": close({
		// The occurrence of the specified day during the month. For example, a
		// `monthly` property with `weekday` and `week` values of `Sunday, -1` means
		// the last Sunday of the month.
		week?: number

		// The day of the week on which the trigger runs. For example, a `monthly`
		// property with a `weekday` value of `Sunday` means every Sunday of the month.
		weekday!: string
	})
}
