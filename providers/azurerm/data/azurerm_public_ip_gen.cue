package data

azurerm_public_ip: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_public_ip")
	close({
		timeouts?: #timeouts

		// The allocation method for this IP address.
		allocation_method?: string

		// The DDoS protection mode of the public IP.
		ddos_protection_mode?: string

		// The ID of DDoS protection plan associated with the public IP.
		ddos_protection_plan_id?: string

		// The label for the Domain Name.
		domain_name_label?: string

		// Scope for the domain name label.
		domain_name_label_scope?: string

		// The Edge Zone within the Azure Region where this resource is deployed.
		edge_zone?: string

		// Fully qualified domain name of the A DNS record associated with the public
		// IP. This is the concatenation of the domainNameLabel and the regionalized
		// DNS zone.
		fqdn?: string
		id?:   string

		// The timeout for the TCP idle connection.
		idle_timeout_in_minutes?: number

		// The IP address value that was allocated.
		ip_address?: string

		// A mapping of tags to assigned to the resource.
		ip_tags?: [string]: string

		// The IP version being used, for example `IPv4` or `IPv6`.
		ip_version?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the public IP address.
		name!: string

		// If specified then public IP address allocated will be provided from the
		// public IP prefix resource.
		public_ip_prefix_id?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The fully qualified domain name that resolves to this public IP address.
		reverse_fqdn?: string

		// The SKU of the Public IP.
		sku?: string

		// The SKU Tier that is used for the Public IP.
		sku_tier?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
