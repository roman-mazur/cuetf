package data

azurerm_dev_test_virtual_network: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dev_test_virtual_network")
	close({
		timeouts?: #timeouts
		allowed_subnets?: [...close({
			allow_public_ip?: string
			lab_subnet_name?: string
			resource_id?:     string
		})]

		// The name of the Dev Test Lab.
		lab_name!: string
		id?:       string

		// The name of the Virtual Network.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The unique immutable identifier of the Virtual Network.
		unique_identifier?: string
		subnet_overrides?: [...close({
			lab_subnet_name?:                  string
			resource_id?:                      string
			use_in_vm_creation_permission?:    string
			use_public_ip_address_permission?: string
			virtual_network_pool_name?:        string
		})]
	})

	#timeouts: close({read?: string})
}
