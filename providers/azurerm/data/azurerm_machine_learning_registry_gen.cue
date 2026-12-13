package data

azurerm_machine_learning_registry: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_machine_learning_registry")
	close({
		timeouts?:      #timeouts
		discovery_url?: string

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		intellectual_property_publisher?:    string
		machine_learning_flow_registry_uri?: string
		managed_resource_group_id?:          string
		name!:                               string
		public_network_access?:              string
		replication_regions?: [...close({
			location?:                                                      string
			system_created_container_registry_id?:                          string
			system_created_container_registry_name?:                        string
			system_created_storage_account_hierarchical_namespace_enabled?: bool
			system_created_storage_account_id?:                             string
			system_created_storage_account_name?:                           string
			system_created_storage_account_type?:                           string
		})]
		system_created_container_registry_id?:                          string
		system_created_container_registry_name?:                        string
		system_created_storage_account_hierarchical_namespace_enabled?: bool
		system_created_storage_account_id?:                             string
		system_created_storage_account_name?:                           string
		system_created_storage_account_type?:                           string
	})

	#timeouts: close({read?: string})
}
