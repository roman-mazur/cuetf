package res

azurerm_mysql_flexible_server_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mysql_flexible_server_configuration")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the MySQL Flexible Server Configuration, which needs [to be a
		// valid MySQL configuration
		// name](https://dev.mysql.com/doc/refman/5.7/en/server-configuration.html).
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the MySQL Flexible Server.
		server_name!: string

		// The value of the MySQL Flexible Server Configuration. See the MySQL
		// documentation for valid values.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
