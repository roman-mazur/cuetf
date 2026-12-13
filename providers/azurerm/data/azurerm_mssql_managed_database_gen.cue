package data

azurerm_mssql_managed_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_mssql_managed_database")
	close({
		timeouts?: #timeouts
		id?:       string

		// The SQL Managed Instance ID.
		managed_instance_id!: string
		long_term_retention_policy?: [...close({
			monthly_retention?: string
			week_of_year?:      number
			weekly_retention?:  string
			yearly_retention?:  string
		})]

		// The name of the Managed Instance.
		managed_instance_name?: string

		// The name of this Azure SQL Managed Database.
		name!: string

		// The name of the Resource Group where the Azure SQL Azure Managed Instance exists.
		resource_group_name?: string

		// The backup retention period in days. This is how many days Point-in-Time
		// Restore will be supported.
		short_term_retention_days?: number
		point_in_time_restore?: [...close({
			restore_point_in_time?: string
			source_database_id?:    string
		})]
	})

	#timeouts: close({read?: string})
}
