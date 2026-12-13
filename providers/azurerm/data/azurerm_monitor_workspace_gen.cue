package data

azurerm_monitor_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_monitor_workspace")
	close({
		timeouts?: #timeouts

		// The ID of the managed default Data Collection Endpoint created with the Azure Monitor Workspace.
		default_data_collection_endpoint_id?: string

		// The ID of the managed default Data Collection Rule created with the Azure Monitor Workspace.
		default_data_collection_rule_id?: string
		id?:                              string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Workspace.
		name!: string

		// Whether network access from public internet to the Workspace are allowed.
		public_network_access_enabled?: bool

		// The query endpoint for the Azure Monitor Workspace.
		query_endpoint?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
