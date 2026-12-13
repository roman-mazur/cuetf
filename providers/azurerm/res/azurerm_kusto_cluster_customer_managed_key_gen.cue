package res

azurerm_kusto_cluster_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_cluster_customer_managed_key")
	close({
		timeouts?: #timeouts

		// The ID of the Kusto Cluster.
		cluster_id!: string
		id?:         string

		// The name of Key Vault Key.
		key_name?: string

		// The ID of the Key Vault for CMK encryption.
		key_vault_id?: string

		// The version of Key Vault Key.
		key_version?: string

		// The Managed HSM Key ID for CMK encryption.
		managed_hsm_key_id?: string

		// The User Assigned Identity that has access to the Key Vault Key. If not
		// specified, System Assigned Identity will be used.
		user_identity?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
