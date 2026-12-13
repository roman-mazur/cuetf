package res

azurerm_data_protection_backup_policy_data_lake_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_policy_data_lake_storage")
	close({
		retention_rule?: matchN(1, [#retention_rule, [...#retention_rule]])
		timeouts?:       #timeouts

		// A list of repeating time interval, also known as the backup schedule. It
		// supports daily & weekly backup. It should follow [`ISO 8601` recurring time
		// interval
		// format](https://en.wikipedia.org/wiki/ISO_8601#Recurring_intervals), for
		// example: `R/2021-05-23T02:30:00+00:00/P1W`.
		backup_schedule!: [...string]

		// The ID of the Data Protection Backup Vault.
		data_protection_backup_vault_id!: string

		// The retention duration up to which the backups are to be retained in the data
		// stores. It should follow `ISO 8601` duration format.
		default_retention_duration!: string
		id?:                         string

		// The name of the Backup Policy for the Azure Backup Policy Data Lake Storage.
		name!: string

		// The Time Zone which should be used by the backup schedule.
		time_zone?: string
	})

	#retention_rule: close({
		// The absolute criteria for the retention rule. These values mean the first
		// successful backup of the day/week/month/year.
		absolute_criteria?: string

		// A list of days of the week on which the retention rule applies.
		days_of_week?: [...string]

		// The retention duration up to which the backups are to be retained in the data
		// stores. It should follow `ISO 8601` duration format.
		duration!: string

		// A list of months of the year on which the retention rule applies.
		months_of_year?: [...string]

		// The name of the retention rule.
		name!: string

		// A list of backup times for backup in the `RFC3339` format.
		scheduled_backup_times?: [...string]

		// A list of weeks of the month on which the retention rule applies.
		weeks_of_month?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
