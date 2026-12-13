package res

import "list"

azurerm_machine_learning_workspace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_machine_learning_workspace")
	close({
		encryption?:              matchN(1, [#encryption, list.MaxItems(1) & [...#encryption]])
		feature_store?:           matchN(1, [#feature_store, list.MaxItems(1) & [...#feature_store]])
		identity!:                matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		managed_network?:         matchN(1, [#managed_network, list.MaxItems(1) & [...#managed_network]])
		serverless_compute?:      matchN(1, [#serverless_compute, list.MaxItems(1) & [...#serverless_compute]])
		timeouts?:                #timeouts
		application_insights_id!: string

		// The Azure Region in which to provision the resource.
		location!:              string
		container_registry_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		description?:         string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		discovery_url?:                   string
		friendly_name?:                   string
		high_business_impact?:            bool
		id?:                              string
		image_build_compute_name?:        string
		key_vault_id!:                    string
		kind?:                            string
		name!:                            string
		primary_user_assigned_identity?:  string
		public_network_access_enabled?:   bool
		service_side_encryption_enabled?: bool
		sku_name?:                        string
		storage_account_access_type?:     string
		storage_account_id!:              string
		v1_legacy_mode_enabled?:          bool
		workspace_id?:                    string
	})

	#encryption: close({
		key_id!: string

		// The ID of the Key Vault.
		key_vault_id!:              string
		user_assigned_identity_id?: string
	})

	#feature_store: close({
		computer_spark_runtime_version?: string
		offline_connection_name?:        string
		online_connection_name?:         string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#managed_network: close({
		isolation_mode?:                string
		provision_on_creation_enabled?: bool
	})

	#serverless_compute: close({
		public_ip_enabled?: bool
		subnet_id?:         string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
