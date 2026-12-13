package res

azurerm_log_analytics_datasource_windows_performance_counter: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_datasource_windows_performance_counter")
	close({
		timeouts?: #timeouts

		// The friendly name of the performance counter.
		counter_name!: string
		id?:           string

		// The name of the Virtual Machine instance to which the Windows Performance
		// Counter DataSource to be applied. Specify a `*` will apply to all instances.
		instance_name!: string

		// The time of sample interval in seconds. Supports values between 10 and 2147483647.
		interval_seconds!: number

		// The Name which should be used for this Log Analytics Windows Performance Counter DataSource.
		name!: string

		// The object name of the Log Analytics Windows Performance Counter DataSource.
		object_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Log Analytics Workspace where the Log Analytics Windows
		// Performance Counter DataSource should exist.
		workspace_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
