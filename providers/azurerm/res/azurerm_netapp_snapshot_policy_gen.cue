package res

import "list"

azurerm_netapp_snapshot_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_snapshot_policy")
	close({
		daily_schedule?:   matchN(1, [#daily_schedule, list.MaxItems(1) & [...#daily_schedule]])
		hourly_schedule?:  matchN(1, [#hourly_schedule, list.MaxItems(1) & [...#hourly_schedule]])
		monthly_schedule?: matchN(1, [#monthly_schedule, list.MaxItems(1) & [...#monthly_schedule]])
		timeouts?:         #timeouts
		weekly_schedule?:  matchN(1, [#weekly_schedule, list.MaxItems(1) & [...#weekly_schedule]])

		// The name of the NetApp Account in which the NetApp Snapshot Policy should be created.
		account_name!: string

		// Whether the NetApp Snapshot Policy is enabled.
		enabled!: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the NetApp Snapshot Policy.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#daily_schedule: close({
		// Hour of the day that the snapshots will be created, valid range is from 0 to 23.
		hour!: number

		// Minute of the hour that the snapshots will be created, valid range is from 0 to 59.
		minute!: number

		// How many hourly snapshots to keep, valid range is from 0 to 255.
		snapshots_to_keep!: number
	})

	#hourly_schedule: close({
		// Minute of the hour that the snapshots will be created, valid range is from 0 to 59.
		minute!: number

		// How many hourly snapshots to keep, valid range is from 0 to 255.
		snapshots_to_keep!: number
	})

	#monthly_schedule: close({
		// List of the days of the month when the snapshots will be created, valid range is from 1 to 30.
		days_of_month!: [...number]

		// Hour of the day that the snapshots will be created, valid range is from 0 to 23.
		hour!: number

		// Minute of the hour that the snapshots will be created, valid range is from 0 to 59.
		minute!: number

		// How many hourly snapshots to keep, valid range is from 0 to 255.
		snapshots_to_keep!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#weekly_schedule: close({
		// List of the week days using English names when the snapshots will be created.
		days_of_week!: [...string]

		// Hour of the day that the snapshots will be created, valid range is from 0 to 23.
		hour!: number

		// Minute of the hour that the snapshots will be created, valid range is from 0 to 59.
		minute!: number

		// How many hourly snapshots to keep, valid range is from 0 to 255.
		snapshots_to_keep!: number
	})
}
