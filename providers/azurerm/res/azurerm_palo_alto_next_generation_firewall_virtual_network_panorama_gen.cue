package res

import "list"

azurerm_palo_alto_next_generation_firewall_virtual_network_panorama: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_next_generation_firewall_virtual_network_panorama")
	close({
		destination_nat?: matchN(1, [#destination_nat, [...#destination_nat]])
		dns_settings?:    matchN(1, [#dns_settings, list.MaxItems(1) & [...#dns_settings]])
		network_profile!: matchN(1, [#network_profile, list.MaxItems(1) & list.MinItems(1) & [...#network_profile]])
		timeouts?:        #timeouts
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The marketplace offer ID.
		marketplace_offer_id?: string

		// The name which should be used for this Palo Alto Next Generation Firewall
		// Virtual Network Panorama.
		name!: string

		// The base64 encoded configuration registration string as defined by your
		// Panorama Server for your Cloud Device Group.
		panorama_base64_config!: string
		panorama?: [...close({
			device_group_name?:       string
			host_name?:               string
			name?:                    string
			panorama_server_1?:       string
			panorama_server_2?:       string
			template_name?:           string
			virtual_machine_ssh_key?: string
		})]

		// The billing plan ID as published by Liftr.PAN.
		plan_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#destination_nat: close({
		backend_config?: matchN(1, [
			_#defs."/$defs/destination_nat/$defs/backend_config",
			list.MaxItems(1) & [..._#defs."/$defs/destination_nat/$defs/backend_config"],
		])
		frontend_config?: matchN(1, [
			_#defs."/$defs/destination_nat/$defs/frontend_config",
			list.MaxItems(1) & [..._#defs."/$defs/destination_nat/$defs/frontend_config"],
		])

		// The name of the destination NAT.
		name!: string

		// The protocol of the destination NAT.
		protocol!: string
	})

	#dns_settings: close({
		// A list of Azure DNS servers.
		azure_dns_servers?: [...string]

		// A list of DNS servers to use.
		dns_servers?: [...string]

		// Whether to use Azure DNS servers.
		use_azure_dns?: bool
	})

	#network_profile: close({
		vnet_configuration!: matchN(1, [
			_#defs."/$defs/network_profile/$defs/vnet_configuration",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/network_profile/$defs/vnet_configuration"],
		])

		// A list of Azure Public IP Address IDs to be used for egress (source) network address translation.
		egress_nat_ip_address_ids?: [...string]

		// A list of Egress NAT IP addresses.
		egress_nat_ip_addresses?: [...string]

		// A list of Azure Public IP Address IDs.
		public_ip_address_ids!: [...string]

		// A list of public IPs associated with this Next Generation Firewall.
		public_ip_addresses?: [...string]

		// A list of trusted addresses or address ranges.
		trusted_address_ranges?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/destination_nat/$defs/backend_config": close({
		// The port number to send traffic to.
		port!: number

		// The public IP address to send traffic to.
		public_ip_address!: string
	})

	_#defs: "/$defs/destination_nat/$defs/frontend_config": close({
		// The port on which to receive traffic.
		port!: number

		// The ID of the Public IP Address on which to receive traffic.
		public_ip_address_id!: string
	})

	_#defs: "/$defs/network_profile/$defs/vnet_configuration": close({
		// The IP of trusted subnet for UDR.
		ip_of_trust_for_user_defined_routes?: string

		// The ID of the Trust subnet.
		trusted_subnet_id?: string

		// The ID of the UnTrust subnet.
		untrusted_subnet_id?: string

		// The ID of the Virtual Network.
		virtual_network_id!: string
	})
}
