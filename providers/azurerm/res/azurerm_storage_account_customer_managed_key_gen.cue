package res

azurerm_storage_account_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_account_customer_managed_key")
	close({
		timeouts?: #timeouts

		// The Client ID of the multi-tenant application to be used in conjunction with
		// the user-assigned identity for cross-tenant customer-managed-keys
		// server-side encryption on the Storage Account.
		federated_identity_client_id?: string
		id?:                           string

		// The ID of the Key Vault Key.
		key_vault_key_id!: string

		// The ID of the Storage Account.
		storage_account_id!: string

		// The ID of a User Assigned Identity.
		user_assigned_identity_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
