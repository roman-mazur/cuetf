package res

azurerm_servicebus_namespace_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_servicebus_namespace_customer_managed_key")
	close({
		timeouts?: #timeouts
		id?:       string

		// Used to specify whether to enable Infrastructure Encryption.
		infrastructure_encryption_enabled?: bool

		// The ID of the Key Vault Key which should be used to encrypt the data in this
		// Service Bus Namespace.
		key_vault_key_id!: string

		// The ID of the Service Bus namespace.
		namespace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
