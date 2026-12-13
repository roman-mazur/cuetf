package res

azurerm_data_factory_linked_service_mysql: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_mysql")
	close({
		timeouts?: #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service MySQL.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service MySQL.
		annotations?: [...string]

		// The connection string in which to authenticate with MySQL.
		connection_string!: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service MySQL.
		description?: string

		// The version of the MySQL driver.
		driver_version?: string
		id?:             string

		// The integration runtime reference to associate with the Data Factory Linked Service MySQL.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service MySQL. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service MySQL.
		parameters?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
