package res

import "list"

azurerm_backup_policy_vm_workload: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_backup_policy_vm_workload")
	close({
		protection_policy!: matchN(1, [#protection_policy, list.MinItems(1) & [...#protection_policy]])
		settings!:          matchN(1, [#settings, list.MaxItems(1) & list.MinItems(1) & [...#settings]])
		timeouts?:          #timeouts
		id?:                string

		// The name of the VM Workload Backup Policy.
		name!: string

		// The name of the Recovery Services Vault to use.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The VM Workload type for the Backup Policy.
		workload_type!: string
	})

	#protection_policy: close({
		backup!: matchN(1, [
			_#defs."/$defs/protection_policy/$defs/backup",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/protection_policy/$defs/backup"],
		])
		retention_daily?: matchN(1, [
			_#defs."/$defs/protection_policy/$defs/retention_daily",
			list.MaxItems(1) & [..._#defs."/$defs/protection_policy/$defs/retention_daily"],
		])
		retention_monthly?: matchN(1, [
			_#defs."/$defs/protection_policy/$defs/retention_monthly",
			list.MaxItems(1) & [..._#defs."/$defs/protection_policy/$defs/retention_monthly"],
		])
		retention_weekly?: matchN(1, [
			_#defs."/$defs/protection_policy/$defs/retention_weekly",
			list.MaxItems(1) & [..._#defs."/$defs/protection_policy/$defs/retention_weekly"],
		])
		retention_yearly?: matchN(1, [
			_#defs."/$defs/protection_policy/$defs/retention_yearly",
			list.MaxItems(1) & [..._#defs."/$defs/protection_policy/$defs/retention_yearly"],
		])
		simple_retention?: matchN(1, [
			_#defs."/$defs/protection_policy/$defs/simple_retention",
			list.MaxItems(1) & [..._#defs."/$defs/protection_policy/$defs/simple_retention"],
		])

		// The type of the VM Workload Backup Policy.
		policy_type!: string
	})

	#settings: close({
		// The compression setting for the VM Workload Backup Policy.
		compression_enabled?: bool

		// The timezone for the VM Workload Backup Policy.
		time_zone!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/protection_policy/$defs/backup": close({
		// The backup frequency for the VM Workload Backup Policy.
		frequency?: string

		// The backup frequency in minutes for the VM Workload Backup Policy.
		frequency_in_minutes?: number

		// The time of day to perform the backup in 24hour format.
		time?: string

		// The days of the week to perform backups on. This is used when `frequency` is `Weekly`.
		weekdays?: [...string]
	})

	_#defs: "/$defs/protection_policy/$defs/retention_daily": close({
		// The number of daily backups to keep.
		count!: number
	})

	_#defs: "/$defs/protection_policy/$defs/retention_monthly": close({
		// The number of monthly backups to keep.
		count!: number

		// The retention schedule format type for monthly retention policy.
		format_type!: string

		// The monthday backups to retain.
		monthdays?: [...number]

		// The weekday backups to retain.
		weekdays?: [...string]

		// The weeks of the month to retain backups of.
		weeks?: [...string]
	})

	_#defs: "/$defs/protection_policy/$defs/retention_weekly": close({
		// The number of weekly backups to keep.
		count!: number

		// The weekday backups to retain.
		weekdays!: [...string]
	})

	_#defs: "/$defs/protection_policy/$defs/retention_yearly": close({
		// The number of yearly backups to keep.
		count!: number

		// The retention schedule format type for yearly retention policy.
		format_type!: string

		// The monthday backups to retain.
		monthdays?: [...number]

		// The months of the year to retain backups of.
		months!: [...string]

		// The weekday backups to retain.
		weekdays?: [...string]

		// The weeks of the month to retain backups of.
		weeks?: [...string]
	})

	_#defs: "/$defs/protection_policy/$defs/simple_retention": close({
		// The count that is used to count retention duration with duration type `Days`.
		count!: number
	})
}
