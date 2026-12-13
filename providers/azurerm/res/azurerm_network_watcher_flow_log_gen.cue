package res

import "list"

azurerm_network_watcher_flow_log: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_watcher_flow_log")
	close({
		retention_policy!:  matchN(1, [#retention_policy, list.MaxItems(1) & list.MinItems(1) & [...#retention_policy]])
		timeouts?:          #timeouts
		traffic_analytics?: matchN(1, [#traffic_analytics, list.MaxItems(1) & [...#traffic_analytics]])

		// Whether Network Flow Logging should be Enabled.
		enabled!: bool
		id?:      string

		// The location where the Network Watcher Flow Log resides.
		location?: string

		// The name of the Network Watcher Flow Log.
		name!: string

		// The name of the Network Watcher.
		network_watcher_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Storage Account where flow logs are stored.
		storage_account_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Resource for which to enable flow logs for.
		target_resource_id!: string

		// The version (revision) of the flow log.
		version?: number
	})

	#retention_policy: close({
		// The number of days to retain flow log records.
		days!: number

		// Boolean flag to enable/disable retention.
		enabled!: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#traffic_analytics: close({
		// Boolean flag to enable/disable traffic analytics.
		enabled!: bool

		// How frequently service should do flow analytics in minutes.
		interval_in_minutes?: number

		// The resource GUID of the attached workspace.
		workspace_id!: string

		// The location of the attached workspace.
		workspace_region!: string

		// The resource ID of the attached workspace.
		workspace_resource_id!: string
	})
}
