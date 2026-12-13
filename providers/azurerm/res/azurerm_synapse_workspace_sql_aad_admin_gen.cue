package res

azurerm_synapse_workspace_sql_aad_admin: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_workspace_sql_aad_admin")
	close({
		timeouts?: #timeouts
		id?:       string

		// The login name of the Azure AD SQL Administrator of this Synapse Workspace.
		login!: string

		// The object ID of the Azure AD SQL Administrator of this Synapse Workspace.
		object_id!: string

		// The ID of the Synapse Workspace where the Azure AD SQL Administrator should be configured.
		synapse_workspace_id!: string

		// The tenant ID of the Azure AD SQL Administrator of this Synapse Workspace.
		tenant_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
