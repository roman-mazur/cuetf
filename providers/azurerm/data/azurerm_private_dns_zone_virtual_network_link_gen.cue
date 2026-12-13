package data

azurerm_private_dns_zone_virtual_network_link: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_zone_virtual_network_link")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Private DNS Zone Virtual Network Link.
		name!: string

		// The name of the Private DNS zone (without a terminating dot).
		private_dns_zone_name!: string

		// Whether the auto-registration of Virtual Machine records in the Virtual
		// Network in the Private DNS zone is enabled.
		registration_enabled?: bool

		// The resolution policy of the Private DNS Zone Virtual Network Link.
		resolution_policy?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Network that is linked to the DNS Zone.
		virtual_network_id?: string
	})

	#timeouts: close({read?: string})
}
