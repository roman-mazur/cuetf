package res

import "list"

azurerm_stack_hci_logical_network: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_logical_network")
	close({
		subnet!:   matchN(1, [#subnet, list.MaxItems(1) & list.MinItems(1) & [...#subnet]])
		timeouts?: #timeouts

		// The ID of Custom Location where the Azure Stack HCI Logical Network should exist.
		custom_location_id!: string

		// A list of IPv4 addresses of DNS servers available to VMs deployed in the Logical Networks.
		dns_servers?: [...string]
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Azure Stack HCI Logical Network.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The name of the virtual switch on the cluster used to associate with the
		// Azure Stack HCI Logical Network. Possible switch names can be retrieved by
		// following this [Azure
		// guide](https://learn.microsoft.com/azure-stack/hci/manage/create-logical-networks?tabs=azurecli#prerequisites).
		virtual_switch_name!: string
	})

	#subnet: close({
		ip_pool?: matchN(1, [_#defs."/$defs/subnet/$defs/ip_pool", [..._#defs."/$defs/subnet/$defs/ip_pool"]])
		route?: matchN(1, [
			_#defs."/$defs/subnet/$defs/route",
			list.MaxItems(1) & [..._#defs."/$defs/subnet/$defs/route"],
		])

		// The address prefix in CIDR notation.
		address_prefix?: string

		// The IP address allocation method for the subnet.
		ip_allocation_method!: string

		// The VLAN ID for the Logical Network.
		vlan_id?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/subnet/$defs/ip_pool": close({
		// The IPv4 address of the end of the IP address pool.
		end!: string

		// The IPv4 address of the start of the IP address pool.
		start!: string
	})

	_#defs: "/$defs/subnet/$defs/route": close({
		// The Address in CIDR notation.
		address_prefix!: string

		// The name of the route.
		name?: string

		// The IPv4 address of the next hop.
		next_hop_ip_address!: string
	})
}
