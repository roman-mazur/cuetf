package res

import "list"

azurerm_data_factory_linked_service_azure_databricks: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_linked_service_azure_databricks")
	close({
		instance_pool?:      matchN(1, [#instance_pool, list.MaxItems(1) & [...#instance_pool]])
		key_vault_password?: matchN(1, [#key_vault_password, list.MaxItems(1) & [...#key_vault_password]])
		new_cluster_config?: matchN(1, [#new_cluster_config, list.MaxItems(1) & [...#new_cluster_config]])
		timeouts?:           #timeouts

		// Authenticate to ADB via an access token.
		access_token?: string

		// The domain URL of the databricks instance.
		adb_domain!: string

		// A map of additional properties to associate with the Data Factory Linked Service.
		additional_properties?: [string]: string

		// List of tags that can be used for describing the Data Factory Linked Service.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// The description for the Data Factory Linked Service.
		description?: string

		// The cluster_id of an existing cluster within the linked ADB instance.
		existing_cluster_id?: string
		id?:                  string

		// The integration runtime reference to associate with the Data Factory Linked Service.
		integration_runtime_name?: string

		// Authenticate to ADB via Managed Service Identity.
		msi_workspace_id?: string

		// The name of the Data Factory Linked Service. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// A map of parameters to associate with the Data Factory Linked Service.
		parameters?: [string]: string
	})

	#instance_pool: close({
		// Spark version of the cluster.
		cluster_version!: string

		// Identifier of the instance pool within the linked ADB instance.
		instance_pool_id!: string

		// The max number of worker nodes. Set this value if you want to enable
		// autoscaling between the `min_number_of_workers` and this value. Omit this
		// value to use a fixed number of workers defined in the
		// `min_number_of_workers` property.
		max_number_of_workers?: number

		// The minimum number of worker nodes.
		min_number_of_workers?: number
	})

	#key_vault_password: close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// The secret name in Azure Key Vault that stores ADB access token.
		secret_name!: string
	})

	#new_cluster_config: close({
		// Spark version of the cluster.
		cluster_version!: string

		// Tags for the cluster resource.
		custom_tags?: [string]: string

		// Driver node type for the cluster.
		driver_node_type?: string

		// User defined initialization scripts for the cluster.
		init_scripts?: [...string]

		// Location to deliver Spark driver, worker, and event logs.
		log_destination?: string

		// The maximum number of worker nodes.
		max_number_of_workers?: number

		// The minimum number of worker nodes.
		min_number_of_workers?: number

		// Node type for the new cluster.
		node_type!: string

		// User-specified Spark configuration variables key-value pairs.
		spark_config?: [string]: string

		// User-specified Spark environment variables key-value pairs.
		spark_environment_variables?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
