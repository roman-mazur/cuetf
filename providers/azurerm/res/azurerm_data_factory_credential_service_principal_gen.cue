package res

import "list"

azurerm_data_factory_credential_service_principal: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_credential_service_principal")
	close({
		service_principal_key?: matchN(1, [#service_principal_key, list.MaxItems(1) & [...#service_principal_key]])
		timeouts?:              #timeouts

		// List of tags that can be used for describing the Data Factory Credential.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Credential with.
		data_factory_id!: string

		// The description for the Data Factory Credential.
		description?: string
		id?:          string

		// The name of the Credential.
		name!: string

		// The Client ID of the Service Principal.
		service_principal_id!: string

		// The Tenant ID of the Service Principal.
		tenant_id!: string
	})

	#service_principal_key: close({
		// The name of the Linked Service to use for the Service Principal Key.
		linked_service_name!: string

		// The name of the Secret in the Key Vault.
		secret_name!: string

		// The version of the Secret in the Key Vault.
		secret_version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
