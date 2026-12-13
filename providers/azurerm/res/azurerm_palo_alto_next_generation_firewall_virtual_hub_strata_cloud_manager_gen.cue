package res

import "list"

azurerm_palo_alto_next_generation_firewall_virtual_hub_strata_cloud_manager: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_next_generation_firewall_virtual_hub_strata_cloud_manager")
	close({
		destination_nat?: matchN(1, [#destination_nat, [...#destination_nat]])
		dns_settings?:    matchN(1, [#dns_settings, list.MaxItems(1) & [...#dns_settings]])
		identity?:        matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_profile!: matchN(1, [#network_profile, list.MaxItems(1) & list.MinItems(1) & [...#network_profile]])
		timeouts?:        #timeouts
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The ID of the marketplace offer.
		marketplace_offer_id?: string

		// The name which should be used for this Palo Alto Next Generation Firewall
		// Virtual Hub Strata Cloud Manager.
		name!: string

		// The ID of the billing plan.
		plan_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Strata Cloud Manager name which is intended to manage the policy for this firewall.
		strata_cloud_manager_tenant_name!: string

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

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#network_profile: close({
		// A list of Public IP Address IDs to use for egress NAT.
		egress_nat_ip_address_ids?: [...string]

		// A list of Egress NAT IP addresses.
		egress_nat_ip_addresses?: [...string]

		// The IP of trusted subnet for UDR.
		ip_of_trust_for_user_defined_routes?: string

		// The ID of the Palo Alto Network Virtual Appliance in the VHub.
		network_virtual_appliance_id!: string

		// A list of Public IP Address IDs to use for the Next Generation Firewall.
		public_ip_address_ids!: [...string]

		// A list of public IPs associated with this Next Generation Firewall.
		public_ip_addresses?: [...string]

		// A list of trusted addresses or address ranges.
		trusted_address_ranges?: [...string]

		// The ID of trusted subnet.
		trusted_subnet_id?: string

		// The ID of untrusted subnet.
		untrusted_subnet_id?: string

		// The ID of the Virtual Hub to deploy the Next Generation Firewall in.
		virtual_hub_id!: string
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
}
