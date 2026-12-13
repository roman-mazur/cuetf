package res

azurerm_postgresql_flexible_server_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_postgresql_flexible_server_database")
	close({
		timeouts?: #timeouts

		// The Charset for the Azure PostgreSQL Flexible Server Database, which needs
		// [to be a valid PostgreSQL
		// Charset](https://www.postgresql.org/docs/current/static/multibyte.html).
		charset?: string

		// The Collation for the Azure PostgreSQL Flexible Server Database, which needs
		// [to be a valid PostgreSQL
		// Collation](https://www.postgresql.org/docs/current/static/collation.html).
		collation?: string
		id?:        string

		// The name of the PostgreSQL Database, which needs [to be a valid PostgreSQL
		// identifier](https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-IDENTIFIERS).
		name!: string

		// The ID of the Azure PostgreSQL Flexible Server from which to create this
		// PostgreSQL Flexible Server Database.
		server_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
