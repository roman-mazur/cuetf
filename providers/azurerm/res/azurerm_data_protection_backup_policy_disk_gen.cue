package res

import "list"

azurerm_data_protection_backup_policy_disk: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_policy_disk")
	close({
		retention_rule?: matchN(1, [#retention_rule, [...#retention_rule]])
		timeouts?:       #timeouts

		// A list of repeating time interval. It should follow `ISO 8601` repeating time interval.
		backup_repeating_time_intervals!: [...string]

		// The duration of default retention rule. It should follow `ISO 8601` duration format.
		default_retention_duration!: string
		id?:                         string

		// The name which should be used for this Backup Policy Disk.
		name!: string

		// The Time Zone which should be used by the backup schedule.
		time_zone?: string

		// The ID of the Backup Vault within which the Backup Policy Disk should exist.
		vault_id!: string
	})

	#retention_rule: close({
		criteria!: matchN(1, [
			_#defs."/$defs/retention_rule/$defs/criteria",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/retention_rule/$defs/criteria"],
		])

		// Duration of deletion after given timespan. It should follow `ISO 8601` duration format.
		duration!: string

		// The name which should be used for this retention rule.
		name!: string

		// Retention Tag priority.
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
	})
}
