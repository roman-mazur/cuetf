package res

import "list"

azurerm_data_factory_linked_service_azure_function: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_azure_function")
	close({
		key_vault_key?: matchN(1, [#key_vault_key, list.MaxItems(1) & [...#key_vault_key]])
		timeouts?:      #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// The system key of the Azure Function.
		key?: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string

		// The URL of the Azure Function.
		url!: string
	})

	#key_vault_key: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores the system key of the Azure Function.
		secret_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
