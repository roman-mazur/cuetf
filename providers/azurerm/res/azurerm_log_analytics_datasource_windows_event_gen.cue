package res

azurerm_log_analytics_datasource_windows_event: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_datasource_windows_event")
	close({
		timeouts?: #timeouts

		// The name of the Windows Event Log to collect events from.
		event_log_name!: string

		// An array of event types applied to the specified event log.
		event_types!: [...string]
		id?:          string

		// The name which should be used for this Log Analytics Windows Event DataSource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Log Analytics Workspace where the Log Analytics Windows Event
		// DataSource should exist.
		workspace_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
