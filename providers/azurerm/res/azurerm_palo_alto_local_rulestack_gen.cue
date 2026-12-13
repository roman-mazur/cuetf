package res

azurerm_palo_alto_local_rulestack: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_local_rulestack")
	close({
		timeouts?: #timeouts

		// The setting to use for Anti-Spyware.
		anti_spyware_profile?: string

		// The setting to use for Anti-Virus.
		anti_virus_profile?: string

		// The description for this Local Rulestack.
		description?: string

		// The setting to use for DNS Subscription.
		dns_subscription?: string

		// The setting to use for the File Blocking Profile.
		file_blocking_profile?: string
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Palo Alto Networks Rulestack.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The setting to use for the URL Filtering Profile.
		url_filtering_profile?: string

		// The setting to use for the Vulnerability Profile.
		vulnerability_profile?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
