package res

import "list"

azurerm_data_factory_linked_service_sql_managed_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_sql_managed_instance")
	close({
		key_vault_connection_string?: matchN(1, [
			#key_vault_connection_string,
			list.MaxItems(1) & [...#key_vault_connection_string],
		])
		key_vault_password?: matchN(1, [#key_vault_password, list.MaxItems(1) & [...#key_vault_password]])
		timeouts?:           #timeouts

		// List of tags that can be used for describing the Data Factory Linked Service
		// SQL Managed Instance.
		annotations?: [...string]

		// The connection string in which to authenticate with the SQL Managed Instance.
		connection_string?: string

		// The ID of the Data Factory.
		data_factory_id!: string

		// The description for the Data Factory Linked Service SQL Managed Instance.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked
		// Service SQL Managed Instance.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service SQL Managed Instance. See the
		// [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service SQL Managed Instance.
		parameters?: [string]: string

		// The Service Principal ID in which to authenticate against the Azure SQL Managed Instance.
		service_principal_id?: string

		// The Service Principal key in which to authenticate against the Azure SQL Managed Instance.
		service_principal_key?: string

		// The tenant ID or name in which to authenticate against the Azure SQL Managed Instance.
		tenant?: string
	})

	#key_vault_connection_string: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores SQL Managed Instance connection string.
		secret_name!: string
	})

	#key_vault_password: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores SQL Managed Instance password.
		secret_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
