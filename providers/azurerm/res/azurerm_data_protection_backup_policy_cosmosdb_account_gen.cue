package res

import "list"

azurerm_data_protection_backup_policy_cosmosdb_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_policy_cosmosdb_account")
	close({
		monthly_retention_rule?: matchN(1, [#monthly_retention_rule, list.MaxItems(1) & [...#monthly_retention_rule]])
		timeouts?:               #timeouts
		weekly_retention_rule?:  matchN(1, [#weekly_retention_rule, list.MaxItems(1) & [...#weekly_retention_rule]])
		yearly_retention_rule?:  matchN(1, [#yearly_retention_rule, list.MaxItems(1) & [...#yearly_retention_rule]])

		// The frequency at which backups are performed.
		backup_frequency?: string

		// The repeating time interval that specifies the weekday and time when the weekly Full backup runs.
		backup_schedule!: string

		// The ID of the Data Protection Backup Vault.
		data_protection_backup_vault_id!: string

		// The duration for which the default retention rule retains backups.
		default_retention_duration!: string
		id?:                         string

		// A list of ISO 8601 repeating time intervals indicating the days of the week
		// when Incremental backups are attempted.
		incremental_backup_schedules?: [...string]

		// The name of the Data Protection Backup Policy for Cosmos DB Database Accounts.
		name!: string
	})

	#monthly_retention_rule: close({
		// A set containing exactly one day of the week whose scheduled backup is retained by this rule.
		days_of_week?: [...string]

		// The duration for which backups matching this retention rule are retained.
		duration!: string

		// A set of ordinal weeks within each month in which backups matching this rule are retained.
		weeks_of_month?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})

	#weekly_retention_rule: close({
		// A set containing exactly one day of the week whose scheduled backup is retained by this rule.
		days_of_week?: [...string]

		// The duration for which backups matching this retention rule are retained.
		duration!: string
	})

	#yearly_retention_rule: close({
		// A set containing exactly one day of the week whose scheduled backup is retained by this rule.
		days_of_week?: [...string]

		// The duration for which backups matching this retention rule are retained.
		duration!: string

		// A set of calendar months in which backups matching this rule are retained.
		months_of_year?: [...string]

		// A set of ordinal weeks within each month in which backups matching this rule are retained.
		weeks_of_month?: [...string]
	})
}
