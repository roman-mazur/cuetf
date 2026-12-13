package res

import "list"

azurerm_virtual_network_gateway_nat_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_network_gateway_nat_rule")
	close({
		external_mapping!: matchN(1, [#external_mapping, list.MinItems(1) & [...#external_mapping]])
		internal_mapping!: matchN(1, [#internal_mapping, list.MinItems(1) & [...#internal_mapping]])
		timeouts?:         #timeouts
		id?:               string

		// The ID of the IP Configuration this Virtual Network Gateway NAT Rule applies to.
		ip_configuration_id?: string

		// The source NAT direction of the Virtual Network Gateway NAT.
		mode?: string

		// The name which should be used for this Virtual Network Gateway NAT Rule.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The type of the Virtual Network Gateway NAT Rule.
		type?: string

		// The ID of the Virtual Network Gateway that this Virtual Network Gateway NAT Rule belongs to.
		virtual_network_gateway_id!: string
	})

	#external_mapping: close({
		// The string CIDR representing the address space for the Virtual Network
		// Gateway NAT Rule external mapping.
		address_space!: string

		// The single port range for the Virtual Network Gateway NAT Rule external mapping.
		port_range?: string
	})

	#internal_mapping: close({
		// The string CIDR representing the address space for the Virtual Network
		// Gateway NAT Rule internal mapping.
		address_space!: string

		// The single port range for the Virtual Network Gateway NAT Rule internal mapping.
		port_range?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
