package res

import "list"

azurerm_mssql_managed_instance_start_stop_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_managed_instance_start_stop_schedule")
	close({
		schedule!: matchN(1, [#schedule, list.MinItems(1) & [...#schedule]])
		timeouts?: #timeouts

		// The description of the schedule.
		description?: string
		id?:          string

		// The ID of the Managed Instance.
		managed_instance_id!: string

		// Timestamp when the next action will be executed in the corresponding schedule time zone.
		next_execution_time?: string

		// Next action to be executed (Start or Stop).
		next_run_action?: string

		// The time zone of the schedule.
		timezone_id?: string
	})

	#schedule: close({
		// Start day of the schedule.
		start_day!: string

		// Start time of the schedule in 24-hour format (e.g., `08:00`).
		start_time!: string

		// Stop day of the schedule.
		stop_day!: string

		// Stop time of the schedule in 24-hour format (e.g., `17:00`).
		stop_time!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
