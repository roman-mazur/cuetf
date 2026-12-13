package data

azurerm_public_ip_prefix: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_public_ip_prefix")
	close({
		timeouts?: #timeouts

		// The Custom IP Prefix ID associated with the Public IP Prefix.
		custom_ip_prefix_id?: string
		id?:                  string

		// The Public IP address range, in CIDR notation.
		ip_prefix?: string

		// The IP Version in use.
		ip_version?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the public IP prefix.
		name!: string

		// The number of bits of the prefix.
		prefix_length?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU of the Public IP Prefix.
		sku?: string

		// The SKU Tier of the Public IP.
		sku_tier?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
