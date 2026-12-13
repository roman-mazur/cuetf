package res

import "list"

azurerm_mssql_managed_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_managed_database")
	close({
		long_term_retention_policy?: matchN(1, [
			#long_term_retention_policy,
			list.MaxItems(1) & [...#long_term_retention_policy],
		])
		point_in_time_restore?: matchN(1, [#point_in_time_restore, list.MaxItems(1) & [...#point_in_time_restore]])
		timeouts?:              #timeouts
		id?:                    string

		// The ID of the Azure SQL Managed Instance on which to create this Managed Database.
		managed_instance_id!: string

		// The name of the Managed Database to create.
		name!: string

		// The ID of the Recoverable Managed Database from which to perform a
		// cross-region / recovery restore.
		recover_database_id?: string

		// The backup retention period in days. This is how many days Point-in-Time
		// Restore will be supported.
		short_term_retention_days?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#long_term_retention_policy: close({
		// The monthly retention policy for an LTR backup in an ISO 8601 format.
		monthly_retention?: string

		// The week of year to take the yearly backup. Value has to be between `1` and `52`.
		week_of_year?: number

		// The weekly retention policy for an LTR backup in an ISO 8601 format.
		weekly_retention?: string

		// The yearly retention policy for an LTR backup in an ISO 8601 format.
		yearly_retention?: string
	})

	#point_in_time_restore: close({
		// The point in time for the restore from `source_database_id`.
		restore_point_in_time!: string

		// The source database ID that will be used to restore from.
		source_database_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
