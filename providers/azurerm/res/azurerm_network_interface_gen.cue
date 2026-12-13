package res

import "list"

azurerm_network_interface: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_interface")
	close({
		ip_configuration!: matchN(1, [#ip_configuration, list.MinItems(1) & [...#ip_configuration]])
		timeouts?:         #timeouts

		// Whether accelerated networking is enabled.
		accelerated_networking_enabled?: bool

		// If the Virtual Machine using this Network Interface is part of an
		// Availability Set, then this list will have the union of all DNS servers from
		// all Network Interfaces that are part of the Availability Set.
		applied_dns_servers?: [...string]
		auxiliary_mode?:      string

		// A list of IP Addresses defining the DNS Servers which should be used for this Network Interface.
		dns_servers?:   [...string]
		auxiliary_sku?: string

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// The (relative) DNS Name used for internal communications between Virtual
		// Machines in the same Virtual Network.
		internal_dns_name_label?: string

		// Even if `internal_dns_name_label` is not specified, a DNS entry is created
		// for the primary NIC of the VM. This DNS name can be constructed by
		// concatenating the VM name with the value of `internal_domain_name_suffix`.
		internal_domain_name_suffix?: string
		id?:                          string

		// Whether IP Forwarding is enabled.
		ip_forwarding_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The Media Access Control (MAC) Address of the Network Interface.
		mac_address?: string

		// The name of the Network Interface.
		name!: string

		// The first private IP address of the network interface.
		private_ip_address?: string

		// The private IP addresses of the network interface.
		private_ip_addresses?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Machine which this Network Interface is connected to.
		virtual_machine_id?: string
	})

	#ip_configuration: close({
		// The Frontend IP Configuration ID of a Gateway SKU Load Balancer.
		gateway_load_balancer_frontend_ip_configuration_id?: string

		// A name used for this IP Configuration.
		name!: string

		// Whether this is the primary IP configuration.
		primary?: bool

		// The Static IP Address which should be used.
		private_ip_address?: string

		// The allocation method used for the Private IP Address.
		private_ip_address_allocation!: string

		// The IP Version to use.
		private_ip_address_version?: string

		// Reference to a Public IP Address to associate with this NIC.
		public_ip_address_id?: string

		// The ID of the Subnet where this Network Interface should be located in.
		subnet_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
