package res

import "list"

azurerm_backup_policy_file_share: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_backup_policy_file_share")
	close({
		backup!:            matchN(1, [#backup, list.MaxItems(1) & list.MinItems(1) & [...#backup]])
		retention_daily!:   matchN(1, [#retention_daily, list.MaxItems(1) & list.MinItems(1) & [...#retention_daily]])
		retention_monthly?: matchN(1, [#retention_monthly, list.MaxItems(1) & [...#retention_monthly]])
		retention_weekly?:  matchN(1, [#retention_weekly, list.MaxItems(1) & [...#retention_weekly]])
		retention_yearly?:  matchN(1, [#retention_yearly, list.MaxItems(1) & [...#retention_yearly]])
		timeouts?:          #timeouts

		// The backup tier to use.
		backup_tier?: string
		id?:          string

		// The name of the policy.
		name!: string

		// The name of the Recovery Services Vault to use.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The number of days to retain the snapshots.
		snapshot_retention_in_days?: number

		// The timezone.
		timezone?: string
	})

	#backup: close({
		hourly?: matchN(1, [
			_#defs."/$defs/backup/$defs/hourly",
			list.MaxItems(1) & [..._#defs."/$defs/backup/$defs/hourly"],
		])

		// Sets the backup frequency.
		frequency!: string

		// The time of day to perform the backup in 24-hour format. Times must be either
		// on the hour or half hour (e.g. 12:00, 12:30, 13:00, etc.).
		time?: string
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
		// The number of daily backups to keep.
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

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/backup/$defs/hourly": close({
		// The interval at which backup needs to be triggered.
		interval!: number

		// The start time of the hourly backup. The time format should be in 24-hour
		// format. Times must be either on the hour or half hour (e.g. 12:00, 12:30,
		// 13:00, etc.).
		start_time!: string

		// The duration of the backup window in hours. Details could be found
		// [here](https://learn.microsoft.com/azure/backup/backup-azure-files-faq#what-does-the-duration-attribute-in-azure-files-backup-policy-signify-).
		window_duration!: number
	})
}
