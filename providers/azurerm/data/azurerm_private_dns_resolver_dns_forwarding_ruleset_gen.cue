package data

azurerm_private_dns_resolver_dns_forwarding_ruleset: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_resolver_dns_forwarding_ruleset")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// Name of the existing Private DNS Resolver DNS Forwarding Ruleset.
		name!: string

		// The IDs list of the Private DNS Resolver Outbound Endpoints that are linked
		// to the Private DNS Resolver DNS Forwarding Ruleset.
		private_dns_resolver_outbound_endpoint_ids?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
