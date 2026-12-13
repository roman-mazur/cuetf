package data

azurerm_firewall: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_firewall")
	close({
		timeouts?: #timeouts

		// Whether DNS proxy is enabled. It will forward DNS requests to the DNS servers when it is `true`.
		dns_proxy_enabled?: bool

		// The list of DNS servers that the Azure Firewall will direct DNS traffic to for name resolution.
		dns_servers?: [...string]

		// The ID of the Firewall Policy applied to the Azure Firewall.
		firewall_policy_id?: string
		id?:                 string

		// The Azure Region in which the resource exists.
		location?: string
		ip_configuration?: [...close({
			name?:                 string
			private_ip_address?:   string
			public_ip_address_id?: string
			subnet_id?:            string
		})]

		// The name of the Azure Firewall.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		management_ip_configuration?: [...close({
			name?:                 string
			private_ip_address?:   string
			public_ip_address_id?: string
			subnet_id?:            string
		})]

		// The SKU name of the Azure Firewall.
		sku_name?: string

		// The SKU tier of the Azure Firewall.
		sku_tier?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The operation mode for threat intelligence-based filtering.
		threat_intel_mode?: string

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
		virtual_hub?: [...close({
			private_ip_address?:  string
			public_ip_addresses?: [...string]
			public_ip_count?:     number
			virtual_hub_id?:      string
		})]
	})

	#timeouts: close({read?: string})
}
