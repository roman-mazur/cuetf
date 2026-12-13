package res

azurerm_log_analytics_data_export_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_data_export_rule")
	close({
		timeouts?: #timeouts

		// The destination resource ID. If the destination is an Event Hub namespace, an
		// Event Hub would be created for each table automatically.
		destination_resource_id!: string

		// Whether this Log Analytics Data Export Rule is enabled.
		enabled?: bool

		// The ID of the created Data Export Rule.
		export_rule_id?: string
		id?:             string

		// The name of the Log Analytics Data Export Rule.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A list of table names to export to the destination resource, for example:
		// `["Heartbeat", "SecurityEvent"]`.
		table_names!: [...string]

		// The resource ID of the workspace.
		workspace_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
