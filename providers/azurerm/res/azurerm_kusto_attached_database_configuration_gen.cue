package res

import "list"

azurerm_kusto_attached_database_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kusto_attached_database_configuration")
	close({
		sharing?:  matchN(1, [#sharing, list.MaxItems(1) & [...#sharing]])
		timeouts?: #timeouts

		// The list of databases from the `cluster_id` which are currently attached to the cluster.
		attached_database_names?: [...string]

		// The resource ID of the cluster where the databases you would like to attach reside.
		cluster_id!: string

		// The name of the Kusto Cluster for which the configuration will be created.
		cluster_name!: string

		// The name of the database which you would like to attach, use * if you want to
		// follow all current and future databases.
		database_name!: string

		// The database name to use for the attached database instead of using the
		// original database name. Relevant only when attaching to a specific database.
		database_name_override?: string

		// Adds a prefix to the attached databases name. When following an entire
		// cluster, that prefix would be added to all of the databases original names
		// from leader cluster.
		database_name_prefix?:                string
		default_principal_modification_kind?: string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name of the Kusto Attached Database Configuration to create.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#sharing: close({
		// List of external tables exclude from the follower database.
		external_tables_to_exclude?: [...string]

		// List of external tables to include in the follower database.
		external_tables_to_include?: [...string]

		// List of functions to exclude from the follower database.
		functions_to_exclude?: [...string]

		// List of functions to include in the follower database.
		functions_to_include?: [...string]

		// List of materialized views exclude from the follower database.
		materialized_views_to_exclude?: [...string]

		// List of materialized views to include in the follower database.
		materialized_views_to_include?: [...string]

		// List of tables to exclude from the follower database.
		tables_to_exclude?: [...string]

		// List of tables to include in the follower database.
		tables_to_include?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
