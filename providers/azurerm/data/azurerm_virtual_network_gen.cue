package data

azurerm_virtual_network: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_network")
	close({
		timeouts?: #timeouts

		// The list of address spaces used by the Virtual Network.
		address_space?: [...string]

		// The list of CIDR prefixes that Azure gateways advertise to on-premises networks.
		advertised_gateway_prefixes?: [...string]

		// The list of DNS servers used by the Virtual Network.
		dns_servers?: [...string]

		// The GUID of the Virtual Network.
		guid?: string
		id?:   string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Virtual Network.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The list of name of the subnets that are attached to this Virtual Network.
		subnets?: [...string]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A mapping of name - Virtual Network ID of the Virtual Network peerings.
		vnet_peerings?: [string]: string

		// A list of Virtual Network peerings IP addresses.
		vnet_peerings_addresses?: [...string]
	})

	#timeouts: close({read?: string})
}
