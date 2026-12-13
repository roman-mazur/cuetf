package res

azurerm_private_dns_resolver_dns_forwarding_ruleset: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_resolver_dns_forwarding_ruleset")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Private DNS Resolver DNS Forwarding Ruleset.
		name!: string

		// The list of IDs of the Private DNS Resolver Outbound Endpoint that is linked
		// to the Private DNS Resolver DNS Forwarding Ruleset.
		private_dns_resolver_outbound_endpoint_ids!: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
