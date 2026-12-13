package res

import "list"

azurerm_data_factory_linked_service_azure_file_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_azure_file_storage")
	close({
		key_vault_password?: matchN(1, [#key_vault_password, list.MaxItems(1) & [...#key_vault_password]])
		timeouts?:           #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The connection string.
		connection_string!: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string

		// The name of the file share.
		file_share?: string

		// The Host name of the server.
		host?: string
		id?:   string

		// The integration runtime reference to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string

		// The password to log in the server.
		password?: string

		// The user ID to log in the server.
		user_id?: string
	})

	#key_vault_password: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores Azure File Storage password.
		secret_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
