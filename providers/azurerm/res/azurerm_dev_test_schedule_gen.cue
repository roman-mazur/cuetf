package res

import "list"

azurerm_dev_test_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_test_schedule")
	close({
		daily_recurrence?:  matchN(1, [#daily_recurrence, list.MaxItems(1) & [...#daily_recurrence]])
		hourly_recurrence?: matchN(1, [#hourly_recurrence, list.MaxItems(1) & [...#hourly_recurrence]])
		notification_settings!: matchN(1, [
			#notification_settings,
			list.MaxItems(1) & list.MinItems(1) & [...#notification_settings],
		])
		timeouts?:          #timeouts
		weekly_recurrence?: matchN(1, [#weekly_recurrence, list.MaxItems(1) & [...#weekly_recurrence]])
		id?:                string

		// The name of the Dev Test Lab.
		lab_name!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Dev Test Lab schedule. For instance for task_type
		// `LabVmsStartupTask` the name needs to be `LabVmAutoStart`.
		name!: string

		// The status of this schedule.
		status?:              string
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The task type of the schedule.
		task_type!: string

		// The time zone ID (e.g. Pacific Standard time).
		time_zone_id!: string
	})

	#daily_recurrence: close({
		// The time each day when the schedule takes effect.
		time!: string
	})

	#hourly_recurrence: close({
		// Minutes of the hour the schedule will run.
		minute!: number
	})

	#notification_settings: close({
		// The status of the notification.
		status?: string

		// Time in minutes before event at which notification will be sent.
		time_in_minutes?: number

		// The webhook URL to which the notification will be sent.
		webhook_url?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#weekly_recurrence: close({
		// The time when the schedule takes effect.
		time!: string

		// A list of days that this schedule takes effect.
		week_days?: [...string]
	})
}
