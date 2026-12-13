package res

azurerm_oracle_autonomous_database_backup: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_autonomous_database_backup")
	close({
		timeouts?: #timeouts

		// The azureId of the Autonomous Database that this backup is for.
		autonomous_database_id!: string
		id?:                     string

		// The display name of the Autonomous Database Backup.
		name!: string

		// (Updatable) The number of days to retain the backup.
		retention_period_in_days!: number

		// The type of backup to create.
		type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
