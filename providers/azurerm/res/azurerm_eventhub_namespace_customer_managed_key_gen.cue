package res

azurerm_eventhub_namespace_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventhub_namespace_customer_managed_key")
	close({
		timeouts?: #timeouts

		// The ID of the EventHub Namespace.
		eventhub_namespace_id!: string
		id?:                    string

		// Whether to enable Infrastructure Encryption (Double Encryption).
		infrastructure_encryption_enabled?: bool

		// The list of keys of Key Vault.
		key_vault_key_ids!: [...string]

		// The ID of a User Managed Identity that will be used to access Key Vaults that
		// contain the encryption keys.
		user_assigned_identity_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
