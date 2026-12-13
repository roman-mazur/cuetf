package data

azurerm_private_dns_resolver: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_resolver")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// Name of the Private DNS Resolver.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Network that is linked to the Private DNS Resolver.
		virtual_network_id?: string
	})

	#timeouts: close({read?: string})
}
