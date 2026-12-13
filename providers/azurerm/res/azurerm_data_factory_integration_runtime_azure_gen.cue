package res

azurerm_data_factory_integration_runtime_azure: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_integration_runtime_azure")
	close({
		timeouts?: #timeouts

		// Cluster will not be recycled and it will be used in next data flow activity
		// run until TTL (time to live) is reached if this is set as `false`.
		cleanup_enabled?: bool

		// Compute type of the cluster which will execute data flow job.
		compute_type?: string

		// Core count of the cluster which will execute data flow job.
		core_count?: number

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// Integration runtime description.
		description?: string
		id?:          string

		// The time to live in minutes for the interactive authoring feature, setting
		// this enables interactive authoring.
		interactive_authoring_time_to_live_in_minutes?: number

		// The supported Azure location where the resource exists. Use `AutoResolve` to
		// create an auto-resolve integration runtime.
		location!: string

		// The name of the Managed Integration Runtime. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// Time to live (in minutes) setting of the cluster which will execute data flow job.
		time_to_live_min?: number

		// Whether Integration Runtime compute is provisioned within Managed Virtual Network.
		virtual_network_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
