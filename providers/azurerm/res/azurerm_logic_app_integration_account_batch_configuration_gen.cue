package res

import "list"

azurerm_logic_app_integration_account_batch_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account_batch_configuration")
	close({
		release_criteria!: matchN(1, [#release_criteria, list.MaxItems(1) & list.MinItems(1) & [...#release_criteria]])
		timeouts?:         #timeouts

		// The batch group name of the Logic App Integration Batch Configuration.
		batch_group_name!: string
		id?:               string

		// The name of the Logic App Integration Account.
		integration_account_name!: string

		// A JSON mapping of any Metadata for this Logic App Integration Account Batch Configuration.
		metadata?: [string]: string

		// The name which should be used for this Logic App Integration Account Batch
		// Configuration. Only Alphanumeric characters allowed.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#release_criteria: close({
		recurrence?: matchN(1, [
			_#defs."/$defs/release_criteria/$defs/recurrence",
			list.MaxItems(1) & [..._#defs."/$defs/release_criteria/$defs/recurrence"],
		])

		// The batch size in bytes for the Logic App Integration Batch Configuration.
		batch_size?: number

		// The message count for the Logic App Integration Batch Configuration.
		message_count?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/release_criteria/$defs/recurrence": close({
		schedule?: matchN(1, [
			_#defs."/$defs/release_criteria/$defs/recurrence/$defs/schedule",
			list.MaxItems(1) & [..._#defs."/$defs/release_criteria/$defs/recurrence/$defs/schedule"],
		])

		// The end time of the schedule, formatted as an RFC3339 string.
		end_time?: string

		// The frequency of the schedule.
		frequency!: string

		// The number of `frequency`s between runs.
		interval!: number

		// The start time of the schedule, formatted as an RFC3339 string.
		start_time?: string

		// The timezone of the start/end time.
		time_zone?: string
	})

	_#defs: "/$defs/release_criteria/$defs/recurrence/$defs/schedule": close({
		monthly?: matchN(1, [
			_#defs."/$defs/release_criteria/$defs/recurrence/$defs/schedule/$defs/monthly",
			[..._#defs."/$defs/release_criteria/$defs/recurrence/$defs/schedule/$defs/monthly"],
		])

		// A list containing a single item, which specifies the Hour interval at which
		// this recurrence should be triggered.
		hours?: [...number]

		// A list containing a single item which specifies the Minute interval at which
		// this recurrence should be triggered.
		minutes?: [...number]

		// A list of days of the month that the job should execute on.
		month_days?: [...number]

		// A list of days of the week that the job should execute on.
		week_days?: [...string]
	})

	_#defs: "/$defs/release_criteria/$defs/recurrence/$defs/schedule/$defs/monthly": close({
		// The occurrence of the week within the month.
		week!: number

		// The day of the occurrence.
		weekday!: string
	})
}
