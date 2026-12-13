package res

azurerm_spring_cloud_app_mysql_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_app_mysql_association")
	close({
		timeouts?: #timeouts

		// The name of the MySQL Database which the Spring Cloud App should be associated with.
		database_name!: string
		id?:            string

		// The ID of the MySQL Server.
		mysql_server_id!: string

		// The name of the Spring Cloud Application Association.
		name!: string

		// The password which should be used when connecting to the MySQL Database from
		// the Spring Cloud App.
		password!: string

		// The ID of the Spring Cloud Application where this Association is created.
		spring_cloud_app_id!: string

		// The username which should be used when connecting to the MySQL Database from
		// the Spring Cloud App.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
