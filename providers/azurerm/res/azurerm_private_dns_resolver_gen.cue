package res

azurerm_private_dns_resolver: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_resolver")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Private DNS Resolver.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Network that is linked to the Private DNS Resolver.
		virtual_network_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
