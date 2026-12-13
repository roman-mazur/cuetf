package res

azurerm_lb: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_lb")
	close({
		frontend_ip_configuration?: matchN(1, [#frontend_ip_configuration, [...#frontend_ip_configuration]])
		timeouts?:                  #timeouts

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string
		id?:        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Load Balancer.
		name!: string

		// The first private IP address assigned to the load balancer in
		// `frontend_ip_configuration` blocks, if any.
		private_ip_address?: string

		// The list of private IP address assigned to the load balancer in
		// `frontend_ip_configuration` blocks, if any.
		private_ip_addresses?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the Azure Load Balancer.
		sku?: string

		// `sku_tier` - The SKU tier of this Load Balancer.
		sku_tier?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#frontend_ip_configuration: close({
		// The Frontend IP Configuration ID of a Gateway SKU Load Balancer.
		gateway_load_balancer_frontend_ip_configuration_id?: string

		// The ID of the Frontend IP Configuration.
		id?: string

		// The list of IDs of inbound rules that use this frontend IP.
		inbound_nat_rules?: [...string]

		// The list of IDs of load balancing rules that use this frontend IP.
		load_balancer_rules?: [...string]

		// The name of the frontend IP configuration.
		name!: string

		// The list of IDs outbound rules that use this frontend IP.
		outbound_rules?: [...string]

		// Private IP Address to assign to the Load Balancer. The last one and first
		// four IPs in any range are reserved and cannot be manually assigned.
		private_ip_address?: string

		// The allocation method for the Private IP Address used by this Load Balancer.
		private_ip_address_allocation?: string

		// The version of IP that the Private IP Address is.
		private_ip_address_version?: string

		// The ID of a Public IP Address which should be associated with the Load Balancer.
		public_ip_address_id?: string

		// The ID of a Public IP Prefix which should be associated with the Load
		// Balancer. Public IP Prefix can only be used with outbound rules.
		public_ip_prefix_id?: string

		// The ID of the Subnet which should be associated with the IP Configuration.
		subnet_id?: string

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
