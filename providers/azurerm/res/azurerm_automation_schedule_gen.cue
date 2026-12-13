package res

import "list"

azurerm_automation_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_schedule")
	close({
		monthly_occurrence?: matchN(1, [#monthly_occurrence, list.MaxItems(1) & [...#monthly_occurrence]])
		timeouts?:           #timeouts

		// The name of the Automation Account in which the Schedule is created.
		automation_account_name!: string

		// A description for this Schedule.
		description?: string

		// The end time of the schedule.
		expiry_time?: string

		// The frequency of the schedule. - can be either `OneTime`, `Minute`, `Day`,
		// `Hour`, `Week`, or `Month`.
		frequency!: string
		id?:        string

		// The number of `frequency`s between runs. Only valid when frequency is
		// `Minute`, `Day`, `Hour`, `Week`, or `Month`.
		interval?: number

		// List of days of the month that the job should execute on. `-1` for last day
		// of the month. Only valid when frequency is `Month`.
		month_days?: [...number]

		// The name of the Schedule.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Start time of the schedule.
		start_time?: string

		// The timezone of the start time. For possible values see:
		// <https://learn.microsoft.com/rest/api/maps/timezone/gettimezoneenumwindows>.
		timezone?: string

		// List of days of the week that the job should execute on. Only valid when frequency is `Week`.
		week_days?: [...string]
	})

	#monthly_occurrence: close({
		// Day of the occurrence.
		day!: string

		// Occurrence of the week within the month. `-1` for last week within the month.
		occurrence!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
