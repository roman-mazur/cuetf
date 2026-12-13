package data

azurerm_oracle_autonomous_database_backup: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_autonomous_database_backup")
	close({
		timeouts?:  #timeouts
		automatic?: bool

		// The backup OCID.
		autonomous_database_backup_ocid?: string

		// The azureId of the Autonomous Database for which we will be listing the backups.
		autonomous_database_id!: string

		// The OCID of the Autonomous Database OCID.
		autonomous_database_ocid?: string

		// The user-friendly name of the backup.
		display_name?:                string
		database_backup_size_in_tbs?: number

		// The ID of the Autonomous Database Backup.
		id?:               string
		database_version?: string

		// Information about the current lifecycle state of the backup.
		lifecycle_details?: string

		// The current state of the backup.
		lifecycle_state?: string

		// The current provisioning state of the Autonomous Database Backup.
		provisioning_state?: string

		// The retention period in days for the Autonomous Database Backup.
		retention_period_in_days?: number

		// The date and time the backup will become unusable.
		time_available_til?: string
		location?:           string

		// The date and time the backup was completed.
		time_ended?: string
		name!:       string

		// The date and time the backup started.
		time_started?: string
		restorable?:   bool
		type?:         string
	})

	#timeouts: close({read?: string})
}
