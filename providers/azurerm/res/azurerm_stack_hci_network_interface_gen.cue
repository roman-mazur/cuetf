package res

import "list"

azurerm_stack_hci_network_interface: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_network_interface")
	close({
		ip_configuration!: matchN(1, [#ip_configuration, list.MaxItems(1) & list.MinItems(1) & [...#ip_configuration]])
		timeouts?:         #timeouts

		// The ID of the Custom Location.
		custom_location_id!: string

		// A list of IPv4 addresses of DNS servers available to VMs deployed in the Network Interface.
		dns_servers?: [...string]
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The MAC address of the Network Interface.
		mac_address?: string

		// The name which should be used for this Azure Stack HCI Network Interface.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#ip_configuration: close({
		// The IPv4 address of the gateway for the Network Interface.
		gateway?: string

		// The prefix length for the address of the Network Interface.
		prefix_length?: string

		// The IPv4 address of the IP configuration.
		private_ip_address?: string

		// The ID of the Stack HCI Logical Network.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
