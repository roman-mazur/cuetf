package res

azurerm_databricks_workspace_root_dbfs_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_databricks_workspace_root_dbfs_customer_managed_key")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Key Vault Key to be used.
		key_vault_key_id!: string

		// The Resource ID of the Databricks Workspace.
		workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
