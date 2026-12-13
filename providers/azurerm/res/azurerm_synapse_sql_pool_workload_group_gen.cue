package res

azurerm_synapse_sql_pool_workload_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_sql_pool_workload_group")
	close({
		timeouts?: #timeouts
		id?:       string

		// The workload group importance level.
		importance?: string

		// The workload group cap percentage resource.
		max_resource_percent!: number

		// The workload group request maximum grant percentage.
		max_resource_percent_per_request?: number

		// The workload group minimum percentage resource.
		min_resource_percent!: number

		// The workload group request minimum grant percentage.
		min_resource_percent_per_request?: number

		// The name which should be used for this Synapse SQL Pool Workload Group.
		name!: string

		// The workload group query execution timeout.
		query_execution_timeout_in_seconds?: number

		// The ID of the Synapse SQL Pool.
		sql_pool_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
