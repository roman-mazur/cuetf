package data

azurerm_network_interface: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_interface")
	close({
		timeouts?: #timeouts

		// Whether accelerated networking is set on the specified Network Interface.
		accelerated_networking_enabled?: bool

		// List of DNS servers applied to the specified Network Interface.
		applied_dns_servers?: [...string]

		// The auxiliary mode used to enable network high-performance feature on Network
		// Virtual Appliances (NVAs).
		auxiliary_mode?: string

		// The SKU used for the network high-performance feature on Network Virtual Appliances (NVAs).
		auxiliary_sku?: string

		// The list of DNS servers used by the specified Network Interface.
		dns_servers?: [...string]

		// The Edge Zone within the Azure Region where this resource is deployed.
		edge_zone?: string
		id?:        string

		// The internal DNS name label of the specified Network Interface.
		internal_dns_name_label?: string

		// Even if `internal_dns_name_label` is not specified, a DNS entry is created
		// for the primary NIC of the VM.
		internal_domain_name_suffix?: string

		// Indicate if IP forwarding is set on the specified Network Interface.
		ip_forwarding_enabled?: bool
		ip_configuration?: [...close({
			application_gateway_backend_address_pools_ids?:      [...string]
			application_security_group_ids?:                     [...string]
			gateway_load_balancer_frontend_ip_configuration_id?: string
			load_balancer_backend_address_pools_ids?:            [...string]
			load_balancer_inbound_nat_rules_ids?:                [...string]
			name?:                                               string
			primary?:                                            bool
			private_ip_address?:                                 string
			private_ip_address_allocation?:                      string
			private_ip_address_version?:                         string
			public_ip_address_id?:                               string
			subnet_id?:                                          string
		})]

		// The location of the specified Network Interface.
		location?: string

		// The MAC address used by the specified Network Interface.
		mac_address?: string

		// The name of the Network Interface.
		name!: string

		// The ID of the Network Security Group associated to the specified Network Interface.
		network_security_group_id?: string

		// The primary private IP address associated to the specified Network Interface.
		private_ip_address?: string

		// The list of private IP addresses associates to the specified Network Interface.
		private_ip_addresses?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Machine that the specified Network Interface is attached to.
		virtual_machine_id?: string
	})

	#timeouts: close({read?: string})
}
