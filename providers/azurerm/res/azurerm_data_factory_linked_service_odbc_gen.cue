package res

import "list"

azurerm_data_factory_linked_service_odbc: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_odbc")
	close({
		basic_authentication?: matchN(1, [#basic_authentication, list.MaxItems(1) & [...#basic_authentication]])
		timeouts?:             #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service ODBC.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service ODBC.
		annotations?: [...string]

		// The connection string in which to authenticate with ODBC.
		connection_string!: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service ODBC.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service ODBC.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service ODBC. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service ODBC.
		parameters?: [string]: string
	})

	#basic_authentication: close({
		// The password associated with the username, which can be used to authenticate
		// to the ODBC endpoint.
		password!: string

		// The username which can be used to authenticate to the ODBC endpoint.
		username!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
