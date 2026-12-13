package data

azurerm_network_manager_connectivity_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_manager_connectivity_configuration")
	close({
		timeouts?: #timeouts
		applies_to_group?: [...close({
			global_mesh_enabled?: bool
			group_connectivity?:  string
			network_group_id?:    string
			use_hub_gateway?:     bool
		})]

		// Whether connected group address overlap is enabled.
		connected_group_address_overlap_enabled?: bool

		// The scale of Private Endpoints allowed in the connected group.
		connected_group_private_endpoints_scale?: string

		// The connectivity topology type.
		connectivity_topology?: string

		// Whether deleting existing Virtual Network Peering in the Connectivity
		// Configuration affected scope is enabled.
		delete_existing_peering_enabled?: bool

		// The description of the Connectivity Configuration.
		description?: string

		// Whether global mesh is supported.
		global_mesh_enabled?: bool

		// The name of this Network Manager Connectivity Configuration.
		name!: string
		hub?: [...close({
			resource_id?:   string
			resource_type?: string
		})]

		// The ID of the Network Manager.
		network_manager_id!: string
		id?:                 string

		// Whether peering enforcement is enabled.
		peering_enforcement_enabled?: bool
	})

	#timeouts: close({read?: string})
}
