package res

import "list"

azurerm_logic_app_trigger_recurrence: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_trigger_recurrence")
	close({
		schedule?: matchN(1, [#schedule, list.MaxItems(1) & [...#schedule]])
		timeouts?: #timeouts

		// The Frequency at which this Trigger should be run.
		frequency!: string
		id?:        string

		// The interval used for the Frequency, for example a value of `4` for
		// `interval` and `hour` for `frequency` would run the Trigger every 4 hours.
		interval!: number

		// The ID of the Logic App Workflow.
		logic_app_id!: string

		// The name of the Recurrence Triggers to be created within the Logic App Workflow.
		name!: string

		// The start date and time for this trigger in RFC3339 format: `2000-01-02T03:04:05Z`.
		start_time?: string

		// The time zone for this trigger. Supported time zone options are listed
		// [here](https://support.microsoft.com/en-us/help/973627/microsoft-time-zone-index-values).
		time_zone?: string
	})

	#schedule: close({
		// A list of hours when the trigger should run.
		at_these_hours?: [...number]

		// A list of minutes when the trigger should run.
		at_these_minutes?: [...number]

		// A list of days when the trigger should run.
		on_these_days?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
