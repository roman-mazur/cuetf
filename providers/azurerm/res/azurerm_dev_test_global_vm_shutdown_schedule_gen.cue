package res

import "list"

azurerm_dev_test_global_vm_shutdown_schedule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_test_global_vm_shutdown_schedule")
	close({
		notification_settings!: matchN(1, [
			#notification_settings,
			list.MaxItems(1) & list.MinItems(1) & [...#notification_settings],
		])
		timeouts?: #timeouts

		// The time each day when the schedule takes effect. Must match the format HHmm
		// where HH is 00-23 and mm is 00-59 (e.g. 0930, 2300, etc.)
		daily_recurrence_time!: string

		// Whether to enable the schedule.
		enabled?: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The time zone ID (e.g. Pacific Standard time). Refer to this guide for a
		// [full list of accepted time zone
		// names](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/).
		timezone!: string

		// The resource ID of the target ARM-based Virtual Machine.
		virtual_machine_id!: string
	})

	#notification_settings: close({
		// E-mail address to which the notification will be sent.
		email?: string

		// Whether to enable pre-shutdown notifications.
		enabled!: bool

		// Time in minutes between 15 and 120 before a shutdown event at which a notification will be sent.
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
}
