package res

azurerm_log_analytics_storage_insights: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_storage_insights")
	close({
		timeouts?: #timeouts

		// The names of the blob containers that the workspace should read.
		blob_container_names?: [...string]
		id?:                   string

		// The name which should be used for this Log Analytics Storage Insights.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Storage Account used by this Log Analytics Storage Insights.
		storage_account_id!: string

		// The storage access key to be used to connect to the Storage Account.
		storage_account_key!: string

		// The names of the Azure tables that the workspace should read.
		table_names?: [...string]

		// The ID of the Log Analytics Workspace within which the Storage Insights should exist.
		workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
