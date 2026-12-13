package res

azurerm_monitor_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_workspace")
	close({
		timeouts?: #timeouts

		// The ID of the managed default Data Collection Endpoint created with the Azure Monitor Workspace.
		default_data_collection_endpoint_id?: string

		// The ID of the managed default Data Collection Rule created with the Azure Monitor Workspace.
		default_data_collection_rule_id?: string
		id?:                              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Azure Monitor Workspace.
		name!: string

		// Whether public network access is enabled.
		public_network_access_enabled?: bool

		// The query endpoint for the Azure Monitor Workspace.
		query_endpoint?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
