package res

azurerm_network_security_perimeter_access_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_security_perimeter_access_rule")
	close({
		timeouts?: #timeouts

		// A list of CIDRs. Can only be specified when direction is set to `Inbound`.
		address_prefixes?: [...string]

		// The direction of the rule.
		direction!: string

		// A list of fully qualified domain names. Can only be specified when direction
		// is set to `Outbound`.
		fqdns?: [...string]
		id?:    string

		// The name which should be used for this Network Security Perimeter Access Rule.
		name!: string

		// The ID of the Network Security Perimeter Profile within which this Access Rule is created.
		network_security_perimeter_profile_id!: string

		// A list of service tags. Can only be specified when direction is set to `Inbound`.
		service_tags?: [...string]

		// A list of subscription IDs this rule applies to. Can only be specified when
		// direction is set to `Inbound`.
		subscription_ids?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
