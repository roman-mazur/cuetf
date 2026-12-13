package res

import "list"

azurerm_machine_learning_registry: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_machine_learning_registry")
	close({
		identity!:           matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		replication_region?: matchN(1, [#replication_region, [...#replication_region]])
		timeouts?:           #timeouts
		discovery_url?:      string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name of the resource group in which to create the resource.
		resource_group_name!:             string
		intellectual_property_publisher?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		machine_learning_flow_registry_uri?:                            string
		managed_resource_group_id?:                                     string
		name!:                                                          string
		public_network_access?:                                         string
		system_created_container_registry_id?:                          string
		system_created_container_registry_name?:                        string
		system_created_storage_account_hierarchical_namespace_enabled?: bool
		system_created_storage_account_id?:                             string
		system_created_storage_account_name?:                           string
		system_created_storage_account_type?:                           string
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

	#replication_region: close({
		// The Azure Region in which to provision the resource.
		location!:                                                      string
		system_created_container_registry_id?:                          string
		system_created_container_registry_name?:                        string
		system_created_storage_account_hierarchical_namespace_enabled?: bool
		system_created_storage_account_id?:                             string
		system_created_storage_account_name?:                           string
		system_created_storage_account_type?:                           string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
