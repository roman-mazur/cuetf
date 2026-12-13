package res

azurerm_mysql_flexible_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mysql_flexible_database")
	close({
		timeouts?: #timeouts

		// The Charset for the MySQL Database, which needs [to be a valid MySQL
		// Charset](https://dev.mysql.com/doc/refman/8.4/en/charset-charsets.html).
		charset!: string

		// The Collation for the MySQL Database, which needs [to be a valid MySQL
		// Collation](https://dev.mysql.com/doc/refman/8.4/en/charset-mysql.html).
		collation!: string
		id?:        string

		// The name of the MySQL Database, which needs [to be a valid MySQL
		// identifier](https://dev.mysql.com/doc/refman/8.4/en/identifiers.html).
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the MySQL Flexible Server.
		server_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
