package data

azurerm_palo_alto_local_rulestack: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_palo_alto_local_rulestack")
	close({
		timeouts?: #timeouts

		// The Anti-Spyware setting used by the Palo Alto Networks Rulestack.
		anti_spyware_profile?: string

		// The Anti-Virus setting used by the Palo Alto Networks Rulestack.
		anti_virus_profile?: string

		// The description of the Palo Alto Networks Rulestack.
		description?: string

		// The DNS Subscription setting used by the Palo Alto Networks Rulestack.
		dns_subscription?: string

		// The File Blocking Profile used by the Palo Alto Networks Rulestack.
		file_blocking_profile?: string
		id?:                    string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Palo Alto Networks Rulestack.
		name!: string

		// The trusted egress decryption profile data for the Palo Alto Networks Rulestack.
		outbound_trust_certificate?: string

		// The untrusted egress decryption profile data for the Palo Alto Networks Rulestack.
		outbound_untrust_certificate?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The URL Filtering Profile used by the Palo Alto Networks Rulestack.
		url_filtering_profile?: string

		// The Vulnerability Profile used by the Palo Alto Networks Rulestack.
		vulnerability_profile?: string
	})

	#timeouts: close({read?: string})
}
