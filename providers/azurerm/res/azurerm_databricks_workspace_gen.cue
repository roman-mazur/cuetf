package res

import "list"

azurerm_databricks_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_databricks_workspace")
	close({
		custom_parameters?: matchN(1, [#custom_parameters, list.MaxItems(1) & [...#custom_parameters]])
		enhanced_security_compliance?: matchN(1, [
			#enhanced_security_compliance,
			list.MaxItems(1) & [...#enhanced_security_compliance],
		])
		timeouts?: #timeouts

		// Access Connector ID to use when default Storage Account firewall is enabled.
		access_connector_id?: string

		// Whether the workspace is enabled for customer managed key encryption. If
		// `true` this enables the Managed Identity for the managed Storage Account.
		// This field is only valid if the Databricks Workspace `sku` is set to
		// `premium`.
		customer_managed_key_enabled?: bool

		// Disallow public access to default Storage Account.
		default_storage_firewall_enabled?: bool

		// The ID of Managed Disk Encryption Set created by the Databricks Workspace.
		disk_encryption_set_id?: string
		id?:                     string

		// Whether the Databricks File System root file system is enabled with a
		// secondary layer of encryption with platform managed keys. This field is only
		// valid if the Databricks Workspace `sku` is set to `premium`.
		infrastructure_encryption_enabled?: bool

		// Resource ID of the Outbound Load balancer Backend Address Pool for Secure
		// Cluster Connectivity (No Public IP) workspace with managed Virtual Network.
		load_balancer_backend_address_pool_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// Customer managed encryption properties for the Databricks Workspace Managed Disks.
		managed_disk_cmk_key_vault_key_id?: string

		// Whether customer managed keys for disk encryption will automatically be
		// rotated to the latest version.
		managed_disk_cmk_rotation_to_latest_version_enabled?: bool

		// The ID of the Managed Resource Group created by the Databricks Workspace.
		managed_resource_group_id?: string
		managed_disk_identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Resource Group where Azure should place the managed Databricks resources.
		managed_resource_group_name?: string

		// Customer managed encryption properties for the Databricks Workspace managed
		// resources (e.g. Notebooks and Artifacts).
		managed_services_cmk_key_vault_key_id?: string

		// The name of the Databricks Workspace resource.
		name!: string

		// Whether the data plane (clusters) to control plane communication happens over
		// Private Link endpoint only or publicly.
		network_security_group_rules_required?: string

		// Allow public access for accessing workspace. Set value to `false` to access
		// workspace only via Private Link endpoint.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The `sku` to use for the Databricks Workspace.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The unique identifier of the Databricks Workspace in Databricks control plane.
		workspace_id?: string
		storage_account_identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The workspace URL which is of the format `adb-{workspaceId}.{random}.azuredatabricks.net`.
		workspace_url?: string
	})

	#custom_parameters: close({
		// The ID of an Azure Machine Learning Workspace to link with Databricks Workspace.
		machine_learning_workspace_id?: string

		// Name of the NAT gateway for Secure Cluster Connectivity (No Public IP)
		// workspace subnets (only for workspace with managed Virtual Network).
		nat_gateway_name?: string

		// Whether public IP Addresses are not allowed.
		no_public_ip?: bool

		// The name of the Private Subnet within the Virtual Network.
		private_subnet_name?: string

		// The resource ID of the `azurerm_subnet_network_security_group_association`
		// resource which is referred to by the `private_subnet_name` field. This is
		// the same as the ID of the subnet referred to by the `private_subnet_name`
		// field.
		private_subnet_network_security_group_association_id?: string

		// Name of the Public IP for No Public IP workspace with managed Virtual Network.
		public_ip_name?: string

		// The name of the Public Subnet within the Virtual Network.
		public_subnet_name?: string

		// The resource ID of the `azurerm_subnet_network_security_group_association`
		// resource which is referred to by the `public_subnet_name` field. This is the
		// same as the ID of the subnet referred to by the `public_subnet_name` field.
		public_subnet_network_security_group_association_id?: string

		// Default Databricks File Storage Account name.
		storage_account_name?: string

		// Storage Account SKU name.
		storage_account_sku_name?: string

		// The ID of a Virtual Network where this Databricks Cluster should be created.
		virtual_network_id?: string

		// Address prefix for Managed Virtual Network.
		vnet_address_prefix?: string
	})

	#enhanced_security_compliance: close({
		// Enables automatic cluster updates for this workspace.
		automatic_cluster_update_enabled?: bool

		// Enables compliance security profile for this workspace.
		compliance_security_profile_enabled?: bool

		// A list of standards to enforce on this workspace.
		compliance_security_profile_standards?: [...string]

		// Enables enhanced security monitoring for this workspace.
		enhanced_security_monitoring_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
