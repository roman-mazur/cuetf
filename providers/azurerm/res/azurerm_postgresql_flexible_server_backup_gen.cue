package res

azurerm_postgresql_flexible_server_backup: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_postgresql_flexible_server_backup")
	close({
		timeouts?: #timeouts

		// The Time (ISO8601 format) at which the backup was completed.
		completed_time?: string
		id?:             string

		// The name of this PostgreSQL Flexible Server Backup.
		name!: string

		// The ID of the PostgreSQL Flexible Server.
		server_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
