package data

azurerm_private_dns_resolver_forwarding_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_private_dns_resolver_forwarding_rule")
	close({
		timeouts?: #timeouts

		// ID of the Private DNS Resolver Forwarding Ruleset.
		dns_forwarding_ruleset_id!: string

		// The domain name for the Private DNS Resolver Forwarding Rule.
		domain_name?: string

		// Whether the Private DNS Resolver Forwarding Rule is enabled.
		enabled?: bool
		id?:      string

		// The metadata attached to the Private DNS Resolver Forwarding Rule.
		metadata?: [string]: string

		// Name of the Private DNS Resolver Forwarding Rule.
		name!: string
		target_dns_servers?: [...close({
			ip_address?: string
			port?:       number
		})]
	})

	#timeouts: close({read?: string})
}
