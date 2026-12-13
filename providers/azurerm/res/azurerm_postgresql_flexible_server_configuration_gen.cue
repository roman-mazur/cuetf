package res

azurerm_postgresql_flexible_server_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_postgresql_flexible_server_configuration")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the PostgreSQL Configuration, which needs [to be a valid
		// PostgreSQL configuration
		// name](https://www.postgresql.org/docs/current/static/sql-syntax-lexical.html#SQL-SYNTAX-IDENTIFIER).
		name!: string

		// The ID of the PostgreSQL Flexible Server where we want to change configuration.
		server_id!: string

		// The value of the PostgreSQL Configuration. See the PostgreSQL documentation for valid values.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
