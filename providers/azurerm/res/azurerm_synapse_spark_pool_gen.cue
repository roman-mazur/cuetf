package res

import "list"

azurerm_synapse_spark_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_spark_pool")
	close({
		auto_pause?:          matchN(1, [#auto_pause, list.MaxItems(1) & [...#auto_pause]])
		auto_scale?:          matchN(1, [#auto_scale, list.MaxItems(1) & [...#auto_scale]])
		library_requirement?: matchN(1, [#library_requirement, list.MaxItems(1) & [...#library_requirement]])
		spark_config?:        matchN(1, [#spark_config, list.MaxItems(1) & [...#spark_config]])
		timeouts?:            #timeouts

		// The cache size in the Spark Pool.
		cache_size?: number

		// Whether compute isolation is enabled.
		compute_isolation_enabled?: bool

		// Whether Dynamic Executor Allocation is enabled.
		dynamic_executor_allocation_enabled?: bool
		id?:                                  string

		// The maximum number of executors allocated only when
		// `dynamic_executor_allocation_enabled` set to `true`.
		max_executors?: number

		// The minimum number of executors allocated only when
		// `dynamic_executor_allocation_enabled` set to `true`.
		min_executors?: number

		// The name which should be used for this Synapse Spark Pool.
		name!: string

		// The number of nodes in the Spark Pool.
		node_count?: number

		// The level of node in the Spark Pool.
		node_size!: string

		// The kind of nodes that the Spark Pool provides.
		node_size_family!: string

		// Whether session level packages are enabled.
		session_level_packages_enabled?: bool

		// The Spark events folder.
		spark_events_folder?: string

		// The Apache Spark version.
		spark_version!:    string
		spark_log_folder?: string

		// The ID of the Synapse Workspace where the Synapse Spark Pool should exist.
		synapse_workspace_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#auto_pause: close({
		// Number of minutes of idle time before the Spark Pool is automatically paused.
		delay_in_minutes!: number
	})

	#auto_scale: close({
		// The maximum number of nodes the Spark Pool can support.
		max_node_count!: number

		// The minimum number of nodes the Spark Pool can support.
		min_node_count!: number
	})

	#library_requirement: close({
		// The content of library requirements.
		content!: string

		// The name of the library requirements file.
		filename!: string
	})

	#spark_config: close({
		// The contents of a spark configuration.
		content!: string

		// The name of the file where the spark configuration `content` will be stored.
		filename!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
