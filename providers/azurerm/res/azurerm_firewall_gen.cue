package res

import "list"

azurerm_firewall: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_firewall")
	close({
		ip_configuration?: matchN(1, [#ip_configuration, [...#ip_configuration]])
		management_ip_configuration?: matchN(1, [
			#management_ip_configuration,
			list.MaxItems(1) & [...#management_ip_configuration],
		])
		timeouts?:    #timeouts
		virtual_hub?: matchN(1, [#virtual_hub, list.MaxItems(1) & [...#virtual_hub]])

		// Whether DNS proxy is enabled. It will forward DNS requests to the DNS servers
		// when set to `true`. It will be set to `true` if `dns_servers` provided with
		// a not empty list.
		dns_proxy_enabled?: bool

		// A list of DNS servers that the Azure Firewall will direct DNS traffic for name resolution.
		dns_servers?: [...string]

		// The ID of the Firewall Policy applied to this Firewall.
		firewall_policy_id?: string
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Firewall.
		name!: string

		// A list of SNAT private CIDR IP ranges, or the special string
		// `IANAPrivateRanges`, which indicates Azure Firewall does not SNAT when the
		// destination IP address is a private range per IANA RFC 1918.
		private_ip_ranges?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// SKU name of the Firewall.
		sku_name!: string

		// SKU tier of the Firewall.
		sku_tier!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The operation mode for threat intelligence-based filtering.
		threat_intel_mode?: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#ip_configuration: close({
		// The name of the IP Configuration.
		name!: string

		// The Private IP address of the Azure Firewall.
		private_ip_address?: string

		// The ID of the Public IP Address associated with the firewall.
		public_ip_address_id?: string

		// Reference to the subnet associated with the IP Configuration.
		subnet_id?: string
	})

	#management_ip_configuration: close({
		// The name of the IP Configuration.
		name!:               string
		private_ip_address?: string

		// The ID of the Public IP Address associated with the firewall.
		public_ip_address_id!: string

		// Reference to the subnet associated with the IP Configuration.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#virtual_hub: close({
		// The private IP address associated with the Firewall.
		private_ip_address?: string

		// The list of public IP addresses associated with the Firewall.
		public_ip_addresses?: [...string]

		// The number of public IPs to assign to the Firewall.
		public_ip_count?: number

		// The ID of the Virtual Hub where the Firewall resides in.
		virtual_hub_id!: string
	})
}
