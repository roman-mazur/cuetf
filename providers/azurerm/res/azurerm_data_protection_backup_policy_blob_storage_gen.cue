package res

import "list"

azurerm_data_protection_backup_policy_blob_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_policy_blob_storage")
	close({
		retention_rule?: matchN(1, [#retention_rule, [...#retention_rule]])
		timeouts?:       #timeouts

		// A list of repeating time interval. It should follow `ISO 8601` repeating time interval.
		backup_repeating_time_intervals?: [...string]
		id?:                              string

		// The name which should be used for this Backup Policy Blob Storage.
		name!: string

		// The duration of operational default retention rule. It should follow `ISO 8601` duration format.
		operational_default_retention_duration?: string

		// The Time Zone which should be used by the backup schedule.
		time_zone?: string

		// The duration of vault default retention rule. It should follow `ISO 8601` duration format.
		vault_default_retention_duration?: string

		// The ID of the Backup Vault within which the Backup Policy Blob Storage should exist.
		vault_id!: string
	})

	#retention_rule: close({
		criteria!: matchN(1, [
			_#defs."/$defs/retention_rule/$defs/criteria",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/retention_rule/$defs/criteria"],
		])
		life_cycle!: matchN(1, [
			_#defs."/$defs/retention_rule/$defs/life_cycle",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/retention_rule/$defs/life_cycle"],
		])

		// The name which should be used for this retention rule.
		name!: string

		// The priority of the rule. The priority number must be unique for each rule.
		// The lower the priority number, the higher the priority of the rule.
		priority!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})

	_#defs: "/$defs/retention_rule/$defs/criteria": close({
		// These values mean the first successful backup of the day/week/month/year.
		absolute_criteria?: string

		// `0` for last day within the month.
		days_of_month?: [...number]
		days_of_week?:  [...string]

		// When this property is specified, exactly one of the following must also be
		// set: `days_of_month`, `days_of_week`.
		months_of_year?: [...string]

		// A list of backup times for backup in the `RFC3339` format.
		scheduled_backup_times?: [...string]

		// When this property is specified, exactly one of the following must also be
		// set: `days_of_month`, `days_of_week`.
		weeks_of_month?: [...string]
	})

	_#defs: "/$defs/retention_rule/$defs/life_cycle": close({
		// The type of data store.
		data_store_type!: string

		// The retention duration up to which the backups are to be retained in the data
		// stores. It should follow `ISO 8601` duration format.
		duration!: string
	})
}
