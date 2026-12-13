package res

azurerm_data_factory_linked_service_key_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_key_vault")
	close({
		timeouts?: #timeouts

		// A map of additional properties to associate with the Data Factory Linked Service Key Vault.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service Key Vault.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service Key Vault.
		description?: string
		id?:          string

		// The integration runtime reference to associate with the Data Factory Linked Service Key Vault.
		integration_runtime_name?: string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The name of the Data Factory Linked Service Key Vault. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service Key Vault.
		parameters?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
