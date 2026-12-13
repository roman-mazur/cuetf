package data

azurerm_databricks_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_databricks_workspace")
	close({
		timeouts?: #timeouts
		custom_parameters?: [...close({
			machine_learning_workspace_id?: string
			nat_gateway_name?:              string
			no_public_ip?:                  bool
			private_subnet_name?:           string
			public_ip_name?:                string
			public_subnet_name?:            string
			storage_account_name?:          string
			storage_account_sku_name?:      string
			virtual_network_id?:            string
			vnet_address_prefix?:           string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		enhanced_security_compliance?: [...close({
			automatic_cluster_update_enabled?:      bool
			compliance_security_profile_enabled?:   bool
			compliance_security_profile_standards?: [...string]
			enhanced_security_monitoring_enabled?:  bool
		})]

		// The name of the Databricks Workspace.
		name!: string
		id?:   string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// SKU of this Databricks Workspace.
		sku?: string
		managed_disk_identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Unique ID of this Databricks Workspace in Databricks management plane.
		workspace_id?: string

		// URL this Databricks Workspace is accessible on.
		workspace_url?: string
		storage_account_identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]
	})

	#timeouts: close({read?: string})
}
