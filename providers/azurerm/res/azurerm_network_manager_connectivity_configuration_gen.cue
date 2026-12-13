package res

import "list"

azurerm_network_manager_connectivity_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_manager_connectivity_configuration")
	close({
		applies_to_group!: matchN(1, [#applies_to_group, list.MinItems(1) & [...#applies_to_group]])
		hub?:              matchN(1, [#hub, list.MaxItems(1) & [...#hub]])
		timeouts?:         #timeouts

		// Whether connected group address overlap is enabled.
		connected_group_address_overlap_enabled?: bool

		// The scale of Private Endpoints allowed in the connected group.
		connected_group_private_endpoints_scale?: string

		// The connectivity topology type.
		connectivity_topology!: string

		// Whether to remove current existing Virtual Network Peering in the
		// Connectivity Configuration affected scope.
		delete_existing_peering_enabled?: bool

		// A description of the Connectivity Configuration.
		description?: string

		// Whether global mesh is supported.
		global_mesh_enabled?: bool
		id?:                  string

		// The name which should be used for this Network Manager Connectivity Configuration.
		name!: string

		// The ID of the Network Manager.
		network_manager_id!: string

		// Whether peering enforcement is enabled.
		peering_enforcement_enabled?: bool
	})

	#applies_to_group: close({
		// Whether global mesh is supported for this group.
		global_mesh_enabled?: bool

		// The group connectivity type.
		group_connectivity!: string

		// The resource ID of Network Group which the configuration applies to.
		network_group_id!: string

		// Whether the hub gateway is used.
		use_hub_gateway?: bool
	})

	#hub: close({
		// The resource ID used as hub in Hub And Spoke topology.
		resource_id!: string

		// The resource Type used as hub in Hub And Spoke topology.
		resource_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
