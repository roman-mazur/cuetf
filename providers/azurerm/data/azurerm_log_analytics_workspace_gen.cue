package data

azurerm_log_analytics_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_log_analytics_workspace")
	close({
		timeouts?: #timeouts

		// The workspace daily quota for ingestion in GB.
		daily_quota_gb?: number
		id?:             string

		// The public network access type for ingestion into the Log Analytics Workspace.
		internet_ingestion_access_type?: string

		// The public network access type for querying the Log Analytics Workspace.
		internet_query_access_type?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Log Analytics Workspace.
		name!: string

		// The Primary shared key for the Log Analytics Workspace.
		primary_shared_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The workspace data retention in days.
		retention_in_days?: number

		// The Secondary shared key for the Log Analytics Workspace.
		secondary_shared_key?: string

		// The SKU of the Log Analytics Workspace.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Workspace (or Customer) ID for the Log Analytics Workspace.
		workspace_id?: string
	})

	#timeouts: close({read?: string})
}
