package res

import "list"

azurerm_data_factory_linked_service_azure_blob_storage: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_azure_blob_storage")
	close({
		sas_token_linked_key_vault_key?: matchN(1, [
			#sas_token_linked_key_vault_key,
			list.MaxItems(1) & [...#sas_token_linked_key_vault_key],
		])
		service_principal_linked_key_vault_key?: matchN(1, [
			#service_principal_linked_key_vault_key,
			list.MaxItems(1) & [...#service_principal_linked_key_vault_key],
		])
		timeouts?: #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The connection string.
		connection_string?: string

		// The connection string sent insecurely.
		connection_string_insecure?: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string

		// The SAS URI.
		sas_uri?:               string
		service_endpoint?:      string
		service_principal_id?:  string
		service_principal_key?: string
		storage_kind?:          string
		tenant_id?:             string
		use_managed_identity?:  bool
	})

	#sas_token_linked_key_vault_key: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores the SAS token.
		secret_name!: string
	})

	#service_principal_linked_key_vault_key: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores the Service Principal key.
		secret_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
