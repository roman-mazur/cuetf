package res

import "list"

azurerm_automanage_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automanage_configuration")
	close({
		antimalware?: matchN(1, [#antimalware, list.MaxItems(1) & [...#antimalware]])
		azure_security_baseline?: matchN(1, [#azure_security_baseline, list.MaxItems(1) & [...#azure_security_baseline]])
		backup?:   matchN(1, [#backup, list.MaxItems(1) & [...#backup]])
		timeouts?: #timeouts

		// Whether the Automation Account is enabled.
		automation_account_enabled?: bool

		// Whether the boot diagnostics are enabled.
		boot_diagnostics_enabled?: bool

		// Whether the defender for cloud is enabled.
		defender_for_cloud_enabled?: bool

		// Whether the guest configuration is enabled.
		guest_configuration_enabled?: bool
		id?:                          string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether Log Analytics are enabled.
		log_analytics_enabled?: bool

		// The name which should be used for this Automanage Configuration.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the status change alert is enabled.
		status_change_alert_enabled?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#antimalware: close({
		exclusions?: matchN(1, [
			_#defs."/$defs/antimalware/$defs/exclusions",
			list.MaxItems(1) & [..._#defs."/$defs/antimalware/$defs/exclusions"],
		])

		// Whether the real time protection is enabled.
		real_time_protection_enabled?: bool

		// The day of the scheduled scan.
		scheduled_scan_day?: number

		// Whether the scheduled scan is enabled.
		scheduled_scan_enabled?: bool

		// The time of the scheduled scan in minutes.
		scheduled_scan_time_in_minutes?: number

		// The type of the scheduled scan.
		scheduled_scan_type?: string
	})

	#azure_security_baseline: close({
		// The assignment type of the azure security baseline.
		assignment_type?: string
	})

	#backup: close({
		retention_policy?: matchN(1, [
			_#defs."/$defs/backup/$defs/retention_policy",
			list.MaxItems(1) & [..._#defs."/$defs/backup/$defs/retention_policy"],
		])
		schedule_policy?: matchN(1, [
			_#defs."/$defs/backup/$defs/schedule_policy",
			list.MaxItems(1) & [..._#defs."/$defs/backup/$defs/schedule_policy"],
		])

		// The retention range in days of the backup policy.
		instant_rp_retention_range_in_days?: number

		// The name of the backup policy.
		policy_name?: string

		// The timezone of the backup policy.
		time_zone?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/antimalware/$defs/exclusions": close({
		// The extensions to exclude from the antimalware scan, separated by `;`. For example `.ext1;.ext2`.
		extensions?: string

		// The paths to exclude from the antimalware scan, separated by `;`. For example
		// `C:\\Windows\\Temp;D:\\Temp`.
		paths?: string

		// The processes to exclude from the antimalware scan, separated by `;`. For
		// example `svchost.exe;notepad.exe`.
		processes?: string
	})

	_#defs: "/$defs/backup/$defs/retention_policy": close({
		daily_schedule?: matchN(1, [
			_#defs."/$defs/backup/$defs/retention_policy/$defs/daily_schedule",
			list.MaxItems(1) & [..._#defs."/$defs/backup/$defs/retention_policy/$defs/daily_schedule"],
		])
		weekly_schedule?: matchN(1, [
			_#defs."/$defs/backup/$defs/retention_policy/$defs/weekly_schedule",
			list.MaxItems(1) & [..._#defs."/$defs/backup/$defs/retention_policy/$defs/weekly_schedule"],
		])

		// The retention policy type of the backup policy.
		retention_policy_type?: string
	})

	_#defs: "/$defs/backup/$defs/retention_policy/$defs/daily_schedule": close({
		retention_duration?: matchN(1, [
			_#defs."/$defs/backup/$defs/retention_policy/$defs/daily_schedule/$defs/retention_duration",
			list.MaxItems(1) & [
				..._#defs."/$defs/backup/$defs/retention_policy/$defs/daily_schedule/$defs/retention_duration"
			],
		])

		// The retention times of the backup policy.
		retention_times?: [...string]
	})

	_#defs: "/$defs/backup/$defs/retention_policy/$defs/daily_schedule/$defs/retention_duration": close({
		// The count of the retention duration of the backup policy.
		count?: number

		// The duration type of the retention duration of the backup policy.
		duration_type?: string
	})

	_#defs: "/$defs/backup/$defs/retention_policy/$defs/weekly_schedule": close({
		retention_duration?: matchN(1, [
			_#defs."/$defs/backup/$defs/retention_policy/$defs/weekly_schedule/$defs/retention_duration",
			list.MaxItems(1) & [
				..._#defs."/$defs/backup/$defs/retention_policy/$defs/weekly_schedule/$defs/retention_duration"
			],
		])

		// The retention times of the backup policy.
		retention_times?: [...string]
	})

	_#defs: "/$defs/backup/$defs/retention_policy/$defs/weekly_schedule/$defs/retention_duration": close({
		// The count of the retention duration of the backup policy.
		count?: number

		// The duration type of the retention duration of the backup policy.
		duration_type?: string
	})

	_#defs: "/$defs/backup/$defs/schedule_policy": close({
		// The schedule policy type of the backup policy.
		schedule_policy_type?: string

		// The schedule run days of the backup policy.
		schedule_run_days?: [...string]

		// The schedule run frequency of the backup policy.
		schedule_run_frequency?: string

		// The schedule run times of the backup policy.
		schedule_run_times?: [...string]
	})
}
