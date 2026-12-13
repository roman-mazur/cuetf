package res

azurerm_cognitive_account_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account_customer_managed_key")
	close({
		timeouts?: #timeouts

		// The ID of the Cognitive Account.
		cognitive_account_id!: string
		id?:                   string

		// The Client ID of the User Assigned Identity that has access to the key. This
		// property only needs to be specified when there're multiple identities
		// attached to the Cognitive Account.
		identity_client_id?: string

		// The ID of the Key Vault Key which should be used to Encrypt the data in this Cognitive Account.
		key_vault_key_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
