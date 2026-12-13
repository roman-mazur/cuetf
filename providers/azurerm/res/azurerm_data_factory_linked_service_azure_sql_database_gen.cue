package res

import "list"

azurerm_data_factory_linked_service_azure_sql_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_azure_sql_database")
	close({
		key_vault_connection_string?: matchN(1, [
			#key_vault_connection_string,
			list.MaxItems(1) & [...#key_vault_connection_string],
		])
		key_vault_password?: matchN(1, [#key_vault_password, list.MaxItems(1) & [...#key_vault_password]])
		timeouts?:           #timeouts

		// A map of additional properties to associate with the Data Factory Linked
		// Service Azure SQL Database.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service Azure SQL Database.
		annotations?: [...string]

		// The connection string in which to authenticate with Azure SQL Database.
		connection_string?: string

		// The name of a User-assigned Managed Identity. Use this argument to
		// authenticate against the linked resource using a User-assigned Managed
		// Identity.
		credential_name?: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service Azure SQL Database.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked
		// Service Azure SQL Database.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service Azure SQL Database. See the
		// [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service Azure SQL Database.
		parameters?: [string]: string

		// The Service Principal ID in which to authenticate against the Azure SQL Database.
		service_principal_id?: string

		// The Service Principal key in which to authenticate against the Azure SQL Database.
		service_principal_key?: string

		// The tenant ID or name in which to authenticate against the Azure SQL Database.
		tenant_id?: string

		// Whether to use the Data Factory's Managed Identity to authenticate against
		// the Azure SQL Database. Incompatible with `service_principal_id` and
		// `service_principal_key`.
		use_managed_identity?: bool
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
