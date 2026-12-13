package data

azurerm_private_dns_resolver_virtual_network_link: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_resolver_virtual_network_link")
	close({
		timeouts?: #timeouts

		// ID of the Private DNS Resolver DNS Forwarding Ruleset.
		dns_forwarding_ruleset_id!: string
		id?:                        string

		// The metadata attached to the Private DNS Resolver Virtual Network Link.
		metadata?: [string]: string

		// Name of the Private DNS Resolver Virtual Network Link.
		name!: string

		// The ID of the Virtual Network that is linked to the Private DNS Resolver Virtual Network Link.
		virtual_network_id?: string
	})

	#timeouts: close({read?: string})
}
