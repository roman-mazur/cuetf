package res

import "list"

azurerm_virtual_network: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_network")
	close({
		ddos_protection_plan?: matchN(1, [#ddos_protection_plan, list.MaxItems(1) & [...#ddos_protection_plan]])
		encryption?:           matchN(1, [#encryption, list.MaxItems(1) & [...#encryption]])
		ip_address_pool?:      matchN(1, [#ip_address_pool, list.MaxItems(2) & [...#ip_address_pool]])
		timeouts?:             #timeouts

		// The address space that is used the Virtual Network. You can supply more than one address space.
		address_space?: [...string]

		// A set of CIDR prefixes that Azure gateways advertise to on-premises networks.
		advertised_gateway_prefixes?: [...string]

		// The BGP community attribute in format `<as-number>:<community-value>`.
		bgp_community?: string

		// List of IP addresses of DNS servers.
		dns_servers?: [...string]

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// The flow timeout in minutes for the Virtual Network, which is used to enable
		// connection tracking for intra-VM flows.
		flow_timeout_in_minutes?: number

		// The GUID of the Virtual Network.
		guid?: string
		id?:   string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual Network.
		name!: string

		// The Private Endpoint VNet Policies for the Virtual Network.
		private_endpoint_vnet_policies?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Can be specified multiple times to define multiple subnets.
		subnet?: [...close({
			address_prefixes?:                [...string]
			default_outbound_access_enabled?: bool
			delegation?: [...close({
				name?: string
				service_delegation?: [...close({
					actions?: [...string]
					name?:    string
				})]
			})]
			id?:                                            string
			name?:                                          string
			private_endpoint_network_policies?:             string
			private_link_service_network_policies_enabled?: bool
			route_table_id?:                                string
			security_group?:                                string
			service_endpoint?: [...close({
				network_identifier?: string
				service?:            string
			})]
			service_endpoint_policy_ids?: [...string]
		})]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#ddos_protection_plan: close({
		// Enable/disable DDoS Protection Plan on Virtual Network.
		enable!: bool

		// The ID of DDoS Protection Plan.
		id!: string
	})

	#encryption: close({
		// Whether the encrypted Virtual Network allows VM that does not support encryption.
		enforcement!: string
	})

	#ip_address_pool: close({
		// The list of IP address prefixes allocated to the Virtual Network.
		allocated_ip_address_prefixes?: [...string]

		// The ID of the Network Manager IP Address Management (IPAM) Pool.
		id!: string

		// The number of IP addresses to allocated to the Virtual Network.
		number_of_ip_addresses!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
