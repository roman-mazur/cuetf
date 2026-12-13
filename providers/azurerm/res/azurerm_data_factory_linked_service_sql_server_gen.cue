package res

import "list"

azurerm_data_factory_linked_service_sql_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_sql_server")
	close({
		key_vault_connection_string?: matchN(1, [
			#key_vault_connection_string,
			list.MaxItems(1) & [...#key_vault_connection_string],
		])
		key_vault_password?: matchN(1, [#key_vault_password, list.MaxItems(1) & [...#key_vault_password]])
		timeouts?:           #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service SQL Server.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service SQL Server.
		annotations?: [...string]

		// The connection string in which to authenticate with the SQL Server.
		connection_string?: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service SQL Server.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service SQL Server.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service SQL Server. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service SQL Server.
		parameters?: [string]: string

		// The on-premises Windows authentication user name.
		user_name?: string
	})

	#key_vault_connection_string: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores SQL Server connection string.
		secret_name!: string
	})

	#key_vault_password: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores SQL Server password.
		secret_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
