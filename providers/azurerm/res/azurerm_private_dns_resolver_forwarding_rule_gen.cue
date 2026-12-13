package res

import "list"

azurerm_private_dns_resolver_forwarding_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_dns_resolver_forwarding_rule")
	close({
		target_dns_servers!: matchN(1, [#target_dns_servers, list.MinItems(1) & [...#target_dns_servers]])
		timeouts?:           #timeouts

		// The ID of the Private DNS Resolver Forwarding Ruleset.
		dns_forwarding_ruleset_id!: string

		// The domain name for the Private DNS Resolver Forwarding Rule.
		domain_name!: string

		// The state of the Private DNS Resolver Forwarding Rule.
		enabled?: bool
		id?:      string

		// Metadata attached to the Private DNS Resolver Forwarding Rule.
		metadata?: [string]: string

		// The name which should be used for this Private DNS Resolver Forwarding Rule.
		name!: string
	})

	#target_dns_servers: close({
		// DNS server IP address.
		ip_address!: string

		// DNS server port.
		port?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
