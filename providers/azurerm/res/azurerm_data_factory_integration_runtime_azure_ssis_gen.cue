package res

import "list"

azurerm_data_factory_integration_runtime_azure_ssis: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_integration_runtime_azure_ssis")
	close({
		catalog_info?:         matchN(1, [#catalog_info, list.MaxItems(1) & [...#catalog_info]])
		copy_compute_scale?:   matchN(1, [#copy_compute_scale, list.MaxItems(1) & [...#copy_compute_scale]])
		custom_setup_script?:  matchN(1, [#custom_setup_script, list.MaxItems(1) & [...#custom_setup_script]])
		express_custom_setup?: matchN(1, [#express_custom_setup, list.MaxItems(1) & [...#express_custom_setup]])
		express_vnet_integration?: matchN(1, [
			#express_vnet_integration,
			list.MaxItems(1) & [...#express_vnet_integration],
		])
		package_store?: matchN(1, [#package_store, [...#package_store]])
		pipeline_external_compute_scale?: matchN(1, [
			#pipeline_external_compute_scale,
			list.MaxItems(1) & [...#pipeline_external_compute_scale],
		])
		proxy?:            matchN(1, [#proxy, list.MaxItems(1) & [...#proxy]])
		timeouts?:         #timeouts
		vnet_integration?: matchN(1, [#vnet_integration, list.MaxItems(1) & [...#vnet_integration]])

		// The name of a Data Factory Credential that the SSIS integration will use to
		// access data sources. For example,
		// [`azurerm_data_factory_credential_user_managed_identity`](data_factory_credential_user_managed_identity.html).
		credential_name?: string

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// Integration runtime description.
		description?: string

		// The Azure-SSIS Integration Runtime edition.
		edition?: string
		id?:      string

		// The type of the license that is used.
		license_type?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The maximum parallel executions per node. Max is `1`.
		max_parallel_executions_per_node?: number

		// The name of the Azure-SSIS Integration Runtime. See the [Microsoft
		// documentation](https://learn.microsoft.com/azure/data-factory/naming-rules)
		// for all restrictions.
		name!: string

		// The size of the nodes on which the Azure-SSIS Integration Runtime runs.
		node_size!: string

		// Number of nodes for the Azure-SSIS Integration Runtime. Max is `10`.
		number_of_nodes?: number
	})

	#catalog_info: close({
		// Administrator login name for the SQL Server.
		administrator_login?: string

		// Administrator login password for the SQL Server.
		administrator_password?: string

		// The dual standby Azure-SSIS Integration Runtime pair with SSISDB failover.
		dual_standby_pair_name?: string

		// The name of SQL elastic pool where the database will be created for the SSIS
		// catalog. Mutually exclusive with `pricing_tier`.
		elastic_pool_name?: string

		// Pricing tier for the database that will be created for the SSIS catalog.
		// Mutually exclusive with `elastic_pool_name`.
		pricing_tier?: string

		// The endpoint of an Azure SQL Server that will be used to host the SSIS catalog.
		server_endpoint!: string
	})

	#copy_compute_scale: close({
		// The data integration unit number setting reserved for copy activity execution.
		data_integration_unit?: number

		// The time to live (in minutes) setting of integration runtime which will execute copy activity.
		time_to_live?: number
	})

	#custom_setup_script: close({
		// The blob endpoint for the container which contains a custom setup script that
		// will be run on every node on startup. See
		// [https://learn.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup](https://learn.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup)
		// for more information.
		blob_container_uri!: string

		// A container SAS token that gives access to the files. See
		// [https://learn.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup](https://learn.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup)
		// for more information.
		sas_token!: string
	})

	#express_custom_setup: close({
		command_key?: matchN(1, [
			_#defs."/$defs/express_custom_setup/$defs/command_key",
			[..._#defs."/$defs/express_custom_setup/$defs/command_key"],
		])
		component?: matchN(1, [
			_#defs."/$defs/express_custom_setup/$defs/component",
			[..._#defs."/$defs/express_custom_setup/$defs/component"],
		])

		// The Environment Variables for the Azure-SSIS Integration Runtime.
		environment?: [string]: string

		// The version of Azure Powershell installed for the Azure-SSIS Integration Runtime.
		powershell_version?: string
	})

	#express_vnet_integration: close({
		// ID of the subnet to which the nodes of the Azure-SSIS Integration Runtime will be added.
		subnet_id!: string
	})

	#package_store: close({
		// Name of the Linked Service to associate with the packages.
		linked_service_name!: string

		// Name of the package store.
		name!: string
	})

	#pipeline_external_compute_scale: close({
		// The number of the external nodes, which should be greater than `0` and less than `11`.
		number_of_external_nodes?: number

		// The number of the pipeline nodes, which should be greater than `0` and less than `11`.
		number_of_pipeline_nodes?: number

		// The time to live (in minutes) setting of integration runtime which will execute copy activity.
		time_to_live?: number
	})

	#proxy: close({
		// The path in the data store to be used when moving data between Self-Hosted
		// and Azure-SSIS Integration Runtimes.
		path?: string

		// Name of Self Hosted Integration Runtime as a proxy.
		self_hosted_integration_runtime_name!: string

		// Name of Azure Blob Storage linked service to reference the staging data store
		// to be used when moving data between self-hosted and Azure-SSIS integration
		// runtimes.
		staging_storage_linked_service_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#vnet_integration: close({
		// Static public IP addresses for the Azure-SSIS Integration Runtime. The size must be 2.
		public_ips?: [...string]

		// ID of the subnet to which the nodes of the Azure-SSIS Integration Runtime will be added.
		subnet_id?: string

		// Name of the subnet to which the nodes of the Azure-SSIS Integration Runtime will be added.
		subnet_name?: string

		// ID of the Virtual Network to which the nodes of the Azure-SSIS Integration Runtime will be added.
		vnet_id?: string
	})

	_#defs: "/$defs/express_custom_setup/$defs/command_key": close({
		key_vault_password?: matchN(1, [
			_#defs."/$defs/express_custom_setup/$defs/command_key/$defs/key_vault_password",
			list.MaxItems(1) & [..._#defs."/$defs/express_custom_setup/$defs/command_key/$defs/key_vault_password"],
		])

		// The password for the target device.
		password?: string

		// The target computer or domain name.
		target_name!: string

		// The username for the target device.
		user_name!: string
	})

	_#defs: "/$defs/express_custom_setup/$defs/command_key/$defs/key_vault_password": close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// A map of parameters to associate with the Key Vault Data Factory Linked Service.
		parameters?: [string]: string

		// The secret name in Azure Key Vault.
		secret_name!: string

		// The secret version in Azure Key Vault.
		secret_version?: string
	})

	_#defs: "/$defs/express_custom_setup/$defs/component": close({
		key_vault_license?: matchN(1, [
			_#defs."/$defs/express_custom_setup/$defs/component/$defs/key_vault_license",
			list.MaxItems(1) & [..._#defs."/$defs/express_custom_setup/$defs/component/$defs/key_vault_license"],
		])

		// The license used for the Component.
		license?: string

		// The Component Name installed for the Azure-SSIS Integration Runtime.
		name!: string
	})

	_#defs: "/$defs/express_custom_setup/$defs/component/$defs/key_vault_license": close({
		// The name of an existing Key Vault Data Factory Linked Service.
		linked_service_name!: string

		// A map of parameters to associate with the Key Vault Data Factory Linked Service.
		parameters?: [string]: string

		// The secret name in Azure Key Vault.
		secret_name!: string

		// The secret version in Azure Key Vault.
		secret_version?: string
	})
}
