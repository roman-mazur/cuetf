package res

azurerm_synapse_workspace_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_workspace_key")
	close({
		timeouts?: #timeouts

		// Whether the workspace should be encrypted with this key.
		active!: bool

		// The name of the workspace key. Should match the name of the key in the Synapse Workspace.
		customer_managed_key_name!: string

		// The Azure Key Vault Key Versionless ID to be used as the Customer Managed Key
		// (CMK) for double encryption.
		customer_managed_key_versionless_id?: string
		id?:                                  string

		// The ID of the Synapse Workspace where the encryption key should be configured.
		synapse_workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
