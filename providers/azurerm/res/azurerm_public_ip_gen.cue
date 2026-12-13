package res

azurerm_public_ip: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_public_ip")
	close({
		timeouts?: #timeouts

		// The allocation method for this IP address.
		allocation_method!: string

		// The DDoS protection mode of the public IP.
		ddos_protection_mode?: string

		// The ID of DDoS protection plan associated with the public IP.
		ddos_protection_plan_id?: string

		// Label for the Domain Name. Will be used to make up the FQDN. If a domain name
		// label is specified, an A DNS record is created for the public IP in the
		// Microsoft Azure DNS system.
		domain_name_label?: string

		// Scope for the domain name label. If a domain name label scope is specified,
		// an A DNS record is created for the public IP in the Microsoft Azure DNS
		// system with a hashed value includes in FQDN.
		domain_name_label_scope?: string

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// Fully qualified domain name of the A DNS record associated with the public
		// IP. `domain_name_label` must be specified to get the `fqdn`. This is the
		// concatenation of the `domain_name_label` and the regionalized DNS zone.
		fqdn?: string
		id?:   string

		// The timeout for the TCP idle connection.
		idle_timeout_in_minutes?: number

		// The IP address value that was allocated.
		ip_address?: string

		// A mapping of IP tags to assign to the public IP.
		ip_tags?: [string]: string

		// The IP Version to use, IPv6 or IPv4.
		ip_version?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Public IP.
		name!: string

		// If specified then public IP address allocated will be provided from the
		// public IP prefix resource.
		public_ip_prefix_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A fully qualified domain name that resolves to this public IP address. If the
		// reverseFqdn is specified, then a PTR DNS record is created pointing from the
		// IP address in the in-addr.arpa domain to the reverse FQDN.
		reverse_fqdn?: string

		// The SKU of the Public IP.
		sku?: string

		// The SKU Tier that should be used for the Public IP.
		sku_tier?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
