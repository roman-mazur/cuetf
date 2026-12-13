package data

azurerm_netapp_snapshot_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_netapp_snapshot_policy")
	close({
		timeouts?: #timeouts

		// The name of the NetApp account where the NetApp Snapshot Policy exists.
		account_name!: string

		// Daily snapshot schedule.
		daily_schedule?: [...close({
			hour?:              number
			minute?:            number
			snapshots_to_keep?: number
		})]

		// Whether the NetApp Snapshot Policy is enabled.
		enabled?: bool

		// Hourly snapshot schedule.
		hourly_schedule?: [...close({
			minute?:            number
			snapshots_to_keep?: number
		})]
		id?: string

		// The Azure Region in which the resource exists.
		location?: string

		// Monthly snapshot schedule.
		monthly_schedule?: [...close({
			days_of_month?:     [...number]
			hour?:              number
			minute?:            number
			snapshots_to_keep?: number
		})]

		// The name of the NetApp Snapshot Policy.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Weekly snapshot schedule.
		weekly_schedule?: [...close({
			days_of_week?:      [...string]
			hour?:              number
			minute?:            number
			snapshots_to_keep?: number
		})]
	})

	#timeouts: close({read?: string})
}
