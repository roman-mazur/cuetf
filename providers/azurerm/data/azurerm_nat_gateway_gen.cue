package data

azurerm_nat_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_nat_gateway")
	close({
		timeouts?: #timeouts
		id?:       string

		// The idle timeout in minutes which is used for the NAT Gateway.
		idle_timeout_in_minutes?: number

		// The Azure Region in which the resource exists.
		location?: string

		// The Name of the NAT Gateway.
		name!: string

		// A list of existing Public IP Address resource IDs which the NAT Gateway is using.
		public_ip_address_ids?: [...string]

		// A list of existing Public IP Prefix resource IDs which the NAT Gateway is using.
		public_ip_prefix_ids?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Resource GUID of the NAT Gateway.
		resource_guid?: string

		// The SKU used by the NAT Gateway.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
