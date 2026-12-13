package res

azurerm_log_analytics_linked_storage_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_linked_storage_account")
	close({
		timeouts?: #timeouts

		// The data source type which should be used for this Log Analytics Linked Storage Account.
		data_source_type!: string
		id?:               string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Storage Account resource IDs to be linked.
		storage_account_ids!: [...string]

		// The resource ID of the Log Analytics Workspace.
		workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
