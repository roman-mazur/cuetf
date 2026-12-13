package res

azurerm_public_ip_prefix: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_public_ip_prefix")
	close({
		timeouts?: #timeouts

		// The Custom IP Prefix ID associated with the Public IP Prefix.
		custom_ip_prefix_id?: string

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string
		id?:        string

		// The IP address prefix value that was allocated.
		ip_prefix?: string

		// The IP Version to use, `IPv6` or `IPv4`.
		ip_version?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Public IP Prefix resource.
		name!: string

		// The number of bits of the prefix.
		prefix_length?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU of the Public IP Prefix.
		sku?: string

		// The SKU Tier that should be used for the Public IP Prefix.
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
