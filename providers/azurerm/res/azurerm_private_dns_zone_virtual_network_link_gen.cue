package res

azurerm_private_dns_zone_virtual_network_link: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_zone_virtual_network_link")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Private DNS Zone Virtual Network Link.
		name!: string

		// The ID of the Private DNS Zone where the resource exists.
		private_dns_zone_id!: string

		// Whether auto-registration of Virtual Machine records in the Virtual Network
		// in the Private DNS zone is enabled.
		registration_enabled?: bool

		// The resolution policy of the Private DNS Zone Virtual Network Link.
		resolution_policy?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Network that should be linked to the DNS Zone.
		virtual_network_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
