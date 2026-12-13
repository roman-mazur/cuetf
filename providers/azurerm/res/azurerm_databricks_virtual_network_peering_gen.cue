package res

azurerm_databricks_virtual_network_peering: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_databricks_virtual_network_peering")
	close({
		timeouts?: #timeouts

		// A list of address blocks reserved for this Virtual Network in CIDR notation.
		address_space_prefixes?: [...string]

		// Whether the forwarded traffic from the VMs in the local Virtual Network can
		// be forwarded to the remote Virtual Network.
		allow_forwarded_traffic?: bool

		// Whether the gateway links can be used in the remote Virtual Network to link
		// to the Databricks Virtual Network.
		allow_gateway_transit?: bool

		// Whether the VMs in the local Virtual Network space can access the VMs in the
		// remote Virtual Network space.
		allow_virtual_network_access?: bool
		id?:                           string

		// The name of the Databricks Virtual Network Peering resource.
		name!: string

		// A list of address blocks reserved for the remote Virtual Network in CIDR notation.
		remote_address_space_prefixes!: [...string]

		// The ID of the remote Virtual Network.
		remote_virtual_network_id!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether remote gateways can be used on the Databricks Virtual Network.
		use_remote_gateways?: bool

		// The ID of the internal Virtual Network used by the Databricks Workspace.
		virtual_network_id?: string

		// The ID of the Databricks Workspace that this Databricks Virtual Network Peering is bound to.
		workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
