package res

import "list"

azurerm_backup_policy_vm: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_backup_policy_vm")
	close({
		backup!: matchN(1, [#backup, list.MaxItems(1) & list.MinItems(1) & [...#backup]])
		instant_restore_resource_group?: matchN(1, [
			#instant_restore_resource_group,
			list.MaxItems(1) & [...#instant_restore_resource_group],
		])
		retention_daily?:   matchN(1, [#retention_daily, list.MaxItems(1) & [...#retention_daily]])
		retention_monthly?: matchN(1, [#retention_monthly, list.MaxItems(1) & [...#retention_monthly]])
		retention_weekly?:  matchN(1, [#retention_weekly, list.MaxItems(1) & [...#retention_weekly]])
		retention_yearly?:  matchN(1, [#retention_yearly, list.MaxItems(1) & [...#retention_yearly]])
		tiering_policy?:    matchN(1, [#tiering_policy, list.MaxItems(1) & [...#tiering_policy]])
		timeouts?:          #timeouts

		// The consistency type for the backup policy.
		consistency_type?: string
		id?:               string

		// The instant restore retention range in days.
		instant_restore_retention_days?: number

		// The name of the Backup Policy.
		name!: string

		// Type of the Backup Policy.
		policy_type?: string

		// The name of the Recovery Services Vault to use.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The timezone.
		timezone?: string
	})

	#backup: close({
		// Sets the backup frequency.
		frequency!: string

		// Duration of the backup window in hours.
		hour_duration?: number

		// Interval in hour at which backup is triggered. This is used when `frequency` is `Hourly`.
		hour_interval?: number

		// The time of day to perform the backup in 24hour format.
		time!: string

		// The days of the week to perform backups on. This is used when `frequency` is `Weekly`.
		weekdays?: [...string]
	})

	#instant_restore_resource_group: close({
		// The prefix for the `instant_restore_resource_group` name.
		prefix!: string

		// The suffix for the `instant_restore_resource_group` name.
		suffix?: string
	})

	#retention_daily: close({
		// The number of daily backups to keep.
		count!: number
	})

	#retention_monthly: close({
		// The number of monthly backups to keep.
		count!: number

		// The days of the month to retain backups of.
		days?: [...number]

		// Including the last day of the month.
		include_last_days?: bool

		// The weekday backups to retain.
		weekdays?: [...string]

		// The weeks of the month to retain backups of.
		weeks?: [...string]
	})

	#retention_weekly: close({
		// The number of weekly backups to keep.
		count!: number

		// The weekday backups to retain.
		weekdays!: [...string]
	})

	#retention_yearly: close({
		// The number of yearly backups to keep.
		count!: number

		// The days of the month to retain backups of.
		days?: [...number]

		// Including the last day of the month.
		include_last_days?: bool

		// The months of the year to retain backups of.
		months!: [...string]

		// The weekday backups to retain.
		weekdays?: [...string]

		// The weeks of the month to retain backups of.
		weeks?: [...string]
	})

	#tiering_policy: close({
		archived_restore_point!: matchN(1, [
			_#defs."/$defs/tiering_policy/$defs/archived_restore_point",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/tiering_policy/$defs/archived_restore_point"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/tiering_policy/$defs/archived_restore_point": close({
		// The number of days/weeks/months/years to retain backups in current tier before tiering.
		duration?: number

		// The retention duration type.
		duration_type?: string

		// The tiering mode to control automatic tiering of recovery points.
		mode!: string
	})
}
